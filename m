Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA93606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 08:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=O8IlrTXW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZODl-0003Ca-5y; Fri, 04 Dec 2026 03:00:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZODY-00037e-Nn
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 03:00:33 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZODU-0004hS-3S
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 03:00:32 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4a358881793so230811f8f.0
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 00:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796371226; x=1796976026; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Tj0QKNCdDqe5hIN0CDVXDWEDl6pgxwnA6mj44J0i2FI=;
 b=O8IlrTXWHjzOZAHx07uc2+pCNmIk+9VyMRcrjfBs1M5IduCgYjbyrzuZIrkQoNPz9J
 ca46AMfwfZhKvUwKxTwf17On50mQmy5lRLNzC6QQL465z5okWgH1lGJsmHxnfohEXT3V
 jYh3ySyutHJ/XqMgWO9q3zKGupWhqHKlzZso9A0YtMXYdNupzgPWjUwWjwdZlGnycFJ9
 sS+5gXZI50XFD+V5DJCgJR84Z5MVmYmL2d7fMu8XZEf9Yurq+K4TWbkCgn3AhzzZa9tN
 ow2tkMCRIgiLmKtSfEG2DQ9GeJsGiIKCL7SZZw3EzsFUZMTbQgosRvE7MeCtV0sgWJR0
 +TCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796371226; x=1796976026;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Tj0QKNCdDqe5hIN0CDVXDWEDl6pgxwnA6mj44J0i2FI=;
 b=Y3yb3XNSQ+vfCge/oWH7m4G3tTSfk1ivxG1/s3wn+9hLpmLv4xhIFX1YZFYOfhRKX1
 oT2K3bhhsz1+9dg6puj3xhyYj09HdQmrzIEjxHbe9/m3/STnRBk9BgLNAYjEjk55kwTy
 48SfVMaxzPZuYjCtwwPQjYpRFa51tB0DweJUaSNt0dc+R/EotF9UsLG53rPM6wwZzNZe
 q4ITSipwdswI7AlSoZzvo/8RAmk88sJn/4OSiDQ/JDyeGk0wLDAgt45OPP5vpYuZnv05
 pS6Jj4NrrIqvgd9BcYcuDdPctLXHF/svfL6ADRyVoaFb5IIaxpXPbhGwEjug5clopjrH
 Iv1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErEhHJmwRH9yo8Sa59u8WkeWFVRJ1No4IlAD5Y30WacniWNgMi602cpwKlNdxXTtnxQuORLYhOBDmA==@nongnu.org
X-Gm-Message-State: APuU4Z+QGQf/g9WAJRw412W1wmL/OsAhLNOrEiwEcAbvujlMiZTfWgWL
 TBmLWAeHl5BzldJYhhslpc9kJZPAvv0xqWI1qHLeYw9tin7+JpNV0I2guz2naWyR6g0=
X-Gm-Gg: AZFdTZdZIsTdU0kdaEM7+VhMT18lzO3i0nuo7441H0w4v+LbooqoldP3AyeeCD7BLcJ
 yOKTdYbuqyRm05zWbFHmrLfFceYOs03YtCeI1Tszr1WZEo2jiTeFKGJzsmirPGI6GDoJj/PElo0
 dHg29b9tnUSBQKcELxhdr+/zcDcXOsTFDqe/3qVOFkTRKhV92bdt2x1mNiXNHQ2SoKrmdlPrOfI
 BaQjMtXZAwVNHhvrv6FmzASYMv9WuczuhBUKu15XDgJc/HLl8uXwWMrbq2k9/peviEh0yRgpVSY
 TJm5M5MBpWQWfv/v4c0w6b8QpsR147ifkV2HwHfVR0avBfKTcpafWPwjLWYeZLiEKXOdQVRB1ef
 R8wZx/zghuKX5CS6wFBTDrfymolriGkvmOYJQNItUrY0I/QyTAHkQlksmTiiywYMO7mumPulYlB
 yBBZJll0CIR4TFunta2X31iVtColRnlzVAfp87mmIl0AqNTiNErBA9yLXfqQvRltAHYEcrnEK6w
 w22x/VYOykp1wZHVKVrZxUAzA+cx0uGKV3V2brqQFiBD9dZJwW+Qt2s63Jn4ApIUtIim6ahzYEP
 iyYMIT48C0gbv2BzrJXjqksVPYPShVxOdGnUh0KqevxnKbwudGbotEmPdVrnYcgSJHQc0rK+AWX
 DnkmIidkZS0lfVgoWz7axtB1oqSziBVEdrUg2zcf3j/vkF1d0Hddut7vgrjdoBOC2iHM4O/BZo4
 zFhwzoUTSeFmwrdClQCo/og3/+gmL6YbBV920DY4rOsxW2KoZDkffFg6cbz3TJ9iPwa7i2
