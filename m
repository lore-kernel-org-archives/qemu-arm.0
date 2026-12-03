Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592E5606A32F
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:21:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LrSP/svZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4jB-0003oB-Ev; Thu, 03 Dec 2026 06:11:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iv-0003cH-CA
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:39 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ir-00083P-LS
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:37 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so9024184f8f.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296292; x=1796901092; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TY/swiFTxW3JwXO9A2wY9I6rkAF6arT7JkFJRwddw/M=;
 b=LrSP/svZHQ0g72+2bMPLUkWz8rYz6ThEUa6nAwRvrw1hwb5gnH7dujI/ou57Milhki
 pXL40qQr9+uvFK/50AhbDU2GCspNQl4ao0cw9A/7KL4eOUffi0PxB5YsEl8OIkmCx+FV
 reFstuUgryzDcFoRaccthgv6yHDCnDXaF42XLGGVJURHFHNcTdBjhrf/QK3H/kkluKAb
 VoruMhPphRKn8ZxjcNsTd/JS65RV67lDY/ELKP+0R+Ng/4DZuE6UccmpytPxIarts3x1
 OC9bW2RB74woK38lURZIR8+kLA0r2IgoPLZpvDw46MQLDKmd1qNQqSJCTOoM8OILypJR
 7Caw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296292; x=1796901092;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TY/swiFTxW3JwXO9A2wY9I6rkAF6arT7JkFJRwddw/M=;
 b=RrBi2epWtcwooSs/209JDCw5WtkGLDEhnMDkexxpsQqKSpuB82gJ464LgzY6X0xGvx
 3aslDioWpzBtqQsPXeeJhxH6VMOvCqIF5/RTf3P7ScYgpX3EH6xzsTVN2heauAkBc2SH
 TC1NB74t0NgxW8iLRdvP1D3Kwmo/lyZp5SIZ0xAhHKCXd6bPDa2WRbXmdrDTPEim0H2/
 OY+Tmb47GUOADa8p5JWtG1t3FszC2f6AjA4j8EBtH31Ta1ndQtLI6uKtg0SyzBVPJQLr
 nxUlU+y/NuYqblGts4GgZv9kSP1q4A7NxR3nbD911U86BK9KmU0ZZaBcqpD8S+racLsG
 B+KQ==
X-Gm-Message-State: APuU4Z8SeEv31OEQSNQy05DW6B96RLRMjoiZbD8R68n/po8AYwOTTSxm
 yFvU6cGewcN3zPYBdyZssxLDFmKBEiRMJZxRJ0DJHeQVrhEWB8aJQrNt7mEYNP3uQYZltMxWI4a
 nbRzl
X-Gm-Gg: AZFdTZeHotoO/lpjL3K9V9sGut+Vl1b/YEfFbsqfMGrKZkEzEFETCODCwyTnzxfOPpJ
 R9qubJ+ygY0gK7yFbI7pbFiyhkl4lr+PsdQqAHwvm6ernvGeL847P+J16aWzg//eaIsdTP6nBk3
 Lzt9colMeidI54p7QAOFXMnJbFNamGf9TbuGf94/Ld+cBPofRsbCLxndfGGpeiPeUwMUF5y5//z
 AWlGGswpumHiWTWMKrqAb9QPyVCvUhaEwJEIXKJDyBtcTpbsAxD6p8ReimQZ9mKtxX970k4VLyu
 2vgn1ij8tSfVKg2YkoqYOc2Dg23Cusq66AEtWqox9pFrCxp9H6k3X9aNJ6tFXY5Id1jq3aPlWA/
 mnbaDr1JJdHzhy+u2A7SPY7gYK1Rk6uyYutQnSGKngN8Mmb4oQ0JiLZ/eRVk6xFBtnxBqVMrbSo
 uFO5NvNmWGhFk+uGyEjMKGe+1VYIf7w8/SnAZPSakADv9yV2wg3uw44Go17sdTMe5j+SGc644Ii
 DtUKSnVtBkEkBvko8NeY3Ib5usHE8uO5e+oXORTrVTVU0am1gIFsOS+SG9fPOoPmdPHadINgZ6d
 1rWQhaWR/vKR9reuOWHjcxZpwbAo5DCa0gIBa7J1g6Jk59+uitkosHrasHIFxeboAtCycyaxfkM
 HD11soZVzQ5EncZG96mlUP+pi1erwlmuBZw==
