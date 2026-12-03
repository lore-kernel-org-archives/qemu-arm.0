Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9854E606BE81
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=m073s0q8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mO-00050q-RX; Thu, 03 Dec 2026 06:15:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j8-0003lj-Bl
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:50 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j4-0008DP-S2
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:49 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so147738585e9.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296305; x=1796901105; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XORtDQLa1bDKuLALn1wbxZnBqz9Rddcn/4wBpqPyasU=;
 b=m073s0q8IM8vVMt2E3OmVFStiahbd4a52TujJFFzBdDaMYkzIhksWmViRaMEDpjtd0
 31hk1yw4jtMvGDg5TnYLVWBSH+FOF/MliwbTcHe7adnwQ+zXFa9YFTXN3ZZhF5kvduo9
 qrqIP1CkdU2+8F+lpXnzTMVVBJIZ/I24qsHkb5x5L2Oy6h4n35i4Qiy0iZjW7Bx5QmxE
 OX/llsFxORS2Amzu1Kncj61Sm8jF6r3DVph7tVKMtrLCdDhtvbhgQkLTQxLdmFshTMQS
 9awJO5Qvz5c0SOdR5XK0TPKnZfa/8tnLVXJtm0Ni1j4NQW/ULIlr+wRvMx/1MblqqI11
 3NrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296305; x=1796901105;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XORtDQLa1bDKuLALn1wbxZnBqz9Rddcn/4wBpqPyasU=;
 b=a2x4b2GjbcAIi1yAb78Ip9Z4eWKLZGkQ1F53SpNut2FP7TOzrX0cDQdgXP8NgMt3IB
 FVnCO/r4+E6MB+Cu+VAF2hRsRnU7ZDamczAStwW9XVDqq3BxUraobn+n4dnefleGmbqB
 oxB9ztBPsIkcRute5AA/xpVXCGcSRxhRSoLns6qR9O75dHA3ddT8Eqthno/HnHkq7CyK
 PCw7NjNy+QrhuFw1uha8MxpwVVc9mPZDTgvOq3viVBVzM0J3MhkT3B94JtJY2x6HFanV
 Ke96AIcx/BGNCN3YMWdSLn82n1I0JMsGCvT/nW2TGnQUg+Mk032Gs2g4whcJ/+MSxJM4
 s6Kw==
X-Gm-Message-State: APuU4Z+uxZBEVkqPM/OZDVPbIBUIoxWJK/dI1PVKKPVjQBINYC05XqiC
 kdIjyfAfq0GgziRcgOCP1+KBhTmMGeDEG9XqXTco1Cpnn7L4AtxtfTTxg9ZbSMQUocCmJAhI9xR
 I7u/1
X-Gm-Gg: AZFdTZelhoMzlCoQ0ze62ZfBj0YQkrTYpKRjwTpXthTts4NaAitRYtUGO7PLHmRJQAX
 ovQmnzOcKEWPoEYAJPUZQI2RBBb+pbQ6crwfGpJPQpm4ehC6On+W/wbpK/M+ov4pEb6N0HrIRZb
 faqicJIRjvquo88bqVA0127CIJrxPCKKOTXYDVOjDjaus8Oyk9ZA/l4ChY5jSmsnehNIj/LP80r
 2yEvyP6h6Ne162cX8wUMt0/Tc5VioP10wMCEilvUm9OgOC/dNL0Xnw12E7m1lNwxiSyyxpBTxki
 kiOlj0LsnQc9FrO5a2IWrExPfGGoMGWOc2s8VIfYkvu2s8wcviCP0dEt9LngKYt7pYZV0Z/LLjY
 4VrbchX+0+7uuQHDa999vH15OBRJPPhkaMMYD5yesfpCC6L9ZwiHjyBneO39Vv3COTX0RThfefJ
 ZJ4HhnApENIkGWDzTKSHlK5ExG5WXC20bT90jOeNsXv/WIvxW8R0xpqafNlENlfFoA/8yi2kyts
 PAlfkI3EvrBaFZrOH/kejLW8Ic74JtMZFvk0rlorWttzpacDnEBXpi8gJLNDPn4qtsoHH6g6My6
 sKpUo6KrcYIUzEFngh6896supkXJdPXMUxEd7OFRiVsMO39y7qcIO6fVjdDc5CyPxXCbradkrxR
 zs6fGfzxgdP0mFFaRCCVrTXiNVa9BW9huBQ==
X-Received: by 2002:a05:600c:5246:b0:4bb:6de4:2f7c with SMTP id
 5b1f17b1804b1-4bb8881c5bdmr862602345e9.20.1796296305109; 
 Thu, 03 Dec 2026 03:11:45 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:44 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 24/77] target/arm: GICv5 cpuif: Implement ICV_HPPIR_EL1
Date: Thu,  3 Dec 2026 11:10:25 +0000
Message-ID: <20261203111118.1380524-25-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x335.google.com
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

