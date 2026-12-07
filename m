Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF9D606A33B
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 15:25:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ilqhj6dw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaaa4-000424-TW; Mon, 07 Dec 2026 10:24:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaaZy-00040G-OC
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:24:40 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaaZw-0007Od-Qy
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:24:38 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b6fc6923f7so22522657b3.3
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 07:24:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657074; cv=none;
 d=google.com; s=arc-20260327;
 b=s4ADoQJLW1ERVVY1Ic9rnU0u15V9bnkPnsi/FJs5Y3FcDjuzZHH4S5qMvZSv2hDMW4
 HfA9xIDFHuJmzBnn9RSXwaP4cBdQ51hTgmmKGGBCKQA7WcBPxMLQi2uPPEW3jKS9NItq
 SdVYwD39SdUhalhfW2IugibqYAnhe2pmG42X0mDB1DpJmALnOSLXLVpApvIUK4fjNfj5
 w0g8ovdzgY64TCqh74Cxo7vdkaAS5Cvsz4VSQYfTdO3Z0gmMlddtA93nhwWvCoQra22W
 13jup5tT3Rp3CGLSQetpNfRlnuFkUdbxSFZZt3e9wXkS4QHz0WjUlXgX1Pq8SsCfhQVt
 TCig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=I7tZTg69oxUk5kUY9a7AALJGhqmzqkA+zfOPGd9dY7s=;
 fh=5POdC1xadjcy0A/3P0HDXRP8MzRt8BmA3jEbsGETMgk=;
 b=TRrsZshf4XlDmrzgIEv962TqgX++72vyZGpTF+j42v/J+tXGhxe8PtTRvF5mwdlEBv
 M7O7AtQgM0vYJwUS/GGd5+KeZ+RQXgH56kPjI31YUKNB35XP1q4PiA2ukVjdzLJwZ6XX
 +VnvE5lT7YTg2+eosFkGcLow3CuIlyOQT2dfmAyWggNxC3chF8fwbB3stheiwGEFMD8w
 V2dEVa+UAlfJLCrsRg3h+2A8s/7DfV7DcYYzoRUnoyvA2h0XFSGcHh5PzWl08SUWEOsU
 u3Rzm96uvR0sI/DRvM+BtZl9VFlY2+UuIsq1RgcTUTbnPaZWAyJIjtQAbeB3UbKd+6JJ
 JIuw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796657074; x=1797261874; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=I7tZTg69oxUk5kUY9a7AALJGhqmzqkA+zfOPGd9dY7s=;
 b=ilqhj6dwF+nAQwWEyLvHdRnzIHb2isBCw9lab1ZCqqsmp3UNbFUXmJqRPCrDfq6Fr2
 rs/u/UP1fuUFtdh/3tRU97ewC7Wq1C15cdL7lPOsuBwxI2ogyfy0RWKOpk+BgoN7z7B0
 QCTjN7cxKV3sctfDEae1AImBFxXdAJxZDLk31TmEJ75QVs7UNFrju7cLo255ZTm4aV7a
 dgNoNPojMjo46l56bvpokF+uNvZwywuv31XYta4LR9xwakD+UeNy7cfh5RbcRvGAdiwI
 osqS5DeWbcwo50xLeXrBZqs7rtTvLsACkZxTzuQujOHi2Hys20VDSljx8olqbllI2k1e
 Onsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796657074; x=1797261874;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=I7tZTg69oxUk5kUY9a7AALJGhqmzqkA+zfOPGd9dY7s=;
 b=AGXp5Vr7jpOEaYBVaKtQ/jciiZnHtCZGQVptJm/TrdQtLBrDASsERo6W5zMfiElE6V
 loQ2KdKCYplQMxVi0CjBciOdeJZEfkLhGSV++o54QfejbCAGpDeuD1H5emr6zOJh8JQP
 C9MSOHECWjBUe8nsVC9Y6hZXaaUbJX3AF0DZ2XJcvxdrQu7CfEYfELCW3391oAKvG1R0
 D93RyN9XqkK0KtJ8nc6ObCe4IIKvtWNdvigyWTtqO/zrOEq2vkj3VnYDJQ/8aHekKKL6
 kZDPsuxfqmzulrTNuUpsq5qFkEekEOYi+d6jdBlhwJgvkP6QEATaHl0Nr2SQyGre8sHu
 Kj7w==
X-Forwarded-Encrypted: i=1;
 AL+hErEOMBMyK6jw0rxLQb/PCldzGSbEJhA8tclEtpOKoG3am3fwNOAJtV0LIBERPnaeO9Qgkt/qkrHbvQ==@nongnu.org
X-Gm-Message-State: AB4q+uHKQDiMO5YONlnML9f3Ww5mwGsTy9LlTZC0x5m1Rt0dAotlDOpG
 DjgZWEUXRPDO3197OiioOG5AMAbDNMjJnIeXzd3ldGUwobGjTcn2HJorkrjyN3fyt5QdbqxXCGW
 8mC2FM2Ja/37FTib6mBsiJEQF4mq/U5CL257LTs3SCg==
X-Gm-Gg: AZFdTZcDJq+7+nAQ+5GiVvVSi+2zrC/W+DXbMD5BeyF6mozJQDkZocabqM0Kzez8F84
 lIJGNyO4uzlCbXHvqFcmpuhloZ8gkQVODsNd4NISgHqZaKoy0PYvvoPb2/tmUkkpzIm9vqJhHRI
 uSqGGfERCvSebS4KvV8qPUQWaI3S3lebY/lNixADUEPbULp/2qMml0ZuP8UFYv5vg2/gjofFbHU
 F1GU6TtdRo9WC8U66qPxnuOezdz45mzq2vBee5DmLkdLZldUkbL3GJ9kIq206g+J9X2e97bHffS
 +x9s/5bm3s8ZDz/VveZ2h8ZFkhpa1nPzG35ZcPBWX259eJsZSa+alSAz2pthaRC33/iZeTBFFkS
 E1TVA56NZSPVCHpAlIVb7aVPeTO8lN/ib9n9wtuEAr6bk0xh0dtrRGmcJKa/7bGI2NhbA6MoDoy
 hFAkMOxdyVzgfV+CjHzhxh
X-Received: by 2002:a05:690c:3681:b0:8b4:d6ad:55fa with SMTP id
 00721157ae682-8b660659003mr52497337b3.14.1796657074250; Mon, 07 Dec 2026
 07:24:34 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203181029.239590-1-richard.henderson@linaro.org>
In-Reply-To: <20261203181029.239590-1-richard.henderson@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 15:24:22 +0000
X-Gm-Features: Aa3M54rk4YUsd-NLpcaYx0yU_gGPrngaK9Hhq-ZUGt-EMWnXkjmHXZ-M83pUXbQ
Message-ID: <CAFEAcA8+br1DG1-EzKi8-ML60iEA-ZrtH2k6_aw9f5juK67Gug@mail.gmail.com>
Subject: Re: [PATCH] target/arm: Clear elements of vertical element load first
To: Richard Henderson <richard.henderson@linaro.org>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112b.google.com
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

On Thu, 3 Dec 2026 at 18:10, Richard Henderson
<richard.henderson@linaro.org> wrote:
>
> Mirror what we do for horizontal loads and clear the lot first,
> filling the active elements afterward.  Fixes the clearing of
> the tail inactive elements.
>
> Cc: qemu-stable@nongnu.org
> Fixes: 7390e0e9ab8 ("target/arm: Implement SME LD1, ST1")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5053
> Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
> ---



Applied to target-arm.next for 12.0, thanks.

-- PMM

