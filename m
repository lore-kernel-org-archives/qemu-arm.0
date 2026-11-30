Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 094E5606A689
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 11:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xbNfbspR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xXzeI-0004Zb-Ju; Mon, 30 Nov 2026 06:34:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xXzeC-0004YJ-KL
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 06:34:18 -0500
Received: from mail-yw1-x1136.google.com ([2607:f8b0:4864:20::1136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xXzeB-0004Je-4H
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 06:34:16 -0500
Received: by mail-yw1-x1136.google.com with SMTP id
 00721157ae682-8b4d26094beso84533307b3.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 03:34:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796038454; cv=none;
 d=google.com; s=arc-20260327;
 b=goXl6I7ffQNAkcbLLTC1B2XgKeulcD5mvuae12osXu6bOpBXWMoA0QqFSh8v0ocpik
 DAP05GwwAYl6xP3+C7dFpohCVbJJo5AeS/52sE+z1rudWfAB/aVGRxRGv+AkjpeEOLPf
 +DYJYyl8dbTn8Zk6afC/KyzSDV2TJPxvzxt3OvcPn93YN8ySbNheyDDRiW2ryo/dcEWZ
 6bLwIJmhxWP+BCn75fsJOreRXH+v94FDtWNNgaThd01DPbqDWHAbTD+b9TDZCy1r8KyE
 vRPSEeMm8XxPdFOCRjkLGMrvAtzaIlU17hJsptfA19bhUlZcetdwKV7g8jA9M16Eb4B8
 qfiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=cdXoGgBzAoVIWj5tW2Nai/BNVWxh5OrUpY/Lt8yEmPE=;
 fh=d+0Vm3V5yZzJkzskIm9LNZH7f4yzG0msLD7tewS1o7A=;
 b=AQcnF4DJTpDMjwgbueJQfvab51yUcFg99FVcdxFJgOIGYUMm95rPbQeENvRHBRh73l
 ZtdVfkpLHtOfm2mCcmyvYCOGnTaDlfpfPymPFlvbJhA/Weo0ehEANEnEX7p/GVciqfVP
 0Gs07tBOSNoz4lmgTOaagqEaQ23cbv2eyungV0M7iwdtY7/bZ/urL0QQi+AjHIl11koL
 AqkmvkC4nhlyNmto0hGE83+JI5tPeygVYw0AsrSwPp0TQ9/wJ06K+8LeUeorFljMzE8g
 NYyjBR/haLhbgNTxZqjbi+W0PUtD9JGlWqroGkoozmSv09Z5rhy4O+hfiPyGUHIW7T4S
 CxPQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796038454; x=1796643254; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cdXoGgBzAoVIWj5tW2Nai/BNVWxh5OrUpY/Lt8yEmPE=;
 b=xbNfbspRd4rPwYI9YNj++hkl5tSMN3Fao0gHr/Q98D5cMNIsMvbYlg0r+l0BVSIFgF
 1EExKlUIoYhNoCsNTWqXlIPpa0SI/hAriPy7MddFIUHX45RF5rbP6MmfGuV+in6f0spy
 Im0n60gtDF5CzTkEQGTIAQ9YUgTtu0KqOmi3ZwSVDELZJ3pPvowEJT0myWEaJbhxm+nz
 oeOxxneaIIBgmEvfOAIhu2ly4xzWyHlwXr55HwV2kv87zVKykWjRI+ZXdXDws9Ltdnk7
 2SI5H6jvtnZ4C1vdD2Yu8+YgcMD8G4XOmNdT/O3nEQ6o05tM0DaMF7ai310RL694NLnA
 EuVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796038454; x=1796643254;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cdXoGgBzAoVIWj5tW2Nai/BNVWxh5OrUpY/Lt8yEmPE=;
 b=X+Gkopy3FBZhnJjKh4nAt/vlpeopjR9dIxeBAZNl0d0EcueI7tFbcJtizZGHd/3QgG
 Ivn7YzmS31iWci+E/mM2hf6Q5i9o9Tnhmb1OhFEMOMxh6lL0hXLlPIiD+ZOxNn7eBFGB
 ycz3v3WCSwIy2i9cdi6szTLoZWNW19VDCZIvvwv6tk9CL2kbLFbXKLtlYTW8C40eY9sP
 mGTgRG5GTFy2CXQLXNZHqP1EfkGL3GoVh7ZGpLBiM8Zb3C5b/7pqTB523j8Fh43HhSmI
 LjBQ8/rSEplqvwPyDoP5u2DwNIu1W50Pqhai3h0mKUk7ck4LHrV/iTlPknkJ1yMqMn2u
 DlpA==
X-Forwarded-Encrypted: i=1;
 AL+hErGi0YVAAlz0PXw6Syp0BCPShFTeJ7aJdmNTGb+frdPJtV4U0/JET18QmA6WR2Yy02W902/J57G7tQ==@nongnu.org
X-Gm-Message-State: APuU4Z+iRd01kN18P512b0HdikIJrPQdvsCO5ipdxwIsYDYwvz8F9eTa
 xZVxnTzHVy0aWGDXN5ewstzt2FDucJ1QhbL48ClPZJj7NXZYz+O8G3A/HTpPB3f+YGZ0gPslwyS
 7Jhq146NYGma/C93dAnwcydPCKK6UbuU=
X-Gm-Gg: AZFdTZeC04Uo9mKwjfywC0eQHv9+vHnLu15XpTOGkLBZyo3fYsfMpx+Ek8sDwoDdS5C
 O+6r68+tRq7fz4qMgepQyyvqwxP1EWlQSK3AEeAMbS9D1kVx7e6U6ibkuG7XqDhknUCjdW+8jDZ
 7aTu358uDBiGBqHQMM4RTZW6wzGHoiljKlJKsN5op5XesriOp9Re809doMEXgr7ZbEiEa0M4zME
 1LyRb7B6Q5zw/95k5Vnwvs3Jap5RuxmHYxZYpBKg2aYXvkPfLOnl7wu5KhPWHfTaw7d+VbQP82E
 Ni4a0KO2xtJGzV7gaGnXNGNTUZzgLA18CE+q2vWmw3g6JcYA0yZ87lZnN6lDkFCFq1tvQOF3B58
 yt/uKZSXPqr728FbnHki7Jcf+AotluAiAvzFkQgCOzspDucXeBUiNIy5m8AJM/1y/tqM=
X-Received: by 2002:a05:690c:e17:b0:8b4:ccfc:e38b with SMTP id
 00721157ae682-8b52049683emr139037267b3.24.1796038453848; Mon, 30 Nov 2026
 03:34:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
 <369a0eac27aee26b517c022307594994f6ace13d.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
In-Reply-To: <369a0eac27aee26b517c022307594994f6ace13d.1795893747.git.w-yf22@mails.tsinghua.edu.cn>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 19:34:00 +0800
X-Gm-Features: Aa3M54oZDPUpqMM1f5a8_SXFG6aO9GYhZNPYXXv-OWWJxvD7EBaKtgncWfUjbEw
Message-ID: <CAEUhbmWi7E2oWcAVZQVgoqs+en0pewu30iakp3udVe8aYaVgbw@mail.gmail.com>
Subject: Re: [PATCH v2 02/20] hw/char/dw8250: expose the baudbase property
To: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-block@nongnu.org, 
 kvm@vger.kernel.org, Peter Maydell <peter.maydell@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, 
 Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, Kuan-Wei Chiu <visitorckw@gmail.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 Chao Liu <chao.liu@processmission.com>, "Michael S. Tsirkin" <mst@redhat.com>, 
 bin.meng@processmission.com, tangtao1634@phytium.com.cn
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1136;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x1136.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 3:43=E2=80=AFAM Yifan Wang <w-yf22@mails.tsinghua.e=
du.cn> wrote:
>
> From: Chao Liu <chao.liu@processmission.com>
>
> The RK3588 SoC clocks its UARTs at 24 MHz, so the embedded serial
> device needs a matching baud base to calculate the guest baud rate
> correctly. Alias the serial-mm baudbase property on the DW8250 device
> so that the SoC model can set it.
>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> ---
>  hw/char/dw8250.c | 2 ++
>  1 file changed, 2 insertions(+)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