Implement the redirection of ICC_HPPIR_EL1 to the virtual
ICV_HPPIR_EL1 register.  This requires us to calculate the highest
priority pending interrupt for the virtual interrupt domain, using a
gic_virt_hppi() function that works in a similar way to the existing
gic_hppi() for the physical interrupt domains.

As we have not yet implemented IRS_CONTEXTR_EL2, we leave a
placeholder "IRS does not have a virtual HPPI candidate"; we will
fill this in later by calling gicv5_get_hppi() when the IRICHPPIDS
bit in that register tells us we should.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 73 +++++++++++++++++++++++++++++++++++-
 1 file changed, 71 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 057b03f56c3..56de88a521a 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -70,6 +70,9 @@ FIELD(ICC_HPPIR_EL1, HPPIV, 32, 1)
 FIELD(ICH_VMCR_EL2, EN, 0, 1)
 FIELD(ICH_VMCR_EL2, VPMR, 27, 5)
 
+FIELD(ICH_VCTLR_EL2, EN, 0, 1)
+FIELD(ICH_VCTLR_EL2, V3, 1, 1)
+
 /*
  * We implement 24 bits of interrupt ID, the mandated 5 bits of priority,
  * and no legacy GICv3.3 vcpu interface (yet)
@@ -153,6 +156,13 @@ static uint64_t gic_running_prio(CPUARMState *env, GICv5Domain domain)
     return hap < 32 ? hap : PRIO_IDLE;
 }
 
+static uint64_t gic_virt_running_prio(CPUARMState *env)
+{
+    /* Return the current virtual running priority */
+    uint64_t hap = ctz64(env->gicv5_cpuif.ich_apr_el2);
+    return hap < 32 ? hap : PRIO_IDLE;
+}
+
 static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
 {
     /*
@@ -196,6 +206,59 @@ static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
     return best;
 }
 
+static GICv5PendingIrq gic_virt_hppi(CPUARMState *env)
+{
+    /*
+     * Return the current highest priority pending interrupt for the
+     * virtual interrupt domain, if it has sufficient priority to
+     * preempt.  If there is no interrupt that can preempt we signal
+     * this by returning a struct with prio == PRIO_IDLE.
+     */
+    GICv5PendingIrq best, irs_hppi;
+
+    /*
+     * R_ZKPVN: No virtual HPPI if EL2 is not implemented and enabled
+     * in the Security state identified by SCR_EL3.{NSE,NS}, or if the
+     * enable bits in ICV_CR0_EL1 (stored in VMCR_EL2) or
+     * ICH_VCTLR_EL2 are 0.
+     */
+    if (!arm_is_el2_enabled(env) ||
+        !(env->gicv5_cpuif.ich_vctlr_el2 & R_ICH_VCTLR_EL2_EN_MASK) ||
+        !(env->gicv5_cpuif.ich_vmcr_el2 & R_ICH_VMCR_EL2_EN_MASK)) {
+        return GICV5_PENDING_IRQ_NONE;
+    }
+
+    /*
+     * TODO: When we implement ICH_CONTEXTR_EL2, we need to check
+     * IRICHPPIDS and if it is 0 get the IRS candidate HPPI.  For now,
+     * set irs_hppi to "no candidate".
+     */
+    irs_hppi = GICV5_PENDING_IRQ_NONE;
+
+    /*
+     * If the best PPI and the best interrupt from the IRS have the
+     * same priority, it's IMPDEF which we pick (R_VVBPS). We choose
+     * the PPI.
+     */
+    if (env->gicv5_cpuif.virt_ppi_hppi.prio <= irs_hppi.prio) {
+        best = env->gicv5_cpuif.virt_ppi_hppi;
+    } else {
+        best = irs_hppi;
+    }
+
+    /*
+     * D_MSQKF: an interrupt has sufficient priority if its priority
+     * is higher than the current running priority and equal to or
+     * higher than the priority mask.
+     */
+    if (best.prio == PRIO_IDLE ||
+        best.prio > FIELD_EX64(env->gicv5_cpuif.ich_vmcr_el2, ICH_VMCR_EL2, VPMR) ||
+        best.prio >= gic_virt_running_prio(env)) {
+        return GICV5_PENDING_IRQ_NONE;
+    }
+    return best;
+}
+
 static void gicv5_update_irq_fiq(CPUARMState *env)
 {
     /*
@@ -844,8 +907,14 @@ static void gic_icc_pcr_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
 
 static uint64_t gic_icc_hppir_el1_read(CPUARMState *env, const ARMCPRegInfo *ri)
 {
-    GICv5Domain domain = gicv5_logical_domain(env);
-    GICv5PendingIrq hppi = gic_hppi(env, domain);
+    GICv5PendingIrq hppi;
+
+    if (gicv5_icv_access(env)) {
+        hppi = gic_virt_hppi(env);
+    } else {
+        GICv5Domain domain = gicv5_logical_domain(env);
+        hppi = gic_hppi(env, domain);
+    }
 
     if (hppi.prio == PRIO_IDLE) {
         /* No valid interrupt */
-- 
2.43.0


