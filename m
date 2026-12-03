Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5962606A33D
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:38:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=a3tWhleJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4kj-0007gX-8s; Thu, 03 Dec 2026 06:13:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jS-0003yJ-Hp
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:12 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jF-0000Qh-6X
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:07 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bba5e17728so74442445e9.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296315; x=1796901115; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1O/pCGb2VXyt1fOOXu/lZBJYZTz6eFNLVOj0n8WBnUQ=;
 b=a3tWhleJOVMEr71ggsr22TL7Wi+UrLuW7GnNWjY4DLokf68+DhB7OtTmi+nnpP+ryw
 JrtWE45yZzIOdZeBhtlXYYEM3YwDCK9SoVgiu0DY5KgDlksIStQdU6mwusrqXVz5o9H6
 rtVfqpOd9sHIVi8rR2jMlxFltt+V/tmyEcCysUTEIPaA9eKpAFTrcmU22L9xbW/WizqC
 8yvrKPtD22QGdz7qTyNNe44G+twnw/tkMBCnltlij+G1CvYteZYQ50w24CN8hEDiMglB
 WU9C3IKVHpQxvad4oLC07PIbs9+mvCQ8MyXiT7SdkiMaQ55vFoVv6/0XnbuRDt+8nP7l
 6R4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296315; x=1796901115;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=1O/pCGb2VXyt1fOOXu/lZBJYZTz6eFNLVOj0n8WBnUQ=;
 b=upyfvtlHuKi3LOsbgyECth8vAW45bC2Po05N1/qBaUz+A4asj3ITJJHTJ7ygTwonfk
 f36U3fWVewhg8bhwCkq/t8HjIvlaRAtzsaVmbaEu2PpVduen7DrWbmvigYBfLGwbp34j
 60DA+GzOxt849pMVs7Y6/QZrXdOIacd0ma0rwe4fg7Fd0jBM4qH24N4b4JuS5HDHMhV2
 evzfBck65bY5rVGEv0lDV8cjNObQ8gwSmkQz/3I1He0JROv8t4ZAcAft/AAiaKGCN2pS
 rQ0ZxQyo6MlEur8vJhZ0CgJlv5WEkn/OwdA4K/8EG/J1Tc2zHZ6yVWus3ZRBpLw7g/y5
 /ZBQ==
X-Gm-Message-State: APuU4Z85TeRLfM7nrVOEGkZJi1QUm8TbP0xqKAEtX/gOwLhjNv+bN5C6
 G61tt4ff2PipCS+6M76TydcPyphJy1nafOSXf1kj7yePegAKdjoywIIk0raaYBvWSxrKjVu7i3g
 Bdvrx
X-Gm-Gg: AZFdTZfi806ZJJoC2LwkcNHfced7vE+HteIAwyQy5Oh7vUfi/zZc7cb4N5iZq1Ww2rT
 3lqryOLVWNccwFwW3L6PN3dA1qJ0+ly/cyqqhtW4s8CP0uAvS8X02ya9gi7h58oWDfaol7mrKmO
 /aqlspvtSOYCBEHv//SaNLQO0JdjasQPtu8aLZQTWwKvazWjavrKYcdY6phWUDeODHDowdBKB2r
 qNPDqktqZ67xTLBCumo8TqyuoL7kxgw+uaS8TANhl0eLP+JkL73BEODRqkopecy0kTDYRe5b4aK
 xqLxccf9G+0+XvmJW8VKw+r7S0EU1iWc+Imk5EEGpqKN/DCqMThrRfO2BzgY7hLAP0bkdvLWs4x
 RPJ0ys8fubm6Z7JtPQ+XiNoHTg7qmDjeEo75dih77HEL3GlTyUIo1UQPLwXEjYbrdZm+GGjaniU
 aLimX7slHBPZAFnJTXLzqA0tc/v9w8WCJ8xlYU8tvjVEMCQ5YPAhNqqaW8iLDURHY+sDLaZenO1
 6ImbOj0g1jx2bMRUgKM5EtShryGp2YGtWu7ND/aHw4o5afppTwguepSdLteXdiPLqiwZMvGn2JK
 cHgeVLUqRb1SPdGGmMlk2wz6AVZ5bkrL93UqqIkVnLdJMU2Tk4YlBKf9/6gVmfvqTTmD7yDhEbs
 WTZzVzxpK7ch85IQy/ftzJJvO/LQ2RViG8v8=
