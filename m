Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64902606A32D
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 11:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=FHmGk8ok
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeWE8-0008Ht-GA; Fri, 18 Dec 2026 06:34:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWDq-0008Fm-9Q
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:34:05 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeWDn-0003nU-OZ
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:34:01 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-68081eb31cfso1451120d50.0
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 03:33:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797593638; cv=none;
 d=google.com; s=arc-20260327;
 b=rr0Zd/SUDLHnmpyku11afg3xpk/0vNN1O/CFHT3Qpcq5EcAqQ5hSEQ0Q1QfE80nLWY
 +sxNzesjBmLCD/m9ZrkRs/eKkgE/4aDcClOdZilxlPRwt9Fvq/2/SBGETXNriDgXqezz
 5B6ZqA3eaXxPOKkLvw5BAVJAn+6HpT9Jdd2yOGrPqPVfXPuniPg7/E2d1mPKRHaiD+k/
 DWCZmqo4MYRD4ALObSLi1bA7DZdrlP37S4lKOrL23Yhe444Lp6jUFU6ylNNGaDzvAGv6
 2k0RpUN5E/e4M2v2WMiJuWqdqLcQGMdXDsuuyNc3av/cTEK+bhZq3SmKW78Jo57IlSjd
 pmmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Jq6Dic1sVk1DohDnOppNyZPmbgpulYWOTb68AC2dgs8=;
 fh=X07+NLJ3EvsbUGtoeinNBcPdObirQ/HZ/4c1nkAhu5I=;
 b=skn2J0grT5HRLzSuB1OubCFH/3CWhXYGHkCDX/bMYy+YAt3sKLeYKGrWQVWZZp/oQ4
 odzwC8138v8oajsci+sP4jv9MuPj2SJ9J2ZEu37zbqA/HBhCcK95Og7KfPJluj92FQJB
 jAYTSZa4a8OwASRPaYdhX5u/TVpm4lwj2REQ7witgolf/JKlBM4iTGwr7W1mc1D19Ieq
 VxCDyjI32dKTjtrdoO64FEbMknm0a8jhYiGiq1+KK87jlMJCCHPybeFjINIsFWZz7TEF
 sknUiFuVjxffC1wAmpBOmSWRSfn5f5m5Yhlv8v/ubefroaagvS3HPiNx0LUzKwlP8vfY
 zthA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797593638; x=1798198438; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Jq6Dic1sVk1DohDnOppNyZPmbgpulYWOTb68AC2dgs8=;
 b=FHmGk8okP3OL2ObAJrykJgLbA8R+tl+KzQV9NxlQNmPtAm1WAvW2+GL42je0spfZve
 uKwCU128f4Hd4/nsSu14BlRHMxklOe4N19zefLDkDUJHjsH5h5iHkYLJsF60S/KsA3FA
 BG1ZkhEhtIIbTw6qEjNS6lqC2ir27D1fz0nKG2ULNzssLVwIguuXyXmYDWh5tgwtAmdk
 s0jGnMYaI2k7F3Exqb+sIaom7X6Mcm9oyLQLMUVNTi6SyVfztfxT+eIWfrepdnDFpu0u
 uMKlqGzb82PACijJI6LbG2ecqHpf8pKvP/0CDBjpxCvt3qHcQFtuAWYlt1L8VJARTk5L
 2n7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797593638; x=1798198438;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Jq6Dic1sVk1DohDnOppNyZPmbgpulYWOTb68AC2dgs8=;
 b=Q3WCsEVbQ4hyNZi4Wzqu8VMb1YYT3XlkSb2aNr2HZS9VmsgYxJrVgDpzplknmGDjw5
 /wBQhTuZyBjBi1gzU+g4D6LUQle7fHkCeOaloWl2aRrFy/HYHYJH+d9let21MUnML9TK
 Niq03tS0r1/vnc+XUXWfVmCeD3YihgA5PQOCgvB8ZMHVdfbJV815kujHhCf6BJTtt538
 q0/ZM2+boZzWrIN6N7E5hJDOZcNuTXiOaDfgfImHo/u13t16j5WZL8XOZFfnH0CGWydY
 I2qmeOUw2IE9gk0OMQjITQj0JBZrgpoOC9xmUUL7umkYHWOJGQa4x8Him5BbjyNzas4c
 djLQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEi+dLwIg4tz+k8+O8gF90dbhRtNuhQwA/5ZH47QXWLOrhbc1YOBWDdRjb1Q1dIITl1JhVf2xAMig==@nongnu.org
