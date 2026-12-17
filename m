Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10264606A323
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 13:58:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BjWUTKHB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeBzw-0007iK-In; Thu, 17 Dec 2026 08:58:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBzu-0007hu-BQ
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:58:18 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBzs-0008BD-J4
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:58:17 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-68093fbb824so607820d50.3
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 05:58:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515894; cv=none;
 d=google.com; s=arc-20260327;
 b=sFcxxtxH20NJOjEkFz2IYczg7p4Hjkm6YdfVaye323Yev/9JjzUGNl/ZWovDVJsPlU
 38yPbIpaL3En2WFZ+e/F/lBjP/b7BlqWYW8kZefCL7Qm5Rmk1y4Fowc3EFBv7rtBHRE5
 1RDIjZQBAY0MU4GWHYEGU7y/4jA9xpQ/9IM0O8SFGUzbm/9/5ki+7A3fGack0FfwMvy0
 HG1I3JaZHDFlrbIWRkotLCUJu57f8A3XSGNTz1XvjFEhPdQIXjESPqZXvn4h6CrOGbCW
 FEs9N36BZrMRHY+av/oQePhg0LqEWAiJ6vivzrXF51uSPGZ3oRAqOraFF4q9yGmeHYIW
 wDfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=Z5YIHEy73rFj+Rc9SkrF+n0UEDepUsKt7TZhrpYqHfw=;
 fh=QnmRzl8hJtD6GNTf/WrHd22PRz2kw0PjEcT2ViG08OQ=;
 b=bzIHZ7UzXWHAaX02jqsUJsURDiI6YkgyDH3eSc2O6gSRgI05BtPVO8SS4YY+tr1QLG
 onkJBPjqwgIkXBb5ufDmXAOKY+Jdm2iuCJ7yEr1AhDSEzUOUpoe3KCgDpHNRvTTOR2dS
 a1iGKcRASfQV3VJ0mVe1iO88bqY+d6z1433+5tDOevAos5DkiHCnE8IGYCfXChbQ58BS
 LSS2Q7cz9aGfEQGnKL1lVH0DTvPeLz9bkUInyCKaCSjteXGIlkBeDmzeeElZFvy+aDAk
 getArY/gefixvmTziBTmCmu/e+H4Ro6XVB9xIQ4NmVOvLXtYmwmRNlHvupYP7Be+ondn
 ZOUQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797515894; x=1798120694; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Z5YIHEy73rFj+Rc9SkrF+n0UEDepUsKt7TZhrpYqHfw=;
 b=BjWUTKHBXZE6XslXi5B6uI5/tjdD0HEkGx3lxW1eaSzNF9ok/GJaqCk1mPAidDPyix
 5UeAIICWtW5HYSiKiwGhtLbTTtvBawaZsyotqG1vDZRW4gCZRW5fIb6lBnuQEQG3G7O6
 Y3z0Z8Nh736G4/oNvOKdYWhaRd2EzWppD958x6QRfkYoc14HhdNNlvfmh0BlGgv0FIdn
 7Q7Liq1/l8uUycNJnWBkn//FN7vzb5v6F5ofG95lKtFYuPLe+99R6Zz5OKuAzBXWduW1
 ZmhHsQcYsV/nsgkRE2dlmdxuZIR40ECzb+UzZeD1OOUrjJS/+ovfyTlalbrwacaltF/s
 WZ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797515894; x=1798120694;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Z5YIHEy73rFj+Rc9SkrF+n0UEDepUsKt7TZhrpYqHfw=;
 b=aEL6e79heVYYedTOVU0fUI+F8QqvVzKT0GKzqDF5cviYEHdfrrVo4RFaJqUJVushAV
 AA467PJtAmwYt7ngMCHNEFfotAklFKGYCO/LjbpGo/cgcpoOB0I1SdZUFs5ZoBaE071Q
 8Ql1DohodQWE50jkaSwJhnz/SWN9Qq/oqa4+iR2bFqqRfLYhV1r85A+vj8hCL1TM2cjt
 Yh8eZLJncce3M0AafScoo64uaROnopA36gJoRIiyuY9zXPKhn+QjQxUsjPM5k0lTKLfH
 g9jFnF8WZr8lSBFhKjPIC9d1XrCouIUY0f1Ly6vHQn1G40dxdiZRE+feG9trG2dCMC0D
 j/uA==
