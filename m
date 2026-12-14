Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A0A606A31D
	for <qemu-arm@archiver.kernel.org>; Mon, 14 Dec 2026 06:27:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EeTSC3Ix
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xczWa-0006aF-5O; Mon, 14 Dec 2026 01:27:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczWJ-0006Ns-O6
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 01:26:50 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczWH-0000WE-Mb
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 01:26:47 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-389abda70cbso3885156eec.0
 for <qemu-arm@nongnu.org>; Sun, 13 Dec 2026 22:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797229604; x=1797834404; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oF2PlIXXgnEOah+2AfSmHKrHOezDD7+8fAtQNRmuSmA=;
 b=EeTSC3IxPZ5RgDTNZrmMOFQMOopYtvwMfbshayi+SXQleLviq5OPN6z/ab75f342cO
 T377hLjOpCSRYLzOLHP53rQCHCIeGAc3ycwL5Xk1qW5PoQIF6tszL1ar28Bo74V8w46Q
 uHWGAChY9GErL/j+GyPFU8bAxgYfpRyO/NfW4xublw+YlaSskl54JZ5E2Q0bThFZ2ybk
 xYathXF1/tINktye54vxgUifvG/PdZpEWyX1Lxw2tNKMLiWxHvDFvnS9hNNL3v9OsHi3
 aMK/7e5hF/8S7FDDwhA6PEB1gqQKK/zCq6xW1KjBMWbaTe8oO53iXnP05o7DzYVybhTS
 6xPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229604; x=1797834404;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oF2PlIXXgnEOah+2AfSmHKrHOezDD7+8fAtQNRmuSmA=;
 b=uYTkoCvNE7BJpBTPqjNRWCP7f7vGopO6fxfyCZQAdWgLcx2WusG7IIkiVSWJzP6eKF
 y40yXlUyjONgkvJDwIMZnWmZmCF/MH98NNEiOpHWIeYeWD5HEXztDhjejrIdpeW+02Fw
 baGiQwwEyx/pfgbohQf7Fr52K17pUNH67QNuCsxea+3m7Bd67S7MHoiZQ32/lD4XQSAI
 WLFYcmYJoCe1LvH6HZ5tvbXvw+HVarIHckq1UZ91ZhdVkcODVV8yATLlYpEHAAHVkDt/
 0pZncajFdi9s5SuJDaPXdkM+QPehod5Gl14JUK7HVNCB7Ea1Q2LQgD3zvgjUrqaVm2EQ
 evSQ==
X-Gm-Message-State: AB4q+uE8Z1UoppB3eIG2BG3JUj+opDQ4eIYhO/k7sDGc3MHcHObxMZ1b
 xqFl8FH/+9h/PitOxeCv0IaDkSQtSmogryQF0L1KKbGPEV9YoXFNJ+y8
X-Gm-Gg: AZFdTZdt7K9PG7e2eLbkbZjT22RDaO37/zQ1dLd7k/0J23eHf/KUhNjvMPBdsRRHOZg
 zCZcjsTa4aSUDHvnFjFXQZUHXMPrT3AesNAAow5NrQ3sGEIsyVcs+71iSxRq6dba8EE7hAeFOgX
 9f5ZaGhsZlfbbW0lyPiBM0JaETEfJtsqOYAukqDHcJ3GLJVu5XhCGSQmE8gxCOmyfAZ8+cdRZKO
 39D9yJWNSo+LEZ9UQaByq2RoGd0Y6zeEYxjHrqs4AxfNwVaFPEpjeCkmF9kWMCPtynOfLtkqYxd
 4PpqckrlBGGVqM4FsBVZQqzII18uTq3gJI0NzzK7TyyMg1YITMeitSUp8Jh6kkIyki7k4KQPJfK
 mTgX1AN382Ar400UPQqEodcSm7rEpRE3PZu5vtM8v6xrTFd5ThZcLcVvUvU3LYteNxTRlfDz5qM
 JqIjqZ18FhWz+0tgzQbigeAG0ObT1tzYN2lFUhV1fjgwf0FNh6Hes4Azyi+Cdj5A7K6DzaPK3cp
 M5z8eNPSBPgwHkt7Hb0UPnbNaOkCSIslh34Rw5aKkUqXf3vjLWMSxT/NmsmeGPMEStkSNZ1DmpN
 xFVwcLJ2OujQRTnE61/vPXIsIIkt1l4=
