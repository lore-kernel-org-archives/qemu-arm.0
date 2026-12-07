Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE02A606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 11:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qBA/X48q
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaX3a-0005Jb-FL; Mon, 07 Dec 2026 06:38:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaX3Y-0005Iy-Os
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 06:38:56 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaX3X-0002g7-16
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 06:38:56 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4f4095a7aso23654627b3.0
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 03:38:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796643533; cv=none;
 d=google.com; s=arc-20260327;
 b=Vv60hQWajWHx2PKgmQ1OwnmIvD7VnDrjfZ9lztWm6SjmF72lSWfePpDSwTVM9qwzS/
 HetrjoAhnkEtFNaUh2H6Su05ZCpGdcnYwl52EWaBevSsKp6g/y5jmofU+ARf83Aqej1l
 dIe5k4wY+IRqvmtgDvRfF4aAoKwVn38a6mGJld+mYWWHvp5jLkOPmRhp7fMG053WslHi
 xnKLz5x6KDk01VCtE59Mb6ic5UD+zM6RwCuaPZtTngBrBaDrQnIKAofmHFVO8NTfRYCa
 XTfmJXuOtyNrPvIiVhJ2YGM4Gf6JNCBm07ynM76Hau0GQDXFshhRj9PtW2gP71Qh+yYD
 BqNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=UCC4VpjsCR2ByR9rl5GJjrc2Bx9lANpWY5RFhjUcgwU=;
 fh=OxHmKGxkI5Pqfl2+/fVo7uMhFvuNyOOEIVQ5hB4oPvQ=;
 b=UsCdFsD0RNnt03Qc0X8ln+w1K+SmFMU/TbCnlOu3l0HJfLHQd/ac5Cc52bLVOIl51I
 sZ5WXUegdiQn4vjxrHKPZsT50H0Zwh2b7Ex+MZL6eYZCIa4miHHj3UuPyxkhxP0kk1dC
 Lw11vgzTrxMdD3BfvzxEpeagSvmas5ydPn+1Fe6qHbifvVsqPtFz4gNRMeAl/QNU4bq3
 KppVgGAWKkVGNOrj466nhOVmNVlsr7WlpCgzhtBtihIT2/GAxxFweV/ZZkODOl2J/fIK
 L2jVspua5wfC3Iyj15jfmuBU4hZ6NmCvsvLBcE6MiNV+JR607qDh2UhuEbW2InhBDrmU
 3CnQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796643533; x=1797248333; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UCC4VpjsCR2ByR9rl5GJjrc2Bx9lANpWY5RFhjUcgwU=;
 b=qBA/X48qrVM7OpXgflqXVxE5IQUmwAyOHKY8pUs/+aSnFRdl4OwjZSwjsU7ren/lOp
 Qu63jG2o2ayoyvQ116Mh930Ic0wQpedfgJvigps/20T/ceB6m1bhBjV+thUnYyeQKohF
 d/HvqK/3nDojfYpqDR+ZzViGgmUWUsbeRNvRrD4imXXRDpI1UAQO21wWwkrNa+w+6K2u
 F74Pr0+eFEXDj3JPvqcIGwFsk95ZRM3h2YUAv71e+YBFVJq8MzVrDOKXzDCyX9eRsCD7
 7k05L2D8apttWl0AhNO+AuO1J+Q9uc0U9NoKunf4F6gHJa1Mk1Q7ZA1vKqE0qkh625A3
 kweg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796643533; x=1797248333;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UCC4VpjsCR2ByR9rl5GJjrc2Bx9lANpWY5RFhjUcgwU=;
 b=KOk849Pai7y/E8A768HgDKbeCC9Ys2vXRrix6OzT6ZXN7KDYy1r2zBSCjIiECkNZ6Q
 Qyq5C9iY1ec18T3R6VqkLNPdvFh3iWCMITAWyVmD3Cppvv0lJiNrRpjZ4eapqDsfL01s
 yhbNNnVzFq2tt8q3nnJGXmyX8qMUTQmkpi3Jka7PBBoUZBjzrndbe20VmHuZlNB0eqCP
 uFEOf7+OJE1ukdib4ME/jfAfXpFrWeqf+5Y2y2Nj+BFe97uDvzRLlKAoInaBWhL2Qjh2
 2dZ0gZekWC69buPHB/pAC1knP56OY4JbGYtFELNuCT3GocMmVhtSu9F4CE3XuMCHLDW0
 xUpg==
