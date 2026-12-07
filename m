Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9068A606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c7NxIKc8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaavC-0000lM-3V; Mon, 07 Dec 2026 10:46:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaux-0000f5-67
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:19 -0500
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaut-0000Ib-SR
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:17 -0500
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-c5572d0ab22so15550266b.0
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 07:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658374; x=1797263174; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Acz675/M8eGmk1syLOZqSVo3rdp5Bs4RZDXVaqU4uxM=;
 b=c7NxIKc8ZMUw0VwUlUVDdX3HlN7gD2X+GiIcYIB0nL3Z0jBDDpSCfEb77PzUGCOGpU
 gP1ewJ0vzWg3cmfNNiq/G6EVw+gUCx51SmTEYZNx2M1cbrURRgaGH3loZDWdWvV+WMgK
 gvdDT9LNFEHiYwpORWE8mGxVX0sy31aEm+CC1Cm/sNUz75Zx8hhB4piHC+AhA3/4ZWQs
 EwYRWMpeKD5T8yck3SiKrZLxMQT1Ac33GgxwGy6vmVOZy0mnhlu/bqOShv558oBu3HQc
 Upo9Wkztxsy4mnK+Tx7z8JzDgEPGKciALnEM+L24oUOWBD8ukED/H1yYV1rpXQUhjiXm
 +xvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658374; x=1797263174;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Acz675/M8eGmk1syLOZqSVo3rdp5Bs4RZDXVaqU4uxM=;
 b=CzNvgswni24I30PDXcz74QvPyKSeDonAJ/T0VF/0yqsoXpE5SA7rMdCLuKxy+EdDEV
 /T37B5W/XQQ4EM5vAI7G1kCe+UV1BuAmkUrFZR+7DjQnbr8phRlP3FLYiOcm5cx+68Rh
 m2P15M1GEMhYNNl8O9xVoA/H5wyUQOOMlPB05nU60s1Ws7RHpvknljEfSFx7nIin+GEQ
 lfMrQni/K8lK3wDCtVTnLm8qyNF9Bfa/NSGLyMufIk6/x3vqx2xYMKix36nn6+5RNlIs
 3nNNAZRkcIpQ64Sp19rbtn6a0dcHpdeazWUtIVbrfs5C41qRfaKqzuBOLEjpMTgq5oiP
 UmWw==
X-Forwarded-Encrypted: i=1;
 AL+hErHuJEFGkILhyn1oHKRCSkt7J69BInLpZAf4I8Q7KcrNvV3Q5y0WD8cY0xLqYYnsentVVfbyUKr1/w==@nongnu.org
X-Gm-Message-State: APuU4Z8UcwaINON4rtW+txpqFGMslkTt3Y1rlDmjJOsukVWWyjZ2/xkd
 Ldu9/BQLwzirg7tT+4ZEebHmZC1jHQyBoPwnXqLH8QvkxHKYU3cav16U3giTGDchOIP95XAgOdS
 D1/9eWkM=
X-Gm-Gg: AZFdTZcgdJt8jA7snA6i+Wf9Gi0Vs5Y04k5h8TLKlHl79nP+Ib4Blrlx05XzGe1HIkG
 Tq6dhjCELMsutGWlnPaArXoghhE8zb3UcIv49ly54t78op5e9PHjsFo1E7UX7QynZGENoVa3pA5
 jEzT3Pbb4o9Biwyur5rT9PwW6JX1QH+Ddwup9/spP7c0L04Y0pZdLaRY3aM8tgNU6Va1XEeWDUg
 69IpgcIPNubqOTqcCV7lELcBy3cdEVRHNtkd3oMX+LobFrAok8pxG3CoKPiImVdBt0RqZomj0hq
 Ohte2JTWCi1pDJ3GyNajqY6rqhFCR2IMYu29oqVh8RKnLYzy7YghUXrlKMuNyIiVcsw/2ivyzno
 pH7Tk8vDQlWvFrYgY+njVLclO2MSanzHBrt2mGSLSgPp7f8lmtwwCnRm7VqEqjPfZ2vMmxgHI2Q
 vDLlHqiLjiCkFN3rAd/AoF23MICRsdeCDY0vw20VeGlTgIVJKxkSiETg80e/32j5dItQA4gMdF2
 4kw3odiEKrcutGEuSirDPv/2rmIGkDpc3wKQX4RLgLNGGEb11754ZFHSeMF+7itPHN41sqNZ4Ob
 WJYfyFazJ8rOkQedg4jb2xO0vjuFkb5wUcsWZ1LAN/sIFSA7TVshckBcoRF0XROo2ylYgx4fgUU
 DxdLVCxvCWnaIeos8JG/l1DCIrlm6BOiNzyiupiJk2WS/YQ==
