Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E05606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fycD9J/R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2h6-0002Ts-Ni; Mon, 30 Nov 2026 09:49:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gD-0001xH-I3
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:36 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gB-0005cJ-3y
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:32 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67db763cec7so10616296d50.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:48:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050109; cv=none;
 d=google.com; s=arc-20260327;
 b=bKWraR6vcxLalRAhfsHV6XupIh2fMoMcO5T2I2wfzmh06O5wk0vJxQ5X6DF/7tGidh
 xUD90e9l5M+WHL9tFQ2NNhi3q6A+3ldOlKdIk3t/zdWZ2Bs5TSiVQk7uqEuZVdhrIcdk
 V0vgwzXWDKXkCvGe+Pd9rsVAoY7KxPKQQGDUOtlfNXvVb1wayHEdzwiLowKx3m/LQ5gn
 Upi7vcVDqaQFSZwoyVJl3Bz0o3XjsOlNCSnVeKxb1ImDMdB19Gt3PdBgHdfjyjNBRox+
 VUXZ5u22TF/S8jqDQLGfYxr6bUlkdgB0qd0+hFd/Eyfb8nV9E8ZPb+fxDkO0AoqjcLtK
 OGVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=/flcdPDQhtt7FU7nH63ylNZ86nJWgQcAnsl51C4A/uU=;
 fh=s5eKUvI5/JG+TzxQ1YL49yKDq42C2SHV3FXHXzXjqIs=;
 b=IQ5rN/ZCbLfdXEc+uhIjmqhXMz3ZsYVfvIhyQZ6nPZ0JJZAKBz7DbBGdp5AW4f7E3v
 S8iBa0eyAlL3hhecGpdGm7VZ8ydxBSQtdTftNiTVGRG3eml9+gxTj0geNd7nZJFNMRoS
 okCze0aHRTPpf9DKRw+OFhV07Z2DICLF27zTAQHyjLgBUNvDeMem/t7+F5mml64T56C3
 EE6vELPHYPBaXrEI1Vm5HlmN8l5mUdkdhERm6Y6zoUiRL4Xn7Qzz3p+Rlki+7ieey60D
 /BZ+jRVqMrDMg/yHe6O7a7k4A4kjJbGPPMgC6JyJ2hGS6oVA8cbV12MJZhjP2ADcYOps
 FZZg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050109; x=1796654909; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=/flcdPDQhtt7FU7nH63ylNZ86nJWgQcAnsl51C4A/uU=;
 b=fycD9J/RpgCL/cg9nF1AHFAgnZsH6kMc16n9lm6WXDeLR2guzTyp2zDh6DMEhO/a3M
 0o9vQw8cJNkyMHOvxetHvFGiSz8pLN5dYsIKcQkgbfvRjUtjE/B6Xdh0TMb+dOOWU/4P
 tbuQRLTFHdPw43n+Zpk/eR8S2ykNhHFbdZbLaCBqJDL89lh4sjwzqzj20AvBD971yqB4
 YFmeXfvxh+5PzNbniYJPlfBjJf1H6LqI/NF+5gs2X3cguKHm//ip+iknEezsxPIghQAA
 vJQhdENDPMzk1LeeyVbLp0vuSk3Q6zS/DXOWNCfqYlPtemQdUmCuzVEwTboVeoEoObtp
 DHrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050109; x=1796654909;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/flcdPDQhtt7FU7nH63ylNZ86nJWgQcAnsl51C4A/uU=;
 b=COgVQTX3B1Pw36h1i+UhQRucFbpVb4pTV9zA8qU58fFpzhqPPvfnuDk7EjSEpLaMHw
 x+7RZEd/ZF0/NdnxwgruxVzhCARUS16GxiXX6Zdj2TU3C33WttFPaO4QA/fOGsDeojBP
 uGkgZGwFeAFZB5yhq+afakedUIcS/qEAQ86doHmeI7xjLl3V5JfE6ZfrqpBd1uIgkYnU
 tBoxlXUzFIl76d7Ih/CZKFHF1D6kBs4FavfgNwunWyI9nwNYGGYlCcP/EaumNJ0rs/eN
 HtlmWecf/2NUmHBE4FAv+PvTV6XML6a8lVYmJfCbxRIp1flPfvYE4LS8keydg1Y9Av0I
 yVmQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEfPkBuupw2LAXqnNZoOHD8wvdm4EYoTbgIcqLhdAmuKKuCgeyv04LpnYrw08xeRgb7Et6o/rOWRg==@nongnu.org
X-Gm-Message-State: APuU4Z+7JQx+ugpLs9PRe0LxHVJI2EmUPqWWG9SUfn3TRwY0CyFN/hxT
 Dy3U+t7jgKLFBZcKmraW050v846iYGmTIW9VDx/LLkxBUWNFK7rJANsq/d0I5rP2S102LMkqRhS
 P9NfdZh1EuDWZauH2vviD7ziG4+Wun/o=
X-Gm-Gg: AZFdTZc5fLvCuEemizK3iSICxObEclXHCkH3MB320NP80leAD3d5J7oQ7ZMeue+ZlvW
 40BLbzrFUBZr9ZiitW0HkbDzASNWjd/fs9dZ7MeEcfxomay89HzKrTDNzxr8pIIbKmNRXlHQqQy
 kDV+0KALwWg6GAzy9OhiqxLDPfDSaHq1tvnUFjCs0D1QTczpMgP2rkf/qhNXIcDYyhYP+pchAb9
 k0neJ2Rnz1usLMC9cf4FHsSwOj7g1lEwu+Fk5wkPbRIjA3eOmzu5nXGKSXzIOH0x5PZZg67tVUE
 cHrupNbtdH/k3IkVe5OVUhH02pJnrtTA4kr/MWBremuPBy8gODKGWw1ddjmdiRHcFeWZdptHzoX
 HAWTxVScin1W1zQ4O2W55Wq2pQ1T0+nWudmh2ig3VBhsZU6lPsFQdDL+dOwsYfC0eKEI=
X-Received: by 2002:a05:690e:a4f:b0:679:8f04:229f with SMTP id
 956f58d0204a3-67df4559712mr11805156d50.161.1796050108996; Mon, 30 Nov 2026
 06:48:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-6-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-6-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:17 +0800
X-Gm-Features: Aa3M54qbJm7ORiuJOvNAfgAy9xMIGyro9jJsN0dl74F8nUmYTNgKinrUGqqyMU8
Message-ID: <CAEUhbmUkVRBxMCEW1+-pfwJn3U5cgH7Xyry7oL2mAnJjmXAMSw@mail.gmail.com>
Subject: Re: [PATCH 6/8] hw/sd/sd: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Alistair Francis <alistair@alistair23.me>, 
 Tyrone Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>,
 qemu-block@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:19=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> sd_reset_hold().
>
> Move the reset logic into sd_do_reset() so card insertion and CMD0
> handlers do not invoke the Resettable phase handler directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/sd.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

