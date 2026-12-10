Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD76606A327
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 12:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TbsYoiDl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbdYS-0000rP-Qw; Thu, 10 Dec 2026 07:47:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX5-0000U2-IT
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:03 -0500
Received: from mail-ed1-x534.google.com ([2a00:1450:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX1-0000ko-LG
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:45:58 -0500
Received: by mail-ed1-x534.google.com with SMTP id
 4fb4d7f45d1cf-6b47c1a3c74so2946554a12.3
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 04:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906754; x=1797511554; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9gR62bQ3KWakK2xYgawpPeyGerIBPynTccrp2jokEKc=;
 b=TbsYoiDlnwcnaiiJ/F9RapFjV54PjUHwb2Cb8TdVfaYROQLCtAquNn2C+86A41URAx
 O9ZjYlUnXHVsmByP258idQ2dvSWtlQo6kvRh0gED4O8BCPFzci6hpyxAiaR7YhXvjY3s
 KCuPZzMgNPBl7xzlZxbOY0XBQERaorZkuD199IQny/RhbG3q0FdxdBehTVLFI9ojbkq/
 DBF0z+YDORRvYjoPi51hu5bfbZzYFfVTECY2rVvvAcCaEi9QPYPnnA3tg+OLaCRwGvJa
 vgTgtYvcXTGdDN9+TKFlFfpY0TYrtlhOdRQunQLdDpbQE6V0SBPSCXyDqmPzMtmIm4eY
 HQDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906754; x=1797511554;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9gR62bQ3KWakK2xYgawpPeyGerIBPynTccrp2jokEKc=;
 b=h5xhzkIbdImspnYpiSFf85AnGg4yInjoW6G7EpRPfoho3nFQXDOkW+u7dkRIQjExzJ
 EqtJ1BcwY/rirYd54N87g3+pVFt3dhPJXwO73T++Ikt4m7NQAiL0JQBoVBOTv6bwrbW9
 xhssdqht8NNh6ikSCzHoPtW/4U9PZa0KqL7LjbM8m4g7w/FrVOBiwpPgEY3m26oT5jic
 uqmSKJ0bEFsHQPlfvzGHnfF4jIufMG56tBafGXA0XPDF7d3AItOwltMVUA3VVzOWve/t
 tIB/sFk2YSW1tUy46XJAVM+j7T9BVEEoVndLbTsY19+OW+QIZRXnHdEH7p8ax3Kxkb/a
 KcSw==
X-Gm-Message-State: AB4q+uHmE5uCVcEQJFFgz3cMWuTfgIpD/aOIfMpww4wi3B36oMlWVMBP
 XpA0JJccZNIii5mNaNNLOH5bMqJNFvNdI0XisBvixKFmMk9juy6xAbchb9+P3TbUuJc=
X-Gm-Gg: AZFdTZczIf1RLUsS3k6xL7b5SC5wekrdduukbMeHawgTqifp7xHRhlPZcfo7HcBiNJR
 DDSpSkmcovM84OaA9tMwZ4NqnR47uRKsJST1PF7LsF3y9BATEpxfyf+PvEovBsdvP2zhyiXk5i6
 W0IadRazmFCQoP96G403Yiv0CVKAbf9GL8Nkf6QdzGCNjXevRiM3VBbZgN7u5KUEpwJ/v2s0H69
 vRrczT4t4ILR2VBFGmXg00ung7TPowgk8fbuqnXVpfs+jmKarOfJOaXwhTBidx6watIPHwKECPc
 xsx7cXq3za13t+QK+fNX4PP4ibPbE/K6G9YIUVBuiTonFT2uM/yKb78EiW6IrsMLkT33k9tCJit
 v+zhuZRP6tqkJMP4B5tXaysfaKdyFrUs953nZ0L2AIB+EqmBF06FSmQxdYgdjSTC2jcw915ALxG
 xss3P5UNt40QJ/2gG9A58e6/mbrvW1eNidAlYMpARY/DkCGcf5sSaNgKhbnYK/oAdeGjxUfaeJ7
 hdrE/NZ9y/EhePcRHNtaxKExY0WFr0ufsBTdkpQlss4Da5I0cRmwzBDaYIrnq3DZYYxe8PY5uNF
 FN/48ElhPLqJ+dcyGajYtevba5aLx4jKRYTurXFnm376H0aBw86Uqq9ZbgEC9ZsoRLwWHx7bkcn
 iVlIudokgodRgSgbp4EN+LaRPovzUzEoK8+ZJ6hP8YxFp
X-Received: by 2002:a05:6402:1ed3:b0:6ba:a614:2fa6 with SMTP id
 4fb4d7f45d1cf-6be65f73995mr3692334a12.43.1796906753783; 
 Thu, 10 Dec 2026 04:45:53 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.52
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:53 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Torbj=C3=B6rn=20SVENSSON?= <torbjorn.svensson@foss.st.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 03/10] target/arm: implement v8.1-m PAC support
Date: Thu, 10 Dec 2026 13:45:38 +0100
Message-ID: <20261210124545.79727-4-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::534;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x534.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Torbjörn SVENSSON <torbjorn.svensson@foss.st.com>

Make pauth_helper common between AArch32 and AArch64.

Signed-off-by: Torbjörn SVENSSON <torbjorn.svensson@foss.st.com>
Co-authored-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/internals.h        |  2 +
 target/arm/tcg/helper-defs.h  |  2 +
 target/arm/tcg/m_helper.c     | 17 ++++++
 target/arm/tcg/meson.build    |  2 +-
 target/arm/tcg/pauth_helper.c | 27 +++++++++-
 target/arm/tcg/translate.c    | 98 +++++++++++++++++++++++++++++------
 6 files changed, 131 insertions(+), 17 deletions(-)

diff --git a/target/arm/internals.h b/target/arm/internals.h
index 033d6d66da..d888a6c942 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -93,6 +93,8 @@ FIELD(V7M_CONTROL, NPRIV, 0, 1)
 FIELD(V7M_CONTROL, SPSEL, 1, 1)
 FIELD(V7M_CONTROL, FPCA, 2, 1)
 FIELD(V7M_CONTROL, SFPA, 3, 1)
+FIELD(V7M_CONTROL, PAC_EN, 6, 1)
+FIELD(V7M_CONTROL, UPAC_EN, 7, 1)
 
 /* Bit definitions for v7M exception return payload */
 FIELD(V7M_EXCRET, ES, 0, 1)
diff --git a/target/arm/tcg/helper-defs.h b/target/arm/tcg/helper-defs.h
index 269ac51506..f8e4504861 100644
--- a/target/arm/tcg/helper-defs.h
+++ b/target/arm/tcg/helper-defs.h
@@ -36,6 +36,8 @@ PAS_OP(uq)
 PAS_OP(uh)
 #undef PAS_OP
 
+DEF_HELPER_FLAGS_3(m_pac, TCG_CALL_NO_WG, i32, env, i32, i32)
+
 DEF_HELPER_3(ssat, i32, env, i32, i32)
 DEF_HELPER_3(usat, i32, env, i32, i32)
 DEF_HELPER_3(ssat16, i32, env, i32, i32)
diff --git a/target/arm/tcg/m_helper.c b/target/arm/tcg/m_helper.c
index 523640064a..8561247ed0 100644
--- a/target/arm/tcg/m_helper.c
+++ b/target/arm/tcg/m_helper.c
@@ -2670,6 +2670,15 @@ void HELPER(v7m_msr)(CPUARMState *env, uint32_t maskreg, uint32_t val)
                 env->v7m.control[M_REG_S] &= ~R_V7M_CONTROL_FPCA_MASK;
                 env->v7m.control[M_REG_S] |= val & R_V7M_CONTROL_FPCA_MASK;
             }
