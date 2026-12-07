Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F632606A683
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 15:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K/ZhmxRv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaacJ-0004r9-0c; Mon, 07 Dec 2026 10:27:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaacH-0004qu-OQ
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:27:01 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaacG-0001yr-3h
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:27:01 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b0d126f631so27391527b3.2
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 07:26:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657219; cv=none;
 d=google.com; s=arc-20260327;
 b=beWE7iLB2d5uRKab6EEe3laJFiB5AfEyEF2XjqLPLGbR25aeCkOTCUkZaCbrf/Wzar
 xohSJQcN66Wy/nNOpfXpe5QTFBMPLibVqjC2kx6GNBq0dDhvcnFpMjKUAK4i+RwDOzFi
 MA0Klf4cg0xB+LF6RZa1ml1d5Fqwz4/X3PzS2y/kEHXKqXcw5rm2EB+5dq7dMx6qRwZq
 FGtj6tGG/j2rlaUKO70rZ9rKt6apDziLjRED8KQJ4tGJxybfhMyJhvZtfLW6mChWptdf
 C3gkSW47sElNI+3QJmLGTmoWVqF0pHUuV5saj8A8T14EM1x82MCJnat2JiN2SuLhVpJf
 shlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=FtiXWtmMz5Uj7GV4d1mEU9dM2/4HNJp5qc+CYQZXYas=;
 fh=+Ep70I/t51vJkdzu2JqtIehFdN3Mr4QGdc0OTca+p+o=;
 b=kAAcDQpaVMEQtBcQf5NAvjOj0kXsJj8CvsA9mfWJ7hq18UcPdlOQlDO8gFbgP2tAzb
 yyrENtS+l9c74OyLlLM7IgRJbyg2sWuepy4TJlD0CgFmgvldNxIwfAQL4qXlWsqAKMOs
 iCkel7HBf896bjbnAgX3TIn7I2WWvKNa2jXMRWdiWhLTUVh/k9mgvpBk2ff4/PNTfX24
 McWCxoBmNy4jzJvSr7Zue/jeqXl9J+jhIQPQcABXSWVS0OEwAIRQyoGR5/3TgDJW9jEQ
 2mcLylMzPimbJZj3LbCKZbG8KTJKoDWwWAZ7PvgJy2Jzc3FF+izOxzYvNNU2OAZVOk3X
 6vuQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796657219; x=1797262019; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=FtiXWtmMz5Uj7GV4d1mEU9dM2/4HNJp5qc+CYQZXYas=;
 b=K/ZhmxRvXGC+0AOW6co8Zln/1r0R/0z0xfSxW1TSrWhfbkniK/cU29zn+IEklE6yoQ
 Ma4M6uWfCxbxAX4jzXj2BlMN8V5a1u/KttDi2Msx4obdYAUspTDVOlDmPJuk8fcD50mx
 NtjN8XtaTfa4WPVAFQPYnZQYw+W7ScVy7xoIJlXvlTKpOYqGVVsRjs8hymnqqN+fJBgc
 b6FDXk6trp+zdXdBFadMdde5SjkRZbLIk7M6TwTxfgUUqlgBnwDfD7wpuKy3oB0e77u2
 L2sF79YS5YOF6PONCfO6lIQNctOOsHIyySlUzVKtOqb2wNkeAO35ih2TTgCeMo44g0rk
 m+0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796657219; x=1797262019;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=FtiXWtmMz5Uj7GV4d1mEU9dM2/4HNJp5qc+CYQZXYas=;
 b=dCkQixwjwRDxDhtpxxdOCsTpyS9gy7PpBmGuaWmf+cBRSq/LmuJ/+wDaTcg1qoTtXh
 0TjkYGD+oPdZT46IKVPjfwUQ9jR1H1VGijDkyN3LbuQCmx9fwUPM3ynDfQDraly918Ek
 xeb3Z3t3RljWBTKTd5M8ITqWMSmQn0ejHo2tyNgCRqv0eGPkmpiogoUGhnzIATb8kXrs
 M5p3OCd4DKO8WHBQ0+sGTYUOvDbRx4wu3/BZgIb8owfYEUgm1wJCyYbhefezzr8whWJj
 6M2j66pFbLfrQc9i/JfMIUQ/oIk6oh/+2MwDjbi4enVB/X6dqTSBOhBLZqhH1In8ALYi
 BeDg==
