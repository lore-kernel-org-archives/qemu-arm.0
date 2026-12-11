Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592C4606A31A
	for <qemu-arm@archiver.kernel.org>; Fri, 11 Dec 2026 22:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AhvXDwrz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xc8tu-0003nw-8y; Fri, 11 Dec 2026 17:15:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc8tr-0003nY-SC
 for qemu-arm@nongnu.org; Fri, 11 Dec 2026 17:15:35 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xc8tn-0005mY-V7
 for qemu-arm@nongnu.org; Fri, 11 Dec 2026 17:15:34 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-ce14634f546so506581a12.2
 for <qemu-arm@nongnu.org>; Fri, 11 Dec 2026 14:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797027330; x=1797632130; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iGicBFPXrTLOeFUwFy0HURXnFDbderxZc8hD27p8tn0=;
 b=AhvXDwrzRqfXwf51BpQpU4F5LXWBEmpbkkJ3hien7QEqDnX87epmzKyuKgV1tYD0Nu
 RMVxSRfY5Ev5Kths63vU87f3xd3H3dWWxvKaa3N3Shemqx8NHmF4j2NKeVV/QP/u+qsV
 t4uHB36bGqMIvgOO1zfRIATpte4S2RSMOhoxb+0EhwB3xNQ21dStebkYI860CUcbTyPE
 6cufmHSk/E0cgUjQs7i8ITO8GW8Bg8EjzYSnyP8SShcAr3pkgk5yWe9+azbC+aHUjHoO
 eYBiz6ihiMvc2jBJvLTGdF4url26CCemWqzbh8oFlrAVB4+V3DkWjvAp8LSqDCjidbQg
 Bl/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797027330; x=1797632130;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iGicBFPXrTLOeFUwFy0HURXnFDbderxZc8hD27p8tn0=;
 b=K1wkeNBMxIFFdZhNcgOfQFwT4iRAzbm5c+Da/Z3hVWIE8Evo3gFBHGoxrnfS9WDvjG
 kmJIAw7XobwycST0DNirgSKxrNB2Dl5+eRpDjYmQdZuziGwLlijNuPXprcrrZE5kPxOC
 DXxEHfh8c0KqASehqlDhS8Veu5AMLCI9/ZOLYr24JZP+53HMqb+aJkJNZZ+w1EotTgdU
 1ppzp63j8YFxMO7J895GjCkqxBaDeNJSkOvhIEQ33nsv3mkaOS9LGmaMs9uSPik0TjCK
 4upHCEjLlY2WzWLBQtA/pFHSyXlEigiiEl5hDEmJxaI4QFzddj6waemJZOzNUxBvNvGM
 o1LA==
X-Gm-Message-State: AB4q+uEvZ7bdfJEM88RY/omXZ+2yGga7kIzdDlDg4zx+UKhguBxPtooW
 JmzXdAsgoSGdhEpH22IOELTX6dBBdjEgFUuzdT8KLEYti/tBInXNQ36CC6wfqzF3mDY=
X-Gm-Gg: AZFdTZcRZFIFMzQMG7tuHJDjoADUEz4JH+gw64fOuAOuiXQLxJVaHwG8ai6rIiY408m
 zHt0mJZO6CkZU+GSkM6sbVFev+CnBWBThvRFltR5huZC98YbSbsIqX3eGxbmbR/MvXKD7lB1QtQ
 HuLWxis367Uspa/qMw488TMUp570ZDMpynwUpfxxnxYP3kdNhWJRB0a4JswpFjN4ax0HBqDokCJ
 wO6TmCctqXJ1qHOX4jdbqQNt2cIRhoWjsYGP0SQbgpWZBWu1+r31GofHV9WLPKbmn/1Gpy/vHHH
 snvE82/2L+8830nBGudLJa5CNMGG8Eu1YDHi6MREcjKabwi8gyXyp9CTbsCFUNOk4u5jsfDht9O
 Mt6I6Ngo8mfbYJgRauOfGV7kFPgIXFquiMWDki0fkIIcRojhigdmE+J0nNlN9Fibeuc2FgCPfKQ
 aFbqA1cKNOywvo+M1Yfu6/omlZVpemBN1LoacZxS6CJEn+WSGs8CCtUFXqjxd7kS8xNLTgFemUT
 t1XFvJcatcusSmuAP6tfwq/rVvTKk7YZ+PNhbJGAETD99Km7+avKoaCfbQUzWcltZGosUq7rcgj
 xnaU4Eo8aL9zpChT+Jk33KGdeM8orju7ntdTiDbCFrBjjcMI+clAqzERHXHWWHpaCkVNusnDGu5
 qfHP3rFky
X-Received: by 2002:a17:90b:52cd:b0:3b3:7759:d2da with SMTP id
 98e67ed59e1d1-3b8e03e65a2mr28620a91.5.1797027329759; 
 Fri, 11 Dec 2026 14:15:29 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf08f04asm5387886a91.12.2026.12.11.14.15.27
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 14:15:29 -0800 (PST)
Message-ID: <cc2df565-ea91-4cb5-a36c-a62a27ba73f9@linaro.org>
Date: Sat, 12 Dec 2026 09:15:23 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/arm: Make FMAXP, FMINP UNDEF when SVE2 is not
 implemented
To: Solomon Tan <root@wjsota.com>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org
References: <20261207173529.4422-1-root@wjsota.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207173529.4422-1-root@wjsota.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x532.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 04:35, Solomon Tan wrote:
> According to the Arm A-profile A64 Instruction Set Architecture,
> the SVE2 FMAXP and FMINP instructions should be decoded as UNDEF if
> neither FEAT_SVE2 nor FEAT_SME is implemented.
> 
> The feature test for these two became aa64_sme_or_sve when
> DO_ZPZZ_AH_FP was removed. FADDP, FMAXNMP and FMINNMP next to them
> still use aa64_sme_or_sve2.
> 
> Fixes: cc80ed3524824 ("target/arm: Remove DO_ZPZZ_AH_FP from translate-sme.c")
> Signed-off-by: Solomon Tan<root@wjsota.com>
> ---
>   target/arm/tcg/translate-sve.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)

Oops,

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