X-Received: by 2002:a05:6000:184d:b0:48e:bf0:352 with SMTP id
 ffacd0b85a97d-4d1e291e269mr2457573f8f.5.1796371226089; 
 Fri, 04 Dec 2026 00:00:26 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8b54sm3393777f8f.17.2026.12.04.00.00.24
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Fri, 04 Dec 2026 00:00:25 -0800 (PST)
Date: Fri, 04 Dec 2026 09:56:36 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 42/77] hw/intc/arm_gicv5: Ask CPUs whether IRS needs
 virtualization support
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-43-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-43-peter.maydell@linaro.org>
Message-ID: <tpigwn.3o0u95fkwzzfj@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wr1-x42a.google.com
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
>The GICv5 IRS must support virtualization if any CPU in the system
>has EL2 (by spec rule R_KDSPG).  Add a has_virt field to the
>GICv5Common struct to track this, and automatically set it if any
>connected CPU has EL2.
>
>We get the CPU to tell us whether it needs virtualization in the
>return value of gicv5_set_gicv5state(); this allows us to maintain
>the arm's-length relationship between the IRS and the CPU (and in
>particular we don't need to include cpu.h in arm_gicv5_common.c, as
>we would if we directly called arm_feature() there).
>
>We could alternatively have provided a has-virtualization QOM
>property, but then the board code would need to take care to
>explicitly configure the IRS to match the CPUs.

Yes, the approach in this patch sounds better than the QOM prop 
alternative.

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