X-Received: by 2002:a05:6000:4616:b0:4a8:cf12:6f34 with SMTP id
 ffacd0b85a97d-4abaab6318fmr82740774f8f.4.1796296292030; 
 Thu, 03 Dec 2026 03:11:32 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:31 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 12/77] target/arm: GICv5 cpuif: Implement ICC_SRE_ELx
Date: Thu,  3 Dec 2026 11:10:13 +0000
Message-ID: <20261203111118.1380524-13-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x435.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When FEAT_GCIE and FEAT_EL2 are implemented, the GICv5 specification
requires that the old GICv3 ICC_SRE_EL1 and ICC_SRE_EL2 registers are
present, with RAO/WI bits, even if FEAT_GCIE_LEGACY is not
implemented or enabled.  ICC_SRE_EL3 is not present, but the CPU
behaves as if its Enable and SRE bits are always set. (See R_SLVXV,
R_MCTMX, R_HQBBN.)

Implement the ICC_SRE_EL1 and ICC_SRE_EL2 registers.  For QEMU, this
"all bits RAO" is identical to how we implemented it for GICv3,
because we didn't implement the memory-map register interface, we
didn't support IRQ or FIQ bypass and we took advantage of the IMPDEF
option to make the ENABLE bit RAO so we didn't need to trap lower-EL
accesses to ICC_SRE_ELx.  The RAO behaviours correspond to "do
nothing" -- don't trap system register accesses, no IRQ/FIQ bypass
handling -- so we don't need any special handling in any part of the
CPU implementation, just as we didn't for GICv3.

Because ICC_SRE_EL1 is EL1-visible but only present when FEAT_EL2
is implemented, we need to put it in a cpreg array that we only
register when ARM_FEATURE_EL2 is set, rather than being able to
list it in the main gicv5_cpuif_reginfo array and relying on the
access field as we do for other FEAT_EL2 GICv5 registers.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 76c7e9f86e8..89b50cf1165 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1017,6 +1017,11 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .fieldoffset = offsetof(CPUARMState, cp15.fgt_read[FGTREG_ICH_HFGRTR]),
         .resetvalue = ICH_HFGRTR_EL2_RES1_MASK,
     },
+    {   .name = "ICC_SRE_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 9, .opc2 = 5,
+        .access = PL2_RW, .type = ARM_CP_NO_RAW | ARM_CP_CONST,
+        .resetvalue = 0xf,
+    },
     {   .name = "ICH_HFGWTR_EL2", .state = ARM_CP_STATE_AA64,
         .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 9, .opc2 = 6,
         .access = PL2_RW, .type = ARM_CP_NO_RAW,
@@ -1116,6 +1121,14 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
     },
 };
 
+static const ARMCPRegInfo gicv5_cpuif_el2_reginfo[] = {
+    {   .name = "ICC_SRE_EL1", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 0, .crn = 12, .crm = 12, .opc2 = 5,
+        .access = PL1_RW, .type = ARM_CP_NO_RAW | ARM_CP_CONST,
+        .resetvalue = 0x7,
+    },
+};
+
 void define_gicv5_cpuif_regs(ARMCPU *cpu)
 {
     if (cpu_isar_feature(aa64_gcie, cpu)) {
@@ -1153,5 +1166,9 @@ void define_gicv5_cpuif_regs(ARMCPU *cpu)
             };
             define_one_arm_cp_reg(cpu, &ppi_prio);
         }
+
+        if (arm_feature(&cpu->env, ARM_FEATURE_EL2)) {
+            define_arm_cp_regs(cpu, gicv5_cpuif_el2_reginfo);
+        }
     }
 }
-- 
2.43.0