X-Received: by 2002:a05:600c:4e0d:b0:4ab:e27d:e241 with SMTP id
 5b1f17b1804b1-4bb88922c6amr780874575e9.15.1796296315524; 
 Thu, 03 Dec 2026 03:11:55 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:54 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 35/77] target/arm: GICv5 cpuif: Handle PPI injection in
 vPPI pending reads
Date: Thu,  3 Dec 2026 11:10:36 +0000
Message-ID: <20261203111118.1380524-36-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32e.google.com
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

The GICv5 cpuif allows the hypervisor to configure PPIs to be
directly injected into a VM.  Setting the appropriate bit in
ICH_PPI_DVIR<n>_EL2 causes that physical PPI to appear as a virtual
PPI in the virtual interrupt domain.

Directly injected PPIs mostly behave like true virtual PPIs; the
exception is that their pending state tracks the pending state of the
underlying physical PPI, and guest operations that read or update the
pending state work on the physical PPI's pending state.  (Hypervisor
operations via ICH_PPI_PENDR<n>_EL2 are not changed, and don't work
with the physical PPI pending state.)

The complication here is that when nested virtualization is active
the EL1 timer PPIs must be redirected so that they appear with
different virtual PPI IDs from their physical PPI IDs.  All other
injection is a simple 1:1 mapping with a physical PPI always
injecting to the virtual PPI with the same ID.

In this commit we update the places which read the pending state
of virtual PPIs to honour the DVI bits and report the pending
state of the underlying direct-injected PPI.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 99 +++++++++++++++++++++++++++++++++++-
 1 file changed, 97 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 6fd3efc2880..73476dc40bf 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -192,6 +192,101 @@ static GICv5Domain gicv5_domain_for_insn(CPUARMState *env,
     return gicv5_current_phys_domain(env);
 }
 