>
>(The GICv3 doesn't have an equivalent to this, because in the GICv3
>design virtualization is handled entirely by the CPU interface and
>software; in GICv5 the IRS has hardware support, to reduce the work
>software needs to do.)
>
>None of the code we are about to add in future commits that tests the
>has_virt flag will be accessible until we remove the check in virt.c
>that prevents creation of a machine with the GICv5 and an EL2 CPU, so
>no behaviour will change until we have completed the entire
>virtualization support feature and allow the user to select it.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---
> include/hw/intc/arm_gicv5_common.h |  2 ++
> include/hw/intc/arm_gicv5_stream.h | 15 +++++++++++----
> hw/intc/arm_gicv5_common.c         |  9 ++++++++-
> target/arm/cpu.c                   | 17 +++++++++++------
> 4 files changed, 32 insertions(+), 11 deletions(-)
>
>diff --git a/include/hw/intc/arm_gicv5_common.h b/include/hw/intc/arm_gicv5_common.h
>index a47f639e84c..d8f6f5d5db9 100644
>--- a/include/hw/intc/arm_gicv5_common.h
>+++ b/include/hw/intc/arm_gicv5_common.h
>@@ -127,6 +127,8 @@ struct GICv5Common {
>     uint32_t spi_base;
>     uint32_t spi_irs_range;
>     uint32_t spi_range;
>+
>+    bool has_virt;
> };
> 
> struct GICv5CommonClass {
>diff --git a/include/hw/intc/arm_gicv5_stream.h b/include/hw/intc/arm_gicv5_stream.h
>index f6d32c6beca..ea27d6aec0f 100644
>--- a/include/hw/intc/arm_gicv5_stream.h
>+++ b/include/hw/intc/arm_gicv5_stream.h
>@@ -16,6 +16,12 @@
> 
> typedef struct GICv5Common GICv5Common;
> 
>+typedef enum GICv5CPUIFStatus {
>+    GICV5_CPUIF_MISSING, /* CPU does not have GICv5 cpuif support */
>+    GICV5_CPUIF_PRESENT, /* CPU has GICv5 cpuif */
>+    GICV5_CPUIF_NEEDS_VIRT, /* CPU has GICv5, and needs virt support in IRS */
>+} GICv5CPUIFStatus;
>+
> /**
>  * gicv5_set_gicv5state
>  * @cpu: CPU object to tell about its IRS
>@@ -27,11 +33,12 @@ typedef struct GICv5Common GICv5Common;
>  * IRS must call this when it is realized, for each CPU it is
>  * connected to.
>  *
>- * Returns true on success, false if the CPU doesn't implement the
>- * GICv5 CPU interface.
>+ * The return value indicates whether the CPU has a GICv5 CPU
>+ * interface, and if it does whether it needs virtualization support
>+ * from the IRS.
>  */
>-bool gicv5_set_gicv5state(ARMCPU *cpu, GICv5Common *cs, uint32_t iaffid,
>-                          uint32_t cpuidx);
>+GICv5CPUIFStatus gicv5_set_gicv5state(ARMCPU *cpu, GICv5Common *cs,
>+                                      uint32_t iaffid, uint32_t cpuidx);
> 
> /*
>  * The architected Stream Protocol is asynchronous; commands can be
>diff --git a/hw/intc/arm_gicv5_common.c b/hw/intc/arm_gicv5_common.c
>index cfadfee4f05..17fd67b5ccd 100644
>--- a/hw/intc/arm_gicv5_common.c
>+++ b/hw/intc/arm_gicv5_common.c
>@@ -176,11 +176,18 @@ static void gicv5_common_realize(DeviceState *dev, Error **errp)
>     }
> 
>     for (int i = 0; i < cs->num_cpus; i++) {
>-        if (!gicv5_set_gicv5state(cs->cpus[i], cs, cs->cpu_iaffids[i], i)) {
>+        switch (gicv5_set_gicv5state(cs->cpus[i], cs, cs->cpu_iaffids[i], i)) {
>+        case GICV5_CPUIF_MISSING:
>             error_setg(errp,
>                        "CPU %d (IAFFID 0x%x) does not implement GICv5 CPU interface",
>                        i, cs->cpu_iaffids[i]);
>             return;
>+        case GICV5_CPUIF_PRESENT:
>+            break;
>+        case GICV5_CPUIF_NEEDS_VIRT:
>+            /* R_KDSPG: IRS must implement virtualization if any CPU has EL2 */
>+            cs->has_virt = true;
>+            break;
>         }
>     }
> 
>diff --git a/target/arm/cpu.c b/target/arm/cpu.c
>index dde03ffdd6f..aba81bfcdb0 100644
>--- a/target/arm/cpu.c
>+++ b/target/arm/cpu.c
>@@ -1215,20 +1215,25 @@ static void arm_cpu_dump_state(CPUState *cs, FILE *f, int flags)
> }
> 
> #ifndef CONFIG_USER_ONLY
>-bool gicv5_set_gicv5state(ARMCPU *cpu, GICv5Common *cs, uint32_t iaffid,
>-                          uint32_t cpuidx)
>+GICv5CPUIFStatus gicv5_set_gicv5state(ARMCPU *cpu, GICv5Common *cs,
>+                                      uint32_t iaffid, uint32_t cpuidx)
> {
>     /*
>-     * Set this CPU's gicv5state pointer to point to the GIC that we are
>-     * connected to, and record our IAFFID and CPU index.
>+     * Set this CPU's gicv5state pointer to point to the GIC that we
>+     * are connected to, record our IAFFID and cpuidx, and let the IRS
>+     * know if it needs to implement virtualization support.
>      */
>     if (!cpu_isar_feature(aa64_gcie, cpu)) {
>-        return false;
>+        return GICV5_CPUIF_MISSING;
>     }
>     cpu->env.gicv5.gicv5state = cs;
>     cpu->env.gicv5.iaffid = iaffid;
>     cpu->env.gicv5.cpuidx = cpuidx;
>-    return true;
>+    if (arm_feature(&cpu->env, ARM_FEATURE_EL2)) {
>+        return GICV5_CPUIF_NEEDS_VIRT;
>+    } else {
>+        return GICV5_CPUIF_PRESENT;
>+    }
> }
> #endif
> 
>-- 
>2.43.0
>

