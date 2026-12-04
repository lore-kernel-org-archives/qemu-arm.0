Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BA4606A32D
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 07:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NCbM7GS1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZNmR-0003nQ-C6; Fri, 04 Dec 2026 02:32:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZNmP-0003mp-2z
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 02:32:29 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZNmN-0001wd-70
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 02:32:28 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-48dee593f18so609016f8f.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 23:32:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796369545; x=1796974345; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=TJqsj274yBhJpZGkWkKvjbL07a7GDJ25js6EZs1aJ3M=;
 b=NCbM7GS1CFHyRHzBDWgDvZJW9aS2vwPp3bapbCBN1j3YfSmXi1oG3LsPIc7MrASFVw
 zozaz/x1Bzmwd4KaiyXGxPb28ULcHBxHQteR13wbZHQRlFR7LKxwOWo79Yk0dXzrlzKq
 T+cxdZGkFjuDJzHgSlGHuNq3SwHDUppLij9uuzyZ7McFlIOsBEFYWVr764BqZ8sqFs4b
 DlWWQlFw08b0VYzbYesFap0c9gkWifbA2nOoGErfnCAN8XnLB35edW83oGpQj/2WvykV
 XR019xij/tlI1ODUK9d2d8jkcL4zGEm+AbPgbwNf9isgUpsvSf9xF0olnf3Doa10SZjO
 0TOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796369545; x=1796974345;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TJqsj274yBhJpZGkWkKvjbL07a7GDJ25js6EZs1aJ3M=;
 b=uQEBIwsDhUodmQa0KdvXLVCIfAhVIs4RthTsKbraSg2bX6/iK2vknB2ud9OXuRqwhX
 nrn71jsvOzaZHsMPqIBrHtzxei/7yrTYBeQv4VIXTsm59QT9Vlx/P6D/9HLL514HA9la
 ZUsv7QLykWc4ZOPa0hIzNidiqhEnq2MHu2iOMsUWoYDOqVixgNhwf9xz5M8iIdQW9FqV
 nwLzhW9TXAPUN9Noba65InSkPTmCOxqjN4HaPIpix/QNLMdVZpyv+T4mPuX9lLTnSzOa
 7EczLMhnKz2LhdKJrzojN4t7VJo6c/vroOqkSo1zK4JAUsinID1xZoCTv49kh5nS117r
 0KOg==
X-Forwarded-Encrypted: i=1;
 AL+hErF4TrgR7iOK/1oDnFHB2f9kaERgd9jgbVzxwB5bZncGJZbEf/NWGyn/qegFz3hKL7jyXaecg/mUYQ==@nongnu.org
X-Gm-Message-State: APuU4Z+o6Yf/VfOeh4802jk3ESb4GitZQjq6zh5TtuOyiwSq5UKk/jnH
 g8FCUYMl4omhutqe6WZHljkO9FSwp8+NW8Vjx+XysurGmtyO4bu2vTyxGb/Oysc+g8I=
X-Gm-Gg: AZFdTZeK/qevq1rI1JW7E10G4tflbvXNAKi4gBzvJypXM6os5VwLSyvXIz335LiFmGb
 jhPprRWbsUHlHBOXc+trlPLKYg6vo2QW1Itq6AJxrwJku8Z0feJwSuGhs6aNOJBKw73Q3u/52+r
 nDJ+zwW4sFYwk7IzL6nLfVFMEhrSU5DsnMc6hcJ53DXgbkqhMD2uLCHagtNGxqjGnlbphX52nwQ
 4GeezzUB/Q7ahdpkKkjAppLjC7TiSLjMXgMdUn61rWp0CrGMrFZf6MpuH7AjfP5rxoS6c0sXYFu
 BUkrT5MOaF6vs9h1zv5NymYqL3r/MC/lvGqxs9ZWSw8yUJue7ftlS0cz6Czwe+yAuvMYUd3JQoH
 61TV2MHeq6ZmxQC1NBG4dH6Gu7iE8m7n4o6u7P6fsJDf4e8ebXiJ/ijBTJDa9jR19Q1OPwFK2Xf
 GfmDTWPyZXT7oA+65gHp3Y/rbHLJiRJsuajvJUgbXlEHGCFt8tn87oXKzPAuxQI2rqvwPwr92Fv
 eQkO3F6H6Usb1LBevxrtwGSNxLiXHg3jqQSNbBTr587gc0/DBhRCSmhKkyVG1eTb+4G4rfJoIzP
 KaffKzHM+GLBLL3jblLeYZnQkKduZLalRFGq1+7/6lkCCm1MAvGVoX+FPMg88DmGTME9OOUw5hS
 F5YIZ+msWtEhgeIhRgRPRBB/kg+/R3lQ+9SNRl90cfJDozsnmltj3XwfJKh7vJbiBXz2lI9sWRA
 JB2gKVAg57rw316c8TRZwI5iHK39QclrT/t6L75lZPUSbY/GLP5YEW7dkbpiL9Mf1jA6R4rIVYm
 EJE9+HJIaruDouHjQ==
