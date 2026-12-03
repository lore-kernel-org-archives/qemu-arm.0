Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C1A7606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ylr0vUZH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mc-00066j-Q4; Thu, 03 Dec 2026 06:15:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jq-0004Hs-Kk
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:37 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jb-0000UQ-WC
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:30 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so13518589f8f.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296317; x=1796901117; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ntri+kN0mCnrt5rTRadBjXNK7//MsA4VV6LkPW0QynU=;
 b=Ylr0vUZHynAZWOv794NvKA6UCCQlgcOyS51HwKNfAalwz7eTDfeD/vKkJYToWKkTOC
 LrNBaHFPLXgphi+6n7zCf8ZjgVyjUKODpDFTjg7Ah4+0WRnbdOn4xEDacrzHpn0kKmpI
 CVKoRZDDPJKGXpcS7syP721V+B3XhWhR2KxK5duasckdFGtFoAiWQ7ivhW7QIBlNgATE
 lBnETiRRoWWn+q6/zW8xx8PigNGMAkOF1yPKnQQCQ2lTVhXqGxi4kBpS769Ieurb5CIH
 tojZQHF8rKdIc/evTBG7Om4FF0dI4NP/XX+h+d/qeIOiUYDMf7uR9TJqChVhdK5GoKcw
 +fOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296317; x=1796901117;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ntri+kN0mCnrt5rTRadBjXNK7//MsA4VV6LkPW0QynU=;
 b=Ha2FD3De8W9MdyJUFZoRA3tMKI1K6eWs1fkBxv17Gs/8KlaVSMlj67qkhO/RzLf7eN
 0D7HkdDfL+7Mvnn2Q0IfQh1kCejYj9Q63txsu9uxNvrMVWsxT6ewaY7lXnwVxl7C/Vs5
 TTcCYGcA6n59sjoQxi9n+fQ2wxZ9/A9y2MehnJspdrltv3zamGWTRKJnjfxu5mqnqr5e
 445Ljc7I8zJDukT6uY2P82rgBmbzzNAyt0j0RPWj8LVKXcrXtfzHaYbh2I0gWrEVkoeW
 5qBj5w0h3+NokDQHHRlicFwKBNkmilG40ii8XkNzmIk+LGOfoy16exYb9WPYOa2C+Rhd
 XLug==
X-Gm-Message-State: APuU4Z+Z4sBRz56blLzKJUmiecd8mDe6f5KbvagFQPvd5yEIpG2BsCaY
 qp2Zc3uNWChB6FqEQorcLtJ+j3CGKtaSNK89UISMsXq4kqqENjxVhcXXlUtVNEyFMYe1A177PQs
 p7eFK
X-Gm-Gg: AZFdTZeXQzFg8Unfe049BaR5Zm4MkSolrlTCSQ8WrsUXSYtZjTwWfO7B2W5IpRyaEul
 vmQbun8ABFI6I60LblBwiDfHWCZNgrQXH/ZbsCR+MYyEHQXWU4NQl4PLrDncc+f1PNjme8LKsWc
 mVST+RG7bUiV8JuRG+/Ofx+OJ73FSofIcCud8Z4R3HfXLZ7KQNixq1uuFMzjN7OtITHorW9SQoi
 Op/tUT1FQy6ifAlGrqZyeUEYVgk7G8Oh4hvR5zL7Od1UxW7yDQ6ugt1zp4nVO+oct2Ojw0do1nf
 2pIf1UHGQVhuSSFS31y7dbVsePZ0YQAozgonHMRNf74Npfra4gB28gIY7BBaexxVE9emGO+c6Yf
 bjxOfL7XOJ7eplhjiW2eyej3UcyXrFds0n43R75PcG/gidfRAVz7f2Kq25GK5QDahnM91Lld2Km
 8fQukvqBjY3OmvuARnxYzfa4qO2U6C/DJJodK8mucTSgAQHLXAk0fTFCnpYCLq7EDsjTbHuLXI6
 1DhMTeyI5Dr6iDXaAYMaNRv4EkMEmOHni5TeY6XcCao04uwNQjd10d3/2K1kYSyO80uqamYyXsN
 5egDCN7q+r7IC2JnicvX25Hlw7e1S3DgA+FyAeXlYH9VDIsxgFgKmK9jB7ABTxgWo8LaqIkCbsR
 tAYZRkL8Owk/N5fU3riOtICC3lV43yyLnFLBvf5nDpoPk29QHNf/Z9Jk=
X-Received: by 2002:adf:e889:0:b0:491:da8f:7276 with SMTP id
 ffacd0b85a97d-4abb2dda221mr64630930f8f.26.1796296317605; 
 Thu, 03 Dec 2026 03:11:57 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:55 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 36/77] target/arm: GICv5 cpuif: Handle PPI injection in
 vPPI pending writes
