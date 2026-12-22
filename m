Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD85606A333
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IzE/CHHF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxj9-00088c-6a; Tue, 22 Dec 2026 06:08:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxit-0006Vs-5J
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:08:03 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiq-0004Xz-Bp
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:08:02 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-38a2a394335so873857eec.1
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:07:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937679; x=1798542479; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=h45JZLqbPlgDg0fBk7DPgQ3AnfHDueBzIIYm2hQQnxo=;
 b=IzE/CHHFdNakYBQXmZJujj/YzKguBWAdclxLMSfvHWC2AWfdlTknF51/7W4Le3tSTO
 NGyYeGwjUscf7iTOrTIdzxxR2qdBNTf9no8k/WzVkFNkByuXSbZJTPYBBriMJfN5rIaC
 RB8XKOM79k6I6PEXHH+f7uNFprJFHACsF8qcb1DFRY6LZOUr7cohAOs7I0kSCtv7o9yd
 /NLUXnzofPg2L1PB0moaIyoP5pFbQkOOqsUQqyjLuAZOP7QXhSuUFOoYLxlWL9hWA1U4
 wNXEubjpBhF7y9dTcK7VsFDtcbdPh4dDMOw7HzfyE5PPmMmGyqGsXBTo2Mtu/sZKFhck
 HIow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937679; x=1798542479;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=h45JZLqbPlgDg0fBk7DPgQ3AnfHDueBzIIYm2hQQnxo=;
 b=pAP7A9f/SFX0TeH80hmyG46JD4BUMfCeGpbWDCOXJeHb/cn+DYrHP6NSbjwyhSGRUC
 ton91re7EXQeWOs1GdtI+6UZw9nLhJmq0P+8Nf5wgX3lmnC2xg0uUWST4vzvwh2EbIJy
 g2FfjS3hytLe2UZY4oe9rm6e9a1qlsOdIB4soiJC0kbwKwHRuzr8fBKJl0mWIj3JjgUe
 C4+TLZI/9w5nzJxWBmgp880YWmlj8Tv4EsZ+5H6m5NvybF5Bi/ht6kY/Zxhk51rpRF2C
 Xr/99NZLcVSLsSJgaeuRDXrMWNHGqABih+32tj5Wk4EYi0pugARXelaAnJXD7nbirFvh
 rWBg==
X-Gm-Message-State: AB4q+uEV8ghNZJ5JW9o2pbB+VvZ0gPMWoyu8DNN+VtL8arVtxd4k1mVV
 7MrpWnUomontCRRph57DmIA1QEaY8atw8i47PPqm2ELeMbqaKvyqZTgSg71Z20N0bFFqKVMBJEj
 krTabYZA=
X-Gm-Gg: AZFdTZcRWvEugxjwurLgqrQLwfgO6lwEveKcqvP93aQGQXWv0AhqNkJGaQ6iS2yhwN3
 R0I4lfvwPG0JgYfcdVhoJ5l3v5FdPDIMvaMqtPgHBcPIZWm4odDl1KnqTbqasyr1M2vs/WKi2N3
 h/55H2UShmdNZUVr/tSEk5n9Dg246e2sgzLGVg+QiEGxZuWadhpbN66Q7NeD8jxj8HtcH1KKH+Q
 iI9Yk5PtJkIII7AGssVUTbPEC9MWTSgxaRzydvt1G3ErWSmm60gR/UMyG1LYmLPei4IZmIc0vTO
 dn0+xUy09VZJSNJ7X+LZAnNyljmXmIemNHwwYf19O3O/axH8akRhyLSGRLdIyiSdp6+lgFeN7jq
 UHrGRi6k1jZwgjCwTtHSVf8b2bFZ+NIPuDFQFES1T8qKwd35Vi2cKou+pKEHIgGXJhOMQ3dBbKp
 SYFDfTwX5Y8DHzVDd6aJGsoUUgMO9Obk3ZdsWLtcbVGkAwUXveDOaE3Q5acuPbH9cpVER2cfZUz
 ukxSEuyW92BTdNYqmOY5qXxvRz88jqL9J1gJvjRywzHjLxrOY2tyUJT7U1MYdgztzdAxGxFZDOd
 lwUy2F5Y/aff5+Ydj9KArnhrOsLiyDHm928efF6OddMur9Ctf5r6Mnc=