X-Received: by 2002:a05:7300:80c7:b0:382:c1cf:163b with SMTP id
 5a478bee46e88-389f641ba15mr6766990eec.32.1797229604121; 
 Sun, 13 Dec 2026 22:26:44 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622146e01sm20427072c88.9.2026.12.13.22.26.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:26:43 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH] target/arm: Fall back to slow path on TLB_FORCE_SLOW in SVE
 helpers
Date: Mon, 14 Dec 2026 06:26:41 +0000
Message-ID: <20261214062641.5173-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x1332.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

When TCG plugin memory callbacks (or other slow-path TLB flags) set
TLB_FORCE_SLOW, probe_access_full() returns *phost = NULL without
setting TLB_MMIO. In target/arm/tcg/sve_helper.c, sve_probe_page()
unconditionally subtracts mem_off from NULL, and sve_ldnfff1_r(),
sve_ld1_z(), sve_ldff1_z(), and sve_st1_z() only check TLB_MMIO before
calling host_fn(), crashing QEMU with SIGSEGV.

Guard the info->host adjustment against NULL in sve_probe_page(), route
TLB_FORCE_SLOW or NULL host pointers through tlb_fn() in the SVE gather,
non-fault, and first-fault helpers, check TLB_CHECK_ALIGNED in system
mode, and use a while loop in sve_ldnfff1_r() so single-element
FAULT_FIRST slow-path loads do not read past reg_last.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5173
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
 target/arm/tcg/sve_helper.c | 95 ++++++++++++++++++++++++++-----------
 1 file changed, 66 insertions(+), 29 deletions(-)

diff --git a/target/arm/tcg/sve_helper.c b/target/arm/tcg/sve_helper.c
index c296fc8..f26ddcb 100644
--- a/target/arm/tcg/sve_helper.c
+++ b/target/arm/tcg/sve_helper.c
@@ -6062,7 +6062,9 @@ bool sve_probe_page(SVEHostPage *info, bool nofault, CPUARMState *env,
 #endif
 
     /* Ensure that info->host[] is relative to addr, not addr + mem_off. */
-    info->host -= mem_off;
+    if (info->host) {
+        info->host -= mem_off;
+    }
     return true;
 }
 