X-Received: by 2002:a17:906:794f:b0:c42:e6c8:e494 with SMTP id
 a640c23a62f3a-c52624ab0d6mr597975966b.37.1796658373680; 
 Mon, 07 Dec 2026 07:46:13 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.13
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:13 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 04/10] target/arm: helper,
 translate-a64: BTYPE check for BTIE
Date: Mon,  7 Dec 2026 16:46:01 +0100
Message-ID: <20261207154607.18329-5-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::633;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x633.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement a runtime check that incorporates
enhanced guarded pages.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/helper-a64-defs.h |  2 +-
 target/arm/tcg/helper-a64.c      | 30 +++++++++++++++++++++++++++---
 target/arm/tcg/translate-a64.c   | 13 +++++++++++--
 3 files changed, 39 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
index c1e5d86b27..a64bb67d00 100644
--- a/target/arm/tcg/helper-a64-defs.h
+++ b/target/arm/tcg/helper-a64-defs.h
@@ -129,7 +129,7 @@ DEF_HELPER_4(cpyfp, void, env, i32, i32, i32)
 DEF_HELPER_4(cpyfm, void, env, i32, i32, i32)
 DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
 
-DEF_HELPER_FLAGS_1(guarded_page_check, TCG_CALL_NO_WG, void, env)
+DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
 DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
 
 DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
index fdfa220574..7e96f25033 100644
--- a/target/arm/tcg/helper-a64.c
+++ b/target/arm/tcg/helper-a64.c
@@ -1750,7 +1750,24 @@ static bool is_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
 #endif
 }
 
-void HELPER(guarded_page_check)(CPUARMState *env)
+static bool is_enhanced_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
+{
+#ifdef CONFIG_USER_ONLY
+    return false;
+#else
+    CPUTLBEntryFull *full;
+    void *host;
+    int mmu_idx = cpu_mmu_index(env_cpu(env), true);
+    int flags = probe_access_full(env, addr, 0, MMU_INST_FETCH, mmu_idx,
+                                  false, &host, &full, ra);
+
+    assert(!(flags & TLB_INVALID_MASK));
+    return full->extra.arm.enhanced_guarded;
+#endif
+}
+
+void HELPER(guarded_page_check)(CPUARMState *env,
+    uint32_t btype_ok_bti, uint32_t btype_ok_btie)
 {
     /*
      * We have already verified that bti is enabled, and that the
@@ -1758,9 +1775,16 @@ void HELPER(guarded_page_check)(CPUARMState *env)
      * the beginning of a block, so PC is always up-to-date and
      * no unwind is required.
      */
-    if (is_guarded_page(env, env->pc, 0)) {
-        raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
+    if (is_enhanced_guarded_page(env, env->pc, 0)) {
+        if (!btype_ok_btie) {
+            raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
+                        exception_target_el(env));
+        }
+    } else if (is_guarded_page(env, env->pc, 0)) {
+        if (!btype_ok_bti) {
+            raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
                         exception_target_el(env));
+        }
     }
 }
 
diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 851dbb7817..4c222e4128 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -11257,8 +11257,17 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
              * We can check all but the guarded page check here;
              * defer the latter to a helper.
              */
-            if (btype && !btype_destination_ok(insn, s->bt, btype)) {
-                gen_helper_guarded_page_check(tcg_env);
+            int32_t btype_ok_bti = btype_destination_ok(insn, s->bt, btype);
+            int32_t btype_ok_btie = true;
+
+            if (dc_isar_feature(aa64_btie, s)) {
+                btype_ok_btie = btype_destination_ok_btie(insn, btype);
+            }
+
+            if (btype && (!btype_ok_bti || !btype_ok_btie)) {
+                gen_helper_guarded_page_check(tcg_env,
+                    tcg_constant_i32(btype_ok_bti),
+                    tcg_constant_i32(btype_ok_btie));
             }
         } else {
             /* Not the first insn: btype must be 0.  */
-- 
2.54.0 (Apple Git-157)


