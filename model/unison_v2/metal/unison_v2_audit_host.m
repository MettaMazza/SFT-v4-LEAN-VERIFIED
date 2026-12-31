#import <Foundation/Foundation.h>
#import <Metal/Metal.h>
#include <stdint.h>

/*
 * Unison v2 — Tier-1 Live Differential Audit Metal Driver (`unison_v2_audit_metal`)
 *
 * 100% pure unsigned arithmetic (`uint8_t`, `uint32_t`, `uint64_t`, `size_t`).
 * Zero floats, zero signed integers (except the single OS ABI main signature).
 * Compiles `unison_v2_kernels.metal` directly on the Apple M3 Ultra GPU and
 * executes batch audit commands matching `unison_v2_lean --batch` bit-for-bit.
 */

static uint64_t parse_u64_ns(NSString *s) {
    NSUInteger len = [s length];
    uint64_t val = 0ULL;
    for (NSUInteger i = 0U; i < len; ++i) {
        unichar ch = [s characterAtIndex:i];
        if (ch >= 48U && ch <= 57U) {
            val = val * 10ULL + (uint64_t)(ch - 48U);
        }
    }
    return val;
}

static uint32_t parse_u32_ns(NSString *s) {
    return (uint32_t)parse_u64_ns(s);
}

static void write_stdout_ns(NSString *s) {
    NSData *d = [s dataUsingEncoding:NSUTF8StringEncoding];
    [[NSFileHandle fileHandleWithStandardOutput] writeData:d];
}

static void write_stderr_ns(NSString *s) {
    NSData *d = [s dataUsingEncoding:NSUTF8StringEncoding];
    [[NSFileHandle fileHandleWithStandardError] writeData:d];
}

static id<MTLComputePipelineState> make_pso(id<MTLDevice> dev, id<MTLLibrary> lib, NSString *name) {
    id<MTLFunction> fn = [lib newFunctionWithName:name];
    if (!fn) {
        write_stderr_ns([NSString stringWithFormat:@"ERR: missing Metal kernel %@\n", name]);
        exit(1U);
    }
    NSError *err = nil;
    id<MTLComputePipelineState> pso = [dev newComputePipelineStateWithFunction:fn error:&err];
    if (!pso) {
        write_stderr_ns([NSString stringWithFormat:@"ERR: PSO failed for %@: %@\n", name, err]);
        exit(1U);
    }
    return pso;
}

static NSString *u128_decimal_str(uint64_t hi, uint64_t lo) {
    if (hi == 0ULL) {
        return [NSString stringWithFormat:@"%llu", lo];
    }
    /* Exact unsigned base-10 conversion of 128-bit (hi, lo) without signed ints or floats */
    uint32_t limbs[4];
    limbs[0] = (uint32_t)(lo & 0xFFFFFFFFULL);
    limbs[1] = (uint32_t)(lo >> 32U);
    limbs[2] = (uint32_t)(hi & 0xFFFFFFFFULL);
    limbs[3] = (uint32_t)(hi >> 32U);

    uint8_t digits[64];
    uint32_t nd = 0U;
    while (limbs[0] != 0U || limbs[1] != 0U || limbs[2] != 0U || limbs[3] != 0U) {
        uint64_t rem = 0ULL;
        for (uint32_t k = 0U; k < 4U; ++k) {
            uint32_t idx = 3U - k;
            uint64_t cur = (rem << 32U) | (uint64_t)limbs[idx];
            limbs[idx] = (uint32_t)(cur / 10ULL);
            rem = cur % 10ULL;
        }
        digits[nd] = (uint8_t)(48U + (uint32_t)rem);
        nd += 1U;
    }
    uint8_t rev[64];
    for (uint32_t i = 0U; i < nd; ++i) {
        rev[i] = digits[nd - 1U - i];
    }
    return [[NSString alloc] initWithBytes:rev length:nd encoding:NSUTF8StringEncoding];
}

