Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E987606A31A
	for <qemu-arm@archiver.kernel.org>; Fri, 11 Dec 2026 00:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Or+/0wqm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbo3o-0006cF-Hl; Thu, 10 Dec 2026 19:00:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbo3l-0006ay-2k
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 19:00:25 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbo3j-00037c-9b
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 19:00:24 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1b5d5df1f13so425837c88.0
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 16:00:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796947221; x=1797552021; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oZMm0SUDqVZtNwxOXaDHIa9pUrdTXR2oEFysQkJSRFk=;
 b=Or+/0wqmR6s3V3u2L3LA63ZP+Li2r63eFb4ijbc/GN5D9+IE+Bt2b6eT8+lcgNvTvw
 wjsee0Ri9yqs+7EmzRByoSTa2W5UOSN17hst7zJab/9U7hSUPnGTCxsgSU/fjSpt2fOh
 36PGTtoqT2M2vt6rgk5mL5p4dDj/Oihje9L0vesRZ/af3JreTcZw2kXdK6rrDC4IasYG
 nRBOMMmtawLikLhpH5FYbJyI0gJDEdnB8ooTlkkRSMKhzjh436MQqu9crByRae5MG7w0
 qgLTyX9ab9b0v5xczRttZqnrAHzaEwZYLaj3YsMIqGxZtW+nOMyMBxeSE+LCDwuVeT7R
 kBxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947221; x=1797552021;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oZMm0SUDqVZtNwxOXaDHIa9pUrdTXR2oEFysQkJSRFk=;
 b=d9uklGMAV40fCLBqRVqD7qHoC1+ml3agvs4XFKjFUiYoR4qENJ7w6Jk4L1VXM0Wy8g
 bZhVNV5mCXRlpZ2VSpNqads4I9gzqPUImgjvxl9I9G0PiDA58246B7ADzB5TTpwS5EH0
 KI9s9gfoad7GJszt3Oi1Gu8/sYBtRfZcdQwioXxfDIBxxE2Ju4TWQJN0aPjnFzZMSCWB
 XZFsbWQ0ImNUJUUt7fOg0bURuLIMWpbmkmRCKCTCEFz46RJx8ukYy5ueZVIA6TY791cS
 A9+jvxW/wHPWr0AT/dId4Dt5S/wGsGFW7+qadVosEcSRnj5wpsrOhhfiepZLCFxezyL3
 o4Dg==
X-Forwarded-Encrypted: i=1;
 AL+hErEjGtssIWereoG5VRI0+kPiyqKhU/pJaUxNJFhLUrwS98yeojFgujKYtiQotlblLURwagP0jNd3yA==@nongnu.org
X-Gm-Message-State: APuU4Z8KimUF/VDOxIWIOAJe/sVDboNO6zQYiRb/MGtc/f3vibJrgRVf
 ob2kKQZnCYUYpTxe/+gK0Nm9xgmNsvKgiK2QIiLM4dZyVN/8FgMRGHrNmbvZzUnWld0=
X-Gm-Gg: AZFdTZcoe0kOpj0Gn2hcYCZlFKJzTzki0xSpmn4clhpvlTqYHX7M7xbZp8R6DIcR+XT
 2OfKbX0mz5bjHIZvz37m/NZz0QEoMtAxyzbnuM84KZPHQ2sN9OjWNInemCZAPqYdWSjrBoPku/P
 YRwCTB6IV7rGFNp0jUfS9V0G+NSDkVsqfSTgYZsaFY5+FiJYRUJsGh0+DnGA/Us46U+F6aQyGwo
 SqGfWJIBHtEMWjE08ZmZTp/pgE4ZrpiaQ/IdzJ7ljpj8GM0+yEqL0NMN7KkNMj6YHw/gduB4S73
 U1oAuyq2zwNCJ39BvkAKpiq4fCOYwVNFNna28plA71r00zJXDbTh73Zq6wqk6iuFJtQEdLM8jCA
 MJW2qClTnAYQVvLd+nJaKcRfep5vE9V0SCgD6AJqnT8LZCa6akmjGhgW9KQ7QjgoDdxH4UzWTNt
 2urzJx8pwkzbC9WH9xnT2Z94K58h1+MhCCScHzN3P99DWwB4AF4PtBecy6lmSdKqWL2NIvJaeSu
 Z1kvg5FPeHeoBGtRalA7iFqLNBgs6ly64hgrQlDkXYf23abxHW9F7TQM1UMvJKZqaCApEijyrZU
 L8qhgG4S22CMzfBGkkiYk+2GZ6R0fm4QjY85uJmpf1dj3bQvu8b0DFMTQY7vIWj2FJB58hkxoNC
 OOfjPJtZ853T1pEbvUpFzk41KXSZ97g==
