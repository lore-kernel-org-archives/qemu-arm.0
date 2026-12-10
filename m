Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E5E606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 23:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LztOSTWg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbnOV-0004tG-OY; Thu, 10 Dec 2026 18:17:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnOU-0004su-5g
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 18:17:46 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnOS-0001lF-Hu
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 18:17:45 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b4cd193b50so142424a91.1
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 15:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796944663; x=1797549463; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=fqvtfrV/EMwhTL/j4hYf6V6YrBm8j04HFb78r6tjb/c=;
 b=LztOSTWglFxZvCFUR7JgDJ36G/g9kES/UvfHUDq92ZLNCd5Ta0bNxBFOw2t7WWqgeT
 6+uUenYq9b77Ah64n5blh/bPdCfkKO30NnGlN82aNRiobJlBa8C1vA7Ug6YDX4TfBUxb
 8p70MJ6TJsDg89FC3FL5vqa7FyNlOo1Ei8zGevIlmy37aoVMfZ8NflPfkCgtgY0ik+6j
 Ik7Kwe0M1TFEwsvMn9f5FJBtIPVfNsBpLZ8s8gSNg9JxOdbhGGGm9Ppc36k4G1l7vwAr
 v23tsDEIG0Y1WPUwvFLGQ6rHnwueduEpRbMN3ypjEHRUAX1uWezMD1yIz2LMvqIMgcX8
 zJXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796944663; x=1797549463;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fqvtfrV/EMwhTL/j4hYf6V6YrBm8j04HFb78r6tjb/c=;
 b=LbZiU/5KFI5Q/O38pcAtis+3NuYVDSeliOVmulhCdUvjhfKAusXKjuOmZ8U9NsS6aq
 kXIkvp6yFv6uvsHRKnXlfL40vlQH8IDFAyY+CzJWE7t1enPbvAjiW6oWgpAI/emQxtl3
 TX+L2ca7/rXpboiBiMg4Y05VpikRdrRk6/nuC5iEpnY3BztIIz4/uVWpYETeeJwtkzOA
 NySvysgvJGEWDITRoQBMWEWXzOjPjay95I9kOXWpRqgeJ9qAxfiYzuNSpLteTfARKwSG
 oD10vTx1AmXdsZ269c2cGk0pTB38B8FpsaMPnq45Cs4UiPhrToOKeFp0gF2+Ywgwr1N0
 x7XQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHEE7praOhpgadYizRN9c0N644jwi2KuIEREnFrzL5o5+jRr97NDx94Yn1h+I9dLn42QutZvA6oXg==@nongnu.org
X-Gm-Message-State: AB4q+uG1bYbr8ckVrGldFk7TBawYp6hBavJBuMuMo4fXNmfNs55B3wZ9
 M6w0RPWNefyxP/yiY9wHy+fp3VEFuepg+7GwBbue2NlovgwkUzuHpAgNoKf5SPTEczQ=
X-Gm-Gg: AZFdTZcowJSAfQU1wiZFJVqQrlZ6o8jKNRRuJR6tOpIWq6mjF4/5vpRlrfM7wHhkQ0y
 YyI0sG2lu+oo5RaYMK5Ask2MgRw6N1XCTarxibEtfhfzByuM/KCz5lFRhx5WGS91AwyedF4vWxx
 Q8baINQUgQ2suYU6N09NkEQuDbTyTtTOv/GEp5W4KZE+3I3W3+aU0Tn87EQd2J2rFq9n4123KZy
 JISTPAaO/ami/RJGDCSeS6LMrHMzdqPSd9RNEY4hu/SGr6k/XBReiXdSK9cuT8DyuGryq9W7ouR
 pGzJaBvDJFfxidyudysFvAuSZ5Lu4kXCKe07b7/H7DFvWHEZSaCUEFFLMasZNmGm5qw6M5QrYYu
 UCG8EozCWlM/u/BlGWjURa2pK+SLh6MXQqHQ05iRXdUMAUXT95wa4ph9C5ceaqsUrUWfDP9LjST
 utiBCLx7IZEk1faRHDH3rXHQbCBYsYf8bL+E9oDGxu9yb7/Az7YHkwnQGIJbwC/ASmg9lD29CcV
 783xN4w89ctf1azIqFnkMeWsD20MAFSeHrRyIMrzgEsw8+olXCI5PtJbX8+Cr/XUYB4uCA6tjnd
 Ohv3jzYde2hFWOj8hoqSYo02pYLN1nYcr2U2TIOSeVITjUXa2BzZuVvI1gX7njhsILCmQdkr1Wa
 TrCXpQKWF
X-Received: by 2002:a17:90b:1805:b0:3b3:bb55:d9c with SMTP id
 98e67ed59e1d1-3b8ba1c2f0bmr505692a91.2.1796944662506; 
 Thu, 10 Dec 2026 15:17:42 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d8c3csm156066a91.10.2026.12.10.15.17.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 15:17:42 -0800 (PST)
Message-ID: <90cf95eb-8c0d-43ad-bb96-6c987f0d7122@linaro.org>
Date: Fri, 11 Dec 2026 10:17:36 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/10] target/arm: ptw: implement enhanced guarded page
 bit
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-2-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207154607.18329-2-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=richard.henderson@linaro.org; helo=mail-pj1-x102d.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 02:45, Mohamed Mediouni wrote:
> FEAT_BTIE exposes an enhanced guarded page bit
> through FEAT_S1PIE.
> 
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>   include/hw/core/cpu.h     |  4 ++++
>   target/arm/cpu-features.h |  5 +++++
>   target/arm/ptw.c          | 35 ++++++++++++++++++++++++++---------
>   3 files changed, 35 insertions(+), 9 deletions(-)
> 
> diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
> index 5d1b624e6c..f95552e67b 100644
> --- a/include/hw/core/cpu.h
> +++ b/include/hw/core/cpu.h
> @@ -271,11 +271,15 @@ struct CPUTLBEntryFull {
>            * Otherwise, pte_attrs is the same as the MAIR_EL1 8-bit format.
>            * For shareability and guarded, as in the SH and GP fields respectively
>            * of the VMSAv8-64 PTEs.
> +         *
> +         * Enhanced Guarded Page is defined only for FEAT_S1PIE indirect
> +         * permissions.
>            */
>           struct {
>               uint8_t pte_attrs;
>               uint8_t shareability;
>               bool guarded;
> +            bool enhanced_guarded;

I think this should be represented as one 2-bit quantity, because it 
turns out you pretty much always need both.

This could be two separate bits or an enumeration, since egp depends on 
gp also being set.  I guess you'd store in uint8_t here, to avoid too 
many target dependencies in a core header.


r~

