Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340B8606A32F
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 08:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cW8mqejv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaTkv-0005rY-3O; Mon, 07 Dec 2026 03:07:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xaTkl-0005nW-7X
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 03:07:19 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xaTkj-0001nN-Dq
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 03:07:18 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4acb44dcd7bso3088085f8f.0
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 00:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796630835; x=1797235635; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=DsnnjViU30OSy1WGwzVB9fFJdfysYzQEujLym+GY0pY=;
 b=cW8mqejvbWYoHNbsdKvIHFRuOlg7PmRFkggyyHPlmNSgAZ5sDceohJHW0EL4NZaQqJ
 UN7+2yAAaFQQEbZ9bRCphSYkAPJ0QzogzRjejV+pE4s5K9AVLguYj9/6wrmSHCMT2ozG
 ajN+WC6ikCUy0NeGDQJ9bMpmyIWrZJHF10G/YN/OQXK2y0PnpmpRnqxFaqyAtvpua6Mp
 5n3ssVBdZBRTAWmFWtWl/jTqMGHkWWIIuul/mJeVareJ6nLeeOJfEl8O4zvQ4Zp8x8uj
 vTJQZpSc0SgaICCgPDNn7YE9FB2vY+ueaW86Moek5AZEps4ik0Z+CrXTpmuGMUHScEo3
 0KHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796630835; x=1797235635;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DsnnjViU30OSy1WGwzVB9fFJdfysYzQEujLym+GY0pY=;
 b=231iIrj8isAi0mcMin3pD5bM2oRHZFZqdSuWeqOr4t5v9ToQEvv2RUWuNLBDLPU+ux
 krCpz7oEceZ/xRDRBtqom60PIMOV498hslgs5j0TANMEAfclRu7wNlGP7CEagJPAjXe1
 UzgRishgKIVYrJDVpB0DcEKZoNPQW8r4o29U5F6UxJ1z8SZZ9rmJEusMcVUeh3Nowdgs
 RaR7mbjvkumJcx3hheDh5gXji4ygIfgNp3yeSyQjlE5M5HWPF9qFWAesazsEPh6wNRKh
 S43TPqOZt4IaVD3ppvPGL5XLlpyrv1SOvz+LC+p/y8n7ku/BxyLc0kqdgNPJMtJCB+SJ
 ANeg==
X-Forwarded-Encrypted: i=1;
 AL+hErH3zR+XeCtJZdjLo0w0dqSOwDKmNhct9VVY3feLXRUmw4XPZKrphqgAI8C6XHUeHvjbKozxeXTf7g==@nongnu.org
X-Gm-Message-State: APuU4Z98xV3Nt+p8m6ki6IHSqMG9bUX8n8bZeT4BXx8zUxDs6ydZhtjR
 AZniKPH+amkSQDCCBAJ2RTP6LxAM9O1qm0xSg4ziQmMPVO/zYlEp2hQWDwGlcK4Q8kM=
X-Gm-Gg: AZFdTZeBeuuad8XEEVklWDuccBPyYHzHU9kPTWZMyrRCBjNbb7dDqy1xyw55fvMg7Cy
 yKOG99zRK1uxNyW8PytBzezy6ur4L7Ef+B83si8/ScWlbOSt+1XayV6AhGdwZqAsbYeIV41ZKxb
 IxuXrUMTTp4srygIYokFitkHJdCfiZ6oEFf0VZhNfnxTyiPVnS4CDXefj8pB7qOR5FVl1lfhWJE
 ngtmYpx4djbD80AQTqn1WLv3adf3cLc8QkywDFbJNGR1zlStDuSmUAZEnPWK+eRstaz+BUdn/he
 XimJjKjiR+KoarwAeL/w3+U/8kP4T6NR/vfzMvliJx3fQ+BEriixaaI36hljhnDKdgXniPNrbJt
 FIK3sA65OiDzO0+BXoVQCj0OjP6ByFwBipY+pgCe9tcRhnjO31XqbWh4hq+lpl8WcXhBcjp0eSa
 dPJFefPFzP5qVtHdMGqIndJOKtpUSm+F/HjpfQmE0SXgEVlc5DeVPAE/CSCGvIVkaTNDZSD3hKP
 J57PA9M7uv4vpVXhUseu+FL5LQdflZL3w8Rynw5O3pfESznA5qbx8v+p9hGyvA6fA0RIXTaVBlt
 7HnTLQU+W8iCd/Wql6vTT22YinoIFt8GNRyzzjwGoGv1KdE+udcahtWykvVwWi/VEfEGCfAGKnB
 tX/IpuZZdymvC2GXsHq6k0782J20tYAgSDCe354OCU7aHjoDm52+h3utQaoxbHL+PPRmX1YeGKx
 cmkGK3W62msnI/wi3qzLyIKqNh41mgMevF1WTp/c3BZgq/fBJ+hFUTMnP2VHUgT1bCyV9cOua5D
 A==