X-Forwarded-Encrypted: i=1;
 AL+hErEISHm31TJQ9IBBmKBgj0WPGUglrLaC7ZSK5+qfsLjFXm2uS5Pz5BZzpXyNt3WGL7aMqZfyvwlmHA==@nongnu.org
X-Gm-Message-State: AB4q+uHZO+HeiqGdxKSZ+dc2DDy3ryCqwz2hHaxAOYb0OpLC8HzbpWjn
 JDPt1l0JNhoo/6eWT0MiGyGtYCYBx4bY1wgh0PQbudOk1B4IAtRnJofqFx3kf1yWIRDI59lrByG
 ppO+6Az7FV8gNRQcYx1VAoqidDAa1+jUzhs4CdHqVrJ70lmi3/a8z
X-Gm-Gg: AZFdTZdWJgBKtzikjVy8zYuWnZmdyF+caP6FUnk1LmtY+qcmYH23FZYRlOieC1++ffb
 iIsMQcsYZYgq24F3L8ad7d+kclcL6hfrBx5WCMOzidZtb249YVaVtrSeU9Zs4EF1RvP3cGGiJ1O
 rEG0Blv4zOG2xq8baxY6gGWbNHgeOJvf0/G52zX+92+/+I19xJdTLwAm4qj5XVjJw8LKt83C1zw
 ZPhl4nbB+ABxCBjllO9DbCMHQEcqxf6OV33maKoKcZmCIyW6zL8QIop2eT4vhuL9VMQ2CV/d1QH
 AmaAJLmKL6ahC/8F7jklyy9RGdfjYK4YuHERTatV9n/eaWYMEJBm0xQvMACRFDAVHddMA0j4mei
 cVdaPOY11d19/FRroO/zrAFGPuDJifh3ntx/3UnSf6bgKJQPOo04CwlNd0LXPstCx33WvsgoJNo
 RiXyurXnz8/Fgd/wrC9tm3WQ==
X-Received: by 2002:a05:690c:dc8:b0:8b4:d516:f820 with SMTP id
 00721157ae682-8b660d83f90mr51471817b3.45.1796657218780; Mon, 07 Dec 2026
 07:26:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204173325.2007500-1-boxzxd@gmail.com>
In-Reply-To: <20261204173325.2007500-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 15:26:47 +0000
X-Gm-Features: Aa3M54rf3GQPrKZzq851bIGns0C2Tfekn1NBeja3AFwrdS05CHx40azXReH6clQ
Message-ID: <CAFEAcA9XD2db-p=k_Lg5GA9TrjWMegXMmR0z1spuwkGkb=j+mw@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] target/arm: Fix Outer-Shareable Stage-2 IPA TLBI
 instructions
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112e.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 17:33, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> This v2 series addresses Peter Maydell's review of v1 by splitting the
> two independent fixes and adding Fixes: tags to each commit:
>
> 1. Move TLBI RIPAS2E1OS and TLBI RIPAS2LE1OS from tlbios_reginfo[] into
>    tlbirange_reginfo[] (Fixes: 7113d618505b).
> 2. Wire TLBI IPAS2E1OS, TLBI IPAS2LE1OS, TLBI RIPAS2E1OS, and
>    TLBI RIPAS2LE1OS (plus their nXS variants) to Stage-2 SoftTLB
>    invalidation handlers instead of ARM_CP_NOP (Fixes: 575a94af3c11).
>
> Tested with the 5-case bare-metal Stage-2 IPA TLBI reproducer from
> https://gitlab.com/qemu-project/qemu/-/issues/5093 (15/15 PASS).



Applied to target-arm.next for 12.0, thanks.

-- PMM

