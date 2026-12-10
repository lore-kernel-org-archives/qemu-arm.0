Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41868606A338
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 23:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x7fL+zOQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbnaH-0000Ye-6n; Thu, 10 Dec 2026 18:29:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnaF-0000Y7-2a
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 18:29:55 -0500
Received: from mail-dl1-x122f.google.com ([2607:f8b0:4864:20::122f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnaD-0001iv-D6
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 18:29:54 -0500
Received: by mail-dl1-x122f.google.com with SMTP id
 a92af1059eb24-15ea896ddc8so594186c88.0
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 15:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796945391; x=1797550191; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=aOMyVktDLXeUvmD2UuxymfHKrR7gKAVVNmnylnUN+Uk=;
 b=x7fL+zOQ4U4ud4RxuXMGlAG5KGSKzMxlSocOW3V2y+f2jAckXRdcJVFhlA6CNqJKeN
 1+hIufd/Q+S44mA3znsR2C2L8FYhU0rjP6J4VJRCLW1U8OgX0mCZtUkRBLb16JcuQcL5
 7AwLhVErY4faDN3VXknBDZHphShtlby5yZgMgjFRSuZldcvtW07SZqfu8xxHFTK6I3Xt
 V5fOQzoKroQqxMFQ0twTnjWbPwP4WQBGwasmDoMEq6e+YOFOM8ykXDDXo+c+GjiRgMuq
 1zRrkCOlAKFBd8v2M8gA8QykMvVmvhZFeyjnFqNJZv7zpqwV01ooJrMy3RJ+7IGCbdMA
 pZ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796945391; x=1797550191;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aOMyVktDLXeUvmD2UuxymfHKrR7gKAVVNmnylnUN+Uk=;
 b=upje0smP16jKM/IXY2pKLk63eecWPSLayngYA9tx8NdutBifAHy06HfEWNMDziQwY0
 6/gvRZMzlAzXXVuvDtlbSESsK6IjW8o2otWrZyKn44Ipob3VJjZEU+O8mt+WNp9wDsme
 v9U2MJ/wauL2/YTC9vC5+xq1RKGD9d9/1JnYTFoXszCTRbpZMutSyxYQfGo4AtzhZbqG
 mez/xEx+NLnIqUguFmpChuIVElhu554NE3WEETBNd+lJQDAY/HCQ0+NWOitcDYN2BeYc
 I4HbTuIRSh6DrGonPBmCIewImQasX4E5Em6u8K/g7zLHJmeKSrjQ6dHOaUVa5DDtSvwp
 OEIA==
X-Forwarded-Encrypted: i=1;
 AL+hErFG/pZixLgAVW64rGqLdPtkoMx1x3KqvJnjabOKqMhqOgZQKt3QRn2l2okcvOSXd3yo7N8NLR+/bw==@nongnu.org
X-Gm-Message-State: AB4q+uFmSOiDijSHb8/xRkcZsb7d/dOVk5N/AH/A0WMyECeoXMpwtPAX
 9tthu3P+85uTcEIi3TUZUzarHgAfLocNal+/8aUGEJtoEa2RheuIdBlbKTse1HTDdlw=
X-Gm-Gg: AZFdTZd6QxM+m9xTN5MahaOGUpwaJMGO6ZywwhdsOw/gQ0n7yauoi/SgFxJdOmy6aRQ
 uQ2nCb1PA7cxCc5KuoQLUeP5N8AaDCAffSXdBqBzYZuSvgKS8h+KimLwKjC5uPMqw/Zq1qFz5Sd
 1LFqvq5/xK/N0JT4g+5oJIkacf86EPK6bOCwivNisSpTnYcH98omLrxAkO/AIe5sKTk6jG/8x/s
 T0w38VgRf+hugQZY2xDuwp55ZzTxgvK2JZ7Bt6XSCo4TzG+I246eJPLmGk4JFRjHeQzzY641EZT
 UeMMzTa2y5P65dHK90Trjnp3ak9PSigUpTZiO2SU3/VjhlTKyPt/hXQhJA2WGDM4cX6bhP3D7ax
 c2YVMSY22xuu1qAviguEK/BckwZAmmrBDZgUQKsN8sW5fmTZLCjCdaKm8opYw5H5+fSZfvNQ3d/
 DahxA0Nm4BA28BhXSg7lOcwYRfJ1dnvwGO9V9w8PGnFkDKSnFENgznDwfW+X0XgyrZouzkDAU4R
 wFCQbK3o1rGG6GqnPAjuXVY7JPEGI8OZv4V6OrdzdnXgRK+6g6Sev5wFXrsYfMouAn5gpIgYHH+
 8JrZMLZ94MkqJq4bG5Dsd5SRsbtp+s+DuJS3/f+zvmH/1iiItxv6xx3EcCNykZ6wQg7nZjbfxNf
 Zyo0LOu85
X-Received: by 2002:a05:7301:4184:b0:387:43db:4d5 with SMTP id
 5a478bee46e88-389e34ca79bmr792564eec.2.1796945390935; 
 Thu, 10 Dec 2026 15:29:50 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e46e4ba6sm941322eec.23.2026.12.10.15.29.47
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 15:29:50 -0800 (PST)
Message-ID: <68722d50-3e4b-4979-b87a-1a288e073e95@linaro.org>
Date: Fri, 11 Dec 2026 10:29:43 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 02/10] target/arm: cpu: handle 3-bit BTYPE
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-3-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207154607.18329-3-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122f;
 envelope-from=richard.henderson@linaro.org; helo=mail-dl1-x122f.google.com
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 02:45, Mohamed Mediouni wrote:
>   static inline void pstate_write(CPUARMState *env, uint64_t val)
> @@ -1666,7 +1669,7 @@ static inline void pstate_write(CPUARMState *env, uint64_t val)
>       env->CF = (val >> 29) & 1;
>       env->VF = (val << 3) & 0x80000000;
>       env->daif = val & PSTATE_DAIF;
> -    env->btype = (val >> 10) & 3;
> +    env->btype = ((val >> 14) & 1) << 2 | ((val >> 10) & 3);
>       env->pstate = val & ~CACHED_PSTATE_BITS;
>   }