+static uint64_t gic_virt_dvi_mask(CPUARMState *env, int reg)
+{
+    /*
+     * Return the mask of bits of virtual PPIs which are being direct
+     * injected. 'reg' is which of the two ICH_PPI_DVIR<n>_EL2 regs we
+     * are dealing with.
+     *
+     * The complexity here comes from the requirement when doing
+     * nested virtualization to redirect injected EL1 timer PPIs so
+     * that they appear with the PPI numbers that the inner hypervisor
+     * expects (see R_GYGNW).
+     *
+     * Note that the ICH_PPI_DVIRn bits correspond to physical PPIs;
+     * the ICH_PPI_HVIRn bits correspond to virtual PPIs.
+     */
+    uint64_t dvi_mask = env->gicv5_cpuif.ich_ppi_dvi[reg];
+
+    if (reg == 0 &&
+        (arm_hcr_el2_eff(env) & (HCR_NV | HCR_NV1)) == HCR_NV) {
+        if (arm_is_secure_below_el3(env)) {
+            /*
+             * If we are injecting phys PPI 30, it appears as virtual
+             * PPI 20; phys PPI 27 appears as virtual PPI 19.  Note
+             * that if we are not injecting the phys PPI 30/27 then
+             * the guest is allowed to configure phys PPI 20 to
+             * direct-inject to virt PPI 20 if it likes.
+             */
+            if (extract64(dvi_mask, 30, 1)) {
+                dvi_mask |= 1 << 20;
+            }
+            if (extract64(dvi_mask, 27, 1)) {
+                dvi_mask |= 1 << 19;
+            }
+        } else {
+            /* phys PPI 30 -> vPPI 26; phys PPI 27 -> vPPI 28 */
+            if (extract64(dvi_mask, 30, 1)) {
+                dvi_mask |= 1 << 26;
+            }
+            if (extract64(dvi_mask, 27, 1)) {
+                dvi_mask |= 1 << 28;
+            }
+        }
+        /* We aren't direct injecting to virtual PPIs 30 or 27 */
+        dvi_mask &= ~((1 << 30) | (1 << 27));
+    }
+
+    /*
+     * Now we've converted dvi_mask to virtual PPIs, fold in
+     * ICH_PPI_HVIR<n>_EL2: if the vPPI is hidden it can't be
+     * direct-injected to.
+     */
+    dvi_mask &= ~env->gicv5_cpuif.ich_ppi_hvi[reg];
+    return dvi_mask;
+}
+
+static uint64_t gic_virt_ppi_pending(CPUARMState *env, int reg)
+{
+    /*
+     * Return the pending state of the virtual PPIs; this is the
+     * combination of the ICH_PPI_PENDR<n>_EL2 state and the pending
+     * state of the physical PPIs which are being direct-injected.
+     */
+    uint64_t dvi_pend = env->gicv5_cpuif.ppi_pend[reg];
+    uint64_t ppi_dvi = env->gicv5_cpuif.ich_ppi_dvi[reg];
+    uint64_t dvi_mask = gic_virt_dvi_mask(env, reg);
+
+    if (reg == 0 &&
+        (arm_hcr_el2_eff(env) & (HCR_NV | HCR_NV1)) == HCR_NV) {
+        if (arm_is_secure_below_el3(env)) {
+            /* 30 -> 20 and 27 -> 19 */
+            if (extract64(ppi_dvi, 30, 1)) {
+                dvi_pend = deposit64(dvi_pend, 20, 1,
+                                     extract64(dvi_pend, 30, 1));
+            }
+            if (extract64(ppi_dvi, 27, 1)) {
+                dvi_pend = deposit64(dvi_pend, 19, 1,
+                                     extract64(dvi_pend, 27, 1));
+            }
+        } else {
+            /* 30 -> 26 and 27 -> 28 */
+            if (extract64(ppi_dvi, 30, 1)) {
+                dvi_pend = deposit64(dvi_pend, 26, 1,
+                                     extract64(dvi_pend, 30, 1));
+            }
+            if (extract64(ppi_dvi, 27, 1)) {
+                dvi_pend = deposit64(dvi_pend, 28, 1,
+                                     extract64(dvi_pend, 27, 1));
+            }
+        }
+        dvi_pend &= ~((1 << 30) | (1 << 27));
+    }
+    dvi_pend &= dvi_mask;
+    return (env->gicv5_cpuif.ich_ppi_pend[reg] & ~dvi_mask) | dvi_pend;
+}
+
 static uint64_t gic_running_prio(CPUARMState *env, GICv5Domain domain)
 {
     /*
@@ -461,7 +556,7 @@ static void gic_recalc_virt_ppi_hppi(CPUARMState *env)
 
     for (int i = 0; i < ARRAY_SIZE(env->gicv5_cpuif.ich_ppi_active); i++) {
         uint64_t en_pend_nact = env->gicv5_cpuif.ich_ppi_enable[i] &
-            env->gicv5_cpuif.ich_ppi_pend[i] &
+            gic_virt_ppi_pending(env, i) &
             ~env->gicv5_cpuif.ich_ppi_active[i];
 
         while (en_pend_nact) {
@@ -716,7 +811,7 @@ static void gic_ppi_sactive_write(CPUARMState *env, const ARMCPRegInfo *ri,
 static uint64_t gic_ppi_pend_read(CPUARMState *env, const ARMCPRegInfo *ri)
 {
     if (gicv5_icv_access(env)) {
-        uint64_t value = env->gicv5_cpuif.ich_ppi_pend[ri->opc2 & 1];
+        uint64_t value = gic_virt_ppi_pending(env, ri->opc2 & 1);
 
         value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
         return value;
-- 
2.43.0


