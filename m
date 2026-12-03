Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BAAB606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pH5wykD0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4li-0001I6-Ec; Thu, 03 Dec 2026 06:14:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4je-00045q-H8
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:27 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jU-00010d-8o
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:21 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58cfeso3444796f8f.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296320; x=1796901120; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=o66LKLnpFg+aahUR21gBYtefEoxzipqsrgoyS4MSFaM=;
 b=pH5wykD0VrPzR2Q0ZtYqEEU5u9mngbX9CH8AY3rNluVStsY6CiVxyj2bygqiDBFgKA
 zRRVJyADubK/uXVR3QauU20Ob6834jwRbETN8ZeqkfCj+HwmzvzkCulL1ebNBhVVGnpu
 gdiiVdQGBgRGw9aqgmqeoT7U0g/o5NxCSSCEdQv4i3iR06i1z5JzbonSX3J8JBDEgbbh
 4oTiDxHTgqTb4geUJpPs70s1ZUCPZ7ILAo26gklYFOlsixx63J89q4F2y6sdYZKA3IJw
 7lbVLyxgs4vMIn9nkoTNxfRAPg5e5YQD6a6NhigSl8wDzYq864xG6zNjGIOOYBjZtrkK
 IE6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296320; x=1796901120;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=o66LKLnpFg+aahUR21gBYtefEoxzipqsrgoyS4MSFaM=;
 b=GB7ccdbhgmEYmK4VeJ8i7iMCznIIFmeBXXLOICkOeRMlsq+JAow2uKXX1rbSSQx95g
 4rp4kx2NP27p9CNEm9AySGFzCMN0lsSwbskmoZ5ulwARvZ5NDssa3rgiLa76jpXyIOFs
 ibJNl4khHOegMe5bDw0aEqKW+MH3PrIhP3oblQVk2sZwVFEFVrhrKlz99Gd8A31CyE5v
 cXjzM3EkNDvfVlriwQS70GHTAApyRcyRgxKDfIElf9I+1/vLG1Y/3IWA1ZBGUaEe7WaT
 D5tjPYH2GaO4fXPHMYKH5GPEA25d461mJoUjS5CAybwSnQ70aMYDcYhUVWh0eXgVYRCL
 WaOw==
X-Gm-Message-State: APuU4Z9LCFmKE+ads+IiZj6tOMNncG6JWZCJar4Uz3P+kLNoNNiQZ9Ev
 Yau6DSfisz55siPQyUz/qcDjVbeliUbvEE1qKGq9XrM4IABWI5pk5sdIM8Qn0P9E7m4q/1G7GUn
 Ghhqg
X-Gm-Gg: AZFdTZdoXggQl2/yF6IWrtj5/lBC7Z8DLg6C+rXChgFfdJhBAyRKT41Tr2Pwbr6eyvF
 oIC4UT5e08+bFHxxpaAL0XMGvQDOS3mlba7y4HFiw1PXihhQ7Uz4Z0HcKcCOzkGQzfRjTpYeWvi
 fThPHGPhPO9ZR+bO9JXtrVBbq7CZfkUQUBuJBXvbyGpszd0pyBzly3Gb1VTSTHJ8xia7IMma4N+
 pE8ZO++d4JoJzdl2yD3k/QsH+7BeX3sICmI3vOvwDITZ2i/x+dNUiiQkHy02jf95ecRC+utTH8K
 vnwcRwFO0Ew8pmgxDNekCzGGIfolp8k8ILKKr35llPAXYAfGYLmhjL+atdiuqlOqA0erpVVB5Sy
 hiotlIp8aB00J+ZAy9R7ftvMbZugH7Gn7WZL0npsaDGdBwk3sZwdwGVx7mM3JMrAm6qwid51XzP
 hYBMrzPr/ku30gWcZsaXs7e3mogior8aOjhUhcrl2RUkPm5d0u001e1hW79HzEyNWhA8CA/Pjv6
 JS04ZLm8C0TzL/0fRDCWMSNPtMWj2Ah5IuFIHQFV6/lAA3k4iGb4H4MIuT3OJyqzGLRLR6HNUUh
 h5rq0346Vo5QNl3zkH6S/9Xly0Q/zZwIiuIXH+LAWduSvwj6f0dW25iBiSBm7xH91yBc6IOVF0n
 G7PTCRd46DYeObxGKuwuo/OW8I3LAqGGA/w==
X-Received: by 2002:a5d:5888:0:b0:4a9:4dfa:c151 with SMTP id
 ffacd0b85a97d-4abb683b6c2mr76730890f8f.26.1796296319998; 
 Thu, 03 Dec 2026 03:11:59 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:58 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 38/77] target/arm: GICv5 cpuif: Update on HCR_EL2.{NV,
 NV1} and SCR_EL3.NS changes
Date: Thu,  3 Dec 2026 11:10:39 +0000
Message-ID: <20261203111118.1380524-39-peter.maydell@linaro.org>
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
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When HCR_EL2.{NV,NV1} or SCR_EL3.NS change, this can affect how
direct injection of timer PPIs is handled, which in turn can
potentially affect what the highest priority virtual pending PPI is.
Since the virtual HPPI can be read from EL2 or EL3, we need to
arrange that changes to these bits trigger a GICv5 recalculation.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/internals.h       |  9 +++++++++
 target/arm/gicv5-stubs.c     |  8 ++++++++
 target/arm/helper.c          | 23 ++++++++++++++++++-----
 target/arm/tcg/gicv5-cpuif.c | 18 ++++++++++++++++++
 4 files changed, 53 insertions(+), 5 deletions(-)