X-Forwarded-Encrypted: i=1;
 AL+hErHoprXhljJTspO7NzT55fjwrgPoMW+U+411QSHKqcHvn7sSE5u8ZeaBFDatmEtwCR7ObT4AfSxjbw==@nongnu.org
X-Gm-Message-State: AB4q+uFxIMraZZXMF8FbDOHuHdV9MTovRezuCL+XpuM8b/X5eaRfbs5X
 QobtdetMC+99XOYjwn+71R8R0vJoSas+NsIyd91QWWah08dBDDL53m96CWJ+KXKs8MrHONJlRFj
 iltQFU6QqOuTVvApEy9+viDvPDsx7UcIcalhjuhEg5Q==
X-Gm-Gg: AZFdTZd+ptUEiOWD2o7MX72ICH3HLyYVKkC1mcoylTH3Bpkp2hnV/99z+2sBzwWFOrx
 ZI6kWReWU+xL1rpOxzV6O7+pArpPdHO2OgPUW4znLqCNwx7ZOGx5rkoGDeOD2hugJ1FZTNAQH01
 nX1ckOVelBykAwy3YtKM5BctFOi964HlRRCg74CcH5SBUFVEiNRi/eWiiJTFScCN+k6tFJmtUeN
 o0Dj5UnCU36KHXLigy7LOGT+A9B4GVM3P53Jw55hq/DSSI/Hr4ppV+VF28ty/lWtaezyF6iD9pS
 HAE+ifQlSo8csKaEDosXYw5vgP3NsIPcqBTZJFgm8CuKwJeFRpTCFd7Yxr9EBtTuw9YWKEWhhmi
 y8pIlf/LGj25JArGOK/UOfzNdx+/GNJvn4oi7BPYzBbOV7qnXXUzB1wWvW96JceoMTXJTszm5RZ
 pbijRI/u1xuui9ZZR2Oz1ItfXB83Qn/PIsHHCdShv8CQ==
X-Received: by 2002:a05:690e:14c3:b0:680:47ab:163b with SMTP id
 956f58d0204a3-680bd3763d5mr547595d50.15.1797515894107; Thu, 17 Dec 2026
 05:58:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204173333.2007543-1-boxzxd@gmail.com>
In-Reply-To: <20261204173333.2007543-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:58:02 +0000
X-Gm-Features: Aa3M54r4_SYbBaUzE-KsQwww2fwb1kn_DbwJy2R3BU_P9az1bFyC_zy88bbGNAI
Message-ID: <CAFEAcA9ydh==4NHAjRAFq6S2L-1P2+shrU8grvmSmSwPZq1fFw@mail.gmail.com>
Subject: Re: [PATCH v2] hw/arm/armv7m: Register reset handler for all CPUs in
 armv7m_load_kernel
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb130.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 17:33, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> armv7m_load_kernel() previously registered armv7m_reset() only for the
> single CPU passed in, which left secondary CPUs on dual-core SSE-200 /
> Musca boards without a system reset handler when SWRESET.SWRESETREQ is
> triggered.
>
> Follow A-profile's arm_load_kernel() convention and loop over all CPUs
> with CPU_FOREACH() to register armv7m_reset().
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5090
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
> Changes in v2:
> - Follow A-profile's arm_load_kernel() convention by looping over all
>   CPUs with CPU_FOREACH() inside armv7m_load_kernel() instead of moving
>   qemu_register_reset() into armv7m_realize(), per Peter Maydell's
>   review.
>
> Tested on mps2-an521 with the dual-core SWRESET.SWRESETREQ reproducer
> from https://gitlab.com/qemu-project/qemu/-/issues/5090 (3/3 PASS).
>  hw/arm/armv7m.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)



Applied to target-arm.next, thanks.

-- PMM

