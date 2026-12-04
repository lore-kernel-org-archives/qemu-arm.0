Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B9F606A32C
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 07:51:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bnKIooih
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZO4G-0007Il-2i; Fri, 04 Dec 2026 02:50:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZO4E-0007IN-9p
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 02:50:54 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZO4C-0004mU-8m
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 02:50:54 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-498f5fa4f70so579968f8f.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 23:50:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796370651; x=1796975451; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=IK7yFa4w3HRC6I5l39UoYmCf69VnQEgR90Oh+eIh8vM=;
 b=bnKIooihFYpgYPk+RiDmHeswm5yFgmLO9jo03LwpdQVeOsOo0NngE9Yr3ZBJavNDr7
 eV7ZSN01AWv6AAfJ2kd0NFsQ8wZ5B7rEFxEtZcqUXbHWd18mfbjd++CEpde9LsKhicW6
 yAjmVoXUjIz8UjT1kKkyrBqBsGTesIXkwZuW6/kg2ugC/dYzSrrrZ/zIlWKPXJunGP6L
 kHMp734shrJrBPjf5hHw4S6u9IX5VhvnRETDdqNBoyWRS7V2t2r16U2FqIr77eOSIUh+
 XCaHKSBXtrfaQSiFoXTDFP5i8ud1jAfYX1tNDQgHCfG20l8BwThYgISSwL7R23jkLgPe
 U82g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796370651; x=1796975451;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IK7yFa4w3HRC6I5l39UoYmCf69VnQEgR90Oh+eIh8vM=;
 b=whiDbd0ys4Qog3Fek67k7ZsiygCq5cNZ8miiFVHwBf8mYwxUKQJHOHulWhFkG66SRB
 z+f609WIuenppJO5NkKx2A5T1Uq3bfvPeaKHuc7f0uAaIvesZ6tKHkuEqhDZgrDP/r60
 GCrgJX+GcuRupBFcMm1rj4gK2u77frI6wpqfv4L+p9edYOMpAFCsPV7WETn9W29CjFxf
 8vbxH8ht1QUyZHRxOwM4rraXE4AtitfQz5ITn8ALidzWvNGsY2kE1Or8NNedSOo9lwFn
 sQnQQ5zSwWD+Hv+f/SWWXSL6fkLffzKne0XJD6s7yKzUols2KpleFPGZiIWNP5ui3fO1
 mhlw==
X-Forwarded-Encrypted: i=1;
 AL+hErGfeS7+pLSjBE8KlMOmL4bFKDqJbgYCfcEJjF7LT6488sy+UAPgYncxNO5Jo+epeNi8CW9BR39HJw==@nongnu.org
X-Gm-Message-State: APuU4Z+/J09YYdh+y5Pe2Tnv76ZiBvgWdJftYzlTz6wJZeky72JBlhrk
 P4eWi0qfQhFcOM7YJDWAdIixa5Ha0Kma2Zu6nq2wnvchcvriO3D+WAmRbPORGQxie1WVWyNGPAV
 p7kmueCg=
X-Gm-Gg: AZFdTZfd7w4uMEPoFsCdI7PsGo/r7/r0B+gd03STXqaYi3m9i7Y6PLzMUA+9d0auzSZ
 lI2AD1aY6/hPVNEiifSmVytuNhACcGWLIF6DRH+EKKk0RRa0wtesTpSKa9YPioH245cBKdBJJGK
 +sTHtu5x/Qgjp8As4VvEBuZ8yKip4S4+DjCrYF4NailqF7nANbJNduIE99qhkDeAbuWstJE5kzV
 1l0e0bnS25QPwvI5Lnc1oZu2xgR0FTH1kmdRu3wiXdbQgu/omrASP6jovUPjQloGGYZVUf4XsGJ
 fujQagIpCRFLqObtJd6jR6SkzGr/IbaDwHacjnFPBNrbsxuigWFa/jKeV8rCbZc3ZFTq8fqBIZO
 CqulABMGYNHAr5SmCAv7CzE7r+M64SY87vv+Jb0zIH9pV/Hab6i3DEsTknUi5ul6NqPWHZOVn9k
 Z4EAASR7qVWlUTokV4r9u3QFQkqmdDFJP7YRhdmTZ4Q3LSbs0FHZZlPUDBcb7b4LADzJoWOpvbd
 1/ADMzvG+vPsx0+XRd0beGZPF8y8EnjBRAIvNlABTVAr/qkyXVUwcZ0TyaGGO964/C8fNn9dGY1
 C75roOFvKk2dWkovqMRkMXndmRv/fNjhz8I6r7/kA7tzwRV2KAeY7QXuKpTYEZaWapj+jZmKzhG
 bEJlBsFVOYVXFfJnuIp6uyFGNOQwhxs2Khg4NnJ/HJby/2VXZCVw7P+V9090DbY7yR5Dbmpf5IH
 tdwE1B2mKwI3SMfbbnTjMaDFdIVxLeMt9lIDZdoYC34HulrwY8GM9tDUKTZrGAFDgNe19C