int main(void) { /* OS_ABI_ENTRY */
    @autoreleasepool {
        NSArray<NSString *> *args = [[NSProcessInfo processInfo] arguments];
        NSString *metalPath = @"unison_v2/metal/unison_v2_kernels.metal";
        if ([args count] >= 2U) {
            metalPath = args[1U];
        }

        id<MTLDevice> dev = MTLCreateSystemDefaultDevice();
        if (!dev) {
            write_stderr_ns(@"ERR: no Metal GPU device available\n");
            return 1U;
        }
        NSError *err = nil;
        NSString *src = [NSString stringWithContentsOfFile:metalPath encoding:NSUTF8StringEncoding error:&err];
        if (!src) {
            write_stderr_ns([NSString stringWithFormat:@"ERR: cannot read %@: %@\n", metalPath, err]);
            return 1U;
        }
        id<MTLLibrary> lib = [dev newLibraryWithSource:src options:nil error:&err];
        if (!lib) {
            write_stderr_ns([NSString stringWithFormat:@"ERR: Metal compile failed: %@\n", err]);
            return 1U;
        }

        id<MTLCommandQueue> queue = [dev newCommandQueue];
        id<MTLComputePipelineState> psoFused     = make_pso(dev, lib, @"audit_fused_inner");
        id<MTLComputePipelineState> psoRotate    = make_pso(dev, lib, @"audit_rotate_pair");
        id<MTLComputePipelineState> psoPart      = make_pso(dev, lib, @"audit_partition_surprisal_grad");
        id<MTLComputePipelineState> psoNorm      = make_pso(dev, lib, @"audit_normalize");
        id<MTLComputePipelineState> psoGlu       = make_pso(dev, lib, @"audit_sft_glu");
        id<MTLComputePipelineState> psoReentry   = make_pso(dev, lib, @"audit_reentry_scan");

        /* Also verify all production kernels compile into valid pipelines on M3 Ultra */
        (void)make_pso(dev, lib, @"prod_l1_norm_fwd");
        (void)make_pso(dev, lib, @"prod_l1_norm_bwd");
        (void)make_pso(dev, lib, @"prod_gemm_nt");
        (void)make_pso(dev, lib, @"prod_gemm_nn");
        (void)make_pso(dev, lib, @"prod_gemm_tn");
        (void)make_pso(dev, lib, @"prod_phase_rot");
        (void)make_pso(dev, lib, @"prod_causal_attn_fwd");
        (void)make_pso(dev, lib, @"prod_causal_attn_bwd_q");
        (void)make_pso(dev, lib, @"prod_causal_attn_bwd_kv");
        (void)make_pso(dev, lib, @"prod_sft_glu_fwd");
        (void)make_pso(dev, lib, @"prod_sft_glu_bwd");
        (void)make_pso(dev, lib, @"prod_reentry_btap_fwd");
        (void)make_pso(dev, lib, @"prod_reentry_btap_bwd");
        (void)make_pso(dev, lib, @"prod_halfone_blend");
        (void)make_pso(dev, lib, @"prod_vec_add");
        (void)make_pso(dev, lib, @"prod_loss_and_logit_grad");
        (void)make_pso(dev, lib, @"prod_embed_fwd");
        (void)make_pso(dev, lib, @"prod_embed_bwd");
        (void)make_pso(dev, lib, @"prod_reduce_rows");
        (void)make_pso(dev, lib, @"prod_l1_ema_dir");
        (void)make_pso(dev, lib, @"prod_apply_dyadic_step");

        if ([args count] >= 3U && [args[2U] isEqualToString:@"--compile-only"]) {
            write_stdout_ns([NSString stringWithFormat:@"METAL_COMPILE_OK device=%@ pipelines=27\n", [dev name]]);
            return 0U;
        }

        NSData *inData = [[NSFileHandle fileHandleWithStandardInput] readDataToEndOfFile];
        NSString *inText = [[NSString alloc] initWithData:inData encoding:NSUTF8StringEncoding];
        NSArray<NSString *> *lines = [inText componentsSeparatedByString:@"\n"];

        id<MTLBuffer> errBuf = [dev newBufferWithLength:sizeof(uint32_t) options:MTLResourceStorageModeShared];

        for (NSString *rawLine in lines) {
            NSString *line = [rawLine stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
            if ([line length] == 0U) continue;
            NSArray<NSString *> *parts = [line componentsSeparatedByString:@" "];
            NSMutableArray<NSString *> *toks = [NSMutableArray array];
            for (NSString *p in parts) {
                if ([p length] > 0U) [toks addObject:p];
            }
            if ([toks count] == 0U) continue;
            NSString *op = toks[0U];
            *(uint32_t *)[errBuf contents] = 0U;

            if ([op isEqualToString:@"fused-inner"]) {
                uint32_t N = parse_u32_ns(toks[1U]);
                uint32_t useFast = parse_u32_ns(toks[2U]);
                id<MTLBuffer> xBuf = [dev newBufferWithLength:(size_t)N * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> yBuf = [dev newBufferWithLength:(size_t)N * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> outBuf = [dev newBufferWithLength:5U * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> cfgBuf = [dev newBufferWithLength:2U * sizeof(uint32_t) options:MTLResourceStorageModeShared];
                uint64_t *xp = (uint64_t *)[xBuf contents];
                uint64_t *yp = (uint64_t *)[yBuf contents];
                for (uint32_t i = 0U; i < N; ++i) {
                    xp[i] = parse_u64_ns(toks[3U + i]);
                    yp[i] = parse_u64_ns(toks[3U + N + i]);
                }
                uint32_t *cp = (uint32_t *)[cfgBuf contents];
                cp[0] = N; cp[1] = useFast;

                id<MTLCommandBuffer> cb = [queue commandBuffer];
                id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                [enc setComputePipelineState:psoFused];
                [enc setBuffer:xBuf offset:0U atIndex:0U];
                [enc setBuffer:yBuf offset:0U atIndex:1U];
                [enc setBuffer:outBuf offset:0U atIndex:2U];
                [enc setBuffer:cfgBuf offset:0U atIndex:3U];
                [enc setBuffer:errBuf offset:0U atIndex:4U];
                [enc dispatchThreads:MTLSizeMake(1U, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(1U, 1U, 1U)];
                [enc endEncoding];
                [cb commit];
                [cb waitUntilCompleted];

                uint64_t *optr = (uint64_t *)[outBuf contents];
                uint32_t ef = *(uint32_t *)[errBuf contents];
                NSString *hStr = u128_decimal_str(optr[1], optr[0]);
                NSString *rStr = u128_decimal_str(optr[3], optr[2]);
                write_stdout_ns([NSString stringWithFormat:@"%@ %@ %llu %u\n", hStr, rStr, optr[4], ef]);
            } else if ([op isEqualToString:@"rotate-pair"]) {
                id<MTLBuffer> inBuf = [dev newBufferWithLength:4U * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> outBuf = [dev newBufferWithLength:2U * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                uint64_t *ip = (uint64_t *)[inBuf contents];
                for (uint32_t i = 0U; i < 4U; ++i) ip[i] = parse_u64_ns(toks[1U + i]);

                id<MTLCommandBuffer> cb = [queue commandBuffer];
                id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                [enc setComputePipelineState:psoRotate];
                [enc setBuffer:inBuf offset:0U atIndex:0U];
                [enc setBuffer:outBuf offset:0U atIndex:1U];
                [enc setBuffer:errBuf offset:0U atIndex:2U];
                [enc dispatchThreads:MTLSizeMake(1U, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(1U, 1U, 1U)];
                [enc endEncoding];
                [cb commit];
                [cb waitUntilCompleted];

                uint64_t *optr = (uint64_t *)[outBuf contents];
                uint32_t ef = *(uint32_t *)[errBuf contents];
                write_stdout_ns([NSString stringWithFormat:@"%llu %llu %u\n", optr[0], optr[1], ef]);
            } else if ([op isEqualToString:@"part-surp-grad"]) {
                uint32_t N = parse_u32_ns(toks[1U]);
                uint32_t target = parse_u32_ns(toks[2U]);
                id<MTLBuffer> sBuf = [dev newBufferWithLength:(size_t)N * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> mBuf = [dev newBufferWithLength:5U * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> pBuf = [dev newBufferWithLength:(size_t)N * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> gBuf = [dev newBufferWithLength:(size_t)N * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> cfgBuf = [dev newBufferWithLength:2U * sizeof(uint32_t) options:MTLResourceStorageModeShared];
                uint64_t *sp = (uint64_t *)[sBuf contents];
                for (uint32_t i = 0U; i < N; ++i) sp[i] = parse_u64_ns(toks[3U + i]);
                uint32_t *cp = (uint32_t *)[cfgBuf contents];
                cp[0] = N; cp[1] = target;

                id<MTLCommandBuffer> cb = [queue commandBuffer];
                id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                [enc setComputePipelineState:psoPart];
                [enc setBuffer:sBuf offset:0U atIndex:0U];
                [enc setBuffer:mBuf offset:0U atIndex:1U];
                [enc setBuffer:pBuf offset:0U atIndex:2U];
                [enc setBuffer:gBuf offset:0U atIndex:3U];
                [enc setBuffer:cfgBuf offset:0U atIndex:4U];
                [enc setBuffer:errBuf offset:0U atIndex:5U];
                [enc dispatchThreads:MTLSizeMake(1U, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(1U, 1U, 1U)];
                [enc endEncoding];
                [cb commit];
                [cb waitUntilCompleted];

                uint64_t *mp = (uint64_t *)[mBuf contents];
                uint64_t *pp = (uint64_t *)[pBuf contents];
                uint64_t *gp = (uint64_t *)[gBuf contents];
                uint32_t ef = *(uint32_t *)[errBuf contents];
                NSMutableString *out = [NSMutableString stringWithFormat:@"%llu %llu %llu %llu %llu %u",
                                        mp[0], mp[1], mp[2], mp[3], mp[4], ef];
                for (uint32_t i = 0U; i < N; ++i) [out appendFormat:@" %llu", pp[i]];
                for (uint32_t i = 0U; i < N; ++i) [out appendFormat:@" %llu", gp[i]];
                [out appendString:@"\n"];
                write_stdout_ns(out);
            } else if ([op isEqualToString:@"normalize"]) {
                uint32_t d = parse_u32_ns(toks[1U]);
                id<MTLBuffer> xBuf = [dev newBufferWithLength:(size_t)d * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> gBuf = [dev newBufferWithLength:(size_t)d * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> yBuf = [dev newBufferWithLength:(size_t)d * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> cfgBuf = [dev newBufferWithLength:sizeof(uint32_t) options:MTLResourceStorageModeShared];
                uint64_t *xp = (uint64_t *)[xBuf contents];
                uint64_t *gp = (uint64_t *)[gBuf contents];
                for (uint32_t i = 0U; i < d; ++i) {
                    xp[i] = parse_u64_ns(toks[2U + i]);
                    gp[i] = parse_u64_ns(toks[2U + d + i]);
                }
                *(uint32_t *)[cfgBuf contents] = d;

                id<MTLCommandBuffer> cb = [queue commandBuffer];
                id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                [enc setComputePipelineState:psoNorm];
                [enc setBuffer:xBuf offset:0U atIndex:0U];
                [enc setBuffer:gBuf offset:0U atIndex:1U];
                [enc setBuffer:yBuf offset:0U atIndex:2U];
                [enc setBuffer:cfgBuf offset:0U atIndex:3U];
                [enc setBuffer:errBuf offset:0U atIndex:4U];
                [enc dispatchThreads:MTLSizeMake(1U, 1U, 1U) threadsPerThreadgroup:MTLSizeMake(1U, 1U, 1U)];
                [enc endEncoding];
                [cb commit];
                [cb waitUntilCompleted];

                uint64_t *yp = (uint64_t *)[yBuf contents];
                uint32_t ef = *(uint32_t *)[errBuf contents];
                NSMutableString *out = [NSMutableString stringWithFormat:@"%u", ef];
                for (uint32_t i = 0U; i < d; ++i) [out appendFormat:@" %llu", yp[i]];
                [out appendString:@"\n"];
                write_stdout_ns(out);
            } else if ([op isEqualToString:@"sft-glu"]) {
                uint32_t d = parse_u32_ns(toks[1U]);
                id<MTLBuffer> gBuf = [dev newBufferWithLength:(size_t)d * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> uBuf = [dev newBufferWithLength:(size_t)d * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> yBuf = [dev newBufferWithLength:(size_t)d * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> cfgBuf = [dev newBufferWithLength:sizeof(uint32_t) options:MTLResourceStorageModeShared];
                uint64_t *gp = (uint64_t *)[gBuf contents];
                uint64_t *up = (uint64_t *)[uBuf contents];
                for (uint32_t i = 0U; i < d; ++i) {
                    gp[i] = parse_u64_ns(toks[2U + i]);
                    up[i] = parse_u64_ns(toks[2U + d + i]);
                }
                *(uint32_t *)[cfgBuf contents] = d;

                id<MTLCommandBuffer> cb = [queue commandBuffer];
                id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                [enc setComputePipelineState:psoGlu];
                [enc setBuffer:gBuf offset:0U atIndex:0U];
                [enc setBuffer:uBuf offset:0U atIndex:1U];
                [enc setBuffer:yBuf offset:0U atIndex:2U];
                [enc setBuffer:cfgBuf offset:0U atIndex:3U];
                [enc setBuffer:errBuf offset:0U atIndex:4U];
                [enc dispatchThreads:MTLSizeMake(d, 1U, 1U) threadsPerThreadgroup:MTLSizeMake((d < 64U) ? d : 64U, 1U, 1U)];
                [enc endEncoding];
                [cb commit];
                [cb waitUntilCompleted];

                uint64_t *yp = (uint64_t *)[yBuf contents];
                uint32_t ef = *(uint32_t *)[errBuf contents];
                NSMutableString *out = [NSMutableString stringWithFormat:@"%u", ef];
                for (uint32_t i = 0U; i < d; ++i) [out appendFormat:@" %llu", yp[i]];
                [out appendString:@"\n"];
                write_stdout_ns(out);
            } else if ([op isEqualToString:@"reentry-scan"]) {
                uint32_t T = parse_u32_ns(toks[1U]);
                id<MTLBuffer> yBuf = [dev newBufferWithLength:(size_t)T * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> hBuf = [dev newBufferWithLength:(size_t)T * sizeof(uint64_t) options:MTLResourceStorageModeShared];
                id<MTLBuffer> cfgBuf = [dev newBufferWithLength:sizeof(uint32_t) options:MTLResourceStorageModeShared];
                uint64_t *yp = (uint64_t *)[yBuf contents];
                for (uint32_t i = 0U; i < T; ++i) yp[i] = parse_u64_ns(toks[2U + i]);
                *(uint32_t *)[cfgBuf contents] = T;

                id<MTLCommandBuffer> cb = [queue commandBuffer];
                id<MTLComputeCommandEncoder> enc = [cb computeCommandEncoder];
                [enc setComputePipelineState:psoReentry];
                [enc setBuffer:yBuf offset:0U atIndex:0U];
                [enc setBuffer:hBuf offset:0U atIndex:1U];
                [enc setBuffer:cfgBuf offset:0U atIndex:2U];
                [enc setBuffer:errBuf offset:0U atIndex:3U];
                [enc dispatchThreads:MTLSizeMake(T, 1U, 1U) threadsPerThreadgroup:MTLSizeMake((T < 64U) ? T : 64U, 1U, 1U)];
                [enc endEncoding];
                [cb commit];
                [cb waitUntilCompleted];

                uint64_t *hp = (uint64_t *)[hBuf contents];
                uint32_t ef = *(uint32_t *)[errBuf contents];
                NSMutableString *out = [NSMutableString stringWithFormat:@"%u", ef];
                for (uint32_t i = 0U; i < T; ++i) [out appendFormat:@" %llu", hp[i]];
                [out appendString:@"\n"];
                write_stdout_ns(out);
            }
        }
    }
    return 0U;
}
