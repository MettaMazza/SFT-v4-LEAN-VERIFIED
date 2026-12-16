#!/usr/bin/env python3
"""Publish the FoldProse computational-proof paper to Zenodo with full checksum
and public landing-page verification.

Actions are explicit:
  create     - Reserve a single Zenodo draft record + DOI (idempotent; refuses duplicates)
  newversion - Create a new version draft under an existing published Zenodo Concept DOI
  upload     - Upload all 6 verified deposit files, set default_preview=SFT_PAPER.pdf, verify MD5s
  publish    - Publish the draft, verify public API + landing page + downloaded PDF SHA-256
  verify     - Re-verify an already-published Zenodo record without mutating it
"""
from __future__ import annotations

import argparse
import datetime
import hashlib
import json
import re
import time
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

CONTACT_EMAIL = "Maria.smith.sftoe@gmail.com"
CONTACT_DISCORD = "https://discord.gg/QCNkzq6kZC"
EXPECTED_CREATOR = "Smith, Maria"
DEPOSIT_FILES = [
    "SFT_PAPER.pdf",
    "manuscript.md",
    "SOURCE_CORRESPONDENCE.json",
    "SOURCE_AND_EVIDENCE.zip",
    "PUBLICATION_QA.json",
    "ZENODO_METADATA.json",
]


def load_token() -> str:
    token_path = Path.home() / ".config" / "sft-zenodo" / "token"
    return token_path.read_text(encoding="utf-8").strip()


def api_call(token: str, method: str, url: str, data=None, rdm: bool = False):
    payload = json.dumps(data).encode("utf-8") if isinstance(data, (dict, list)) else data
    headers = {
        "Authorization": f"Bearer {token}",
        "Content-Type": "application/json",
    }
    if rdm:
        headers["Accept"] = "application/vnd.inveniordm.v1+json"
    for attempt in range(4):
        req = urllib.request.Request(url, data=payload, method=method, headers=headers)
        try:
            with urllib.request.urlopen(req, timeout=180) as resp:
                body = resp.read()
                return json.loads(body) if body else None
        except urllib.error.HTTPError as e:
            err_text = e.read().decode("utf-8", errors="replace").replace(token, "[REDACTED]")
            if e.code in (500, 502, 503, 504) and attempt < 3:
                time.sleep(3 * (attempt + 1))
                continue
            raise RuntimeError(f"HTTP {e.code} on {method} {url}: {err_text[:1000]}") from None


