Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4E0606A323
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qYTOzqya
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYWKQ-0003S6-Im; Tue, 01 Dec 2026 17:28:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJT-0002dS-4K
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:27:03 -0500
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJJ-0001rA-Uk
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:27:02 -0500
Received: by mail-wm1-x330.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso151723125e9.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 14:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164008; x=1796768808; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1IfvZN1Oub4t27oFFjKf2iuncWD7296kirW6mUl+K5o=;
 b=qYTOzqyaMfDUlI0EJVPRURV2z3fmJuCmlpeNb7Ssr5+M3uEw2Rz+Vkar+lc14Mf4ar
 RUkuKPK2jbMlAIXkFgGHF1EWBPM9xLhnQAh5uMhN9gWE1YrzcBPXsEA/fLr1EdZGW/Ut
 pyM1buAlnoJip9y9y5jNZYfuY173z37bSRR3AJ/R3N6QEc9Q+6ot7t4NsXZKw4bLKja3
 s0seZf1tOGHdJgbveseULDFFFvyLooJTfrIQ4pX8AiCbXiadqbBlyVfXHxppNHnCTWCv
 KJfFyrfIP20F+Yaqj1jR4bKC6tsqYOeKR33MLG0KnXbXxnGPMT5La77jg3sENrDyPZch
 EMPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164008; x=1796768808;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1IfvZN1Oub4t27oFFjKf2iuncWD7296kirW6mUl+K5o=;
 b=PAhX1wgNa1+nCma84OkVWRlYw2QFIiBc2ufhsAFdCGGZ/YQeNgO83dIEfwTE6DfRfo
 JnYNvDr7jN94OaH790R9pWBffZ07foN6jAY/fbzKW0JCXbcYqrpUFdSAw5vwmbt58CoI
 tFEDL6qW6q0xvpqTxwkyXVh/HRJ48CjB57l9QE1hpilEOvSFy8mxOvRuMyyl8oDkQOct
 FKXdijVyR1OABIlPogj3aQJfx4NPNdzGtduztS4+NCPDiC+B0TRG5ReQkY47v7uc2vD0
 OQPGiAFHST5JnckHSkiCeGKB6R7sstKvpUFflsICtG3CLBm2othKY6k7jDqs4zHhWqkQ
 D8ew==
X-Forwarded-Encrypted: i=1;
 AL+hErHmKYbR9gxxOYw33OBHi5WV5HPbrVdZu6iQsq8TsjUttSBcMCX1WhaWSBToM5ef86tSM7YSgQ0gqA==@nongnu.org
X-Gm-Message-State: APuU4Z8WbQKR0xd3tgrO+QZRHgU9DDGPdN9Z43B97kI54va1pWOqxhZS
 3NbsS0+QJnu7qkY81q0WVeEf1u+YEMqZxbUA+DwCLSubBlpzcf87BwF0+mifTcWp3NI=
X-Gm-Gg: AZFdTZfmIvfHO64LhYu4mYQjUKe8yq90VZrnUQTvhjmP8XidNgOabm/8QzTAMqR3hlZ
 9TjHFS2AB2fHTC1OkBu7UZI2ivy4ANsn2keGwMk2DDHrTSJt4jNOb7LQLhEdonqamuseOEG6B4D
 +8UgeBvYO7/HLGwp38TUiGpfbisVkXxjey/89GK93Yx7gz8WC0yT2mNtGFG0yM3BvWBF1MGL0SL
 sYwIxQNUk2blbmCS4RXv9XnIMpK4XAMvTIQgx9fXM7ajlnTXA7D7uZ6bnm3Xf9HbRwsiJr3XFul
 ZGIWY6UKUC55Of90PGXfH2EFJb1b71QXyfWmV8BqQmTj2EKl3h77yIsnUE81PpP/bjJ3enWNKrm
 EitAze51XMvJiR5gHI/qpnnsfE+CstPQIoFy2w9dm4ltCJNBOzB/9Q54PcNhOPX0G2sqTYRBHT0
 JkywRrpD8QSVN7M4F8+zZbJ15W8uvNVPRriLyiuRH81b7ez0zvnMxT5gHJFjaewIbF6JBCDn7ff
 TGu5JQ+P5mZRrxTS1Vkm1uVarg99lRXFZ89o4CABQV2Q8DU7hT8rR7Y3W+lfK+pob5AOEkxof0n
 hR6JpcQmqEBWmrmCluO7PUXVbjJkFJeBvzXiSeK5hhZS+cnvAsn/hhqjKVIVlcd29O6Eue50DaM
 Mtoy1DunWYhzyWr+NXLH8mPqdnPBEE/9gtk8PTq7rrrpK
X-Received: by 2002:a05:600c:8888:b0:4bb:aa4f:c022 with SMTP id
 5b1f17b1804b1-4bbaa4fc136mr325443305e9.2.1796164008363; 
 Tue, 01 Dec 2026 14:26:48 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.46
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:47 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 05/11] target/arm: translate-a64: determine BTI state ahead
 of time
Date: Tue,  1 Dec 2026 23:25:37 +0100
Message-ID: <20261201222543.49402-6-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::330;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x330.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

