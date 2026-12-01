Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2619606A320
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kUzNc6yv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYWK8-0003EC-Pi; Tue, 01 Dec 2026 17:27:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJR-0002dI-K0
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:27:03 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJE-0001qQ-2v
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:26:50 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-491971ac844so10720409f8f.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 14:26:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164005; x=1796768805; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Oen4BkP50VfsHZgER5DZEyI8vxUIz7NKE79hVctqLK8=;
 b=kUzNc6yvbNStQOoL0JmMnXKZnORqqt19xaaqR14mhFEASInPS4ruL89eHwb4WhW+L+
 dcA/EbaMXdBor0up1MfdyHg4fGp+KM1eCTf0YJI6sXnhHJmcF3Y7iRJbtxCDIb8WYFp6
 jssrLyo+oKIsSttqpk8hM28M29fDh3PwX7nRJUFJWmIn/UgLZ1A7X4vx4jj5Gr0IoS/G
 dhHBYsyHHRoLhRVMfibb6VRfYyoeqALwS/nvH4MZD0pUUO0c9wLY1YUmigxkPwo78DOX
 W15TGZyYbe1EkW0noZmVi31fnIHMoLTHLk0BkBS8jjbN1kzRclm6bmNfksxfpJCcH2nv
 e0qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164005; x=1796768805;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Oen4BkP50VfsHZgER5DZEyI8vxUIz7NKE79hVctqLK8=;
 b=bdJpyR3V0CaCZSmuoN9x8OodT5PuQzpBNwSyGf1aH48QheSGDt7bAvl+7YK2m52W+Z
 TyvUTB84gbEi1JZWTFKJKug5KoeRCaj+Zywc5xVppDXWQtocKNbJ22ZXTwyMqyhAMiTU
 +2KlURUL+vrKL+0dJheuiMuiPeD3eae32SZa7XccDWsgHtWps0saR+wvDgYQr2syoMjA
 O3N310og6m6asvW7C/Ovdr7meEdSRaJ8qlPiYdd1RpgxWHVHGLx2GIoYhnR1DL/5EuF3
 WdzlNlf++dW5Jopi89XNtPOKLxWL7zG4beqW1LrFNDn1JARWTudPEj2D2H16plhRcHDY
 T4CQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFt2zNiV8Oq0ZMlD3vzgb4pGlPspk9SuwxHq8rtXN/ptj712MMF6jFWICitiOwohI+eaQ4r3WAWrA==@nongnu.org
X-Gm-Message-State: APuU4Z/C2FrwGQniYOsOp3q5L7yCyhSTpbn8CPqFa4wtHDeSBnCmMGEb
 1pxJ2Qi6HEEW6Znj1UX4i/C3IC8XVkaYSguuuhzimh8N0ngScoOAaNQBvVlqlu/njuo=
X-Gm-Gg: AZFdTZe5UqguY0NC0k/DyXbSFJZoU1IB9W7GiduMZuVwkjfIBvi7jTVnuX91zRres7H
 3T3p/Zs+9SWWkS/Idi88KWKMK1MH+A0sdsUbYw7MaG4Qkrxc8H6WXUzKxXnaEr5onZt2HClvFDi
 kLWFO9uCD2752IUY+Qj6lMFcYXbh/8vHi2RIGU3z/0NN4poaIMUyHr00SMwM0DGd4dTmdUyI1dH
 7/t3qhDvRjQ129dZiy1P9aCSOyK2VjCbSCCePzCCZGHDxmicS74PPNnxZmLDIFYTP64Yx2nw3Xn
 MXT2C+UCXETbc7ybYx3/YB+q4WB+6leBcDP8FtsIzx1WDlKRcs8RzMTbvy6KdjXm3jvXyPko80F
 WDhNcc06auWXmyXxKrrZDrkbVW0U5fq7L+1pj/sn2HA2WN0KlrDp6jvRqhCOmee0MjF6hDzACK1
 /12ygoVCqwQN6FPCe7E20FswQQfDc4FqYxHLVlayuXNoHNf50a3ztvEBFQpZ+g9IcZQCy6Un6sK
 NR2ixmbODL4MX+ZSMIsGPIYyuRx/QYlJBfZHfEOWu+c0FxBZtjOX2AB7NN5Iy9nLINhKnKYNvWZ
 Frpguz8NLi9laauxfrdcA8Nz8/uhD6e1I6xGD4JOZG6OWj03EuqQUKh9CChxoELxWnCaePphsfO
 usXFjwVcUAaATwK9P5afb9GOG3nIu+I5JLrvYfRLNBfWI
X-Received: by 2002:a05:6000:2c05:b0:48e:870:7791 with SMTP id
 ffacd0b85a97d-4abb18cbe21mr74440557f8f.26.1796164004941; 
 Tue, 01 Dec 2026 14:26:44 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.42
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:43 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 03/11] target/arm: translate-a64: query whether the page is
 an EGP
Date: Tue,  1 Dec 2026 23:25:35 +0100
Message-ID: <20261201222543.49402-4-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x433.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The set of allowed BTYPEs depends on whether
code is running on an enhanced guarded page.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 32 ++++++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 79e10bec28..d5e4b3a8fa 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -29,6 +29,10 @@
 #include "qemu/log.h"
 #include "semihosting/semihost.h"
 #include "cpregs.h"
+#include "accel/tcg/cpu-mmu-index.h"
+#include "accel/tcg/probe.h"
+#include "exec/tlb-flags.h"
+
 
 static TCGv_i64 cpu_X[32];
 static TCGv_i64 cpu_gcspr[4];
@@ -10988,6 +10992,7 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
  * @insn: The instruction at the branch destination
  * @bt: SCTLR_ELx.BT
  * @btype: PSTATE.BTYPE, and is non-zero
+ * @btie: Whether the instruction is in an enhanced guarded page
  *
  * On a guarded page, there are a limited number of insns
  * that may be present at the branch target:
@@ -10999,7 +11004,7 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
  *
  * Return true if the branch is compatible, false to raise BTITRAP.
  */
-static bool btype_destination_ok(uint32_t insn, bool bt, int btype)
+static bool btype_destination_ok(uint32_t insn, bool bt, int btype, bool btie)
 {
     if ((insn & 0xfffff01fu) == 0xd503201fu) {
         /* HINT space */
@@ -11163,6 +11168,23 @@ static void aarch64_tr_insn_start(DisasContextBase *dcbase, CPUState *cpu)
     dc->insn_start_updated = false;
 }
 
+/* Disambiguating between EGP and GP, for FEAT_BTIE */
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
 static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 {
     DisasContext *s = container_of(dcbase, DisasContext, base);
@@ -11218,6 +11240,12 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
 
     if (dc_isar_feature(aa64_bti, s)) {
         int btype = EX_TBFLAG_A64(s->tbflags, BTYPE);
+        bool btie = false;
+
+        if (dc_isar_feature(aa64_btie, s)) {
+            btie = is_enhanced_guarded_page(env, pc, 0);
+        }
+
         tcg_debug_assert(!s->btype_set);
         if (s->base.num_insns == 1) {
             /*
@@ -11229,7 +11257,7 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
              * We can check all but the guarded page check here;
              * defer the latter to a helper.
              */
-            if (btype && !btype_destination_ok(insn, s->bt, btype)) {
+            if (btype && !btype_destination_ok(insn, s->bt, btype, btie)) {
                 gen_helper_guarded_page_check(tcg_env);
             }
         } else {
-- 
2.54.0 (Apple Git-157)