+
+            /* Only update PAC_EN / UPAC_EN if PACBTI is implemented. */
+            if (cpu_isar_feature(aa32_m_pacbti, env_archcpu(env))) {
+                uint32_t enable_mask =
+                    R_V7M_CONTROL_PAC_EN_MASK | R_V7M_CONTROL_UPAC_EN_MASK;
+                env->v7m.control[M_REG_NS] &= ~enable_mask;
+                env->v7m.control[M_REG_NS] |= val & enable_mask;
+            }
+
             return;
         case 0x98: /* SP_NS */
         {
@@ -2841,6 +2850,14 @@ void HELPER(v7m_msr)(CPUARMState *env, uint32_t maskreg, uint32_t val)
                 env->v7m.control[M_REG_S] |= val & R_V7M_CONTROL_FPCA_MASK;
             }
         }
+
+        /* Only update PAC_EN / UPAC_EN if PACBTI is implemented. */
+        if (cpu_isar_feature(aa32_m_pacbti, env_archcpu(env))) {
+            uint32_t enable_mask =
+                R_V7M_CONTROL_PAC_EN_MASK | R_V7M_CONTROL_UPAC_EN_MASK;
+            env->v7m.control[env->v7m.secure] &= ~enable_mask;
+            env->v7m.control[env->v7m.secure] |= val & enable_mask;
+        }
         break;
     case 0x20:
         /* PAC_KEY_P_0 */