X-Received: by 2002:a05:693c:a794:20b0:385:3595:5e87 with SMTP id
 5a478bee46e88-38b182a9ed4mr1524626eec.16.1797937678659; 
 Tue, 22 Dec 2026 03:07:58 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:58 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 50/52] accel/tcg: Change tlb_flush_range_* to use start/last
Date: Tue, 22 Dec 2026 22:01:33 +1100
Message-ID: <20261222110135.3769238-51-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1329.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-arm@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-arm.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-arm>
List-Post: <mailto:qemu-arm@nongnu.org>
List-Help: <mailto:qemu-arm-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-arm>,
 <mailto:qemu-arm-request@nongnu.org?subject=subscribe>
Sender: qemu-arm-bounces+qemu-arm=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Plugs a hole in the API by which one cannot flush the
entire address space with one range.  There are only a
few users, so it's easy to update them all at once.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/cputlb.h             | 22 +++++++++----------
 accel/tcg/cputlb.c                | 35 ++++++++++++++++++-------------
 target/arm/tcg/tlb-insns.c        | 23 ++++++++++----------
 target/hppa/mem_helper.c          |  3 +--
 target/loongarch/tcg/tlb_helper.c |  5 +++--
 target/ppc/mmu_helper.c           |  4 ++--
 6 files changed, 49 insertions(+), 43 deletions(-)

diff --git a/include/exec/cputlb.h b/include/exec/cputlb.h
index f7f7020382..62aafa330f 100644
--- a/include/exec/cputlb.h
+++ b/include/exec/cputlb.h
@@ -208,22 +208,22 @@ void tlb_flush_page_bits_by_mmuidx_all_cpus_synced(CPUState *cpu, vaddr addr,
 /**
  * tlb_flush_range_by_mmuidx
  * @cpu: CPU whose TLB should be flushed
- * @addr: virtual address of the start of the range to be flushed
- * @len: length of range to be flushed
+ * @start: virtual address of the start of the range to be flushed
+ * @last: virtual address of the end of the range to be flushed, inclusive
  * @idxmap: bitmap of mmu indexes to flush
  * @bits: number of significant bits in address
  *
- * For each mmuidx in @idxmap, flush all pages within [@addr,@addr+@len),
+ * For each mmuidx in @idxmap, flush all pages within [@start,@last]
  * comparing only the low @bits worth of each virtual page.
  */
-void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
-                               vaddr len, MMUIdxMap idxmap,
+void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr start,
+                               vaddr last, MMUIdxMap idxmap,
                                unsigned bits);
 
 /* Similarly, with broadcast and syncing. */
 void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *cpu,
-                                               vaddr addr,
-                                               vaddr len,
+                                               vaddr start,
+                                               vaddr last,
                                                MMUIdxMap idxmap,
                                                unsigned bits);
 #else
@@ -267,14 +267,14 @@ tlb_flush_page_bits_by_mmuidx_all_cpus_synced(CPUState *cpu, vaddr addr,
                                               MMUIdxMap idxmap, unsigned bits)
 {
 }
-static inline void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
-                                             vaddr len, MMUIdxMap idxmap,
+static inline void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr start,
+                                             vaddr last, MMUIdxMap idxmap,
                                              unsigned bits)
 {
 }
 static inline void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *cpu,