X-Received: by 2002:a05:600c:34d2:b0:4bb:8701:bb14 with SMTP id
 5b1f17b1804b1-4bbeb879de4mr194337405e9.5.1796630834923; 
 Mon, 07 Dec 2026 00:07:14 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf17c1104sm139171865e9.2.2026.12.07.00.07.14
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 07 Dec 2026 00:07:14 -0800 (PST)
Date: Mon, 07 Dec 2026 09:58:10 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 24/77] target/arm: GICv5 cpuif: Implement ICV_HPPIR_EL1
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-25-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-25-peter.maydell@linaro.org>
Message-ID: <tpo181.5kzsa0e4mdka@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x435.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>Implement the redirection of ICC_HPPIR_EL1 to the virtual
>ICV_HPPIR_EL1 register.  This requires us to calculate the highest
>priority pending interrupt for the virtual interrupt domain, using a
>gic_virt_hppi() function that works in a similar way to the existing
>gic_hppi() for the physical interrupt domains.
>
>As we have not yet implemented IRS_CONTEXTR_EL2, we leave a
>placeholder "IRS does not have a virtual HPPI candidate"; we will
>fill this in later by calling gicv5_get_hppi() when the IRICHPPIDS
>bit in that register tells us we should.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> target/arm/tcg/gicv5-cpuif.c | 73 +++++++++++++++++++++++++++++++++++-
> 1 file changed, 71 insertions(+), 2 deletions(-)
>
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index 057b03f56c3..56de88a521a 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -70,6 +70,9 @@ FIELD(ICC_HPPIR_EL1, HPPIV, 32, 1)
> FIELD(ICH_VMCR_EL2, EN, 0, 1)
> FIELD(ICH_VMCR_EL2, VPMR, 27, 5)
> 
>+FIELD(ICH_VCTLR_EL2, EN, 0, 1)
>+FIELD(ICH_VCTLR_EL2, V3, 1, 1)
>+
> /*
>  * We implement 24 bits of interrupt ID, the mandated 5 bits of priority,
>  * and no legacy GICv3.3 vcpu interface (yet)
>@@ -153,6 +156,13 @@ static uint64_t gic_running_prio(CPUARMState *env, GICv5Domain domain)
>     return hap < 32 ? hap : PRIO_IDLE;
> }
> 
>+static uint64_t gic_virt_running_prio(CPUARMState *env)
>+{
>+    /* Return the current virtual running priority */
>+    uint64_t hap = ctz64(env->gicv5_cpuif.ich_apr_el2);
>+    return hap < 32 ? hap : PRIO_IDLE;
>+}
>+
> static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
> {
>     /*
>@@ -196,6 +206,59 @@ static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
>     return best;
> }
> 
>+static GICv5PendingIrq gic_virt_hppi(CPUARMState *env)
>+{
>+    /*
>+     * Return the current highest priority pending interrupt for the
>+     * virtual interrupt domain, if it has sufficient priority to
>+     * preempt.  If there is no interrupt that can preempt we signal
>+     * this by returning a struct with prio == PRIO_IDLE.
>+     */
>+    GICv5PendingIrq best, irs_hppi;
>+
>+    /*
>+     * R_ZKPVN: No virtual HPPI if EL2 is not implemented and enabled
>+     * in the Security state identified by SCR_EL3.{NSE,NS}, or if the
>+     * enable bits in ICV_CR0_EL1 (stored in VMCR_EL2) or
>+     * ICH_VCTLR_EL2 are 0.
>+     */
>+    if (!arm_is_el2_enabled(env) ||
>+        !(env->gicv5_cpuif.ich_vctlr_el2 & R_ICH_VCTLR_EL2_EN_MASK) ||
>+        !(env->gicv5_cpuif.ich_vmcr_el2 & R_ICH_VMCR_EL2_EN_MASK)) {
>+        return GICV5_PENDING_IRQ_NONE;
>+    }
>+
>+    /*
>+     * TODO: When we implement ICH_CONTEXTR_EL2, we need to check
>+     * IRICHPPIDS and if it is 0 get the IRS candidate HPPI.  For now,
>+     * set irs_hppi to "no candidate".
>+     */
>+    irs_hppi = GICV5_PENDING_IRQ_NONE;
>+
>+    /*
>+     * If the best PPI and the best interrupt from the IRS have the
>+     * same priority, it's IMPDEF which we pick (R_VVBPS). We choose
>+     * the PPI.
>+     */
>+    if (env->gicv5_cpuif.virt_ppi_hppi.prio <= irs_hppi.prio) {
>+        best = env->gicv5_cpuif.virt_ppi_hppi;
>+    } else {
>+        best = irs_hppi;
>+    }
>+
>+    /*
>+     * D_MSQKF: an interrupt has sufficient priority if its priority
>+     * is higher than the current running priority and equal to or
>+     * higher than the priority mask.
>+     */
>+    if (best.prio == PRIO_IDLE ||
>+        best.prio > FIELD_EX64(env->gicv5_cpuif.ich_vmcr_el2, ICH_VMCR_EL2, VPMR) ||
>+        best.prio >= gic_virt_running_prio(env)) {
>+        return GICV5_PENDING_IRQ_NONE;
>+    }
>+    return best;
>+}
>+
> static void gicv5_update_irq_fiq(CPUARMState *env)
> {
>     /*
>@@ -844,8 +907,14 @@ static void gic_icc_pcr_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
> 
> static uint64_t gic_icc_hppir_el1_read(CPUARMState *env, const ARMCPRegInfo *ri)
> {
>-    GICv5Domain domain = gicv5_logical_domain(env);
>-    GICv5PendingIrq hppi = gic_hppi(env, domain);
>+    GICv5PendingIrq hppi;
>+
>+    if (gicv5_icv_access(env)) {
>+        hppi = gic_virt_hppi(env);
>+    } else {
>+        GICv5Domain domain = gicv5_logical_domain(env);
>+        hppi = gic_hppi(env, domain);
>+    }
> 
>     if (hppi.prio == PRIO_IDLE) {
>         /* No valid interrupt */
>-- 
>2.43.0
>