@@ -6778,38 +6780,62 @@ void sve_ldnfff1_r(CPUARMState *env, void *vg, const target_ulong addr,
      * return (UNKNOWN, FAULT).  For simplicity, we consider gdb and
      * architectural breakpoints the same.
      */
+#ifdef CONFIG_USER_ONLY
     if (unlikely(flags & TLB_MMIO)) {
+#else
+    if (unlikely(flags & (TLB_MMIO | TLB_CHECK_ALIGNED))) {
+#endif
         goto do_fault;
     }
 
     reg_last = info.reg_off_last[0];
     host = info.page[0].host;
 
-    set_helper_retaddr(retaddr);
-
-    do {
-        uint64_t pg = *(uint64_t *)(vg + (reg_off >> 3));
-        do {
-            if ((pg >> (reg_off & 63)) & 1) {
-                if (unlikely(flags & TLB_WATCHPOINT) &&
-                    (cpu_watchpoint_address_matches
-                     (env_cpu(env), addr + mem_off, 1 << msz)
-                     & BP_MEM_READ)) {
-                    clear_helper_retaddr();
-                    goto do_fault;
+    if (unlikely((flags & TLB_FORCE_SLOW) || !host)) {
+        while (reg_off <= reg_last) {
+            uint64_t pg = ((uint64_t *)vg)[reg_off >> 6];
+            do {
+                if ((pg >> (reg_off & 63)) & 1) {
+                    if (unlikely(flags & TLB_WATCHPOINT) &&
+                        (cpu_watchpoint_address_matches
+                         (env_cpu(env), addr + mem_off, 1 << msz)
+                         & BP_MEM_READ)) {
+                        goto do_fault;
+                    }
+                    if (mtedesc && !mte_probe(env, mtedesc, addr + mem_off)) {
+                        goto do_fault;
+                    }
+                    tlb_fn(env, vd, reg_off, addr + mem_off, retaddr);
                 }
-                if (mtedesc && !mte_probe(env, mtedesc, addr + mem_off)) {
-                    clear_helper_retaddr();
-                    goto do_fault;
+                reg_off += 1 << esz;
+                mem_off += 1 << msz;
+            } while (reg_off <= reg_last && (reg_off & 63));
+        }
+    } else {
+        set_helper_retaddr(retaddr);
+        while (reg_off <= reg_last) {
+            uint64_t pg = ((uint64_t *)vg)[reg_off >> 6];
+            do {
+                if ((pg >> (reg_off & 63)) & 1) {
+                    if (unlikely(flags & TLB_WATCHPOINT) &&
+                        (cpu_watchpoint_address_matches
+                         (env_cpu(env), addr + mem_off, 1 << msz)
+                         & BP_MEM_READ)) {
+                        clear_helper_retaddr();
+                        goto do_fault;
+                    }
+                    if (mtedesc && !mte_probe(env, mtedesc, addr + mem_off)) {
+                        clear_helper_retaddr();
+                        goto do_fault;
+                    }
+                    host_fn(vd, reg_off, host + mem_off);
                 }
-                host_fn(vd, reg_off, host + mem_off);
-            }
-            reg_off += 1 << esz;
-            mem_off += 1 << msz;
-        } while (reg_off <= reg_last && (reg_off & 63));
-    } while (reg_off <= reg_last);
-
-    clear_helper_retaddr();
+                reg_off += 1 << esz;
+                mem_off += 1 << msz;
+            } while (reg_off <= reg_last && (reg_off & 63));
+        }
+        clear_helper_retaddr();
+    }
 
     /*
      * MemSingleNF is allowed to fail for any reason.  We have special
@@ -7260,7 +7286,8 @@ void sve_ld1_z(CPUARMState *env, void *vd, uint64_t *vg, void *vm,
                     if (mtedesc && info.tagged) {
                         mte_check(env, mtedesc, addr, retaddr);
                     }
-                    if (unlikely(info.flags & TLB_MMIO)) {
+                    if (unlikely((info.flags & (TLB_MMIO | TLB_FORCE_SLOW)) ||
+                                 !info.host)) {
                         tlb_fn(env, &scratch, reg_off, addr, retaddr);
                     } else {
                         set_helper_retaddr(retaddr);
@@ -7490,7 +7517,12 @@ void sve_ldff1_z(CPUARMState *env, void *vd, uint64_t *vg, void *vm,
 
                 sve_probe_page(&info, true, env, addr, 0, MMU_DATA_LOAD,
                                mmu_idx, retaddr);
+#ifdef CONFIG_USER_ONLY
                 if (unlikely(info.flags & (TLB_INVALID_MASK | TLB_MMIO))) {
+#else
+                if (unlikely(info.flags & (TLB_INVALID_MASK | TLB_MMIO |
+                                           TLB_CHECK_ALIGNED))) {
+#endif
                     goto fault;
                 }
                 if (unlikely(info.flags & TLB_WATCHPOINT) &&
@@ -7502,9 +7534,13 @@ void sve_ldff1_z(CPUARMState *env, void *vd, uint64_t *vg, void *vm,
                     goto fault;
                 }
 
-                set_helper_retaddr(retaddr);
-                host_fn(vd, reg_off, info.host);
-                clear_helper_retaddr();
+                if (unlikely((info.flags & TLB_FORCE_SLOW) || !info.host)) {
+                    tlb_fn(env, vd, reg_off, addr, retaddr);
+                } else {
+                    set_helper_retaddr(retaddr);
+                    host_fn(vd, reg_off, info.host);
+                    clear_helper_retaddr();
+                }
             }
             reg_off += esize;
         } while (reg_off & 63);
@@ -7663,7 +7699,8 @@ void sve_st1_z(CPUARMState *env, void *vd, uint64_t *vg, void *vm,
                 if (likely(in_page >= msize)) {
                     sve_probe_page(&info, false, env, addr, 0, MMU_DATA_STORE,
                                    mmu_idx, retaddr);
-                    if (!(info.flags & TLB_MMIO)) {
+                    if (!(info.flags & (TLB_MMIO | TLB_FORCE_SLOW)) &&
+                        info.host) {
                         host[i] = info.host;
                     }
                 } else {
-- 
2.43.0