diff --git a/target/arm/tcg/meson.build b/target/arm/tcg/meson.build
index a3e9d55e85..c05535360e 100644
--- a/target/arm/tcg/meson.build
+++ b/target/arm/tcg/meson.build
@@ -37,7 +37,6 @@ arm_ss.add(when: 'TARGET_AARCH64', if_true: files(
   'translate-sme.c',
   'helper-a64.c',
   'mte_helper.c',
-  'pauth_helper.c',
   'sme_helper.c',
   'sve_helper.c',
   'vec_helper64.c',
@@ -77,6 +76,7 @@ arm_common_user_system_ss.add(
   'translate-mve.c',
   'translate-neon.c',
   'translate-vfp.c',
+  'pauth_helper.c',
   'vec_helper.c',
   'vfp_helper.c',
 ))
diff --git a/target/arm/tcg/pauth_helper.c b/target/arm/tcg/pauth_helper.c
index 3d83ca4c3c..2b54d7e736 100644
--- a/target/arm/tcg/pauth_helper.c
+++ b/target/arm/tcg/pauth_helper.c
@@ -22,7 +22,6 @@
 #include "helper.h"
 #include "internals.h"
 #include "cpu-features.h"
-#include "accel/tcg/cpu-ldst.h"
 #include "helper-a64.h"
 #include "tcg/tcg-gvec-desc.h"
 #include "qemu/xxhash.h"
@@ -319,6 +318,8 @@ static uint64_t pauth_computepac(CPUARMState *env, uint64_t data,
         return pauth_computepac_architected(data, modifier, key, false);
     } else if (cpu_isar_feature(aa64_pauth_qarma3, env_archcpu(env))) {
         return pauth_computepac_architected(data, modifier, key, true);
+    } else if (cpu_isar_feature(aa32_m_pacbti, env_archcpu(env))) {
+        return pauth_computepac_architected(data, modifier, key, true);
     } else {
         return pauth_computepac_impdef(data, modifier, key);
     }
@@ -553,6 +554,30 @@ uint64_t HELPER(pacga)(CPUARMState *env, uint64_t x, uint64_t y)
     return pac & 0xffffffff00000000ull;
 }
 
+uint32_t HELPER(m_pac)(CPUARMState *env, uint32_t x, uint32_t y)
+{
+    uint64_t pac;
+    ARMPACKey* key = NULL;
+
+    if (env->v7m.secure) {
+        if (arm_current_el(env) > 0) {
+            key = &env->keys_mprofile.secure_priv;
+        } else {
+            key = &env->keys_mprofile.secure_usr;
+        }
+    } else {
+        if (arm_current_el(env) > 0) {
+            key = &env->keys_mprofile.priv;
+
+        } else {
+            key = &env->keys_mprofile.usr;
+        }
+    }
+    pac = pauth_computepac(env, x, y, *key);
+
+    return pac;
+}
+
 static uint64_t pauth_autia(CPUARMState *env, uint64_t x, uint64_t y,
                             uintptr_t ra, bool is_combined)
 {
diff --git a/target/arm/tcg/translate.c b/target/arm/tcg/translate.c
index e495b9c4cb..b16f12518a 100644
--- a/target/arm/tcg/translate.c
+++ b/target/arm/tcg/translate.c
@@ -5083,56 +5083,124 @@ static bool trans_SMMLSR(DisasContext *s, arg_rrrr *a)
     return op_smmla(s, a, true, true);
 }
 
