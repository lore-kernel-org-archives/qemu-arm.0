Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C639606A31D
	for <qemu-arm@archiver.kernel.org>; Mon, 14 Dec 2026 06:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7mh/yZ9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xczWh-0006jm-Mu; Mon, 14 Dec 2026 01:27:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczWc-0006bZ-45
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 01:27:09 -0500
Received: from mail-dl1-x1236.google.com ([2607:f8b0:4864:20::1236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczWa-0001Ae-8L
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 01:27:05 -0500
Received: by mail-dl1-x1236.google.com with SMTP id
 a92af1059eb24-1a2761c69fbso5236291c88.0
 for <qemu-arm@nongnu.org>; Sun, 13 Dec 2026 22:27:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797229623; x=1797834423; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=9iyo+tDEK7lfNfQm7+yUWYZjXhfF5vXjB1xwp2NCw4s=;
 b=M7mh/yZ9RZKDPpC2MWmm8lYeE+rG+c06wAAsciutAAoM1Eed3IZ/jt8Jfg0R3PKtLW
 ZetxIvM3S4zS5W2FC7CuomAo3IpjpffXpgysb2DzgXL59o44f2OXPd3uS7/QTopFWwf7
 xmWkWma5v/FGHIL1MbXvUpckvpSSA6X5Lr3x47lmMkhL0nbP5a1yHPFx+JuAZPfZ4J9h
 ilZT5HUEd4FCPCVEUi/NUva8HT/+xqz6T8+LPKbFdHxOy2EShg9lL0lJn/mVGdCtSGjW
 eWAiJJ9vdARbplND4sR0Z29lfr1aKHam0vkEIZ19Y3dplaShORJzek/s13C8+TcL1gBT
 UoxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229623; x=1797834423;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9iyo+tDEK7lfNfQm7+yUWYZjXhfF5vXjB1xwp2NCw4s=;
 b=rhF5oB5O5WII43cRbfBIGEbK+Td6Kg7uZbSWwBV7ko3gYsy4PhkyqaPdNKkUqM9W06
 xnduXOMf5qNKqCU2pwxnmgdz/oKELLLP6wQKljexP3/2mC52yxbJ6V6y8vN2YGtr+zvN
 wj+ngwyrVIrXc7JCW6AKHMta/XAB3jb0beL3G6qQXjr64QC2wUFus6HgQ4bWKlkH60E5
 dW/3ZGrAlLTcOGffUk7l5sO0rsqkCp1jwx03bKEJPp1tZ9sXsbkt9JZLR0nbFJjWWu56
 /z5GRj+jAfHGZRb0ytGdSyMH9jy+EETMjfr2mKtTDIIdMCfEzeb4ns+Q1S1/ViFA1Mcl
 8q2g==
X-Gm-Message-State: APuU4Z8W9h5E2NRYUd80m2if8gOZd2kO4c/yHzl1K3w6QVvljImURO5T
 uIR67F1TK3BK9uyGtyWx3jcsRlhLvmUcNNR80DBxY6GLqfOj/9W79BNrtohN+bnZyTs=
X-Gm-Gg: AZFdTZdRnJlL6/tVN6LX2TXjV2WPyY5tL9TqPnqbDBlpUH1PKU/YVT1S9b1E2TlznBd
 xyqVgbr3p5PksWgCof8ak2Ihv0GHzgY9iobTQuTd2LGkSCmfQELUpHHUQfUxGUz1cX14o+bUffa
 v1i5hw+6+tednxxMTBbm1CWP5Bwd3z0dNCOGMAPqdOJlQaPhCgxkCUVXlrU0Hn6egwuAJOUjGo7
 1msSMg+3HzgovU7aAvyf3onRMSPLuxxIL3yGmHR4OopJpf7N4NZIJk4rUJQm0xP1HH/9oXZFzPk
 61gkZgRq6ho1AwgeAZkwOzxeeHiFEIeuGYlhlHCroaHPn5HsDcyETAg6b8mgrE2s4snbGODLBUl
 xxjPy6etudjTPYCVF2r+NRHjtNjwF8bcHrAw2lZwMY/WIG/j3fF4KFGh0mpsW4oYgPNgwpv1sxF
 2kuuyIxNwST6o8kUeWddZ0qvWqNpd3xeWM1ufN7+VeAeYhAVRnzM9pi85g8Z61MknJ6LAtn/63z
 FR8dNfNX1bvPoJIbSYncmLd8mv0j2esXTVMBYXDGetEJUxa4D+j+vwpQEFXfsSLZ6qn6FjI5JM9
 xGF19FA6wFB27xbJE2AqKeGDfQrgfWr+
X-Received: by 2002:a05:7022:b15f:20b0:1ab:aaf3:389d with SMTP id
 a92af1059eb24-1b621ab3a56mr4708376c88.1.1797229622528; 
 Sun, 13 Dec 2026 22:27:02 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622138eabsm18895376c88.7.2026.12.13.22.27.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:27:02 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH] target/arm: Fix FEAT_S1PIE/S2PIE dirty-bit tracking in
 get_phys_addr_lpae()
Date: Mon, 14 Dec 2026 06:26:59 +0000
Message-ID: <20261214062659.5174-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1236;
 envelope-from=q1969730106@gmail.com; helo=mail-dl1-x1236.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under FEAT_S1PIE and FEAT_S2PIE, descriptor bit 51 is PIIndex[1] rather
than DBM, and clean/dirty state is encoded in bit 7 (nDirty in Stage 1,
Dirty in Stage 2). Two issues in get_phys_addr_lpae() break PIE dirty
tracking:

1. Hardware dirty-bit writeback gates on extract64(descriptor, 51, 1),
   skipping bit-7 updates whenever PIIndex[1] is 0.
2. Non-store walks of clean writable PIE pages leave PAGE_WRITE set in
   result->f.prot and result->s2prot, allowing subsequent stores to hit
   the SoftTLB without raising a DirtyBit Permission Fault (HD=0) or
   updating bit 7 (HD=1).

Gate hardware dirty-bit writeback on param.pie || bit 51 when param.hd
is set, and clear PAGE_WRITE on non-store walks of clean PIE pages so
subsequent stores re-walk the page table.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5174
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
 target/arm/ptw.c | 45 +++++++++++++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/target/arm/ptw.c b/target/arm/ptw.c
index e36d2ff..6721a3b 100644
--- a/target/arm/ptw.c
+++ b/target/arm/ptw.c
@@ -2261,16 +2261,18 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
         /*
          * Dirty Bit.
          * If HD is enabled, pre-emptively set/clear the appropriate AP/S2AP
-         * bit for writeback. The actual write protection test may still be
-         * overridden by tableattrs, to be merged below.
+         * or PIE Dirty/nDirty bit for writeback. With FEAT_S1PIE / FEAT_S2PIE,
+         * bit 51 is PIIndex[1] rather than DBM, so hardware dirty-bit updates
+         * are gated by HD rather than descriptor bit 51. The actual write
+         * protection test is enforced below before any CAS writeback.
          */
         if (param.hd
-            && extract64(descriptor, 51, 1)  /* DBM */
+            && (param.pie || extract64(descriptor, 51, 1)) /* PIE or DBM */
             && access_type == MMU_DATA_STORE) {
             if (regime_is_stage2(mmu_idx)) {
-                new_descriptor |= 1ull << 7;    /* set S2AP[1] */
+                new_descriptor |= 1ull << 7;    /* set Dirty / S2AP[1] */
             } else {
-                new_descriptor &= ~(1ull << 7); /* clear AP[2] */
+                new_descriptor &= ~(1ull << 7); /* clear nDirty / AP[2] */
             }
         }
     }
