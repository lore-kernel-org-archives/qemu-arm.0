Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AA6606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 15:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l2CEUZp4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaav8-0000jq-OB; Mon, 07 Dec 2026 10:46:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauu-0000eu-TR
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:19 -0500
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaus-0000Ar-4W
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:16 -0500
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c516a574bffso551474966b.3
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 07:46:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658372; x=1797263172; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CWNUkIxQIAPNjxp/vErbthZuXja+VwlhTxp4zcn01uA=;
 b=l2CEUZp4hb2hH0n9zWfoybJmV9+k+K9NOc7Xl2PlCErTcofTelFEOqMyCB67G5PYwV
 P2EFPloWijRylMJqvuP/R+fmFFZdilLzx8FL5jVGdv5hg6tH2CfbVIXMbJo91iY6QQdG
 /LfixmGQIjckyXivQm1XcHmcjR/sWjqIZWWkJ50FlyyPEPCVR2H2DzNF/3GyEJYIr+gv
 aVyPnq0s4MxgZtpSdu3ewZZ0HnJctCuWnN2SYz+vKQS8Pk2p/4xgI1xZ1pl8JJgjLWwm
 unvCVMfNZ4nSv1DGOLNs0byUPFm5lRstED75b9iBqNUyKjy8uaioxtEsEx7uBZjyeLOj
 WOZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658372; x=1797263172;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=CWNUkIxQIAPNjxp/vErbthZuXja+VwlhTxp4zcn01uA=;
 b=C4ACRmpvusROsLOofFQgybbGlQ5AOtWlFT7RTGRxr1NJ1ywlcq+5n+cM1na6medAkw
 T4tl3+RoRwfs3OexpVIA5DDRUfYPgqsoVq6NMXtgYpv0O5/EZKXZzKRMHZwA0V4HiJak
 W1WvgXzep+FZvNwsnT/Wv5uCYcZNv9p/3xePYTgPzei78g7PJRE0Ux6d/QXXXdxxLF0H
 3uvd6YFaH151MyYJy1gdDbskg/V8/ssaOfwueEqDlBoJP3ORLG6ciqGsksUieGqH6qZ5
 1rcLcrW0BTCHjOft/n8JDtIEPUip2CuxTR0o5FkHiaC0ws2MScz9IjtJNqaQN0n04Dqr
 aT/A==
X-Forwarded-Encrypted: i=1;
 AL+hErFt9wf4UEggclDfLjaAu4rrxJRrMU3IewXRn6DxtF6o+uicXzMvgMsXbxLcAOFzKGWuv7rfKvy2sQ==@nongnu.org
X-Gm-Message-State: APuU4Z+6dS+o+D2t/Ec3UN4aLvJwVHp+jNjbS8SeTAtk0rBY8tengMls
 QoX3QtFBeTBASjcXZ7jivz+Kl1X59nrCZUzb3I5iUa2/CfRLhQRTp3Ui/oSeR1EQTt4=
X-Gm-Gg: AZFdTZd/FNJGUWMjtPeM4fa69A269y+JftTz280cQISQo+ZMklGqE/2TGhMjRq3UMUZ
 ufxzK2Jb+Q8ICQU9MTD5audEoxF9f7exDIOQ4uizRnytLBYViRMmWfs7kw1VU9WnuAprZG6dzUN
 M98u/Mv/tLhoO9ysChrbMdE4WpX/V3XUMjBmytMFFNQF9c+PzLo/oJlPA+/Q2Mji4ZTx7xyoXpE
 n5ZBDBu2sLTpUleBJrVeLAYMaCJ01Q0ED49FVnW4bpssrSdKNxwb93nfW/LkoNZWXegobx2pxjL
 N9vUH2a09XTs6eChlimqVB4Zgk44t+29v/mpT1VB1iDI67lZS917CxzTSCCTuUalmrU2hrBIrMZ
 FcH9jyXcJWQZh1rtjwopN2kSmb55RScB+jCaN+FGJMldWS9V+4Zm6u7/YciI9NRqR7wEXPd6RSx
 rCqhIOZ/8mL9Nkm03cpIRArsKkhuwlyxR/hoOAfHuz3SSJQo+kgTEMKUVJPVWnauK4Tph83IlK2
 T6l1Dj5MjqHUI51Yh3xmgHmlEUCROGvWvotV8f7/8lP3ALzNapBuylLWqp20MuidusEPW439iJQ
 3VCymtzeGiSC+k8jZKzxQgR2/KdXQ8BKq/blb7HiAAacWKs1ubDZF6z0lnxOKahLRPmiZSvoRGj
 nyRAycx/ti6slf3+DfEReHBiN4NUbQuPQ/E4rjvl58rec
X-Received: by 2002:a17:906:f106:b0:c55:36c9:5907 with SMTP id
 a640c23a62f3a-c5536c95b78mr298155566b.10.1796658372044; 
 Mon, 07 Dec 2026 07:46:12 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.11
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:11 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 02/10] target/arm: cpu: handle 3-bit BTYPE
Date: Mon,  7 Dec 2026 16:45:59 +0100
Message-ID: <20261207154607.18329-3-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x635.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FEAT_BTIE extends the btype to 3 bits.