-                                                             vaddr addr,
-                                                             vaddr len,
+                                                             vaddr start,
+                                                             vaddr last,
                                                              MMUIdxMap idxmap,
                                                              unsigned bits)
 {
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index 8829d363b4..1e60bd3f72 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -727,13 +727,12 @@ static void tlb_flush_range_by_mmuidx_async_1(CPUState *cpu,
     g_free(d);
 }
 
-void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
-                               vaddr len, MMUIdxMap idxmap,
-                               unsigned bits)
+void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr start, vaddr last,
+                               MMUIdxMap idxmap, unsigned bits)
 {
     TLBFlushRangeData d = {
-        .start = addr & TARGET_PAGE_MASK,
-        .last = (addr + len - 1) & TARGET_PAGE_MASK,
+        .start = start & TARGET_PAGE_MASK,
+        .last = last & TARGET_PAGE_MASK,
         .idxmap = idxmap,
         .bits = bits,
     };
@@ -751,7 +750,7 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
      * this devolves to tlb_flush_page.
      */
     if (d.start == d.last && bits >= target_long_bits()) {
-        tlb_flush_page_by_mmuidx(cpu, addr, idxmap);
+        tlb_flush_page_by_mmuidx(cpu, start, idxmap);
         return;
     }
 
@@ -761,18 +760,20 @@ void tlb_flush_range_by_mmuidx(CPUState *cpu, vaddr addr,
 void tlb_flush_page_bits_by_mmuidx(CPUState *cpu, vaddr addr,
                                    MMUIdxMap idxmap, unsigned bits)
 {
-    tlb_flush_range_by_mmuidx(cpu, addr, TARGET_PAGE_SIZE, idxmap, bits);
+    /*
+     * The implementation above only cares about the page of @last,
+     * so we don't need to find the end of the page for @addr.
+     */
+    tlb_flush_range_by_mmuidx(cpu, addr, addr, idxmap, bits);
 }
 
 void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
-                                               vaddr addr,
-                                               vaddr len,
-                                               MMUIdxMap idxmap,
-                                               unsigned bits)
+                                               vaddr start, vaddr last,
+                                               MMUIdxMap idxmap, unsigned bits)
 {
     TLBFlushRangeData d = {
-        .start = addr & TARGET_PAGE_MASK,
-        .last = (addr + len - 1) & TARGET_PAGE_MASK,
+        .start = start & TARGET_PAGE_MASK,
+        .last = last & TARGET_PAGE_MASK,
         .idxmap = idxmap,
         .bits = bits,
     };
@@ -790,7 +791,7 @@ void tlb_flush_range_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
      * this devolves to tlb_flush_page.
      */
     if (d.start == d.last && bits >= target_long_bits()) {
-        tlb_flush_page_by_mmuidx_all_cpus_synced(src_cpu, addr, idxmap);
+        tlb_flush_page_by_mmuidx_all_cpus_synced(src_cpu, start, idxmap);
         return;
     }
 
@@ -813,7 +814,11 @@ void tlb_flush_page_bits_by_mmuidx_all_cpus_synced(CPUState *src_cpu,
                                                    MMUIdxMap idxmap,
                                                    unsigned bits)
 {
-    tlb_flush_range_by_mmuidx_all_cpus_synced(src_cpu, addr, TARGET_PAGE_SIZE,
+    /*
+     * The implementation above only cares about the page of @last,
+     * so we don't need to find the end of the page for @addr.
+     */
+    tlb_flush_range_by_mmuidx_all_cpus_synced(src_cpu, addr, addr,
                                               idxmap, bits);
 }
 
diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index 2966dd303b..528d49b6ed 100644
--- a/target/arm/tcg/tlb-insns.c
+++ b/target/arm/tcg/tlb-insns.c
@@ -819,7 +819,7 @@ static const ARMCPRegInfo tlbi_el3_cp_reginfo[] = {
 
 typedef struct {
     uint64_t base;
-    uint64_t length;
+    uint64_t last;
 } TLBIRange;
 
 static ARMGranuleSize tlbi_range_tg_to_gran_size(int tg)
@@ -843,12 +843,12 @@ static ARMGranuleSize tlbi_range_tg_to_gran_size(int tg)
 static TLBIRange tlbi_aa64_get_range(CPUARMState *env, ARMMMUIdx mmuidx,
                                      uint64_t value)
 {
-    unsigned int page_size_granule, page_shift, num, scale, exponent;
+    unsigned int page_size_granule, page_shift, scale, exponent;
     /* Extract one bit to represent the va selector in use. */
     uint64_t select = sextract64(value, 36, 1);
     ARMVAParameters param = aa64_va_parameters(env, select, mmuidx, true, false);
-    TLBIRange ret = { };
     ARMGranuleSize gran;
+    uint64_t base, num, length;
 
     page_size_granule = extract64(value, 46, 2);
     gran = tlbi_range_tg_to_gran_size(page_size_granule);
@@ -857,7 +857,8 @@ static TLBIRange tlbi_aa64_get_range(CPUARMState *env, ARMMMUIdx mmuidx,
     if (gran != param.gran || gran == GranInvalid) {
         qemu_log_mask(LOG_GUEST_ERROR, "Invalid tlbi page size granule %d\n",
                       page_size_granule);
-        return ret;
+        /* The behaviour of the insn is undefined. */
+        return (TLBIRange) { 0, 0 };
     }
 
     page_shift = arm_granule_bits(gran);
@@ -865,12 +866,12 @@ static TLBIRange tlbi_aa64_get_range(CPUARMState *env, ARMMMUIdx mmuidx,
     scale = extract64(value, 44, 2);
     exponent = (5 * scale) + 1;
 
-    ret.length = (uint64_t)(num + 1) << (exponent + page_shift);
+    length = (num + 1) << (exponent + page_shift);
 
     if (param.select) {
-        ret.base = sextract64(value, 0, 37);
+        base = sextract64(value, 0, 37);
     } else {
-        ret.base = extract64(value, 0, 37);
+        base = extract64(value, 0, 37);
     }
     if (param.ds) {
         /*
@@ -880,9 +881,9 @@ static TLBIRange tlbi_aa64_get_range(CPUARMState *env, ARMMMUIdx mmuidx,
          */
         page_shift = 16;
     }
-    ret.base <<= page_shift;
+    base <<= page_shift;
 
-    return ret;
+    return (TLBIRange){ .base = base, .last = base + length - 1 };
 }
 
 static void do_rvae_write(CPUARMState *env, uint64_t value,
@@ -898,12 +899,12 @@ static void do_rvae_write(CPUARMState *env, uint64_t value,
     if (synced) {
         tlb_flush_range_by_mmuidx_all_cpus_synced(env_cpu(env),
                                                   range.base,
-                                                  range.length,
+                                                  range.last,
                                                   idxmap,
                                                   bits);
     } else {
         tlb_flush_range_by_mmuidx(env_cpu(env), range.base,
-                                  range.length, idxmap, bits);
+                                  range.last, idxmap, bits);
     }
 }
 
diff --git a/target/hppa/mem_helper.c b/target/hppa/mem_helper.c
index 7a316f59ea..6b09491a17 100644
--- a/target/hppa/mem_helper.c
+++ b/target/hppa/mem_helper.c
@@ -106,8 +106,7 @@ static void hppa_flush_tlb_ent(CPUHPPAState *env, HPPATLBEntry *ent,
     trace_hppa_tlb_flush_ent(env, ent, ent->itree.start,
                              ent->itree.last, ent->pa);
 
-    tlb_flush_range_by_mmuidx(cs, ent->itree.start,
-                              ent->itree.last - ent->itree.start + 1,
+    tlb_flush_range_by_mmuidx(cs, ent->itree.start, ent->itree.last,
                               HPPA_MMU_FLUSH_MASK, TARGET_LONG_BITS);
 
     /* Never clear BTLBs, unless forced to do so. */
diff --git a/target/loongarch/tcg/tlb_helper.c b/target/loongarch/tcg/tlb_helper.c
index 5662b2c49a..cce1ba1083 100644
--- a/target/loongarch/tcg/tlb_helper.c
+++ b/target/loongarch/tcg/tlb_helper.c
@@ -129,13 +129,14 @@ static void invalidate_tlb_entry(CPULoongArchState *env, int index)
 
     tlb_v = pte_present(env, tlb->tlb_entry0);
     if (tlb_v) {
-        tlb_flush_range_by_mmuidx(env_cpu(env), addr, pagesize,
+        tlb_flush_range_by_mmuidx(env_cpu(env), addr, addr + pagesize - 1,
                                   idxmap, TARGET_LONG_BITS);
     }
 
     tlb_v = pte_present(env, tlb->tlb_entry1);
     if (tlb_v) {
-        tlb_flush_range_by_mmuidx(env_cpu(env), addr + pagesize, pagesize,
+        tlb_flush_range_by_mmuidx(env_cpu(env), addr + pagesize,
+                                  addr + 2 * pagesize - 1,
                                   idxmap, TARGET_LONG_BITS);
     }
 }
diff --git a/target/ppc/mmu_helper.c b/target/ppc/mmu_helper.c
index 5a3e3a7bea..2ec065162e 100644
--- a/target/ppc/mmu_helper.c
+++ b/target/ppc/mmu_helper.c
@@ -734,8 +734,8 @@ static void ppcemb_tlb_flush(CPUState *cs, ppcemb_tlb_t *tlb)
         mmu_idx <<= 2;
     }
 
-    tlb_flush_range_by_mmuidx(cs, tlb->EPN, tlb->size, mmu_idx,
-                              TARGET_LONG_BITS);
+    tlb_flush_range_by_mmuidx(cs, tlb->EPN, tlb->EPN + tlb->size - 1,
+                              mmu_idx, TARGET_LONG_BITS);
 }
 
 void HELPER(4xx_tlbwe_hi)(CPUPPCState *env, target_ulong entry,
-- 
2.53.0