X-Forwarded-Encrypted: i=1;
 AL+hErGnlQsrZ07A2YEzS9NflBzFJ0jwzwKsTxYfC4YucMg5YCPBW9DjvOfuPDvREwS9aEWmc/YY9grBrQ==@nongnu.org
X-Gm-Message-State: AB4q+uFQAx4hCxV1i2Q/bPtD9/6+SxqtjoEkvgwJcybHaRDQKR2cYPIA
 4zkGzYez5QE0XuikRS2BkgUPWe996o9l9moyrXm3SN5yGsd9VHHNW6tTWQBAVSSeM948C4Dz+b8
 RaiU6JhrCeZnWEWoPxIoeoA7ZqluzrbL35XCGj77YKA==
X-Gm-Gg: AZFdTZdcYrVwaP0lh439oetF8439W1cDqSA3n3QtUQrj8WjQeWF9v+RYV0oJfjpc9dH
 RsiHSUQ+Lt2gtLkdDqxP9KiKWuekmNBEvQLx0iRe5XqumdWghxslpbDzCW6Q/T20OZ9FzSh2Enf
 tTLI+ZdzuGab9VhXwuq1rd01QA2LKBqxKLuu69Li7G8vVWjg7H6BCnp6N6DKV8Jpgb7af/S7lcr
 BQcOBNCOANqb/1cRWN++b7UwJSdFZllo5SQlB6AHA1u+xZFUZHVzAyAAvJXPykqDSrFzk+5u+WQ
 nvULABmWV3oIWKW/U1e9sqKBmhG96FTi7d6junOqihUnFuXQyj/tAbWOTCOVrPcUklRGtuoqPZY
 VekA7jidgMpE+4pO3jvp4sVtwGhyrTocsIeIbub+ucgBAEj1chyEYJYYlMpqUcB89/KW9YaKa5P
 D87ViYGw3CuSwoejcWA7A0VNp70rtjCW9h6CEaMaRP2A==
X-Received: by 2002:a05:690c:9993:b0:8b4:d166:1808 with SMTP id
 00721157ae682-8b660ddb347mr57375727b3.41.1796643533396; Mon, 07 Dec 2026
 03:38:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
 <20261207105836.99185-2-philmd@oss.qualcomm.com>
In-Reply-To: <20261207105836.99185-2-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 11:38:42 +0000
X-Gm-Features: Aa3M54qRv77A9Iuh005WBY0jVpjv_pzEHagNLYiVaKBTppDxJJHAVsmbv6HwYXg
Message-ID: <CAFEAcA8Qa3MTyOpV9bpT8N0uS9-9yLGipvVDT=GXvF2TzAYQ9A@mail.gmail.com>
Subject: Re: [PATCH 1/6] fpu: Use CLAMP() in exp_scalbn()
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>, 
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1136.google.com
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

On Mon, 7 Dec 2026 at 10:58, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> The following macro calls are exactly equivalent to GLib CLAMP()
> macro when low <=3D high, and for no other bounds:
>
>   - MIN(MAX(x, low), high)
>   - MAX(MIN(x, high), low)
>
> Here this is the case because SCALBN_EXP_MIN <=3D SCALBN_EXP_MAX.
> Prefer CLAMP for clarity. Convert using the following coccinelle
> spatch script:
>
>     @@
>     expression v, low, high;
>     @@
>     (
>     - MIN(MAX(v, low), high)
>     + CLAMP(v, low, high)
>     |
>     - MAX(MIN(v, high), low)
>     + CLAMP(v, low, high)
>     )
>
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
>  fpu/softfloat.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

