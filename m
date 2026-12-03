Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D466B606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:12:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kzMe/LMV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4jF-0003uY-FQ; Thu, 03 Dec 2026 06:11:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4is-0003b9-Lh
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:38 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0007iD-BV
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:34 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bb85e07aadso171389195e9.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296284; x=1796901084; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wHFSUPhPbmVccLRPXLyAa4BImNRbBX1g9lh3mR0Hggc=;
 b=kzMe/LMVvjW05IePABd8Pwuv2Uq5UYjnjgZ8Xg1pKDKF/uOFjfy7j9NQuIEHla8cMu
 0NKIQiogkTGgwYW+uARaPCxB8V6o8aqMh55/c6bQif8rQSbx9t2TOtrp5EEgmhtcFPqv
 ULP2IA+rQlNJEZHRIAU2htumYlZcUo+YO9Qa4WPo+uzcCsgqWJDN0eh9RKjL3eGDTxRz
 3VfMaRWKE5ANeDLx6aJZ4QAscUuYKDSzQ10TcQgg4s8DNgoJn4wM2A7W+1iz53uA58hD
 WKVeytBwZVUyHbYUmE3LCiogSeTWZzzvCW639dzirfYjZFBF5whcwHpmCdI9H4LoBLR+
 /1ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296284; x=1796901084;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wHFSUPhPbmVccLRPXLyAa4BImNRbBX1g9lh3mR0Hggc=;
 b=q0ISXRgU7XP3XZn7xxuAsgjmvWbDirGVnttdRDhQXW8g+M1wzUEtS87/BR/f797JmG
 P8CfegzC7wu2vI2+4ondEQw/oy+bLZkyMCvuSiT2fJL0LLKUS8k3SIGcJvBigcrIz1PM
 WJAN59no/wnLMXEV2RX2njYXeBp3wY8VCYWuwibcnelOcZA/yp4Ph1o4Q7rmOF2KPTKm
 dkSV5jrnIMhm4OsxYUnhEU7Ss6+nXrK4AW6mDminaFekLncpnDC3tXVUWQVNQ8kzPLMZ
 oKKs83fhPKeZwlyAp1W6Td/1cgVO2CNGf6B3qu++MZZKe9mVdQdyAdnUPHRMLUmUo8z3
 4h9w==
X-Gm-Message-State: APuU4Z89umhCzo8MXNVwcS5R6+nNb2vmGOyMcIV9FNvpWRHnH1IJQyez
 LvcIt1rl3VwjOXJiy810Ykge4Up2UV2d40DEJwr/YMe0kGoCpuVkdFK9Z/oF0nt+qqfKe/j1FUU
 HKMvu
X-Gm-Gg: AZFdTZfbRd/88j+WylEd9Ku+rio2XZnTxP5X9wcjDy1JCIjNhVo/2kuNdh3bKRrSrkT
 Gg6GD8sxvZFdcszdlxcGTQiy9R73SfkrW4SVorDjLrBXh8RIcw6anz665jJlJh/Cr63oEkDhcS3
 r6bBnCBgmo81kXsaRfjnVW76/qdjTXxoNxsF5eUom9ZaVhNq4B8lGNZ0ZsYOeIb094nxn+VDOJi
 GpSImkNhReDCYmwIb66wvoB9+olEcUrzSBbku4dGOYKHIXt8V2eEdketUEXSw1eZB40MO3yd6JF
 vDEwPTDl30daWPGZDETb1ZYjK5fL4+chXtZQnTAKfMFDk1Hy2yYS3uT90Ilou52rBJVMA/wXDW6
 tZtrI1IOwVxjHruD0kJxEgsqssvtppZUYrEL14BomF+qZMDEs5VxUVsLJg1dHVL9Wepy1bI89mK
 In3Jg7Xbh6ISG3sKTAPd4e0GWpX0Mff4oa6o2LF53niHRzx5Z3Rm2qZAroZ23MDXveFuJ5GsvsJ
 fyuVbXXiIa2Wdaj4LVcc7FZsSstyFR94p2fZc8nybCdqFtud7wpvC8UnWZyLxQ9qL3U9xy6oM1L
 wK1rW/6JiUFjujHVcIA9xXhJtWTHWAkzsU2/iBPOP91tzD6ojqYu/T3klae8wDDVFhbT1PhLQWY
 4WoPCevPhMs9MmltuRrsxDrY6lPZSSQ6hrmPrijIjM/y/jolL3pJZPdk=
