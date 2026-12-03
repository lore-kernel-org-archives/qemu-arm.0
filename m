Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0FC606A335
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E6cCxGJe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4k0-0004l3-TT; Thu, 03 Dec 2026 06:12:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j0-0003fN-JB
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:44 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iy-000879-Gp
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:42 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4a9be758734so9091254f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296299; x=1796901099; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N+v82W3NR48EWWfwn0V1Vi84YETPghUPElI2ddqHVds=;
 b=E6cCxGJePyETxhz/8glaCQv3RGPCN2vAsNwOOgTyfQzeD8Zuxm0g+/RO0/88AHfPRO
 BEFCeX8FpRQHmiwB9nc/tLshpc4EZx95LWqzz7NkPAN+sHv6Vj9a68oP7Jl/2D9keYbi
 f23asb2wYmix8ev51cPfOq9LbRYNOpMSMiFKT0Oo3gvNThSabHOddn2rLGwM1uwaYWTn
 /50sEK1AmEa8jpQIxjbGcHeXs4vc70/mecBYd8to6sTz+ANnujfnwW7lE9rK/+pu/CBn
 2ULnsZIWUbqVfkE8r8gavfl74M5e9/SwY18/lZ1Ji5IWfyVQaNJ2HnkCfh+hqJ7Iv0Zx
 QHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296299; x=1796901099;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=N+v82W3NR48EWWfwn0V1Vi84YETPghUPElI2ddqHVds=;
 b=0cJUWxQENJuGYFp30y7ddFjUPY6Yj9sS6OGju/x88sZ+IcLa+g8GsboFtA07FBoFcN
 I2uXoV0KqX+Yv3cM3RSYX5dP9VO9dXwmOU0mqHfiRy1LS42tIaUcYfiUsOXQ9OGHGRZC
 57SoiHAjx7Tlmm/a1vwB4QTc6Dl8ei2FcF9PXNqmx8XNb73p7Lx5zEqpULnDyCghWIY6
 Kp0pHgwBwQUskXHEvmNNnE/jGpyYFcjSv7sT6hS0cBJSO/nH/yn1c3uxN3npwdSnl9UP
 6ClZfYa6AOUWh4c9JQI9p/hE7D+wvyLSmmo7k7tbGUC1EEejzs63iCiOJzrJcz8ZxNpK
 bijw==
X-Gm-Message-State: APuU4Z+kvTNvH647HOTuU5i5R7SHJIQS3l+e8y5mA7dsNTX2DRXs4jLz
 A7HaPoKExxRy6rFWwSqF1o7sGUZxvQW3iD53Agg/F4B7kUPozYSJ1IChTbMgE+GmT/6WIm0A+WF
 7YEL4
X-Gm-Gg: AZFdTZcOBLPPfBdFZpkGfSMxRm/N/X5Qx2HFjE8oNaPH3zdb8JN05LQLRaaLS1OlYNa
 VSVNttXKyIWyAGkxe+ycZlfmZtMlSlJxuE6LC5krhe/vHVfNhQTMQqvwmaqBhmO2JWsZVxBultu
 VetESYoerMj4P3hvYNeLLdpvlf2Q5nKUDhj1OV7SHFZOKm4DyQGklVEp20fVUa6NHO9C7wJjaWz
 SLW9xjs+V7AWMDO0NqskmmYOep0OYKN24AkI2uso2tQA2joahKLdsk9RYZPdyjukhqO/KSGbg1H
 OfW3U24XVkpcgMiTLIgmNw6KxT4h8Of6UwKnLLXIE8vZ7GlR7M5jCque+0f4M9hRNPdn1S51U31
 oK9ynJr60ExXiKJ4NSWwsF+uPv0SfOamtYXbJqzGV5KNU2WxKce9TjcID6emdxqo2GwyRUBr2j4
 vXNh7a1X/MWsL1zx7yUdzjeAzujOAUf+vQrVmSF/PQxZG4FVJOwHDLkYvsdpbmQf7/JJO2uX/i7
 hVrG44/HspirflttdNt7cHaLAILP7FI+KCWsbwb9/9m+ndztS7qw8I6XQfpHiUW0a3l7lBP3hKd
 KcwxvrOLJ0Chl/zJdmYJhMbh5VfA6WKnkVeMrBe9pxxs9c36d1HzVvLLSrPHy4kDUhtDxYdeOSn
 qcHqQQHtGTBPMgvG0+nBdbSt6EOGSXmMCOw==
X-Received: by 2002:a5d:5849:0:b0:4a4:4229:c3a2 with SMTP id
 ffacd0b85a97d-4abaf7401bbmr90823210f8f.11.1796296299138; 
 Thu, 03 Dec 2026 03:11:39 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:38 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 19/77] target/arm: GICv5 cpuif: Add comment about
 ICV_PPI_HMR<n>_EL1
Date: Thu,  3 Dec 2026 11:10:20 +0000
Message-ID: <20261203111118.1380524-20-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42c.google.com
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

The ICC_PPI_HMR<n>_EL1 and ICV_PPI_HMR<n>_EL1 registers are both
read-only and report whether PPIs have the edge or level handling
mode.  This doesn't change under virtualization and there is no
mechanism for the hypervisor to report a different value to the
guest.  However, we do need to honour the ICH_PPI_HVI bits that
make the PPI behave as if it was unimplemented (bit is RAZ/WI).

Add a readfn for these registers so we can mask them when they are
read by the hypervisor guest.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 40653410f85..075dd069553 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -425,6 +425,23 @@ static void gic_cdhm_write(CPUARMState *env, const ARMCPRegInfo *ri,
     gicv5_set_handling(gic, id, hm, domain, type, virtual);
 }
 
+static uint64_t gic_ppi_hmr_read(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    uint64_t value = raw_read(env, ri);
+
+    if (gicv5_icv_access(env)) {
+        /*
+         * The spec defines ICV_PPI_HMR<n>_EL1 virtual versions of these
+         * registers, but they are read-only and can only ever report the
+         * same value as the physical ICC_ versions. However we do need
+         * to make sure the bits RAZ/WI if the hypervisor has made the
+         * PPI appear disabled to the guest via ICH_PPI_HVIR<n>_EL2.
+         */
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+    }
+    return value;
+}
+
 static void gic_ppi_cactive_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                   uint64_t value)
 {
@@ -1054,6 +1071,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_R, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_HMRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_hm[0]),
+        .readfn = gic_ppi_hmr_read,
         .resetvalue = PPI_HMR0_RESET,
     },
     {   .name = "ICC_PPI_HMR1_EL1", .state = ARM_CP_STATE_AA64,
@@ -1061,6 +1079,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_R, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_HMRN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_hm[1]),
+        .readfn = gic_ppi_hmr_read,
         .resetvalue = PPI_HMR1_RESET,
     },
     {   .name = "ICC_HPPIR_EL1", .state = ARM_CP_STATE_AA64,
-- 
2.43.0


