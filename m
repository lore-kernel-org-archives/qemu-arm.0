Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B917606A323
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 14:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hEEbQNIu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeCnR-00060p-26; Thu, 17 Dec 2026 09:49:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCnN-0005xc-8D
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:49:27 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCnL-0002jm-Mj
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:49:24 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-680c678a6caso270542d50.2
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 06:49:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797518962; cv=none;
 d=google.com; s=arc-20260327;
 b=iTo5TNTaWkFetY/qKpt82evWMqxsN3ZGc/CTRLSz9drGVIXpKt7/aC/yhUVeaw0F//
 16qe1IgVj5jZz8qm7v7vKe5agOuMZ1edSvJOlW3S0VnLXcnzGMuDIfKNgS5uFCXMN5h4
 s1oqnOJPdFep7H8vKAB4xpFY2xR4zPGyLKacVkqHaAIFyiDrH+Y89sZ1MkA+ZPIzazx3
 WLoPKjySLSjSZNVOEEObXEyzHsmTbRuz8m9KKse6NR5dWO1eND0ndkF5E/L/hORP+I4B
 zdRtqWGEluuBNFBT90bPuK0/K+jIOgBm3uwTwZE6+dVdR5xkCFPECSQUVUBiQUS/Ohie
 diRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=bAsdEJrWZ4Ad3hnkB87QaS/hoPMFKyTBhQ9fC/MgxFE=;
 fh=havW/XlLcwZyizJ/RJ9EfUfq49srYYSsBKdT59Y5two=;
 b=WGYWrYevlGzCQetFnnQC1sBlkjNRTuJZP5Tf/Zi+TV/dl06hklLONdUEb+yyNjR2WE
 hJ5HpRi0QvUT92DkD8/gaxwyXLGs8sTExj76z2/OCfWwiD6nTsZwnEvLFkYsM3zRJEil
 fMucygdkHrdZI7ROGcv4rPOqLhyo5ep/GgL9dgK/DGPQCxa7lZYB3NS/iUFF1kNP0KX8
 gc9+FP5TYChZdyesEKYN7IqMk/Ktccb7VVe3iiDIwRnWXrldePSlqlyXcJzGFQ93YVJ2
 BLM863nXqlnVl0bIQsnzzT29Z5w8dEaNta8Wu42T63VfeiXmuETIvDBZUC6+qBhgOgkh
 e3Cw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797518962; x=1798123762; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=bAsdEJrWZ4Ad3hnkB87QaS/hoPMFKyTBhQ9fC/MgxFE=;
 b=hEEbQNIuEREvhEsFCFK3epfmaDiq9NbolAx0CD5cgcleI32LYxFKGRe6wag+G/XEhz
 ZhPn/sTSGo33ShdqRgRFszh3gEZixOFrZ/QR/uDsN1vAR/nYVRwy0cnYaK5U4Oo5ICH0
 82+A3rtheXNAUAAXY5LNg1ZOI+ZqW/tSJ+oXN2dANduYLT1AvXXxOZlG2qjpmVE/25tr
 cqmp4OXsAmq7QHQ7/nXrDrhPXDdyjp6RgOFxCTn2LS+dMRVDAb3qe20U9/4K3mo0s2zx
 j1P7LXjWf6gxhgxjartb199dTFFZnzld3OBEm1e7lIOR13GU4Ntp5CY7u84j9ZCqCtOa
 4asw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797518962; x=1798123762;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bAsdEJrWZ4Ad3hnkB87QaS/hoPMFKyTBhQ9fC/MgxFE=;
 b=R20QwJC/oD753tk1XuQBrx8hDanhaJ8SkC5GiP6PPFIisUM6I4wIGUtu4z5Bq6Cq+h
 eJkRkpctePrdcWks3MCnhQe5y2Ab2gxpaqKMOM58uvzAdQABBfIOV+KdW13JTHVg7pEw
 0ZmOhzMqReM+Yz7Ki9F25afZtGNaoGJmPImE86qh/OND8jjyjG7lLmhQk20iAOht5Yb8
 IlmbUDUa35mRzuXDWQJgJ644fMfZH80/ZzLcXC8cOa12qGXFzROD+nrmgd9F1mwxfrVj
 3880AbsrkicZuRL//mUuAZ2sGO9/fiuAdLBSCHFJaPGFMkwMzGDdxdACCLDR4g0vSgL8
 PhQQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF03wQYZVE8v0wrbqpHInvWuDi7pLPIfnc83cRhQQ7n3slz6f1BNZRuNu4JAaOo1gnGXz5vMLgE2w==@nongnu.org
