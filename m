Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 510E4606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:11:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mT2w9J/1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4kO-00061n-Aj; Thu, 03 Dec 2026 06:13:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jE-0003sk-R3
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:56 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jC-0000Iw-Vf
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:56 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so3055860f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296313; x=1796901113; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PWk3YSPaYNZJuYrirll1pGdNOe7TSsP7Zup9mmh01OY=;
 b=mT2w9J/1rCwnRhGu4OmF+4S1Kt5gsWU6DZD6cWIM+5qP6fiCD/q/MrBESEfxBs2UrV
 E9vq9Dp3xc3NyVEcaSUU59pu1eg6Eu/DXLAKbe3ZJboyzorcwc8cAktmyrZi1A5A+3Qa
 GY9WL2uaSpbuLJqt22tb0JoX5IvksbmICFpUxa27CXZ+IajL5+bF8T1P0WvqLOFjvt3l
 WiYhtlI1KTHHEC4BYeGOW+LvpeBNmTMLA6BrkuNKWF4idAzrFYZ+pQbDUp6rT2DTU7kt
 aEZqEHrk/bevO7I/65AsWSuvIfp5d5bK+1+s/PdqHZGes2EI0ScAcvKk7astrgGEoyMJ
 cIxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296313; x=1796901113;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=PWk3YSPaYNZJuYrirll1pGdNOe7TSsP7Zup9mmh01OY=;
 b=QYQBCDmrwkMGD91hQbpQw4Xa5JcFexVBGhEferkbFM/oiJp9SDGgO14zhm909+IPZr
 l379zJebkc2nnoO/GtXV0G24Z59anbUvoDKY2P2jQpffLMVmEXXOiTnFDsrUOQHAUsm9
 gPygtiyRHO29c6/JSKuo5csXBRbS6Ie7BmhT/2FUqeMcNlo/eEAjsdbzU0koidqnUDaD
 K4ZscOFEa81Apx9KxYihCxI1xxuZXqfv6MMnFmWmMnlVpFtvCEWw21DzNQhq15nTYGv6
 88aZQmQzXd3Y1ISlqbmIbJYcr5+6Ffd68c801tiIUsOnO74zAUP8EWi8sWFjn3+8hN+3
 BCMA==
X-Gm-Message-State: APuU4Z8Lv7/bFB41N0SMBOhS4AlTEI5VQCkIGlZFLUP82rMYyxwWsa6r
 NWhVavdKZ106/2rePnHOxvdJmJvFty9jUl88AwxttkV5gN2sB1cKPPPfZStk3T7cbk/YkjLXV0Z
 KJr1C
X-Gm-Gg: AZFdTZc5sJVLXoB+nrKW52ja9dnCMgLfR5VnM9mQtHqW1juu9OXDyd15f+/gaJsP1g2
 WtIOnJrbGW55NUZf789lv0P/IQGnVHn7ryVZ4NNQXgX7tLhOnYm00nGDWgdwJqNyo0SE5CEjRIB
 m2iQI8fvwprtt29jA4Qgfg7Su2b/5yWonEBxBk22geixi4jtjffdY1XesiO9CVFLKI4+BUWYSKi
 +obk/0vTH1Zn+eNn/KSGGeOxDjHzOeGNjC4OBWn7KHd+t6BlrR6s2PpR5m5coC8+067C3UHpDE+
 6Hqf+K+41e88Ts/ocB4+/DAcmbOy+M5XPTMBZlRWkPuROICvwq0i+8scMPHdhULW/RGK5gPcwGY
 FqoqUIXso1JgsWmnrTtm2WFqD2moqWS5rwZd6RnWRGxyLrNNwiIWjAzhp77jPF0an6HIWdwNvfD
 PLfe4l3w5ZTqC9VeCI7y6yX5dOWcdd0uFw8UkbxJOWX2WndlhYaz508JKkQFNh5acQT+u+BlY+g
 orAp0wC6+h6+AavINSlGiJY0CiJwkVwTyJE394pF11cLCZ3Zv0AdNX7mdw6W2tXXyJF3BSAIX7e
 /bQ/i5oaRVh6UEo5nv1xrGh9FmZ/IPUjVl8BE/MFHZOSeGtxPTk8ujGXHi47SPTwwMCXoUJReGu
 5dUKYE30gurZFt6ENWO24qpKFdr2k7yCT6IM72HvHVk30q0hjf9qAFlQ=
X-Received: by 2002:a5d:584f:0:b0:4b9:8ac3:f5fa with SMTP id
 ffacd0b85a97d-4b98ac3f6d5mr52825075f8f.48.1796296313608; 
 Thu, 03 Dec 2026 03:11:53 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:53 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 33/77] target/arm: GICv5 cpuif: Implement GIC VDnnn insns
Date: Thu,  3 Dec 2026 11:10:34 +0000
Message-ID: <20261203111118.1380524-34-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42d.google.com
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

The GIC cpu interface has a set of GIC VDnnn insns which behave
exactly like the GIC CDnnn ones except that they always operate
on the virtual interrupt domain. (EL2 can use these to examine
and update the state of the interrupts of its guest.)

Now we've updated the writefns to handle the virtual interrupt
domain by looking at the opc1 field, we can implement these
using the existing writefns.

Note that there is no VD insn for CDIA, CDNMIA or CDEOI.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 48 ++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 2fc854c02a1..277755fd4a1 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1453,6 +1453,54 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .fgt = FGT_GICRCDNMIA,
         .readfn = gicr_cdia_read,
     },
+    {   .name = "GIC_VDDIS", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 0,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cddis_write,
+    },
+    {   .name = "GIC_VDEN", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 1,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cden_write,
+    },
+    {   .name = "GIC_VDPRI", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 2,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cdpri_write,
+    },
+    {   .name = "GIC_VDAFF", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 3,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cdaff_write,
+    },
+    {   .name = "GIC_VDPEND", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 4,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cdpend_write,
+    },
+    {   .name = "GIC_VDRCFG", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 1, .opc2 = 5,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cdrcfg_write,
+    },
+    {   .name = "GIC_VDDI", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 2, .opc2 = 0,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cddi_write,
+    },
+    {   .name = "GIC_VDHM", .state = ARM_CP_STATE_AA64,
+        .opc0 = 1, .opc1 = 4, .crn = 12, .crm = 2, .opc2 = 1,
+        .access = PL2_W, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .writefn = gic_cdhm_write,
+    },
     {   .name = "ICC_IDR0_EL1", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 10, .opc2 = 2,
         .access = PL1_R, .type = ARM_CP_CONST | ARM_CP_NO_RAW,
-- 
2.43.0


