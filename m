Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F609606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 08:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LJ0lNxL7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaTnq-0006kn-3d; Mon, 07 Dec 2026 03:10:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xaTno-0006kR-QZ
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 03:10:28 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xaTnm-00051l-I9
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 03:10:28 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4a68190a2a7so2250471f8f.1
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 00:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796631025; x=1797235825; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=C66ZaZZ2azRw6LBStbJnw3VcCGmLMEdtaioHw1/OpjM=;
 b=LJ0lNxL7/zWw254R4z8qnh8MIxH2pbqxl55wHupA3fDsKzpQn7n58K9QzaEVmztXuN
 m2hAiVpd3VvG0uPB7hz+02i5loqHsnfLz56BLwAL/LQSBcvA9+x0UGs1kxR1nVfzDTks
 0e1fEBvJ1DctWg29cMpbt/18agkYdlc8w+zDB0DHcSzz0WivEz3Qu0qflneQ9Em9HVSQ
 P9OuANRcIW/HcC8zWBSV/DNtNn/ViPs6Mge6DDS3DkM1Rus3whYreCPlCSMMpPFTQxDr
 pwT2Rw98n6Oz0sfL8ZrPccBGcqStk3kZ86flc4Ty2imxBq2Nuc0xWO2NBrGeG6vlaPEF
 216g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796631025; x=1797235825;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=C66ZaZZ2azRw6LBStbJnw3VcCGmLMEdtaioHw1/OpjM=;
 b=nJ6Qn2cOGfCe8wsIhj0eNVeL0YHlUOLm0iGuAkTAAbEH1epswgu+Ab9O5fBbdrE1K1
 PfMYp4Ho8jkx+7lgk2s39Pp/Z8TZfVZuR4ZwkOrYKtyfa6ZxyujfnPMZPhs7pwSPmzKY
 GvTT0GbXVejFSOrmg70Cf2m7ZpLrB83rYxuBei7AYbHQIOYYgt2U2U+8tt2k9OO7V9Qu
 MUuNl9AkysqPqdGuW32fAQpuoxVkKB8aI9ZXkCRLIelqO4/WUgpgXTHaAgjNPH7sh1vy
 8J4hukzk4UuYzkrQzpT5rqhVyvpr4dVgi/JQL9xk+Kz6LzW3rTJOei8KINLSr1wOK22m
 BKxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF1+yubMHwEeg3Q/fWaZo9+LpY8FflJ2BJUGjAiTor+6UZf1aCr0ZMxSlgTEsNMEm7rOmrr+FE1Yg==@nongnu.org
X-Gm-Message-State: AB4q+uEcDUgI4GUZhB93ocb+tdN612HcoJxPR6QqFlo29yRrGKkXQSxz
 pxYhDlxfbPiKR8lpjHO68iMAKlbGV1fbPglXuiHBmmHleTXjWFwrPSNFmQpANv71Bg8=
X-Gm-Gg: AZFdTZfOzt9UdzIHSNSozjFN99RsDHcU5gy/WKNddySh6lOabQh04yDTi61WOEtvW2M
 1FFbBlinIBhXkfBQuPxunfW47MZ6YpOTYeCwtTVfzWZuB2KskWD9awFml/DCIToXZm6ihGr0zsA
 AgKqsJ/yBRsT6TtS2nOVWuKGHvq1HAypWCcEG2TJAxb1o231paA+W7/zf6+WDB6pCxxgGYL6S2P
 uoJSlbgyfpex691smtrPKX9O0dQP70IsqiH+Qm1sNQjvg3csIifqy25U5wZbMrNzUsKLkxGEoVp
 LSmtZe8np6O7CE+iZS/iP8k4sjpD6ccS578jcHb1TS1TYlJdMDLORswWtNNFYA0df7ghdUagpg4
 +2SytS3nUWGOid1pp1mRoMlrAkWFJgijagd7TPQWiE9M89auc6S3o+z3136UybrYoyLoBD5wHoA
 wJVH28ddZEwlHZgIfti7RaNZ12K0Mh9F0LXkBnXw4LaXmN71f4S77ovJY3W+DfGC/0wUjCDB/PC
 HFgts3QAOVazObMn6ZqzfLfCiSZD5dp84J9i3JEuNQuN21yw4ZFjVi5bFIFaBec2FIW4je286Ye
 OKhbISZpaaAhNmTDg4MYKAa+QMyhmg3hAKsWVPCJasurg4bmIFGQa2+XTif+5bECzleGH4Ul+/K
 guR2idpfg6uAcsPtdnSgdqeWYB1db5TGg/ttr7ZOvgZq//+URKn3UJEjnPNLIXsRPyt+S9mTZSp
 PfrHrU+h2gIWHaCy0ei+ocfmdFymQbI6kf9Uyqjo7l1g4EtV5TVAcIUxIfWaIzOG0pH824IxiSn
 Q==