X-Gm-Message-State: AB4q+uFYiKc0O3OQ4vy7njKdnWjCCDY63x/96XrH/WIgaTvZOJ01jw9K
 Jh1/g6gNlthLoHWg4i29jRp4SOo4Zc3BP50a1kiAZJMP2jB7jVjWHv4CtSVVWI7O5F/Hb4UlBSQ
 HiAhF9FnR2rDuvaTrfKnm63We2CDW3ALttAmBaFeCow==
X-Gm-Gg: AZFdTZfm2a6WL7g0a4uiDOW6kEQevXAjB5xUS0jwDgOgFfa7pa/1tgyqk+33XMbQ3Ot
 Vi7UcfFI/ZalafhRnRQ6EX4K1JOECXN30cO0v3OMisHde+i8oNw4qWadAxS5dJQNEeo1xlFf5K/
 1rWnU0QEoZ7XMEhdIzPm1rWOBkEWB3GH3VYNQpEo4anj3Xfh712lFQY4V+Lt+3eeqy4wSqpI04k
 a72ac1Gxw/i3Oer0CEppk1WGL9gtzP10P3emjTtYR6mfkDM/vwtCu0wrxTke5BcMnUwJruAZ+GL
 TW1IJ3eHrv7B7kc6bIf23KLCeK+tVwhIAd3P+o6EO3OFQ81OOL1WFm9Vm4SW/GiWIoCUQkqWxkp
 Z48FHNRigAcszTLw1AWseIjyAovw61HdO//peea66rIZLmeKFHvymCgXYTDcahN9asTaHVXln4k
 V368Umcx5O6x2qqOrCaMIHRgFpwkxMxAWhIBecA05C6w==
X-Received: by 2002:a05:690e:1c09:b0:680:a2b9:521 with SMTP id
 956f58d0204a3-680bd5ba6c9mr1841726d50.60.1797593638433; Fri, 18 Dec 2026
 03:33:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216.qemu-mve-align-1-gcc@gcc.dp11.uk>
In-Reply-To: <20261216.qemu-mve-align-1-gcc@gcc.dp11.uk>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:33:46 +0000
X-Gm-Features: Aa3M54oxeyhMzD0-LoNM4ofe5uA_yFOdBBv-ohvu-2JMbW_fjDG6WyosKa0ayG8
Message-ID: <CAFEAcA_BLVjXNADKzTaGDTvy477+60H-LK=_KOWkA=HTG1yxHg@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Check element alignment for MVE
 VLD2/VLD4/VST2/VST4
To: Dominic P <gcc@gcc.dp11.uk>
Cc: qemu-devel@nongnu.org, richard.henderson@linaro.org, qemu-arm@nongnu.org, 
 qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12e.google.com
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

On Wed, 16 Dec 2026 at 18:27, Dominic P <gcc@gcc.dp11.uk> wrote:
>
> VLD2, VLD4,VST2,VST4 only require alignment based on size, not 32bits.
> This patch fixes this and matches the documentation.
>
> Cc: qemu-stable@nongnu.org
> Fixes: a7498d625fb1 ("target/arm: Fix VLD4 helper load alignment checks")
> Fixes: 26aa0e36bfdb ("target/arm: Fix VLD2 helper load alignment checks")
> Fixes: 28b3745991ad ("target/arm: Fix VST4 helper store alignment checks")
> Fixes: c9bc9f57ffba ("target/arm: Fix VST2 helper store alignment checks")
> AI-used-for: code
> Signed-off-by: Dominic P <gcc@gcc.dp11.uk>
> ---
>  target/arm/tcg/mve_helper.c | 24 ++++++++++++------------
>  1 file changed, 12 insertions(+), 12 deletions(-)
>
> diff --git a/target/arm/tcg/mve_helper.c b/target/arm/tcg/mve_helper.c
> index 4a8e0b210e..1457196ef7 100644
> --- a/target/arm/tcg/mve_helper.c
> +++ b/target/arm/tcg/mve_helper.c

Applied to target-arm.next, thanks.

I added a note about alignment to the comment:

 * The pseudocode implements these insns with multiple memory accesses
 * of the element size, but rules R_VVVG and R_FXDM permit us to make
 * one 32-bit memory access per beat. Note that the alignment requirement
 * remains that of the element size.

-- PMM

