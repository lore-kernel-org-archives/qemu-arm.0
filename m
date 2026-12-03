Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE42606A32F
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 14:18:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CgcmR/HK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ7dv-0002nv-V2; Thu, 03 Dec 2026 09:18:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4iN-0003RB-Bm
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:03 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZ4iL-0005nU-GW
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:03 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-386ab9ab619so21540154eec.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796296260; x=1796901060; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ZKqQkTu/4uQ54PEAe6G7s9qsddKyB0z9KZ16HkmCOZ4=;
 b=CgcmR/HKKMyC44tbW6ANZANN8bIE8OPeU+Gl1YnpWXNySP0WoZin5eK/QwcYaz8PlB
 /awtSRH9C3hPdZHo/JbRCcBU1R2cV3Sh8UQSy3OYSyfae2sn6JIHyP/EQuSH5eIat5pP
 JSkCm7PKrHJJA5Qqbc5TzFO4NZPuM/QpUiFI9iSWLwfqL9/w0oRrCexQHQ6WqeBydKui
 xzTWiem5gFt5d23zsWsZcI0Vp1avd6PjfDg386kwn6HLsFilrBLKz9Iz0fQPKjBnn1nc
 caue4mEydD7OdLNgW5BfH03Gt45db7caU/fY9uwRcWXdjkJYTlgcb3AL0xIAQZ0Nb1iB
 PvMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296260; x=1796901060;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZKqQkTu/4uQ54PEAe6G7s9qsddKyB0z9KZ16HkmCOZ4=;
 b=S8KUPvNXaBDWVtwFvMt4G4wk6tXIZ+W3vG3KCkjQGs0r3hVzpj5b5YHW1n33ByB8Bj
 bdQQPt9stMWuNA4r73XP18lx4E10JYTJxaXacyy1wyclN0KzlbelTY5aKVaPb9zKqim5
 qMbEQ9snii8Z2M6/p9iAY6snMP0AQTOLu8RoyIlrg1/KZsiowKiQFxk/0I+ofaqzRbWB
 tq8tSyejzFTGEw2h3CH1KO0tI0o6OWWEBaS3lDMcdN+OmyUH4L5/f7FOLmE9mhcLCWC1
 SEMsPJzkN3bM6E2FgQKlHdpBBnn9HXtsbF4T+LGiRNiUYvSpn/FWwGL/8405NIg11u9i
 ldPA==
X-Gm-Message-State: APuU4Z+zMlA8uBmxX1Oe8bdtG9kdaCKvSFhUZSksEvkyvO7Qz5apVyKG
 hvXETyePGvH1QB9WccrTJIqGpEYisSjPWbrIHU04s4puqbbALb9ERR6b
X-Gm-Gg: AZFdTZc+dGjcfSPagdDqSWBpKG30xT4CQzM4u4y3PkefeO5o8HcJDPZKbonF8oQGr3T
 SrYlE2c+cPKuzAaB1ZGb+0NTlUiHOLgYWMAObf0MIp7BZlpdO6tFof0CATGe+XxrRFZ6P3bBMiQ
 lQ3DNGYUtXuJen6oBj3RZuGuUE/z9mPlgnPK9BSuoJ3K2iagx95ipJaU7DLDPfpcVYzLLEcQ0Nn
 0imzt7bwFqJEvQ9S9QmtZHZeywpXWUTWrk+ngiiJD4IdFNU3qg8O+qrC3SdVVwsPxvgNZHQI2Ea
 LWPUWq90Z8auqGBKuNnBkE+B+c/feoWqnzzbUOMv3TOFVBgJN+OcYGUWeiGWAe1rPrz0tOHIa0M
 rtPt2GW5q03034DrBPxAZvW2KjLcpftYW0X87oujUf9hKFiCa1CIo1a+8RuV/B35/UbVEqm0Cvc
 YyMC/ixre11YFE+qT3kgMFYJy4ffDm4LyOQp0kPS2b6tmdc0WeqMw7RG7grraSxOo4f91K77SQJ
 2wYv20alBmyI3RV9NzJ9Mbas9vzFlIKShMWE0q/xkpSe49nRZzo1zu1F/0qRpD8BH0ytTjznCsy
 mFCJgRtGVdBS4mKfU5Lbe/M25p+9JMKbuNgb312atirqnLbbKfMbp0eyem0=
X-Received: by 2002:a05:693c:8813:10b0:385:cbc5:7eeb with SMTP id
 5a478bee46e88-385cbc595acmr37821773eec.15.1796296260023; 
 Thu, 03 Dec 2026 03:11:00 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386992b404bsm110514774eec.1.2026.12.03.03.10.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:10:59 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] target/arm: implement Outer-Shareable Stage-2 IPA TLBI
 instructions
Date: Thu,  3 Dec 2026 19:10:55 +0800
Message-ID: <20261203111055.3402076-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 03 Dec 2026 09:18:33 -0500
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Wire TLBI IPAS2E1OS, TLBI IPAS2LE1OS, TLBI RIPAS2E1OS, and TLBI RIPAS2LE1OS
(plus nXS variants) to Stage-2 SoftTLB invalidation handlers instead of
ARM_CP_NOP and place the range encodings in tlbirange_reginfo[] per
Arm DDI 0487 §C5.5.2 and §D8.17.6.1.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5093
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 target/arm/tcg/tlb-insns.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/target/arm/tcg/tlb-insns.c b/target/arm/tcg/tlb-insns.c
index b24eb57..1291a27 100644
--- a/target/arm/tcg/tlb-insns.c
+++ b/target/arm/tcg/tlb-insns.c
@@ -1106,10 +1106,18 @@ static const ARMCPRegInfo tlbirange_reginfo[] = {
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 2,
       .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
       .writefn = tlbi_aa64_ripas2e1_write },
+    { .name = "TLBI_RIPAS2E1OS", .state = ARM_CP_STATE_AA64,
+      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 3,
+      .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
+      .writefn = tlbi_aa64_ripas2e1is_write },
     { .name = "TLBI_RIPAS2LE1", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 6,
       .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
       .writefn = tlbi_aa64_ripas2e1_write },
+    { .name = "TLBI_RIPAS2LE1OS", .state = ARM_CP_STATE_AA64,
+      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 7,
+      .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
+      .writefn = tlbi_aa64_ripas2e1is_write },
    { .name = "TLBI_RVAE2OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 5, .opc2 = 1,
       .access = PL2_W,
@@ -1219,16 +1227,12 @@ static const ARMCPRegInfo tlbios_reginfo[] = {
       .writefn = tlbi_aa64_alle1is_write },
     { .name = "TLBI_IPAS2E1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 0,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
-    { .name = "TLBI_RIPAS2E1OS", .state = ARM_CP_STATE_AA64,
-      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 3,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
+      .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
+      .writefn = tlbi_aa64_ipas2e1is_write },
     { .name = "TLBI_IPAS2LE1OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 4,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
-    { .name = "TLBI_RIPAS2LE1OS", .state = ARM_CP_STATE_AA64,
-      .opc0 = 1, .opc1 = 4, .crn = 8, .crm = 4, .opc2 = 7,
-      .access = PL2_W, .type = ARM_CP_NOP | ARM_CP_ADD_TLBI_NXS },
+      .access = PL2_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
+      .writefn = tlbi_aa64_ipas2e1is_write },
     { .name = "TLBI_ALLE3OS", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 6, .crn = 8, .crm = 1, .opc2 = 0,
       .access = PL3_W, .type = ARM_CP_NO_RAW | ARM_CP_ADD_TLBI_NXS,
-- 
2.43.0


