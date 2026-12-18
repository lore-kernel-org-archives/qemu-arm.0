Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3675606A32D
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 11:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o2O0jXLn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeVqO-0004VZ-UI; Fri, 18 Dec 2026 06:09:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVqO-0004VH-4f
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:09:48 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVqM-0007jT-GN
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:09:47 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-6806c12999fso1729707d50.1
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 03:09:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592185; cv=none;
 d=google.com; s=arc-20260327;
 b=QpKSIuqIXxzXq4uZfpOAGU6Q3r3wMKiBTUnsW4jxrqUOmsRAP+pt8Wkmf5Elffz09a
 xzsSO+6WYU79efvrrIAjfdJR782V7Pgq/Yks76ZQ9V7JZNQrkxrDEpBGdwZ2OdxHiQKK
 3rY3ixvPo8tXk+sXNooIn0R51GQPnPXZFsA2V4+n8IhCanQjLblKUDZ8KJTN8qrYixx3
 Psch41DCzNu/ln04KOkjVZy+7bCt/ouRZ/9GFEU1x//zEGnsUwb4SiVXAW+0HGWDRsoR
 pQoCbphvg/KJN2gtvOgd/u3tfXVZpnxLM/CpHGRG3uY8rVSb4EeTP7Gtsn2ovNMkjfxh
 1mbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=7wpPTRORpc3sg+K8mbGHHZ+C/0TBT5wdwg+Iz4/Xsys=;
 fh=i7vhAaavegq2er6wC1a8MnlUr/jjc5U0deBk7vzG7zI=;
 b=o1ap6M0Qsck45qZ/3h/QU0Lrk3/fnZ5kIVZamkKao27x1eAIGkMGBieXTobmee3z0m
 RkVatr6cMyMPU03QeSFFWdOhm0FElzq+zczaXIqB/zEomCMbBPju/ke2ssJYcc7UV+CZ
 47molEZOZ9/BZwwTA9txrEM18PITM+qEbnBx5I/awFyDOqkF0YmxCdWp5GmB1ziEx7lm
 eyhI34AmaUO0svWe/zu6blLv1DW5fkIbBTt7xgTjOQTYcIMxaDNwhtHreiB7s8hz4NO6
 VSMQgEOePY8IppUaRIgbbMf+ZACecMJs+AIGl+FcOLx9FTa5f6/qMwcE2jSDxyG/4IWb
 O5pw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797592185; x=1798196985; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7wpPTRORpc3sg+K8mbGHHZ+C/0TBT5wdwg+Iz4/Xsys=;
 b=o2O0jXLnp7zivSIhLQaYVxrtWq7rvK4bE7Z1hf+130PS8K2/NBtyGeU/vZSVl6mV+K
 rb5EE4Nk4EbS/6+3yKlODdbkBpjpP7Cko3teImQKquEIY7ctdWCldCTA8ngWc+vRyMu2
 eyk6PzmHiAQHRgzdR8lQTMX1uZjQ823ZezNddCBLAGR8xGNaw+fSUasFfIwGDod7xdxt
 RO6zwVKho2rWC5IPGyNmfNM5Rp3ztbYrXgG27H6qgxPIb3v1k6sdC9zBUJ+cSZScY/w2
 8URd/UTj9FJjXV1CpEAyPV98DkMujpsoUU1NGDWoVCy2CthK+s3u/YHtrzm5OtQJSMVi
 JxNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592185; x=1798196985;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7wpPTRORpc3sg+K8mbGHHZ+C/0TBT5wdwg+Iz4/Xsys=;
 b=YME/v4o/+/89iM+awoqDcjKH5eVUyIObwarHSYzBoG/j0Mc7QrNiV/YMsGyrOkY1lk
 mLu5krwNRN2fUbNjdZdwfDqrVfzeDb0q8AZFpuvQqctccQ0VQpEYFzn1nnaEhfqBgMvH
 2LRubc4tHmVepUgNUzM5Nt9L49hHyCTKy4CKVujGX/9/z7ywKcUzSplTXDgx2Ra62fP9
 LbejxFdQf7YqlCx0hHUDmsmfxMme3Ogza3i9NfJG7/mq9+rp3VXGl7Vs+TZHoNGp5MFw
 cx/qiYUb5k5YCIoHE1u1+RS/Pw/Ae6Wcwg2F9WVc/Yy2slT/Osbt1SkHLlFw6pmFEfXM
 Q9Mg==
