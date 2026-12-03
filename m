Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B88606A330
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rnONCLUO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4k4-0004wx-PD; Thu, 03 Dec 2026 06:12:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j5-0003k6-5F
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:47 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j2-00088J-Ai
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:46 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso6607975f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296301; x=1796901101; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QRD9pN/dM97Gwz4ymnclQa2NQFTIEC9aT6VIT9OPusg=;
 b=rnONCLUOjxTmu7BQdn7dpOC8e08/qe5Tek2i490PmOC1Vm8L9CWckEXaVEBI1x4mJy
 oEoWMQJotit75XgzckhO13zynhhA6V2BramLvXQZ4PejM8SqssOgm9anCLQbAgeTScql
 zkRFrD3v/uFgun5dbgAmSG984IemAvhyXc9yLX1J6J2qAeRkYTlWV8ILhPA4eojtmOns
 I3avOWG1W8Hwqu+OaoBu4U5AfRGtwOwJ6U8r08OPQErDgECBCveNGhF/bzIGflTY3rr5
 hJSpEIh85NzLgbyVzrCUng//zlk1qF/+goxYrHSxdB57MLX4//8fGRFH9gDPK9dCqQkn
 ybJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296301; x=1796901101;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QRD9pN/dM97Gwz4ymnclQa2NQFTIEC9aT6VIT9OPusg=;
 b=K1PW1iJRtbIQvdKucIONw5x+6pK/voF7hi0jLQVBIfuvsHnLZobz5XhliYh/OAcqkr
 43QKpAtq8UXsItmPrG4nC8VrfrZP4FDHk9dgz5gN0UHwyG+O0M7VlC6wH09eTd9XmNQw
 BkNOFFZMlhtcoPuKteKiHf9wqmL8xqVEHpRT166OjFUXkdJhGsgUMDtAHCqmq399RzHN
 72kMfCGbMIuIKIF2JtgRHtOsPAKx1dhbC0/Ag2FaMw8X99sgan2gheaSpBUgMP0vHxP7
 OIDVzOO37uRAkySokTOfsvPXBdWgYNL99CgXUCQ99oPjWg6mfzRndiRtTa2ZVpLHWEcn
 45EQ==
X-Gm-Message-State: APuU4Z+5a6oRPLp7lW/vtlkSi7puOtbiP1jHzU9q6v4b4Uacm4tZsB2P
 +6V5ftaJ283AibcinSm6pd+nE/j2InnbvZbZ+zQlqZHzJ6wON7mtugczEk0NVEeBOt5dn2RVYuZ
 ROQU0
X-Gm-Gg: AZFdTZe2PgdZWzNXVv7B3dmQBQ9GeU4jzUSTQdLrUNoh9BtdV7UqqiEXv0X7D5DbzKa
 9hM0Rsk7JnPMyY15A5TLBWQ+fchSl5KW+u9mm1jDkITXuPgrGafIW21PaKT+jU5iojRG227a4so
 AOwaid+Xq6lVRGryT8qvIQAh5reZj83Wwm3WP6TRqxIobffkUfM+OWdo5eO8uPjb1q2+DtI6QsN
 HHwmBzYBmHHtG7ZGpBb6Wm1Kpp1to9BYSWfO2oMRyoIIAOG4sVnCCuLT3hZaFvgpn+y2UM/nc2I
 rX4tm2LqHSZJQ7ajtWMRoK2YvtX/Wvvllp2cMy+Uc6v1pb22CfANstzUBSTpH+x2Y1QNr/LJMgV
 9bV3O/a4sQadwfauvT28QvHYiFAPOZyaPcwhFpJxG55OHLYJZNUTmsbybKpfBj8LhgI5GG9Roef
 hm61tC1LP8o7wxoSaKmEddzdtVnYCb0y9eYk7NTPGR0L4GDlhKydV7v5vJnkUWpNmUolEjYr+DI
 9ZeDbAZbhR3KmQBuyWqTpqOxP8h0YYO7Sx1KMFyveylM+MRuWHkHNiUXlrNu62IelREMVoZGWhn
 cJ/B/CRXfexy5I/DBz0B49aNIjQItTioYU7ROxWwKFcdkWVga5s6Kuit3SvO/de9Fx/ckkvYTYO
 3GRkvAigNhtS+AV/T+ECf3eotlixEeLus0g==