-static bool trans_PAC(DisasContext *s, arg_empty *a)
+static void arm_gen_test_pac_enabled(DisasContext *s, TCGLabel *label)
 {
-    /* Handle as if PACBTI is disabled. */
+    int bank = s->v8m_secure ? M_REG_S : M_REG_NS;
+    int mask = IS_USER(s)
+        ?  R_V7M_CONTROL_UPAC_EN_MASK
+        : R_V7M_CONTROL_PAC_EN_MASK;
+    TCGv_i32 temp = load_cpu_field(v7m.control[bank]);
+    tcg_gen_brcondi_i32(TCG_COND_TSTEQ, temp, mask, label);
+}
+
+static TCGv_i32 op_create_pac_hash(DisasContext *s, int rn, int rm)
+{
+    TCGv_i32 res = tcg_temp_new_i32();
+
+    gen_helper_m_pac(res, tcg_env,
+                         load_reg(s, rn), load_reg(s, rm));
+    return res;
+}
+
+static bool op_pacg(DisasContext *s, arg_rrr *a)
+{
+    TCGv_i32 temp;
+
+    temp = op_create_pac_hash(s, a->rn, a->rm);
+    store_reg(s, a->rd, temp);
     return true;
 }
 
+static bool trans_PAC(DisasContext *s, arg_empty *a)
+{
+    arg_rrr arg;
+
+    if (!dc_isar_feature(aa32_m_pacbti, s)) {
+        /* valid NOP */
+        return true;
+    }
+
+    arg.rd = 0xc; /* R12 */
+    arg.rn = 0xe; /* LR */
+    arg.rm = 0xd; /* SP */
+    return op_pacg(s, &arg);
+}
+
 static bool trans_PACBTI(DisasContext *s, arg_empty *a)
 {
-    /* Handle as if PACBTI is disabled. */
-    return true;
+    arg_rrr arg;
+
+    if (!dc_isar_feature(aa32_m_pacbti, s)) {
+        /* valid NOP */
+        return true;
+    }
+
+    arg.rd = 0xc; /* R12 */
+    arg.rn = 0xe; /* LR */
+    arg.rm = 0xd; /* SP */
+    return op_pacg(s, &arg);
 }
 
 static bool trans_PACG(DisasContext *s, arg_rrr *a)
 {
-    if (dc_isar_feature(aa32_m_pacbti, s)) {
+    if (!dc_isar_feature(aa32_m_pacbti, s)) {
         return false;
     }
 
-    /* Handle as if PACBTI is disabled. */
+    return op_pacg(s, a);
+}
+
+static bool op_autg(DisasContext *s, arg_rrrr *a, int set_pc_from_reg)
+{
+    TCGv_i32 expected_pac_hash, actual_pac_hash;
+    TCGLabel *done = gen_new_label();
+    TCGLabel *fail = delay_exception(s, EXCP_INVSTATE, syn_uncategorized());
+
+    arm_gen_test_pac_enabled(s, done);
+
+    expected_pac_hash = load_reg(s, a->ra);
+    actual_pac_hash = op_create_pac_hash(s, a->rn, a->rm);
+    tcg_gen_brcond_i32(TCG_COND_NE, expected_pac_hash, actual_pac_hash, fail);
+
+    gen_set_label(done);
+    if (set_pc_from_reg >= 0) {
+        gen_bx_excret(s, load_reg(s, set_pc_from_reg));
+    }
+
     return true;
 }
 
 static bool trans_BXAUT(DisasContext *s, arg_rrrr *a)
 {
-    if (dc_isar_feature(aa32_m_pacbti, s)) {
+    if (!dc_isar_feature(aa32_m_pacbti, s)) {
         return false;
     }
 
-    /* Handle as if PACBTI is disabled. */
-    return true;
+    return op_autg(s, a, a->rn);
 }
 
 static bool trans_AUT(DisasContext *s, arg_empty *a)
 {
-    if (dc_isar_feature(aa32_m_pacbti, s)) {
+    arg_rrrr arg;
+
+    if (!dc_isar_feature(aa32_m_pacbti, s)) {
         return false;
     }
 
-    /* Handle as if PACBTI is disabled. */
-    return true;
+    arg.rd = 0; /* unused */
+    arg.ra = 0xc; /* R12 */
+    arg.rn = 0xe; /* LR */
+    arg.rm = 0xd; /* SP */
+    return op_autg(s, &arg, -1);
 }
 
 static bool trans_AUTG(DisasContext *s, arg_rrrr *a)
 {
-    if (dc_isar_feature(aa32_m_pacbti, s)) {
+    if (!dc_isar_feature(aa32_m_pacbti, s)) {
         return false;
     }
 
-    /* Handle as if PACBTI is disabled. */
-    return true;
+    return op_autg(s, a, -1);
 }
 
 static bool op_div(DisasContext *s, arg_rrr *a, bool u)
-- 
2.54.0 (Apple Git-157)