Date: Thu,  3 Dec 2026 11:10:37 +0000
Message-ID: <20261203111118.1380524-37-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x434.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In this commit we update the logic for writes to the virtual PPI
pending state by the guest using the PPI_CPEND or PPI_SPEND registers
to honour the DVI registers, so that the pending state of the
underlying physical PPI is updated.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 70 ++++++++++++++++++++++++++++++++----
 1 file changed, 64 insertions(+), 6 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 73476dc40bf..2e9528bb2c3 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -820,16 +820,62 @@ static uint64_t gic_ppi_pend_read(CPUARMState *env, const ARMCPRegInfo *ri)
     }
 }
 
+static uint64_t gic_ppi_vpend_to_ppend(CPUARMState *env,
+                                       uint64_t value, int reg)
+{
+    /*
+     * Given a mask of bits which are virtual PPI pending bits being
+     * changed, output the mask of bits which are to be changed in the
+     * physical PPI pending state, by adjusting them for the the timer
+     * PPI redirection.  We require that the input value has already
+     * had the bits masked out for vPPIs that are not direct-injected.
+     */
+    if (reg == 0 && (arm_hcr_el2_eff(env) & (HCR_NV | HCR_NV1)) == HCR_NV) {
+        if (arm_is_secure_below_el3(env)) {
+            /* vPPI 20 is pPPI 30; vPPI 19 is pPPI 27 */
+            if (value & (1 << 20)) {
+                value |= 1 << 30;
+            }
+            if (value & (1 << 19)) {
+                value |= 1 << 27;
+            }
+            value &= ~((1 << 19) | (1 << 20));
+        } else {
+            /* vPPI 26 is pPPI 30; vPPI 28 is pPPI 27 */
+            if (value & (1 << 26)) {
+                value |= 1 << 30;
+            }
+            if (value & (1 << 28)) {
+                value |= 1 << 27;
+            }
+            value &= ~((1 << 26) | (1 << 28));
+        }
+    }
+    return value;
+}
+
 static void gic_ppi_cpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                 uint64_t value)
 {
+    int reg = ri->opc2 & 1;
     /* If ICC_PPI_HMR_EL1[n].HM is 1, PEND bits are RO */
-    uint64_t hm = env->gicv5_cpuif.ppi_hm[ri->opc2 & 1];
+    uint64_t hm = env->gicv5_cpuif.ppi_hm[reg];
     value &= ~hm;
 
     if (gicv5_icv_access(env)) {
-        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
-        env->gicv5_cpuif.ich_ppi_pend[ri->opc2 & 1] &= ~value;
+        uint64_t dvi_mask = gic_virt_dvi_mask(env, reg);
+
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[reg];
+
+        /* Update state for non-injected virtual PPIs */
+        env->gicv5_cpuif.ich_ppi_pend[reg] &= ~(value & ~dvi_mask);
+        /* Update state for injected PPIs */
+        value &= dvi_mask;
+        value = gic_ppi_vpend_to_ppend(env, value, reg);
+        if (value) {
+            env->gicv5_cpuif.ppi_pend[reg] &= ~value;
+            gic_recalc_ppi_hppi(env);
+        }
         gic_recalc_virt_ppi_hppi(env);
     } else {
         uint64_t old = raw_read(env, ri);
@@ -841,13 +887,25 @@ static void gic_ppi_cpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
 static void gic_ppi_spend_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                 uint64_t value)
 {
+    int reg = ri->opc2 & 1;
     /* If ICC_PPI_HMR_EL1[n].HM is 1, PEND bits are RO */
-    uint64_t hm = env->gicv5_cpuif.ppi_hm[ri->opc2 & 1];
+    uint64_t hm = env->gicv5_cpuif.ppi_hm[reg];
     value &= ~hm;
 
     if (gicv5_icv_access(env)) {
-        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
-        env->gicv5_cpuif.ich_ppi_pend[ri->opc2 & 1] |= value;
+        uint64_t dvi_mask = gic_virt_dvi_mask(env, reg);
+
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[reg];
+
+        /* Update state for non-injected virtual PPIs */
+        env->gicv5_cpuif.ich_ppi_pend[reg] |= (value & ~dvi_mask);
+        /* Update state for injected PPIs */
+        value &= dvi_mask;
+        value = gic_ppi_vpend_to_ppend(env, value, reg);
+        if (value) {
+            env->gicv5_cpuif.ppi_pend[reg] |= value;
+            gic_recalc_ppi_hppi(env);
+        }
         gic_recalc_virt_ppi_hppi(env);
     } else {
         uint64_t old = raw_read(env, ri);
-- 
2.43.0


