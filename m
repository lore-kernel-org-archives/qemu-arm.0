Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6195606A330
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:42:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=B/YPIoyO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4jF-0003tX-5M; Thu, 03 Dec 2026 06:11:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iq-0003YR-PI
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:32 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0007nn-5r
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:32 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4a35ac4475dso100055645e9.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296285; x=1796901085; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=03vetp2Akzd5l1mOf0/IVLTx/mBPgE2YQA/SPdMt0HI=;
 b=B/YPIoyO71Kcdv+6yw0404SpaUeTgQnoIo5h3ovhMYGVSTUnW83O7DQwpUR2CV9ibU
 qrZQZndzySyG+/xWQBPvMfaKFZHvaQnQC6qPtKljCpcT6FlhlxtwQbcJXLWwGTELFRzq
 wFwgfYazWfVnMTmWRmHVUgMXMa2zG/C472Qag8XXI6RuMHIiwU9D6cp7d0+bwkyBNbgA
 mF0+p0tFues2tU5ohTWk/0HVGce7rWHHF2F/YMDNl1Q93hDRbCCohQzBmY8Kr1WISGR4
 rQ/2vNuJxQCXvbrHaldKjh9Pm10NquKTdRrUqRJGePTd3XIU0MCZNFqaJ/ktgUUj4nUW
 HLnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296285; x=1796901085;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=03vetp2Akzd5l1mOf0/IVLTx/mBPgE2YQA/SPdMt0HI=;
 b=I+aPdXCrv3X5a65IV3RyT92oT2ewQ76cfL8qNrjbirM8Bl8cUkn+NHflMzl4d2rdiZ
 BRBh7f5ci5jdaqG7NjU6fan6VzCPKQpiEhBXiwtV/w+rFWym8EMphYfMJxmhX4TKf/XM
 hujtb1YxeRc5phQQQvJlRPZv+RdX5HRG0KmlX0w9oLxB1avN8I60ZeJBxwYzwsYbAXTQ
 GD3VruFhtRcvosaJpIHvv1e6JLpC2PiE8vqRx+PJntyInmifePHZu8PVsnq/4/k8OiFs
 cc1Oa4lYv6Y980ZfsJgLEJvGSEDZrH7rRfgO7XgIxd2/uVFflzp7z+bnfYCgeGn14Qhf
 ApeQ==
X-Gm-Message-State: APuU4Z/1dZ3WRVBrt3//W8QwidGvhD7++jw3iAr7vN/xNa8dPbAaNpLI
 XUDyOJxs8KSzezLkd60f55xTOUZnwsXqyyleMLf1nLPAD3YC/MWjIgAMTj8QVZokS2lUE7e+0+s
 Ax455
X-Gm-Gg: AZFdTZfuEPhprfwQ5reYjCnGNnbz4YbYEWC2fsYG6l6o38MWgFdeSypByy12gbuCOrV
 16nUe27hd5gosQmS6mC8K3olKTBwG8IZ1t2YDZY8NueuvGOIdPodRqS1QT7Obcf4MTqIaXMyXr9
 teAjzmyrKgcvfpwr2f9M23PfildK3NFps7/7joBCr7cD3CQXifjXhH1qjUKZp8d20NkdEXAG5SX
 eg2WGG/Y2prMN7EGWnG6qoOcmKHIQZ06SVPwHcmQaRQVzUrdl3aPRAXAM0Hn34dZRMqAh1akVCQ
 ZYASGg5qjJvF5+kWHGlo6mKJKEzf9rHWdz5Db0fG6v+RY70z/i94Fq0qF2g00fEuiCWGs7Fgujw
 VRGF9IEysYf5bNWsZlnhJe3hNE9Em9VIkmNrLE5jvAtK4VQ86q9A3NpoILlH0TfnGjqL/HVKcmQ
 dYNzo+XHRdVNlDoE99h6xWdEq3hzkl2Fuuc098DavZfxGh1vOFsCOCZGPRS6vO7t9rsKsHmh3n9
 wM3S/mwjTjjM/ffFf5oMozLeQuIhiksIZV/LgnUEIFVvXrybWjr6FmzMF2KNUJPhDPqcjWYOUyE
 CXsI44WFUTN3fgH76wbr8J+LIAwVWsurrYGku7tG8f2TVnQrejKKas9OGXH78BN6sJ7BVjZ2lcM
 HoAOrxNX8jeY/ZrURb+RIfOYtA8pm1N3SJX0=