X-Received: by 2002:a05:7023:cc4:20b0:1b6:bd6:2e84 with SMTP id
 a92af1059eb24-1b614d766femr921420c88.13.1796947221237; 
 Thu, 10 Dec 2026 16:00:21 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b6168de63asm1132612c88.11.2026.12.10.16.00.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 16:00:20 -0800 (PST)
Message-ID: <9026f4d1-246d-4b3b-a211-a07d1271584f@linaro.org>
Date: Fri, 11 Dec 2026 11:00:14 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 06/10] target/arm: translate-a64: set BTYPE for b/bl
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-7-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207154607.18329-7-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x122b.google.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 02:46, Mohamed Mediouni wrote:
> FEAT_BTIE has BTI on PC-rel branches, add support.
> 
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>   target/arm/tcg/helper-a64-defs.h |  2 ++
>   target/arm/tcg/helper-a64.c      | 31 +++++++++++++++++++++++++
>   target/arm/tcg/translate-a64.c   | 40 ++++++++++++++++++++++++++++++--
>   3 files changed, 71 insertions(+), 2 deletions(-)
> 
> diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
> index a64bb67d00..c3e793927f 100644
> --- a/target/arm/tcg/helper-a64-defs.h
> +++ b/target/arm/tcg/helper-a64-defs.h
> @@ -131,6 +131,8 @@ DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
>   
>   DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
>   DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
> +DEF_HELPER_FLAGS_3(guarded_page_b, TCG_CALL_NO_RWG, void, env, vaddr, i32)
> +DEF_HELPER_FLAGS_3(guarded_page_bl, TCG_CALL_NO_RWG, void, env, vaddr, i32)
>   
>   DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
>   DEF_HELPER_FLAGS_5(gvec_fdiv_s, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
> diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
> index 7e96f25033..2d60f6efee 100644
> --- a/target/arm/tcg/helper-a64.c
> +++ b/target/arm/tcg/helper-a64.c
> @@ -1796,3 +1796,34 @@ void HELPER(guarded_page_br)(CPUARMState *env, vaddr pc)
>        */
>       env->btype = is_guarded_page(env, pc, GETPC()) ? 3 : 1;
>   }
> +
> +/* These are only reached when FEAT_BTIE is enabled */
> +void HELPER(guarded_page_b)(CPUARMState *env, vaddr pc, uint32_t small_disp)
> +{
> +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
> +
> +    if (is_egp) {
> +        env->btype = 0;
> +    } else if (small_disp) {
> +        /* Small displacement */
> +        env->btype = 0;
> +    } else {
> +        env->btype = 5;
> +    }
> +}

Is this correct, that btype is always 0 with egp?
I'd have thought !egp would always be 0.
But again, where are the docs?

> +
> +void HELPER(guarded_page_bl)(CPUARMState *env, vaddr pc, uint32_t small_disp)
> +{
> +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
> +
> +    if (is_egp) {
> +        if (small_disp) {
> +            /* Small displacement */
> +            env->btype = 0;
> +        } else {
> +            env->btype = 6;
> +        }
> +    } else {
> +        env->btype = 6;
> +    }
> +}

Long displacement is always 6, which is detected at translation.
But again, seems wrong.


r~

