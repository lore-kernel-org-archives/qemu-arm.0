Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF036606A336
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 23:41:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LGnQ2JDX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbnlU-00029N-P0; Thu, 10 Dec 2026 18:41:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnlS-00028h-RI
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 18:41:30 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnlR-0004Bv-5x
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 18:41:30 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8e292a53ff5so116425b3a.0
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 15:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796946087; x=1797550887; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kuaShX1iyQZl3OB64mCer+q3AmQHPSFIFqA0R6PD6oI=;
 b=LGnQ2JDXcAK0hRrTyNnB0oY+akHqw6lnscfrSu2hHpp7dJWWm4Fa6oa2d2XyNN+5v2
 wtYQGHvQOjgyBhbz0IXjYCPdAISE1jm0Mpf2/8t0iIXd3j7jL8U67odqHgS0nqAjWN1D
 OsocstCko5cKxPIasT9/dXLNwVzvCHPbOBHXCmM34jEIZR41xrTF6oBLQEd4PolKJrmg
 308WdV1LcuV93qO3JbvD3m03MqngwiaKQ0YFIzCf1u+DjtWma59rjoBe+TI4Sa8fV6Ct
 hIOhJVjy/r2RYWelougIeopOLi+UDgeU6bDKRI95esIt7sbmdi9n/Qi/X+l3RPbuelyz
 shSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946087; x=1797550887;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kuaShX1iyQZl3OB64mCer+q3AmQHPSFIFqA0R6PD6oI=;
 b=zlgfXS2+wvy7k00r6osJuRXpv9UcPSmEMw8oy/IFDBVar8UTT/BbY9g4JwZ7pZejB/
 dq4zpouw48RDgrBZsfvsp7NWILSsx/qIBSqn/F5OWVQ8WxNHNJRm/0rCT6yFS+SE8MK0
 pz6ad10O1Gjlo2LGUTqvKs1Lop+5yTea8SaMEHuyTn8eyx3k9KIGtoRAelW1Cs/nW8O5
 c2JTv1ZJGOjUqxt/ESNjRHTd8z09zeTO5GadewbuAaO0TJIpvGS/jUM/0bXZNdqQZtXY
 eom5xo4vYPpUNPQ0sFBitMHi8fxXG4MNwLe2H9PmU2sKgBrwNBERcjhIyCU3YmN0ZcFX
 5FWA==
X-Forwarded-Encrypted: i=1;
 AL+hErERvcE+PtInzoKpEUuFKXr+pX+IQNzNOLBsL9GQzO26TyA7ACAKQpXv0pstkiJOJvzQkWrj1buuVg==@nongnu.org
X-Gm-Message-State: AB4q+uGUX26Sh+QBxoEAKj02e5Tljm2A/cLQOZ1zhOO4R76FdOr9OrDW
 6jJg6LHtuq9FZGvgFsrRmI5s9hOS7qOkNFX9u9L7jovqteAjoXUO91xgDdihwZQf2TQ=
X-Gm-Gg: AZFdTZfcp7WP+ZtoeED0szuWrNbkcQCC1EQs98kF/1I9WAkVFvMovRQxqooa4vXlRmJ
 Fmz1Yt/ziIT+4VUfvBPEDzHXW76zebpG1V0b2b8FGfa2eHDwZAatJK6m+OhMnyJD93k2mjs73Om
 w+gw/+KPDIeeJt+c4FrXgNg+YXdeAaaLDER8xEn9QLRYDkMzeiDFSpdWRTogyzbvVwJKPMjaTza
 qxeoQVTHBaM2bvpCXbOap1fjz0pTfbStr4+eXFEEfeMkPT6z6PRN9/WXWP9MO4zHUFJv2jo63uM
 BHv3OX0kE4IF31NTy28Eip0GSaLiP8JFFWIXDVBWcHX1DUqplSpW9mDgKBuOLdujrU4WlNBcE8j
 fzgiHuxbM6a65B6r0guOhPuXceXmQmlkC5M7ujTMp7mnbDK2wl+SpExI4JEXS2vCHr5Zom0At5X
 6PmfdbYNOZqw2UypRtV7RDILEqAsZUy8rdU2GSd9dDwG2c/Rx2akVwSkPe6nPGAPMKoHtvs7ONE
 ObAABManfxNbWjDqDJSae28WuEb3Hhh9KBPTxmdgMhEM0cwolx9LtapLzl/Tq7H2SLAbRUSe4Ia
 DnJbhbggaVjk1hWZF6U68N61d9GHcbEpPIwvz6YPYSDBAkjuIKo2szkkLxMvrkVv8PtN8BF9dVp
 wVUWy8C7J
X-Received: by 2002:a05:6a00:2e93:b0:8e1:a586:27ed with SMTP id
 d2e1a72fcca58-8e7c1836b75mr993445b3a.3.1796946087340; 
 Thu, 10 Dec 2026 15:41:27 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e7f2550957sm309412b3a.43.2026.12.10.15.41.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 15:41:26 -0800 (PST)
Message-ID: <804128f0-ee0a-47b1-ada6-1495516c395e@linaro.org>
Date: Fri, 11 Dec 2026 10:41:21 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 03/10] target/arm: translate-a64: implementing
 btype_destination_ok for BTIE
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-4-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207154607.18329-4-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=richard.henderson@linaro.org; helo=mail-pf1-x42e.google.com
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

On 12/8/26 02:46, Mohamed Mediouni wrote:
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>   target/arm/tcg/translate-a64.c | 28 ++++++++++++++++++++++++++++
>   1 file changed, 28 insertions(+)
> 
> diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
> index 79e10bec28..851dbb7817 100644
> --- a/target/arm/tcg/translate-a64.c
> +++ b/target/arm/tcg/translate-a64.c
> @@ -10983,6 +10983,34 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
>       return true;
>   }
>   
> +/* BTIE variant of btype_destination_ok */
> +static bool btype_destination_ok_btie(uint32_t insn, int btype)
> +{
> +    if ((insn & 0xfffff01fu) == 0xd503201fu) {
> +        /* HINT space */
> +        switch (extract32(insn, 5, 7)) {
> +        case 0b011001: /* PACIASP */
> +        case 0b011011: /* PACIBSP */
> +        case 0b100010: /* BTI c */
> +            return btype == 0b110 || btype == 0b010;
> +        case 0b100000: /* BTI r */
> +            return btype == 0b100;
> +        case 0b100100: /* BTI j */
> +            return btype == 0b011 || btype == 0b101 || btype == 0b001;
> +        case 0b100110: /* BTI jc */
> +            return btype == 0b101 || btype == 0b110 || btype < 0b100;
> +        }
> +    } else {
> +        switch (insn & 0xffe0001fu) {
> +        case 0xd4200000u: /* BRK */
> +        case 0xd4400000u: /* HLT */
> +            /* Give priority to the breakpoint exception.  */
> +            return true;
> +        }
> +    }
> +    return false;
> +}
Where did you get these?  This is why we usually like to wait until the 
features land in the Arm ARM properly.

This patch will not build with clang, because of the unused static function.


r~