diff --git a/target/arm/internals.h b/target/arm/internals.h
index 033d6d66da3..42107b9470d 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -1912,6 +1912,15 @@ void define_gicv5_cpuif_regs(ARMCPU *cpu);
  */
 void gicv5_update_ppi_state(CPUARMState *env, int ppi, bool level);
 
+/*
+ * Tell the GICv5 when HCR_EL2.{NV,NV1} change. Does nothing if GICv5 not
+ * present.
+ */
+void gicv5_update_on_hcr_nv_change(CPUARMState *env);
+
+/* Tell the GICv5 when SCR_EL3.NS changes. Does nothing if GICv5 not present */
+void gicv5_update_on_scr_ns_change(CPUARMState *env);
+
 /* Effective value of MDCR_EL2 */
 static inline uint64_t arm_mdcr_el2_eff(CPUARMState *env)
 {
diff --git a/target/arm/gicv5-stubs.c b/target/arm/gicv5-stubs.c
index 845626d7c6b..b8c926744cb 100644
--- a/target/arm/gicv5-stubs.c
+++ b/target/arm/gicv5-stubs.c
@@ -15,3 +15,11 @@ void define_gicv5_cpuif_regs(ARMCPU *cpu)
 void gicv5_update_ppi_state(CPUARMState *env, int ppi, bool level)
 {
 }
+
+void gicv5_update_on_hcr_nv_change(CPUARMState *env)
+{
+}
+
+void gicv5_update_on_scr_ns_change(CPUARMState *env)
+{
+}
diff --git a/target/arm/helper.c b/target/arm/helper.c
index f413b15eb74..791f7c9cd62 100644
--- a/target/arm/helper.c
+++ b/target/arm/helper.c
@@ -1016,6 +1016,12 @@ static void scr_write(CPUARMState *env, const ARMCPRegInfo *ri, uint64_t value)
                                            ARMMMUIdxBit_E2 |
                                            ARMMMUIdxBit_E2_GCS));
     }
+    /* The GICv5 cpuif needs to know if SCR_EL3.NS changes */
+#ifndef CONFIG_USER_ONLY
+    if (changed & SCR_NS) {
+        gicv5_update_on_scr_ns_change(env);
+    }
+#endif
 }
 
 static void scr_reset(CPUARMState *env, const ARMCPRegInfo *ri)
@@ -3873,7 +3879,7 @@ static const ARMCPRegInfo v8_aa32_el1_reginfo[] = {
 static void do_hcr_write(CPUARMState *env, uint64_t value, uint64_t valid_mask)
 {
     ARMCPU *cpu = env_archcpu(env);
-    bool hcr_change_timer;
+    uint64_t changed;
 
     if (arm_feature(env, ARM_FEATURE_V8)) {
         valid_mask |= MAKE_64BIT_MASK(0, 34);  /* ARMv8.0 */
@@ -3952,6 +3958,8 @@ static void do_hcr_write(CPUARMState *env, uint64_t value, uint64_t valid_mask)
         }
     }
 
+    changed = env->cp15.hcr_el2 ^ value;
+
     /*
      * These bits change the MMU setup:
      * HCR_VM enables stage 2 translation
@@ -3961,16 +3969,21 @@ static void do_hcr_write(CPUARMState *env, uint64_t value, uint64_t valid_mask)
      * HCR_FWB changes the interpretation of stage2 descriptor bits
      * HCR_NV and HCR_NV1 affect interpretation of descriptor bits
      */
-    if ((env->cp15.hcr_el2 ^ value) &
+    if (changed &
         (HCR_VM | HCR_PTW | HCR_DC | HCR_DCT | HCR_FWB | HCR_NV | HCR_NV1)) {
         tlb_flush(CPU(cpu));
     }
-    hcr_change_timer = (env->cp15.hcr_el2 ^ value) &
-                       (HCR_E2H | HCR_TGE);
 
     /* update */
     env->cp15.hcr_el2 = value;
 
+    /* If HCR_EL2.{NV,NV1} change we must inform the GICv5 cpuif */
+#ifndef CONFIG_USER_ONLY
+    if (changed & (HCR_NV | HCR_NV1)) {
+        gicv5_update_on_hcr_nv_change(env);
+    }
+#endif
+
     /*
      * Updates to VI and VF require us to update the status of
      * virtual interrupts, which are the logical OR of these bits
@@ -3990,7 +4003,7 @@ static void do_hcr_write(CPUARMState *env, uint64_t value, uint64_t valid_mask)
         arm_cpu_update_vinmi(cpu);
         arm_cpu_update_vfnmi(cpu);
     }
-    if (hcr_change_timer) {
+    if (changed & (HCR_E2H | HCR_TGE)) {
 #ifndef CONFIG_USER_ONLY
         gt_recalc_timer(cpu, GTIMER_PHYS);
 #endif
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 6b667b5729f..dd40a0c23b6 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -634,6 +634,24 @@ void gicv5_update_ppi_state(CPUARMState *env, int ppi, bool level)
     }
 }
 
+void gicv5_update_on_hcr_nv_change(CPUARMState *env)
+{
+    /* HCR_EL2.{NV,NV1} changed, which affects DVI timer PPI remapping */
+    if (!cpu_isar_feature(aa64_gcie, env_archcpu(env))) {
+        return;
+    }
+    gic_recalc_virt_ppi_hppi(env);
+}
+
+void gicv5_update_on_scr_ns_change(CPUARMState *env)
+{
+    /* SCR_EL3.NS changed, which affects DVI timer PPI remapping */
+    if (!cpu_isar_feature(aa64_gcie, env_archcpu(env))) {
+        return;
+    }
+    gic_recalc_virt_ppi_hppi(env);
+}
+
 static void gic_cddis_write(CPUARMState *env, const ARMCPRegInfo *ri,
                             uint64_t value)
 {
-- 
2.43.0