X-Gm-Message-State: AB4q+uEJ4eauBM1gj1tJTwwd2SOFixxhTBSQOFHmVA68arfyxm0t74E7
 3hBN2KyRoySvlEo/XT0e9FB4LCm2x1el5GZSuG8BlxGO6aZ+gnpIsRF0hmjcveAMBVKS7NRHfrH
 ZfP5H/bluXBvRlaH6MQi5RIwazdvkgpVk7DGiXuIEQg==
X-Gm-Gg: AZFdTZfSXbTaqJ0wj5/HP9jYTl5dFCXMoTJjZTNszVYl281L/wv2U0RZLK+rMowevWY
 xJSH3fGwqeeKDjNX6L7YZEsQnKoaL+iHwevFvOFZ1y2fO54qMgHE7JYPU00NkWrM5+FUNvIW/xe
 DUfSP7MGU35+kATsbXcDqYVPX/WI6xHmPW1th6oqVFYeTPP3VEcLuCnUQkaBWWigUxuOlSiJg7/
 g+4s79/PffIVaOmYL5JeZA5pIOAcm1BozcOQ0ARBao23euHrGiaMeRNqafnQaXjxEbHkyvZBJDl
 HV80wxjV3Tj6AbX6N56U93UiJZ6fPSgTalxPafomKcYjxAxTG/wMjOXCM+aU/b5d6+uF2f8Qpfi
 mAAmT8QR3AAJr9IIt4LUfZNgL3MXC6jB23H2h1tuEyHSxEMTq6sLPsYZ5QT23yIAk7q3+VdjmzJ
 uBKnv8f0QK0na7eOa+AzJPudCqpLbesOYFOSfo2PmmNg==
X-Received: by 2002:a05:690e:439a:b0:680:4750:929 with SMTP id
 956f58d0204a3-680bd4b633cmr370824d50.21.1797518961934; Thu, 17 Dec 2026
 06:49:21 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214062622.5172-1-q1969730106@gmail.com>
In-Reply-To: <20261214062622.5172-1-q1969730106@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:49:10 +0000
X-Gm-Features: Aa3M54reYsdxdirhnY3ebNqVQ9FLWIoPbIu-_x_DqVheqmu7JexfqF2WBGdkPCM
Message-ID: <CAFEAcA99aEnCBKerVYrK16Zz+7knV6cjvgo83dbxkgd-z=3oFA@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Fix GCSPR_EL3 fieldoffset in gcs_reginfo
To: Wei Zhang <q1969730106@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb134.google.com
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 at 06:26, Wei Zhang <q1969730106@gmail.com> wrote:
>
> The GCSPR_EL3 entry in gcs_reginfo[] sets .fieldoffset to
> cp15.gcspr_el[2] instead of cp15.gcspr_el[3].
>
> Because a64_translate_init() maps cpu_gcspr[3] to cp15.gcspr_el[3],
> writing GCSPR_EL3 overwrites GCSPR_EL2 while leaving cpu_gcspr[3] at 0,
> causing EL3 GCS instructions such as GCSPUSHM/GCSPOPM to fault at
> 0xfffffffffffffff8.
>
> Point GCSPR_EL3 at cp15.gcspr_el[3].
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5172
> Signed-off-by: Wei Zhang <q1969730106@gmail.com>



Applied to target-arm.next, thanks.

-- PMM