X-Received: by 2002:a05:600c:4e0b:b0:4bb:68f1:5bc0 with SMTP id
 5b1f17b1804b1-4bb88920967mr856690195e9.33.1796296284535; 
 Thu, 03 Dec 2026 03:11:24 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:23 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 05/77] target/arm: GICv5 cpuif: Implement ICH_PPI_{ENABLE,
 PEND, ACTIVE} regs
Date: Thu,  3 Dec 2026 11:10:06 +0000
Message-ID: <20261203111118.1380524-6-peter.maydell@linaro.org>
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
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the ICH_PPI_ENABLERn_EL2, ICH_PPI_PENDRn_EL2 and
ICH_PPI_ACTIVERn_EL2 registers.  These are the hypervisor interface
to the underlying state of its guest's PPI interrupts.  Unlike the
ICC PPI registers, these don't have set and clear register pairs.

We mark these as ARM_CP_IO and give them a writefn, even though right
now the only thing the writefn does is a raw_write to the underlying
CPU struct field, because eventually hypervisor writes to these
registers will need to trigger recalculation of the highest priority
pending PPI and possible signalling of VIRQ.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpu.h             |  3 ++
 target/arm/tcg/gicv5-cpuif.c | 64 ++++++++++++++++++++++++++++++++++++
 2 files changed, 67 insertions(+)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 5985e0a86e1..fc919deeaa3 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -598,6 +598,9 @@ typedef struct CPUArchState {
         GICv5PendingIrq ppi_hppi[NUM_GICV5_DOMAINS];
 
         uint64_t ich_apr_el2;
+        uint64_t ich_ppi_active[GICV5_NUM_PPIS / 64];
+        uint64_t ich_ppi_pend[GICV5_NUM_PPIS / 64];
+        uint64_t ich_ppi_enable[GICV5_NUM_PPIS / 64];
     } gicv5_cpuif;
 
     struct {
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index a9308d8b2eb..2f9da181d58 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -463,6 +463,24 @@ static void gic_ppi_priority_write(CPUARMState *env, const ARMCPRegInfo *ri,
     gic_recalc_ppi_hppi(env);
 }
 
+static void gic_ich_ppi_enable_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                     uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
+static void gic_ich_ppi_pend_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                   uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
+static void gic_ich_ppi_active_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                     uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
 /*
  * ICC_APR_EL1 is banked and reads/writes as the version for the
  * current logical interrupt domain.
@@ -937,6 +955,52 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .accessfn = access_gicv5_ich_reg,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_apr_el2),
     },
+    {   .name = "ICH_PPI_ENABLER0_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 2,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb50,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_enable[0]),
+        .writefn = gic_ich_ppi_enable_write,
+    },
+    {   .name = "ICH_PPI_ENABLER1_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 3,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb58,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_enable[1]),
+        .writefn = gic_ich_ppi_enable_write,
+    },
+    {   .name = "ICH_PPI_PENDR0_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 4,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_pend[0]),
+        .writefn = gic_ich_ppi_pend_write,
+    },
+    {   .name = "ICH_PPI_PENDR1_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 5,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_pend[1]),
+        .writefn = gic_ich_ppi_pend_write,
+    },
+    {   .name = "ICH_PPI_ACTIVER0_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 6,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb30,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_active[0]),
+        .writefn = gic_ich_ppi_active_write,
+    },
+    {   .name = "ICH_PPI_ACTIVER1_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 10, .opc2 = 7,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb38,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_active[1]),
+        .writefn = gic_ich_ppi_active_write,
+    },
 };
 
 void define_gicv5_cpuif_regs(ARMCPU *cpu)
-- 
2.43.0