X-Received: by 2002:a05:6000:4211:b0:4c3:c220:c1a0 with SMTP id
 ffacd0b85a97d-4c3c220c207mr28384868f8f.56.1796296301213; 
 Thu, 03 Dec 2026 03:11:41 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:40 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 21/77] target/arm: GICv5 cpuif: Implement
 ICV_PPI_CPENDR<n>_EL1, ICV_PPI_SPENDR<n>_EL1
Date: Thu,  3 Dec 2026 11:10:22 +0000
Message-ID: <20261203111118.1380524-22-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x429.google.com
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

Implement the redirection of ICC_PPI_CPENDR<n>_EL1 and
ICC_PPI_SPENDoR<n>_EL1 to the virtual ICV_ versions of these
registers.  The underlying state here is held in
ICH_PPI_PENDR<n>_EL2, but the inner-guest facing view has set/clear
semantics.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 40 ++++++++++++++++++++++++++++++------
 1 file changed, 34 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index fe77dd9f5cf..63364d9189f 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -480,26 +480,50 @@ static void gic_ppi_sactive_write(CPUARMState *env, const ARMCPRegInfo *ri,
     }
 }
 
+static uint64_t gic_ppi_pend_read(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    if (gicv5_icv_access(env)) {
+        uint64_t value = env->gicv5_cpuif.ich_ppi_pend[ri->opc2 & 1];
+
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        return value;
+    } else {
+        return raw_read(env, ri);
+    }
+}
+
 static void gic_ppi_cpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                 uint64_t value)
 {
-    uint64_t old = raw_read(env, ri);
     /* If ICC_PPI_HMR_EL1[n].HM is 1, PEND bits are RO */
     uint64_t hm = env->gicv5_cpuif.ppi_hm[ri->opc2 & 1];
     value &= ~hm;
-    raw_write(env, ri, old & ~value);
-    gic_recalc_ppi_hppi(env);
+
+    if (gicv5_icv_access(env)) {
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        env->gicv5_cpuif.ich_ppi_pend[ri->opc2 & 1] &= ~value;
+    } else {
+        uint64_t old = raw_read(env, ri);
+        raw_write(env, ri, old & ~value);
+        gic_recalc_ppi_hppi(env);
+    }
 }
 
 static void gic_ppi_spend_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                 uint64_t value)
 {
-    uint64_t old = raw_read(env, ri);
     /* If ICC_PPI_HMR_EL1[n].HM is 1, PEND bits are RO */
     uint64_t hm = env->gicv5_cpuif.ppi_hm[ri->opc2 & 1];
     value &= ~hm;
-    raw_write(env, ri, old | value);
-    gic_recalc_ppi_hppi(env);
+
+    if (gicv5_icv_access(env)) {
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        env->gicv5_cpuif.ich_ppi_pend[ri->opc2 & 1] |= value;
+    } else {
+        uint64_t old = raw_read(env, ri);
+        raw_write(env, ri, old | value);
+        gic_recalc_ppi_hppi(env);
+    }
 }
 
 static uint64_t gic_ppi_enable_read(CPUARMState *env, const ARMCPRegInfo *ri)
@@ -1134,6 +1158,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_ALIAS | ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_PENDRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_pend[0]),
+        .readfn = gic_ppi_pend_read,
         .writefn = gic_ppi_cpend_write,
     },
     {   .name = "ICC_PPI_CPENDR1_EL1", .state = ARM_CP_STATE_AA64,
@@ -1141,6 +1166,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_ALIAS | ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_PENDRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_pend[1]),
+        .readfn = gic_ppi_pend_read,
         .writefn = gic_ppi_cpend_write,
     },
     {   .name = "ICC_PPI_SPENDR0_EL1", .state = ARM_CP_STATE_AA64,
@@ -1148,6 +1174,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_PENDRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_pend[0]),
+        .readfn = gic_ppi_pend_read,
         .writefn = gic_ppi_spend_write,
     },
     {   .name = "ICC_PPI_SPENDR1_EL1", .state = ARM_CP_STATE_AA64,
@@ -1155,6 +1182,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_PENDRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_pend[1]),
+        .readfn = gic_ppi_pend_read,
         .writefn = gic_ppi_spend_write,
     },
     {   .name = "ICC_APR_EL1", .state = ARM_CP_STATE_AA64,
-- 
2.43.0