@@ -2478,18 +2480,33 @@ static bool get_phys_addr_lpae(CPUARMState *env, S1Translate *ptw,
     }
 
     /* S1PIE and S2PIE both have a bit for software dirty page tracking. */
-    if (access_type == MMU_DATA_STORE && param.pie) {
+    if (param.pie) {
         /*
-         * For S1PIE, bit 7 is nDirty and both HA and HD are checked.
-         * For S2PIE, bit 7 is Dirty and only HD is checked.
+         * For S1PIE, bit 7 is nDirty (0 = dirty, 1 = clean) and both HA and HD
+         * are checked. For S2PIE, bit 7 is Dirty (1 = dirty, 0 = clean) and
+         * only HD is checked.
          */
         bool bit7 = extract64(attrs, 7, 1);
-        if (regime_is_stage2(mmu_idx)
-            ? !bit7 && !param.hd
-            : bit7 && !(param.ha && param.hd)) {
-            fi->type = ARMFault_Permission;
-            fi->dirtybit = true;
-            goto do_fault;
+        bool dirty = regime_is_stage2(mmu_idx) ? bit7 : !bit7;
+        if (!dirty) {
+            if (access_type == MMU_DATA_STORE) {
+                if (regime_is_stage2(mmu_idx)
+                    ? !param.hd
+                    : !(param.ha && param.hd)) {
+                    fi->type = ARMFault_Permission;
+                    fi->dirtybit = true;
+                    goto do_fault;
+                }
+            } else {
+                /*
+                 * Do not cache PAGE_WRITE in the softmmu TLB while the page
+                 * is still clean, so a subsequent store will re-walk the page
+                 * table to either update the dirty bit (HD=1) or raise a
+                 * dirty-bit Permission fault (HD=0).
+                 */
+                result->f.prot &= ~PAGE_WRITE;
+                result->s2prot &= ~PAGE_WRITE;
+            }
         }
     }
 
-- 
2.43.0