def save_json(pub_dir: Path, name: str, data: dict) -> None:
    (pub_dir / name).write_text(
        json.dumps(data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8"
    )


def main() -> None:
    parser = argparse.ArgumentParser(description="Zenodo publisher for SFT FoldProse / Tape papers")
    parser.add_argument("action", choices=["create", "newversion", "upload", "publish", "verify"])
    parser.add_argument(
        "--dir",
        type=Path,
        default=Path(__file__).resolve().parent,
        help="Publication directory (default: script directory)",
    )
    args = parser.parse_args()
    pub_dir = args.dir.resolve()
    token = load_token()

    meta = json.loads((pub_dir / "ZENODO_METADATA.json").read_text(encoding="utf-8"))
    rcfg = json.loads((pub_dir / "render_config.json").read_text(encoding="utf-8"))
    paper_id = rcfg.get("paper_id", "FP-1")
    state_path = pub_dir / "ZENODO_STATE.json"

    assert CONTACT_EMAIL in meta["description"] and CONTACT_DISCORD in meta["description"], (
        "Author contact email and Discord must be present in ZENODO_METADATA.json"
    )
    ms_text = (pub_dir / "manuscript.md").read_text(encoding="utf-8")
    assert CONTACT_EMAIL in ms_text and CONTACT_DISCORD in ms_text, (
        "Author contact email and Discord must be present in manuscript.md"
    )

    if args.action == "create":
        if state_path.exists():
            state = json.loads(state_path.read_text(encoding="utf-8"))
            print(json.dumps({"existing": True, **state}, indent=2))
            return
        # Guard against duplicate deposit with matching title
        existing = api_call(
            token, "GET", "https://zenodo.org/api/deposit/depositions?size=100"
        )
        for dep in existing:
            dep_title = dep.get("metadata", {}).get("title", "")
            if dep_title == meta["title"]:
                raise RuntimeError(
                    f"Duplicate deposit with exact title already exists on Zenodo: "
                    f"id={dep.get('id')} title={dep_title!r}"
                )
        dep = api_call(
            token, "POST", "https://zenodo.org/api/deposit/depositions", {"metadata": meta}
        )
        state = {
            "id": dep["id"],
            "doi": dep["metadata"]["prereserve_doi"]["doi"],
            "conceptdoi": dep.get("conceptdoi") or f"10.5281/zenodo.{dep.get('conceptrecid')}",
            "conceptrecid": dep.get("conceptrecid"),
            "paper_id": paper_id,
            "version": meta.get("version"),
            "status": "draft",
            "created_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        }
        save_json(pub_dir, "ZENODO_STATE.json", state)
        print(json.dumps(state, indent=2))
        return

    if args.action == "newversion":
        assert state_path.exists(), "ZENODO_STATE.json not found; cannot create newversion"
        prev_state = json.loads(state_path.read_text(encoding="utf-8"))
        if prev_state.get("status") == "draft" and prev_state.get("version") == meta.get("version"):
            print(json.dumps({"existing_draft": True, **prev_state}, indent=2))
            return
        prev_id = prev_state["id"]
        # Archive previous version state for clean provenance
        prev_ver = prev_state.get("version") or "1.0"
        archive_name = f"ZENODO_STATE_v{prev_ver}.json"
        if not (pub_dir / archive_name).exists():
            save_json(pub_dir, archive_name, prev_state)
        nv = api_call(
            token, "POST", f"https://zenodo.org/api/deposit/depositions/{prev_id}/actions/newversion"
        )
        draft_url = nv["links"]["latest_draft"]
        draft_dep = api_call(token, "GET", draft_url)
        new_id = draft_dep["id"]
        new_doi = draft_dep["metadata"]["prereserve_doi"]["doi"]
        # Update metadata immediately on the new draft
        draft_dep = api_call(
            token,
            "PUT",
            f"https://zenodo.org/api/deposit/depositions/{new_id}",
            {"metadata": meta},
        )
        state = {
            "id": new_id,
            "doi": new_doi,
            "conceptdoi": draft_dep.get("conceptdoi") or f"10.5281/zenodo.{draft_dep.get('conceptrecid')}",
            "conceptrecid": draft_dep.get("conceptrecid"),
            "previous_id": prev_id,
            "previous_doi": prev_state.get("doi"),
            "paper_id": paper_id,
            "version": meta.get("version"),
            "status": "draft",
            "created_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        }
        save_json(pub_dir, "ZENODO_STATE.json", state)
        print(json.dumps(state, indent=2))
        return

    assert state_path.exists(), "ZENODO_STATE.json not found; run 'create' first"
    state = json.loads(state_path.read_text(encoding="utf-8"))
    rid = state["id"]
    base = f"https://zenodo.org/api/deposit/depositions/{rid}"
    rb = f"https://zenodo.org/api/records/{rid}"

    # Verify all local artifacts and QA gates before upload/publish/verify
    for name in DEPOSIT_FILES:
        assert (pub_dir / name).is_file(), f"Missing required deposit file: {name}"
    md5s = {
        name: hashlib.md5((pub_dir / name).read_bytes()).hexdigest()
        for name in DEPOSIT_FILES
    }
    pdf_sha = hashlib.sha256((pub_dir / "SFT_PAPER.pdf").read_bytes()).hexdigest()
    qa = json.loads((pub_dir / "PUBLICATION_QA.json").read_text(encoding="utf-8"))
    assert qa.get("pdf_sha256") == pdf_sha, "PUBLICATION_QA.json pdf_sha256 mismatch"
    assert qa.get("visual_review_passed") is True, "visual_review_passed must be true"
    assert qa.get("author_contact_verified") is True, "author_contact_verified must be true"
    assert qa.get("render_errors") == 0 and qa.get("overflow") == [], "Render errors or equation overflow present"
    assert qa.get("failed_checks", []) == [], f"QA has failed checks: {qa.get('failed_checks')}"
    for chk_name in ["PUBLICATION_QA.json", "SOURCE_CORRESPONDENCE.json", "manuscript.md", "ZENODO_METADATA.json"]:
        assert "/Volumes/One Touch" not in (pub_dir / chk_name).read_text(encoding="utf-8"), (
            f"Local machine path leaked in {chk_name}"
        )

    if args.action == "upload":
        dep = api_call(token, "GET", base)
        assert not dep.get("submitted"), (
            "Record is already published; run 'verify' instead of mutating deposited files"
        )
        dep = api_call(token, "PUT", base, {"metadata": meta})
        old_files = {f["filename"]: f for f in dep.get("files", [])}
        bucket = dep["links"]["bucket"]
        assert urllib.parse.urlsplit(bucket).hostname == "zenodo.org"

        for name in DEPOSIT_FILES:
            if (
                name in old_files
                and old_files[name]["checksum"].removeprefix("md5:") == md5s[name]
            ):
                print(f"Unchanged: {name}", flush=True)
                continue
            if name in old_files:
                api_call(
                    token,
                    "DELETE",
                    f"{rb}/draft/files/{urllib.parse.quote(name)}",
                    rdm=True,
                )
            upload_url = f"{bucket}/{urllib.parse.quote(name)}"
            fpath = pub_dir / name
            with fpath.open("rb") as fh:
                req = urllib.request.Request(
                    upload_url,
                    data=fh,
                    method="PUT",
                    headers={
                        "Authorization": f"Bearer {token}",
                        "Content-Type": "application/octet-stream",
                        "Content-Length": str(fpath.stat().st_size),
                    },
                )
                with urllib.request.urlopen(req, timeout=180) as resp:
                    res = json.load(resp)
            assert res["checksum"].removeprefix("md5:") == md5s[name], (
                f"Remote MD5 mismatch after uploading {name}"
            )
            print(f"Uploaded: {name} (md5={md5s[name]})", flush=True)

        draft = api_call(token, "GET", f"{rb}/draft", rdm=True)
        payload = {
            k: draft[k]
            for k in ["metadata", "access", "custom_fields", "pids"]
            if k in draft
        }
        payload["files"] = {
            "enabled": True,
            "default_preview": "SFT_PAPER.pdf",
            "order": DEPOSIT_FILES,
        }
        draft = api_call(token, "PUT", f"{rb}/draft", payload, rdm=True)
        assert draft["files"]["default_preview"] == "SFT_PAPER.pdf"
        assert set(draft["files"]["entries"].keys()) == set(DEPOSIT_FILES)
        for name in DEPOSIT_FILES:
            remote_md5 = draft["files"]["entries"][name]["checksum"].removeprefix("md5:")
            assert remote_md5 == md5s[name], f"Draft MD5 mismatch for {name}"
        upload_receipt = {
            "id": rid,
            "doi": state["doi"],
            "files_md5": md5s,
            "pdf_sha256": pdf_sha,
            "default_preview": "SFT_PAPER.pdf",
            "verified": True,
            "checked_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
        }
        save_json(pub_dir, "UPLOAD_VERIFIED.json", upload_receipt)
        print(json.dumps(upload_receipt, indent=2))
        return

    if args.action == "publish":
        up = json.loads((pub_dir / "UPLOAD_VERIFIED.json").read_text(encoding="utf-8"))
        assert up["files_md5"] == md5s and up["pdf_sha256"] == pdf_sha, (
            "Local files changed after upload; re-run 'upload' before 'publish'"
        )
        dep = api_call(token, "GET", base)
        if not dep.get("submitted"):
            draft = api_call(token, "GET", f"{rb}/draft", rdm=True)
            assert draft["files"]["default_preview"] == "SFT_PAPER.pdf"
            for name in DEPOSIT_FILES:
                remote_md5 = draft["files"]["entries"][name]["checksum"].removeprefix(
                    "md5:"
                )
                assert remote_md5 == md5s[name], f"Pre-publish MD5 mismatch for {name}"
            pub_res = api_call(token, "POST", draft["links"]["publish"], rdm=True)
            save_json(pub_dir, "PUBLISHED_RESPONSE.json", pub_res)

    # Both 'publish' and 'verify' run full public record + landing page + PDF verification
    public = api_call(token, "GET", rb, rdm=True)
    assert public["is_published"] is True, "Public record is not marked published"
    assert public["files"]["default_preview"] == "SFT_PAPER.pdf"
    assert public["metadata"]["title"] == meta["title"]
    assert public["metadata"]["creators"][0]["person_or_org"]["name"] == EXPECTED_CREATOR
    assert public["pids"]["doi"]["identifier"] == state["doi"]
    for name in DEPOSIT_FILES:
        remote_md5 = public["files"]["entries"][name]["checksum"].removeprefix("md5:")
        assert remote_md5 == md5s[name], f"Public MD5 mismatch for {name}"

    def fetch_public(url: str) -> bytes:
        for attempt in range(4):
            try:
                with urllib.request.urlopen(url, timeout=90) as resp:
                    return resp.read()
            except urllib.error.HTTPError as e:
                if e.code in (500, 502, 503, 504) and attempt < 3:
                    time.sleep(4 * (attempt + 1))
                    continue
                raise

    record_url = f"https://zenodo.org/records/{rid}"
    html = fetch_public(record_url).decode("utf-8")
    m = re.search(r'id="preview-file-title">([^<]+)', html)
    assert m and m.group(1) == "SFT_PAPER.pdf", (
        f"Public landing page preview title check failed: {m.group(1) if m else None}"
    )
    downloaded = fetch_public(f"{record_url}/files/SFT_PAPER.pdf?download=1")
    dl_sha = hashlib.sha256(downloaded).hexdigest()
    assert dl_sha == pdf_sha, f"Downloaded PDF SHA-256 mismatch: {dl_sha} != {pdf_sha}"

    receipt = {
        "status": "PUBLISHED_VERIFIED",
        "paper_id": paper_id,
        "record_id": rid,
        "doi": state["doi"],
        "doi_url": f"https://doi.org/{state['doi']}",
        "url": record_url,
        "public_default_preview": m.group(1),
        "public_pdf_sha256": pdf_sha,
        "uploaded_files": DEPOSIT_FILES,
        "files_md5": md5s,
        "all_remote_checksums_match": True,
        "title_and_author_verified": True,
        "checked_at": datetime.datetime.now(datetime.timezone.utc).isoformat(),
    }
    save_json(pub_dir, "PUBLICATION_RECEIPT.json", receipt)
    state["status"] = "published"
    save_json(pub_dir, "ZENODO_STATE.json", state)
    print(json.dumps(receipt, indent=2))


if __name__ == "__main__":
    main()