X-Received: by 2002:a05:600c:5395:b0:4b1:4017:c4f4 with SMTP id
 5b1f17b1804b1-4bb8880ca2fmr831083745e9.20.1796296283606; 
 Thu, 03 Dec 2026 03:11:23 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:22 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 04/77] target/arm: GICv5 cpuif: Implement ICH_APR_EL2
Date: Thu,  3 Dec 2026 11:10:05 +0000
Message-ID: <20261203111118.1380524-5-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32a.google.com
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

Implement the ICH_APR_EL2 register.  This is part of the hypervisor
control register interface, and is the hypervisor-facing access to
the state which holds the guest's its active priority register.

The only slightly non-straightforward part of this is that because
the GICv5 allows a hypervisor to give its guest a GICv3-compatible
virtual CPU interface, this register has to UNDEF to the inner guest
when legacy-vcpu operation is enabled.  We don't implement
GCIE_LEGACY in QEMU yet, but since we expect to do so in future, the
handling for this is implemented here.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpu.h             |  2 ++
 target/arm/tcg/gicv5-cpuif.c | 44 ++++++++++++++++++++++++++++++++++++
 2 files changed, 46 insertions(+)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index b2f393f5018..5985e0a86e1 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -596,6 +596,8 @@ typedef struct CPUArchState {
 
         /* Cached highest-priority pending PPI for each domain */
         GICv5PendingIrq ppi_hppi[NUM_GICV5_DOMAINS];
+
+        uint64_t ich_apr_el2;
     } gicv5_cpuif;
 
     struct {
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 46039fe4a4c..a9308d8b2eb 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -90,6 +90,15 @@ static GICv5Common *gicv5_get_gic(CPUARMState *env)
     return env->gicv5.gicv5state;
 }
 
+/*
+ * Return true if GIC virtual interface legacy operation is enabled.
+ * We don't currently implement FEAT_GCIE_LEGACY.
+ */
+static bool gicv5_legacy_enabled(CPUARMState *env)
+{
+    return false;
+}
+
 static GICv5Domain gicv5_logical_domain(CPUARMState *env)
 {
     /*
@@ -696,6 +705,34 @@ static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
     }
 }
 
+static CPAccessResult access_gicv5_ich_reg(CPUARMState *env,
+                                           const ARMCPRegInfo *ri,
+                                           bool isread)
+{
+    /*
+     * accessfn for GICv5 ICH regs. The NV behaviour here is a little
+     * different from usual because of the optional legacy GIC feature.
+     *
+     * At EL1, if GCIE_LEGACY is disabled or not implemented, these
+     * behave like normal EL2 registers, which is that they redirect
+     * to memory if NV2 is enabled and trap to EL2 if not.  If legacy
+     * operation is enabled, these registers must UNDEF to EL1
+     * (because from the inner guest's point of view it has a GICv3
+     * and this sysreg doesn't exist).
+     *
+     * The UNDEF at EL1 when NV==0 is handled already because of the
+     * .access = PL2_RW setting on the cpreg.
+     */
+    if (arm_current_el(env) == 1 && gicv5_legacy_enabled(env)) {
+        return CP_ACCESS_UNDEFINED;
+    }
+    /*
+     * continue to either redirect-to-memory, trap-to-EL2 or (if
+     * current EL is 2 or 3) access the register
+     */
+    return CP_ACCESS_OK;
+}
+
 static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
     /*
      * Barrier: wait until the effects of a cpuif system register
@@ -893,6 +930,13 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .writefn = gic_icc_pcr_el1_write,
         .resetfn = gic_icc_pcr_el1_reset,
     },
+    {   .name = "ICH_APR_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 8, .opc2 = 4,
+        .access = PL2_RW, .type = ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb00,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_apr_el2),
+    },
 };
 
 void define_gicv5_cpuif_regs(ARMCPU *cpu)
-- 
2.43.0