We shouldn't be able to set bstate & 4 without BTIE.

> @@ -2580,7 +2583,7 @@ FIELD(TBFLAG_A64, SVEEXC_EL, 2, 2)
>   FIELD(TBFLAG_A64, VL, 4, 4)
>   FIELD(TBFLAG_A64, PAUTH_ACTIVE, 8, 1)
>   FIELD(TBFLAG_A64, BT, 9, 1)
> -FIELD(TBFLAG_A64, BTYPE, 10, 2)         /* Not cached. */
> +/* formerly BTYPE, can be reused */
>   FIELD(TBFLAG_A64, TBID, 12, 2)
>   FIELD(TBFLAG_A64, UNPRIV, 14, 1)
>   FIELD(TBFLAG_A64, ATA, 15, 1)
> @@ -2612,6 +2615,7 @@ FIELD(TBFLAG_A64, FPMR_EL, 45, 2)
>   FIELD(TBFLAG_A64, MTE_STORE_ONLY, 47, 1)
>   FIELD(TBFLAG_A64, MTE0_STORE_ONLY, 48, 1)
>   FIELD(TBFLAG_A64, MTX, 49, 2)
> +FIELD(TBFLAG_A64, BTYPE, 51, 3)         /* Not cached. */

Not keen on leaving the hole.  Just renumber stuff as required.

>   
>   /*
>    * Helpers for using the above. Note that only the A64 accessors use
> diff --git a/target/arm/syndrome.h b/target/arm/syndrome.h
> index 2a6fa903f2..ee78584384 100644
> --- a/target/arm/syndrome.h
> +++ b/target/arm/syndrome.h
> @@ -452,7 +452,7 @@ static inline uint32_t syn_pactrap(void)
>    * ISS encoding for an exception from a Branch Target Identification
>    * instruction.
>    */
> -FIELD(BTI_ISS, BTYPE, 0, 2)
> +FIELD(BTI_ISS, BTYPE, 0, 3)
>   
>   static inline uint32_t syn_btitrap(int btype)
>   {
> diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
> index b356393661..79e10bec28 100644
> --- a/target/arm/tcg/translate-a64.c
> +++ b/target/arm/tcg/translate-a64.c
> @@ -170,8 +170,13 @@ static void set_btype_raw(int val)
>   
>   static void set_btype(DisasContext *s, int val)
>   {
> -    /* BTYPE is a 2-bit field, and 0 should be done with reset_btype.  */
> -    tcg_debug_assert(val >= 1 && val <= 3);
> +    /* BTYPE is a 3-bit field for BTIE, and 0 should be done with reset_btype. */
> +    if (dc_isar_feature(aa64_btie, s)) {
> +        tcg_debug_assert(val >= 1 && val <= 0b111);
> +    } else {
> +        tcg_debug_assert(val >= 1 && val <= 3);
> +    }

Surely better to compute max and have one assert.


r~