X-Forwarded-Encrypted: i=1;
 AL+hErFt6N1GhPb8IXi3cdettpbAsacty82D5GbGYhBKTx6+8hVeEuGLDDXDYx5Ba63uexZmFIRuPbHCWQ==@nongnu.org
X-Gm-Message-State: AB4q+uEkiiv+ymUFtVjkUvk+KnDQ5A4M5vimWZ1xcPhbGMnFY5Xli4Gz
 FG8QNd/tQfL/g/0SVU+8C6KCv8OlnA86013CE/e/zLM8umnANuLkb3leiV/IraERvqkAgxRT85u
 O43WvGL3A5keWE8q6gIMSwKZEJgluucrIuIEjltA9/w==
X-Gm-Gg: AZFdTZfRohmxAfGGYYmsRneklPXySUNFhIQdGnNBf9zKGCTa5q0zWoBvW7HodFv+Yx/
 JWgWXCBAWshQ9Yz2FAsUpvRMNmYpgO6pd4/mPwET6gCRNJRyyaFpl0+iuLnuF1fKH1FoMImQBiX
 lDGq8Hq6eu+Pxt6/BYedQAlAX4NcYq/lNQCFwDgwW5d6vyPl1H0eLa9eu9ehGI5Sdw2C+E2s92n
 bPrq1187o4GYtSB582nddGh/Wlg188xjReUsV4P/6gW+oO4z44wEcJclcRiODwW9TvaK0xkytkG
 IKaajbURJfAf3zyoyEQ3sdXGs/J3PwGts74uY49QiVuZFTiywemmd/9ldBCDZn4D12nAeO5alGx
 dwgP06IufQuAwpLk6lSg2TDZ2Fsyw1VbNAqQcvH4VS7OCvoOTdHzANuyU6w1wKsDkZnl5ls7v+M
 QL8U2SnV5kUjKeRtc4LpxwLVus3t8pL1BMaJ0Evh+tOA==
X-Received: by 2002:a05:690e:168e:b0:680:490a:47b with SMTP id
 956f58d0204a3-680bd375140mr2096247d50.15.1797592185049; Fri, 18 Dec 2026
 03:09:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217163242.393469-1-boxzxd@gmail.com>
In-Reply-To: <20261217163242.393469-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:09:33 +0000
X-Gm-Features: Aa3M54onpLxwWA0SrqM73O-aYs_Pk17YqfJrK4xeCUYKv6YHtfEAdvoPBYzTbQo
Message-ID: <CAFEAcA_wPJvmwD7DLjNZZZ7D=Y2iYZUOV0jeDmMSRoSZ_n6k8g@mail.gmail.com>
Subject: Re: [PATCH v2] target/arm: Avoid 32-bit shift overflow in
 tlbi_aa64_get_range()
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12b.google.com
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

On Thu, 17 Dec 2026 at 16:32, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> In tlbi_aa64_get_range(), num, exponent, and page_shift are all
> 32-bit unsigned ints, so:
>
>     ret.length = (num + 1) << (exponent + page_shift);
>
> performs the shift in 32-bit arithmetic before widening to uint64_t.
> With FEAT_TLBIRANGE, num is in [0, 31], scale is in [0, 3]
> (exponent = 5 * scale + 1 in {1, 6, 11, 16}), and page_shift is in
> {12, 14, 16}:
>
> - For 4 KiB granule (page_shift = 12) and scale = 3 (exponent = 16),
>   num = 15 yields 16U << 28 which wraps modulo 2^32 to 0 instead of
>   4 GiB (and any num >= 15 truncates).
> - For 16 KiB granule (page_shift = 14) and scale = 3 (exponent = 16),
>   any num >= 3 overflows 32 bits.
> - For 64 KiB granule (page_shift = 16), scale = 2 with num = 31 wraps
>   32U << 27 to 0, and scale = 3 shifts a 32-bit unsigned int by 32,
>   which is undefined behavior in C.
>
> Cast (num + 1) to uint64_t so the shift is evaluated in 64-bit
> arithmetic (maximum shift count 32, maximum length 32 << 32 = 128 GiB).
>
> Fixes: ab1cdb47bf89 ("target/arm: Introduce tlbi_aa64_get_range")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5101
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---



Applied to target-arm.next, thanks.

-- PMM