X-Received: by 2002:a05:6000:98c:b0:4d1:45e4:6e12 with SMTP id
 ffacd0b85a97d-4d1e291c48emr2289512f8f.3.1796369545049; 
 Thu, 03 Dec 2026 23:32:25 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d16e29b89dsm4333250f8f.8.2026.12.03.23.32.24
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 23:32:24 -0800 (PST)
Date: Fri, 04 Dec 2026 09:32:10 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 14/77] target/arm: GICv5 cpuif: Implement ICV_APR_EL1
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-15-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-15-peter.maydell@linaro.org>
Message-ID: <tpiflz.1xxppje7dzylh@linaro.org>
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
>Implement the redirection of the ICC_APR_EL1 encoding to the
>hypervisor guest's view ICV_APR_EL1; the data for this is stored in
>the ICH_APR_EL2 register.
>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

> target/arm/tcg/gicv5-cpuif.c | 30 +++++++++++++++++++++++++-----
> 1 file changed, 25 insertions(+), 5 deletions(-)
>
>diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
>index e012bd76897..ef37e33fded 100644
>--- a/target/arm/tcg/gicv5-cpuif.c
>+++ b/target/arm/tcg/gicv5-cpuif.c
>@@ -99,6 +99,17 @@ static bool gicv5_legacy_enabled(CPUARMState *env)
>     return false;
> }
> 
>+static bool gicv5_icv_access(CPUARMState *env)
>+{
>+    /*
>+     * Return true if ICC_*_EL1 accesses should redirect to ICV_*_EL1
>+     * (i.e. we are in a hypervisor guest). Note that unlike GICv3 we
>+     * don't need to care about HCR_FMO. See I_XVDWC.
>+     */
>+    return arm_current_el(env) == 1 && (arm_hcr_el2_eff(env) & HCR_IMO) &&
>+            !gicv5_legacy_enabled(env);
>+}
>+
> static GICv5Domain gicv5_logical_domain(CPUARMState *env)
> {
>     /*
>@@ -522,16 +533,25 @@ static void gic_icc_apr_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
>      * With an architectural 5 bits of priority, this register has 32
>      * non-RES0 bits
>      */
>-    GICv5Domain domain = gicv5_logical_domain(env);
>     value &= 0xffffffff;
>-    env->gicv5_cpuif.icc_apr[domain] = value;
>-    gicv5_update_irq_fiq(env);
>+
>+    if (gicv5_icv_access(env)) {
>+        env->gicv5_cpuif.ich_apr_el2 = value;
>+    } else {
>+        GICv5Domain domain = gicv5_logical_domain(env);
>+        env->gicv5_cpuif.icc_apr[domain] = value;
>+        gicv5_update_irq_fiq(env);
>+    }
> }
> 
> static uint64_t gic_icc_apr_el1_read(CPUARMState *env, const ARMCPRegInfo *ri)
> {
>-    GICv5Domain domain = gicv5_logical_domain(env);
>-    return env->gicv5_cpuif.icc_apr[domain];
>+    if (gicv5_icv_access(env)) {
>+        return env->gicv5_cpuif.ich_apr_el2;
>+    } else {
>+        GICv5Domain domain = gicv5_logical_domain(env);
>+        return env->gicv5_cpuif.icc_apr[domain];
>+    }
> }
> 
> static void gic_icc_apr_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
>-- 
>2.43.0
>