As disambiguating between BTI and BTIE is necessary, also
determine whether BTI is needed for the page ahead of time.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/helper-a64-defs.h |  2 +-
 target/arm/tcg/helper-a64.c      | 16 +++++++--------
 target/arm/tcg/translate-a64.c   | 34 +++++++++++++++++++++++++++-----
 target/arm/tcg/translate.h       |  2 ++
 4 files changed, 39 insertions(+), 15 deletions(-)

diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
index c1e5d86b27..2bf870619c 100644
--- a/target/arm/tcg/helper-a64-defs.h
+++ b/target/arm/tcg/helper-a64-defs.h
@@ -129,7 +129,7 @@ DEF_HELPER_4(cpyfp, void, env, i32, i32, i32)
 DEF_HELPER_4(cpyfm, void, env, i32, i32, i32)
 DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
 
-DEF_HELPER_FLAGS_1(guarded_page_check, TCG_CALL_NO_WG, void, env)
+DEF_HELPER_FLAGS_1(bti_trap, TCG_CALL_NO_WG, void, env)
 DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
 
 DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
index fdfa220574..7e3f758613 100644
--- a/target/arm/tcg/helper-a64.c
+++ b/target/arm/tcg/helper-a64.c
@@ -1750,18 +1750,16 @@ static bool is_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
 #endif
 }
 
-void HELPER(guarded_page_check)(CPUARMState *env)
+void HELPER(bti_trap)(CPUARMState *env)
 {
     /*
-     * We have already verified that bti is enabled, and that the
-     * instruction at PC is not ok for BTYPE.  This is always at
-     * the beginning of a block, so PC is always up-to-date and
-     * no unwind is required.
+     * We have already verified that bti is enabled for the page,
+     * and that the instruction at PC is not ok for BTYPE.  This is
+     * always at the beginning of a block, so PC is always up-to-date
+     * and no unwind is required.
      */
-    if (is_guarded_page(env, env->pc, 0)) {
-        raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
-                        exception_target_el(env));
-    }
+    raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
+                    exception_target_el(env));
 }
 
 void HELPER(guarded_page_br)(CPUARMState *env, vaddr pc)
diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index f02c623d94..9d365ad4e6 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -32,7 +32,9 @@
 #include "accel/tcg/cpu-mmu-index.h"
 #include "accel/tcg/probe.h"
 #include "exec/tlb-flags.h"
-
+#ifdef CONFIG_USER_ONLY
+#include "user/page-protection.h"
+#endif
 
 static TCGv_i64 cpu_X[32];
 static TCGv_i64 cpu_gcspr[4];
@@ -11200,6 +11202,22 @@ static void aarch64_tr_insn_start(DisasContextBase *dcbase, CPUState *cpu)
     dc->insn_start_updated = false;
 }
 
+static bool is_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
+{
+#ifdef CONFIG_USER_ONLY
+    return page_get_flags(addr) & PAGE_BTI;
+#else
+    CPUTLBEntryFull *full;
+    void *host;
+    int mmu_idx = cpu_mmu_index(env_cpu(env), true);
+    int flags = probe_access_full(env, addr, 0, MMU_INST_FETCH, mmu_idx,
+                                  false, &host, &full, ra);
+
+    assert(!(flags & TLB_INVALID_MASK));
+    return full->extra.arm.guarded;
+#endif
+}
+
 /* Disambiguating between EGP and GP, for FEAT_BTIE */
 static bool is_enhanced_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
 {
@@ -11265,6 +11283,8 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 
     s->fp_access_checked = 0;
     s->sve_access_checked = 0;
+    s->bti = false;
+    s->btie = false;
 
     if (check_il_uinj(s)) {
         return;
@@ -11272,10 +11292,13 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 
     if (dc_isar_feature(aa64_bti, s)) {
         int btype = EX_TBFLAG_A64(s->tbflags, BTYPE);
-        bool btie = false;
+
+        if (dc_isar_feature(aa64_bti, s)) {
+            s->bti = is_guarded_page(env, pc, 0);
+        }
 
         if (dc_isar_feature(aa64_btie, s)) {
-            btie = is_enhanced_guarded_page(env, pc, 0);
+            s->btie = is_enhanced_guarded_page(env, pc, 0);
         }
 
         tcg_debug_assert(!s->btype_set);
@@ -11289,8 +11312,9 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
              * We can check all but the guarded page check here;
              * defer the latter to a helper.
              */
-            if (btype && !btype_destination_ok(insn, s->bt, btype, btie)) {
-                gen_helper_guarded_page_check(tcg_env);
+            if (s->bti && btype &&
+                !btype_destination_ok(insn, s->bt, btype, s->btie)) {
+                gen_helper_bti_trap(tcg_env);
             }
         } else {
             /* Not the first insn: btype must be 0.  */
diff --git a/target/arm/tcg/translate.h b/target/arm/tcg/translate.h
index 029107f4c0..96fb1f3d48 100644
--- a/target/arm/tcg/translate.h
+++ b/target/arm/tcg/translate.h
@@ -218,6 +218,8 @@ typedef struct DisasContext {
     uint8_t fpmr_el;
     /* Offset from VNCR_EL2 when FEAT_NV2 redirects this reg to memory */
     uint32_t nv2_redirect_offset;
+    /* If the instruction is in a guarded or enhanced guarded page */
+    bool bti, btie;
 } DisasContext;
 
 typedef struct DisasCompare {
-- 
2.54.0 (Apple Git-157)


