Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 475EF606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 21:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rsUMRmo0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xg7ob-0006i8-VF; Tue, 22 Dec 2026 16:54:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg7ob-0006hr-5y
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 16:54:37 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xg7oZ-0005pM-Cl
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 16:54:36 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38a2a394335so1633184eec.1
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 13:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797976473; x=1798581273; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=OztSLwLIiHQ9bxHwQbQzONgAvpzUFEuBBDfW8coZoXQ=;
 b=rsUMRmo0iI3h6ud9Jf8oKChC+oTDaa6deEbK1AyaMpfEVkgiWRAnj6OgMMQOZW9HIA
 oI42s+ZFI9tH/wDMn1PnN1AbQan8POsb6RylWPI7kz5bOP0X9a4woN60LreYomtTQCsz
 neicYb3lYcJ2+u0LN3TgjDAHFQtYr/EJ9qR35SbHaRJZUXZd2LpJG3WHXa0E+x3U7BJz
 G97QPK5CWLmAhGmquqpvJc6KFpIRnpWZ1a1JByvqntNVpLr0ggEtJbMcqprFVPDfmdGp
 W89auYlO7gefR0uI2ShDQxR9LfHKUO65NftrImIASoQLLgf4WeDFMEfM7+tvsLqrJyMM
 5eDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797976473; x=1798581273;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OztSLwLIiHQ9bxHwQbQzONgAvpzUFEuBBDfW8coZoXQ=;
 b=UjcH9/daQoTsQHgDgpqQ6essHyqqYWUMILZraYUlknyS5YvADlMaMPqP4PotlH/bVp
 hTAKTTyAJAy3p4qtp0v8A+kIkSqQfy5zV04Eio2+MLFJI3kA4Hb1eIIsmpyVZNtHfbns
 Ohr+SR9u7+S+N9/UnbRfuxbGPx3kpVzAlsI4K+iIGN8EksFVL+4wI3QTO4HVV6vZfptt
 WwaHvI1VdGNYfZ8eovGr9ovcAb/rfDgTL+AXn5Ojb4v9HP3XGrhZ4Q/7HdL+GYFZDqtU
 Jb7nkUL6O5niuz8W0YWBQVlZYzmZ6ex0v2/ZtyK//NQ0fub8taEYikmGnFAjVaJ14MT6
 5UgQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG0urjiT/oixmq2GSc9MCS5QdnRnCxHrqNUMxQeOMsFyHwyvn9dSaG4/QcPA8JIALACxuOfSe/4sA==@nongnu.org
X-Gm-Message-State: AB4q+uGVPVyRCcWaG2lt75BClcRt6VCyXZYtjmXCYEWX7qXXn+ePw1Uu
 7PeaPbEgZdbf3uhgfZQZCmEjZ1xdn3PMkX6CM6soqnEmC5wQ5MjHAIgRuM8mwk02LjE=
X-Gm-Gg: AZFdTZfXHj8UOvImgPsBGEbV/psA2UkaGRtoFpIAs8R3d3X7daA7R+cB4D+Y7ugXTcQ
 sUzdSf0GLIqF70Dj6C/Rzu2XEDDYLaQZUGuwMghkI/Lmyivfnz/VF8c0wUkhSmOvlfVJ6T8I/9/
 4e4XYHFvJrMl4qwGz1C8RwRemYdkw5X7I6iO0UP51OsUqUASt+g0lXi/QD+FKYEuv77deBQDY0F
 YeHjCoEfLtOfFPuIyodxCuIWRBtx1XJbYZN7pH4s3iFZ0PXDt0nZn4tbufkxZ6RH39DI3BLncU4
 1p5RKK+SdWLHDD26D/pxKQRO1d9Uz9jCfXXG2lo6OmF2M0HmD93CaKS1TUikX6DbEJuCpEWynvx
 YBBrln8le+gcfByOn4Q8gNAILyHnMptXPp2/gE9LHnvKcmO0RETBwv4svbtvbNTa7wOLzFOKXHQ
 NzRLEt2+74RktjF4JWNsZbgw+dYfN3Lk0xziL92twOsQjFbdwOAd+jkhZKIQ1qRCPGHZzaOp6Hi
 JyBHCaFyNFBjCaCcCZ2H4heeD6R2lWJNArJFRv0xq37bJ26OAtL9mDs+KfQOrhnG0YsLQioG53Z
 ckwOMkJxqbjyVmOb7gYk5kvnWKJBNqYjy8qMOF+fGsBe4w4z5LaSIhKBn0A8t7iTFdMtzzs=
X-Received: by 2002:a05:7300:4351:b0:386:a70b:75dc with SMTP id
 5a478bee46e88-38b1822e6d3mr5178365eec.11.1797976473451; 
 Tue, 22 Dec 2026 13:54:33 -0800 (PST)
Received: from [192.168.10.140] ([180.233.125.199])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38bfd67a38asm9102615eec.3.2026.12.22.13.54.31
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 13:54:33 -0800 (PST)
Message-ID: <6d3e60e5-026b-40cf-92cc-daabf62f440b@linaro.org>
Date: Wed, 23 Dec 2026 08:54:27 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/arm: cpu: purge HCR_EL2.MIOCNCE from QEMU
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
References: <20261221095915.92719-1-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261221095915.92719-1-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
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

On 12/21/26 20:59, Mohamed Mediouni wrote:
> HCR_EL2.MIOCNCE is a broken feature described as:
> 
> Mismatched Inner/Outer Cacheable Non-Coherency Enable,
> for the Non-secure EL1 and EL0 translation regime.
> 
> It's known for data corruption potential and has been
> retrospectively removed from the Arm architecture.
> The field has been re-defined as RES0.
> 
> As such, remove it from QEMU.
> 
> Signed-off-by: Mohamed Mediouni<mohamed.mediouni@linaro.org>
> ---
>   target/arm/cpu.h    | 2 +-
>   target/arm/helper.c | 4 ++--
>   2 files changed, 3 insertions(+), 3 deletions(-)

Reviewed-by: Richard Henderson <richard.henderson@linaro.org>

r~

