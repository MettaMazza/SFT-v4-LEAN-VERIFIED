import SFT.Host.Canonical
namespace SFT.Medicine.PlaceboAvailableState
open SFT.Host
set_option maxRecDepth 100000
set_option maxHeartbeats 100000000

def states : List String := ["current","reachable-relief","reachable-harm"]
def routes : List (String × String) := [("current","reachable-relief"),("current","reachable-harm")]
def expectationOrders : List (String × List (String × String)) :=
 [("toward-available-benefit",routes),("toward-available-harm",routes.reverse)]
def inStates (x : String) : Bool := states.any (Text.equal x)
def stateSetPreserved : Bool := routes.all (fun (a,b) => inStates a && inStates b)
def unavailableCure : String := "structurally-absent"
def newStateCreated : Bool := false
def routeValue (r : String × String) : Canonical.Value := .array [.text r.1,.text r.2]
def record : Canonical.Value := .object [
 ("states",.array (states.map Canonical.Value.text)),
 ("available_routes",.array (routes.map routeValue)),
 ("expectation_route_orders",.array (expectationOrders.map (fun (label,rs) => .array [.text label,.array (rs.map routeValue)]))),
 ("state_set_preserved",.boolean stateSetPreserved),
 ("unavailable-cure",.text unavailableCure),("new_state_created",.boolean newStateCreated)]

def contained (nodes : List String) (edges : List (String × String)) : Prop :=
 ∀ edge, edge∈edges → edge.1∈nodes ∧ edge.2∈nodes

theorem reversalCreatesNoRoute (edges : List (String × String)) (edge : String × String)
 (h : edge∈edges.reverse) : edge∈edges := by
 have retained (pending acc : List (String × String))
  (held : edge∈List.reverseAux pending acc) : edge∈pending ∨ edge∈acc := by
  induction pending generalizing acc with
  | nil => exact Or.inr held
  | cons first rest ih =>
   have found := ih (first::acc) held
   cases found with
   | inl member => exact Or.inl (List.Mem.tail first member)
   | inr member =>
    cases member with
    | head => exact Or.inl (List.Mem.head rest)
    | tail _ member => exact Or.inr member
 cases retained edges [] h with
 | inl member => exact member
 | inr impossible => cases impossible
theorem routeReversalPreservesStateSet (nodes : List String) (edges : List (String × String))
 (h : contained nodes edges) : contained nodes edges.reverse := by
 intro edge member
 exact h edge (reversalCreatesNoRoute edges edge member)
theorem originalStateSetPreserved : stateSetPreserved=true := rfl
theorem bothOrdersStayWithin : expectationOrders.all (fun (_,rs) => rs.all (fun (a,b) => inStates a && inStates b))=true := rfl
theorem noUnavailableCure : inStates "unavailable-cure"=false := rfl
theorem noStateCreation : newStateCreated=false := rfl
theorem absentCureRetained : unavailableCure="structurally-absent" := rfl
end SFT.Medicine.PlaceboAvailableState