X-Received: by 2002:a05:6000:4907:b0:48e:3697:708d with SMTP id
 ffacd0b85a97d-4d1e8cc3665mr2241909f8f.12.1796370650592; 
 Thu, 03 Dec 2026 23:50:50 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d172e41d6asm3674258f8f.25.2026.12.03.23.50.50
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 23:50:50 -0800 (PST)
Date: Fri, 04 Dec 2026 09:50:20 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 23/77] target/arm: GICv5 cpuif: Add virtual support to
 IRS/cpuif HPPI APIs
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-24-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-24-peter.maydell@linaro.org>
Message-ID: <tpiggp.38x01dggmfx0l@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x42c.google.com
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>The APIs between the IRS and the cpuif for the IRS to tell the CPU
>that it has a new HPPI candidate and for the CPU to ask the IRS what
>its current HPPI candidate is do not currently allow for
>virtualization.  Extend them to allow the IRS to tell the CPU about
>the candidate virtual HPPI and for the CPU to ask about the candidate
>virtual HPPI, using an extra 'virtual' parameter.
>
>This commit implements the CPU side of this interface, where a new
>virtual HPPI candidate makes us reevaluate our VIRQ/VFIQ status.  As
>the IRS does not yet implement virtualization, it will always respond
>"no interrupt" when asked about the current virtual HPPI candidate.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> include/hw/intc/arm_gicv5_stream.h |  6 ++++--
> hw/intc/arm_gicv5.c                | 14 +++++++++++---
> target/arm/tcg/gicv5-cpuif.c       | 11 ++++++++---
> 3 files changed, 23 insertions(+), 8 deletions(-)
>
>diff --git a/include/hw/intc/arm_gicv5_stream.h b/include/hw/intc/arm_gicv5_stream.h
>index 641f3d0f499..21be859a233 100644
>--- a/include/hw/intc/arm_gicv5_stream.h
>+++ b/include/hw/intc/arm_gicv5_stream.h
>@@ -180,6 +180,7 @@ void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
>  * gicv5_forward_interrupt
>  * @cpu: CPU interface to forward interrupt to
>  * @domain: domain this interrupt is for
>+ * @virtual: true if this is a virtual interrupt for the resident VPE
>  *
>  * Tell the CPU interface that the highest priority pending interrupt
>  * that the IRS has available for it has changed.  This is the
>@@ -198,12 +199,13 @@ void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
>  * HPPI info via a function call, so we do not need to pass it across
>  * here.
>  */
>-void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain);
>+void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual);
> 
> /**
>  * gicv5_get_hppi
>  * @cs: GIC IRS to query
>  * @domain: interrupt domain to act on
>+ * @virtual: true to ask for the virtual HPPI for the resident VPE
>  * @cpuidx: IRS CPU index of this CPU interface
>  *
>  * Ask the IRS for the highest priority pending interrupt that it has
>@@ -211,7 +213,7 @@ void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain);
>  * protocol is the outstanding interrupt sent with a Forward packet.
>  */
> GICv5PendingIrq gicv5_get_hppi(GICv5Common *cs, GICv5Domain domain,
>-                               uint32_t cpuidx);
>+                               bool virtual, uint32_t cpuidx);
> 
> /**
>  * gicv5_deactivate
>diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
>index bbe141da1a3..d853e4126ca 100644
>--- a/hw/intc/arm_gicv5.c
>+++ b/hw/intc/arm_gicv5.c
>@@ -495,7 +495,7 @@ static void irs_recalc_hppi(GICv5 *s, GICv5Domain domain, uint32_t iaffid)
>      *    the cpuif asks for the current HPPI when it needs it
>      *  - the cpuif does not cache the HPPI on its end
>      */
>-    gicv5_forward_interrupt(cpu, domain);
>+    gicv5_forward_interrupt(cpu, domain, false);
> }
> 
> static void irs_recalc_hppi_all_cpus(GICv5 *s, GICv5Domain domain)
>@@ -526,16 +526,24 @@ static void irs_recall_hppis(GICv5 *s, GICv5Domain domain)
> 
>     for (int i = 0; i < cs->num_cpus; i++) {
>         s->hppi[domain][i] = GICV5_PENDING_IRQ_NONE;
>-        gicv5_forward_interrupt(cs->cpus[i], domain);
>+        gicv5_forward_interrupt(cs->cpus[i], domain, false);
>     }
> }
> 
> GICv5PendingIrq gicv5_get_hppi(GICv5Common *cs, GICv5Domain domain,
>-                               uint32_t cpuidx)
>+                               bool virtual, uint32_t cpuidx)
> {
>     GICv5 *s = ARM_GICV5(cs);
> 
>     assert(cpuidx < cs->num_cpus);
>+
>+    if (virtual) {
>+        /*
>+         * Until we implement virtualization there is never
>+         * an available virtual HPPI candidate.
>+         */
>+         return GICV5_PENDING_IRQ_NONE;
>+    }
>     return s->hppi[domain][cpuidx];
> }
> 
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index 910d72ff65e..057b03f56c3 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -170,7 +170,7 @@ static GICv5PendingIrq gic_hppi(CPUARMState *env, GICv5Domain domain)
>         return GICV5_PENDING_IRQ_NONE;
>     }
> 
>-    irs_hppi = gicv5_get_hppi(gic, domain, env->gicv5.cpuidx);
>+    irs_hppi = gicv5_get_hppi(gic, domain, false, env->gicv5.cpuidx);
> 
>     /*
>      * If the best PPI and the best interrupt from the IRS have the
>@@ -337,13 +337,18 @@ static void gic_recalc_virt_ppi_hppi(CPUARMState *env)
>                                      env->gicv5_cpuif.virt_ppi_hppi.prio);
> }
> 
>-void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain)
>+void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual)
> {
>     /*
>      * IRS HPPI has changed: recalculate the IRQ/FIQ levels by
>      * combining the IRS HPPI with the PPI HPPI.
>+     * If this is a virtual interrupt, do similarly for VIRQ/VFIQ.
>      */
>-    gicv5_update_irq_fiq(&cpu->env);
>+    if (virtual) {
>+        /* Here we will eventually update the VIRQ/VFIQ state */
>+    } else {
>+        gicv5_update_irq_fiq(&cpu->env);
>+    }
> }
> 
> void gicv5_update_ppi_state(CPUARMState *env, int ppi, bool level)
>-- 
>2.43.0
>