Take that into account for PSTATE and TBFLAG.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/cpu.h               | 12 ++++++++----
 target/arm/syndrome.h          |  2 +-
 target/arm/tcg/translate-a64.c |  9 +++++++--
 3 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index b2f393f501..0602accd0f 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -1599,6 +1599,7 @@ void pmu_init(ARMCPU *cpu);
 #define PSTATE_A (1 << 8)
 #define PSTATE_D (1 << 9)
 #define PSTATE_BTYPE (3 << 10)
+#define PSTATE_BTYPE2 (1 << 14)
 #define PSTATE_SSBS (1 << 12)
 #define PSTATE_ALLINT (1 << 13)
 #define PSTATE_IL (1 << 20)
@@ -1615,7 +1616,8 @@ void pmu_init(ARMCPU *cpu);
 #define PSTATE_UINJ (1ULL << 36)
 #define PSTATE_NZCV (PSTATE_N | PSTATE_Z | PSTATE_C | PSTATE_V)
 #define PSTATE_DAIF (PSTATE_D | PSTATE_A | PSTATE_I | PSTATE_F)
-#define CACHED_PSTATE_BITS (PSTATE_NZCV | PSTATE_DAIF | PSTATE_BTYPE)
+#define CACHED_PSTATE_BITS (PSTATE_NZCV | PSTATE_DAIF | PSTATE_BTYPE \
+    | PSTATE_BTYPE2)
 /* Mode values for AArch64 */
 #define PSTATE_MODE_EL3h 13
 #define PSTATE_MODE_EL3t 12
@@ -1656,7 +1658,8 @@ static inline uint64_t pstate_read(CPUARMState *env)
     ZF = (env->ZF == 0);
     return (env->NF & 0x80000000) | (ZF << 30)
         | (env->CF << 29) | ((env->VF & 0x80000000) >> 3)
-        | env->pstate | env->daif | (env->btype << 10);
+        | env->pstate | env->daif | ((env->btype & 3) << 10)
+        | (((env->btype >> 2) & 1) << 14);
 }
 
 static inline void pstate_write(CPUARMState *env, uint64_t val)
@@ -1666,7 +1669,7 @@ static inline void pstate_write(CPUARMState *env, uint64_t val)
     env->CF = (val >> 29) & 1;
     env->VF = (val << 3) & 0x80000000;
     env->daif = val & PSTATE_DAIF;
-    env->btype = (val >> 10) & 3;
+    env->btype = ((val >> 14) & 1) << 2 | ((val >> 10) & 3);
     env->pstate = val & ~CACHED_PSTATE_BITS;
 }
 
@@ -2580,7 +2583,7 @@ FIELD(TBFLAG_A64, SVEEXC_EL, 2, 2)
 FIELD(TBFLAG_A64, VL, 4, 4)
 FIELD(TBFLAG_A64, PAUTH_ACTIVE, 8, 1)
 FIELD(TBFLAG_A64, BT, 9, 1)
-FIELD(TBFLAG_A64, BTYPE, 10, 2)         /* Not cached. */
+/* formerly BTYPE, can be reused */
 FIELD(TBFLAG_A64, TBID, 12, 2)
 FIELD(TBFLAG_A64, UNPRIV, 14, 1)
 FIELD(TBFLAG_A64, ATA, 15, 1)
@@ -2612,6 +2615,7 @@ FIELD(TBFLAG_A64, FPMR_EL, 45, 2)
 FIELD(TBFLAG_A64, MTE_STORE_ONLY, 47, 1)
 FIELD(TBFLAG_A64, MTE0_STORE_ONLY, 48, 1)
 FIELD(TBFLAG_A64, MTX, 49, 2)
+FIELD(TBFLAG_A64, BTYPE, 51, 3)         /* Not cached. */
 
 /*
  * Helpers for using the above. Note that only the A64 accessors use
diff --git a/target/arm/syndrome.h b/target/arm/syndrome.h
index 2a6fa903f2..ee78584384 100644
--- a/target/arm/syndrome.h
+++ b/target/arm/syndrome.h
@@ -452,7 +452,7 @@ static inline uint32_t syn_pactrap(void)
  * ISS encoding for an exception from a Branch Target Identification
  * instruction.
  */
-FIELD(BTI_ISS, BTYPE, 0, 2)
+FIELD(BTI_ISS, BTYPE, 0, 3)
 
 static inline uint32_t syn_btitrap(int btype)
 {
diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index b356393661..79e10bec28 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -170,8 +170,13 @@ static void set_btype_raw(int val)
 
 static void set_btype(DisasContext *s, int val)
 {
-    /* BTYPE is a 2-bit field, and 0 should be done with reset_btype.  */
-    tcg_debug_assert(val >= 1 && val <= 3);
+    /* BTYPE is a 3-bit field for BTIE, and 0 should be done with reset_btype. */
+    if (dc_isar_feature(aa64_btie, s)) {
+        tcg_debug_assert(val >= 1 && val <= 0b111);
+    } else {
+        tcg_debug_assert(val >= 1 && val <= 3);
+    }
+
     set_btype_raw(val);
     DP_TBFLAG_A64(s->tbflags, BTYPE, val);
     s->btype_set = true;
-- 
2.54.0 (Apple Git-157)


