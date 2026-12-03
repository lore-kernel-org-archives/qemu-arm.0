Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929A0606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:12:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m7s1vYr7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4jD-0003pi-7N; Thu, 03 Dec 2026 06:11:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iv-0003cB-8l
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:39 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iq-00082r-Nj
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:35 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4b79502c27aso143678435e9.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296291; x=1796901091; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4QZ65M7b8T1ZyZxz7mDtk9+Jx/03nTJ5yD0BhQNpVY8=;
 b=m7s1vYr7WYoM+x3CI53XaZAw4roFHJwWHOyMRSM281FCBWeJZsIA8/dEM5BEeAqW6Y
 nrnUzFP/+JFpe2P9YHZ7mVT4ERr8Qk6CbCnDOCebMOmBD1/BCFx0qH0NOB2Cbijt67V5
 4uSzMwqz+9Ze1mFJ+98elc++N+QG2lbRbFzCyhRjI4OeGGLOEmOrXu4PeNDC2Pljva2i
 tfxVGp8z01eK/cvS7tOvTxPfm/wjoYjxhP4hZpSuTHoScx9+QW7QQ98aQz4M5fU95nlP
 mjNTGrFe+15InNGc7RAfKz3yo+8bLoXbi1C3awjVL9F4tVITgMqKnEt8wiTayUuPrZc8
 0WHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296291; x=1796901091;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=4QZ65M7b8T1ZyZxz7mDtk9+Jx/03nTJ5yD0BhQNpVY8=;
 b=jbk5O90riV5r4t/XddqZXldr6qi0Ra32WWbSiplSYwEb2YmEy77271cGNXdanmQiWg
 gdwGG5K/zYwWbXUin0VZG4PGkEYXuLWBOlWt3v2zXMM7iQf6QtcYlzjg9cK5rtVywuX5
 rcULRskA1RpNK67l3YimNof1B5iCO+093Yya6CJN0V2vvcESQg1huJ535RdHKdvrQQFD
 F90Dutswlb+Ex2t1uzwc97H6kKeqw90DQPeTobBxYOufnTWL3NFyBkQg+tWbBldime34
 QE9MFGYg++JDpvlKzwsAmjZrTlFtqkr0su+nFrgSfARH94ziE28lUAWeVWPsbQk4NVQl
 BMwA==
X-Gm-Message-State: APuU4Z/Vn4aiX6dXvP4XUUKM5Y5JI15w0lwwcgkwM5AnZ7KBtPG/avJp
 4nRbngStFnbpH4aU+sObzWA7AGb1XyYvBRTSo1lZ0UOOswhcRZd9kPP2fC/7vU0/6Wd5AhrOJnQ
 hTuIl
X-Gm-Gg: AZFdTZdDrjLjfo/A61kKEuo9Hg70kcv6npLACw1dXOvBD9IK4x9nJRQtpVHn2UvlyDi
 5rVF5u3vp9SX+18cGZtbJ/DZm/mKh82ZWBk36RLI7ylQXEVh6ILuJXNSFtdQgg3JZgyETYU0xWy
 KDWEG10znWoO4QlIpqoUWeb+iHMSvmWgKcBZHC0vAbsT+4YK+csovldul1CzQptgyRvqSyWGYzI
 Vaep222g5MrXrXvi0RdgQ4M/jo4FVoloTDLba7g9z5ewevSs4i1MnC9h4Uwd9oo7QrPTvfOXtOJ
 78wsmD7C9g/di7AyiXeHmi+N2peYLbost3C6dy+SqiHnaZ3v3ZAq/RrMS6L+bGq6oNbAscCMPka
 asJMkS6bI120K53ItrHPvdBJ3m9DEeh+jwOdMD7JdAsxQOrh+3M13uWmcPu1L+blF1Cz6ZUI905
 RNx+mhrth37TXQj432vGEglAcDcR0VlSIyz696zOqNNgKWnTb7T0jeyFQ+cW1GLzT/bPlKwJiuj
 f/eLrZ1R7XQIb+O1X4H8VM4YU8Cmfd8n76OFehNtbHx9i2spyQV6ppyjoFbwXahwqBR936g20kg
 Skaa/xavIjxY9ge5LiT3alOiKHY2LkuSo/NOjIF8NDh0vnHOHsW2oYcll9rns5wPonYuUn7hGmZ
 nbqgXvkk4Ut0edWH+8D86xHWYDeA6tLfdlw==
X-Received: by 2002:a05:600c:530f:b0:4ba:6d8:dfad with SMTP id
 5b1f17b1804b1-4bb88811eecmr804364025e9.14.1796296291163; 
 Thu, 03 Dec 2026 03:11:31 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:30 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 11/77] target/arm: GICv5 cpuif: Mark GIC insns for
 fine-grained traps
Date: Thu,  3 Dec 2026 11:10:12 +0000
Message-ID: <20261203111118.1380524-12-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32f.google.com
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

Annotate the GICv5 system insn cpreg structs with the
fine-grained trap information. This covers all the bits
in ICH_HFGITR_EL2.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index b636a8fa6b9..76c7e9f86e8 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -800,56 +800,67 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
     {   .name = "GIC_CDDIS", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 0,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDDIS,
         .writefn = gic_cddis_write,
     },
     {   .name = "GIC_CDEN", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 1,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDEN,
         .writefn = gic_cden_write,
     },
     {   .name = "GIC_CDPRI", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 2,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDPRI,
         .writefn = gic_cdpri_write,
     },
     {   .name = "GIC_CDAFF", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 3,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDAFF,
         .writefn = gic_cdaff_write,
     },
     {   .name = "GIC_CDPEND", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 4,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDPEND,
         .writefn = gic_cdpend_write,
     },
     {   .name = "GIC_CDRCFG", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 5,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDRCFG,
         .writefn = gic_cdrcfg_write,
     },
     {   .name = "GIC_CDEOI", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 1, .opc2 = 7,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDEOI,
         .writefn = gic_cdeoi_write,
     },
     {   .name = "GIC_CDDI", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 2, .opc2 = 0,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDDI,
         .writefn = gic_cddi_write,
     },
     {   .name = "GIC_CDHM", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 2, .opc2 = 1,
         .access = PL1_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICCDHM,
         .writefn = gic_cdhm_write,
     },
     {   .name = "GICR_CDIA", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 3, .opc2 = 0,
         .access = PL1_R, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICRCDIA,
         .readfn = gicr_cdia_read,
     },
     {   .name = "GICR_CDNMIA", .state = ARM_CP_STATE_AA64,
         .opc0 = 1, .opc1 = 0, .crn = 12, .crm = 3, .opc2 = 1,
         .access = PL1_R, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .fgt = FGT_GICRCDNMIA,
         .readfn = gicr_cdia_read,
     },
     {   .name = "ICC_IDR0_EL1", .state = ARM_CP_STATE_AA64,
-- 
2.43.0