X-Received: by 2002:a05:6000:2881:b0:48f:db47:6ebf with SMTP id
 ffacd0b85a97d-4d1eb7d7c63mr19832125f8f.38.1796631024658; 
 Mon, 07 Dec 2026 00:10:24 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17435e113sm22824090f8f.52.2026.12.07.00.10.24
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Mon, 07 Dec 2026 00:10:24 -0800 (PST)
Date: Mon, 07 Dec 2026 10:09:22 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 25/77] target/arm: GICv5 cpuif: Implement
 gicv5_update_virq_vfiq()
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-26-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-26-peter.maydell@linaro.org>
Message-ID: <tpo1db.18rc6gzhu0lte@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x431.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>Implement gicv5_update_virq_vfiq(), the virtual interrupt domain
>equivalent of gicv5_update_irq_fiq().  Based on the current highest
>priority pending interrupt for the virtual interrupt domain, we
>signal either the VIRQ or VINMI lines.
>
>For VIRQ and VINMI it is important that we call arm_cpu_set_irq()
>rather than calling cpu_interrupt() and cpu_reset_interrupt()
>directly, because arm_cpu_set_irq() handles the logical OR of the
>state from the cpuif and the value of HCR_EL2.{VI,VINMI} to produce
>the VIRQ/VINMI signals seen by the rest of the CPU.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> target/arm/tcg/gicv5-cpuif.c | 43 +++++++++++++++++++++++++++++++++++-
> target/arm/tcg/trace-events  |  1 +
> 2 files changed, 43 insertions(+), 1 deletion(-)
>
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index 56de88a521a..88844c332f8 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -310,6 +310,35 @@ static void gicv5_update_irq_fiq(CPUARMState *env)
>     arm_cpu_set_irq(env_archcpu(env), ARM_CPU_NMI, superpriority);
> }
> 
>+static void gicv5_update_virq_vfiq(CPUARMState *env)
>+{
>+    /*
>+     * Update whether we are signalling VIRQ or VFIQ based on the
>+     * current state of the CPU interface.
>+     */
>+    GICv5PendingIrq current_hppi;
>+    bool virq, superpriority;
>+
>+    /*
>+     * Only the legacy vCPU interface signals VFIQ, and we don't
>+     * implement that yet. So we leave ARM_CPU_VFIQ and ARM_CPU_VFNMI
>+     * at their default unasserted levels.
>+     */
>+
>+    /*
>+     * We signal VIRQ if there is a HPPI of sufficient priority for
>+     * the virtual interrupt domain. It has Superpriority if its
>+     * priority is 0 (in which case it is CPU_INTERRUPT_VINMI).
>+     */
>+    current_hppi = gic_virt_hppi(env);
>+    superpriority = current_hppi.prio == 0;
>+    virq = current_hppi.prio != PRIO_IDLE && !superpriority;
>+
>+    trace_gicv5_update_virq_vfiq(virq, superpriority);
>+    arm_cpu_set_irq(env_archcpu(env), ARM_CPU_VIRQ, virq);
>+    arm_cpu_set_irq(env_archcpu(env), ARM_CPU_VINMI, superpriority);
>+}
>+
> static void gic_recalc_ppi_hppi(CPUARMState *env)
> {
>     /*
>@@ -398,6 +427,8 @@ static void gic_recalc_virt_ppi_hppi(CPUARMState *env)
> 
>     trace_gicv5_recalc_virt_ppi_hppi(env->gicv5_cpuif.virt_ppi_hppi.intid,
>                                      env->gicv5_cpuif.virt_ppi_hppi.prio);
>+
>+    gicv5_update_virq_vfiq(env);
> }
> 
> void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual)
>@@ -408,7 +439,12 @@ void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual)
>      * If this is a virtual interrupt, do similarly for VIRQ/VFIQ.
>      */
>     if (virtual) {
>-        /* Here we will eventually update the VIRQ/VFIQ state */
>+        /*
>+         * We don't need to check here for a mismatch between domain
>+         * and the domain of the resident VPE, because that will
>+         * be checked when gic_virt_hppi() calls back into the IRS.
>+         */
>+        gicv5_update_virq_vfiq(&cpu->env);
>     } else {
>         gicv5_update_irq_fiq(&cpu->env);
>     }
>@@ -775,12 +811,14 @@ static void gic_ich_vctlr_write(CPUARMState *env, const ARMCPRegInfo *ri,
>                                 uint64_t value)
> {
>     raw_write(env, ri, value);
>+    gicv5_update_virq_vfiq(env);
> }
> 
> static void gic_ich_vmcr_write(CPUARMState *env, const ARMCPRegInfo *ri,
>                                uint64_t value)
> {
>     raw_write(env, ri, value);
>+    gicv5_update_virq_vfiq(env);
> }
> 
> /*
>@@ -798,6 +836,7 @@ static void gic_icc_apr_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
> 
>     if (gicv5_icv_access(env)) {
>         env->gicv5_cpuif.ich_apr_el2 = value;
>+        gicv5_update_virq_vfiq(env);
>     } else {
>         GICv5Domain domain = gicv5_logical_domain(env);
>         env->gicv5_cpuif.icc_apr[domain] = value;
>@@ -844,6 +883,7 @@ static void gic_icc_cr0_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
>         vmcr = FIELD_DP64(vmcr, ICH_VMCR_EL2, EN,
>                           FIELD_EX64(value, ICC_CR0, EN));
>         env->gicv5_cpuif.ich_vmcr_el2 = vmcr;
>+        gicv5_update_virq_vfiq(env);
>     } else {
>         /*
>          * For our implementation the link to the IRI is always connected,
>@@ -889,6 +929,7 @@ static void gic_icc_pcr_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
>         vmcr = FIELD_DP64(vmcr, ICH_VMCR_EL2, VPMR,
>                           FIELD_EX64(value, ICC_PCR, PRIORITY));
>         env->gicv5_cpuif.ich_vmcr_el2 = vmcr;
>+        gicv5_update_virq_vfiq(env);
>     } else {
>         GICv5Domain domain = gicv5_logical_domain(env);
> 
>diff --git a/target/arm/tcg/trace-events b/target/arm/tcg/trace-events
>index da25ec994cc..71f1369fcda 100644
>--- a/target/arm/tcg/trace-events
>+++ b/target/arm/tcg/trace-events
>@@ -9,4 +9,5 @@ gicv5_gicr_cdia(int domain, uint32_t id) "domain %d CDIA acknowledge of interrup
> gicv5_cdeoi(int domain) "domain %d CDEOI performing priority drop"
> gicv5_cddi(int domain, uint32_t id) "domain %d CDDI deactivating interrupt ID 0x%x"
> gicv5_update_irq_fiq(bool irq, bool fiq, bool nmi) "now IRQ %d FIQ %d NMI %d"
>+gicv5_update_virq_vfiq(bool virq, bool vinmi) "now VIRQ %d VINMI %d"
> gicv5_update_ppi_state(int ppi, bool level) "PPI %d source level now %d"
>-- 
>2.43.0
>

