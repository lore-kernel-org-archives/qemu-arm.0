Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E63F606A695
	for <qemu-arm@archiver.kernel.org>; Fri, 11 Dec 2026 09:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aXId69dI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbxGJ-0004ro-Lk; Fri, 11 Dec 2026 04:49:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbxGI-0004rC-63
 for qemu-arm@nongnu.org; Fri, 11 Dec 2026 04:49:58 -0500
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xbxGG-0007Qr-2i
 for qemu-arm@nongnu.org; Fri, 11 Dec 2026 04:49:57 -0500
Received: by mail-ej1-x632.google.com with SMTP id
 a640c23a62f3a-c55abbe80d3so122727466b.3
 for <qemu-arm@nongnu.org>; Fri, 11 Dec 2026 01:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796982594; cv=none;
 d=google.com; s=arc-20260327;
 b=BUhj0ahU8rrAYDz6KfOh52agqrvl4LZvjKSUL3ux/re6bLYdqbfTYCAu0unOtT5FhQ
 k7tVRLAhCI4DEsD/5bSr5zGMM6GQ/RkL4JcmvwqQLtRwNJmq5bXzq5OFOFlAQnlnN2sH
 3PGeShOb2bnhP6DpDipCDyk9+N/JdJX9d2mLXDFL+lYJts+NSrhRDWhQwjoCKuiOtPrd
 b2dAHauBmDZ0rvaYIEZjkFppL0Dk2d59qk7IANaEaCPZjd8WoFHYlpTJ+9hlDAQ7D3CZ
 70oKK8Vara4G8DAg5/GKx7uabWRD4qtkPIHp830KP7p1ODBFBC6q/MLTXrniwzBzIKGN
 zN2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=k07s8y/MGnstg7buQSJN93rdjWK3AtF1qu9xrhNDDxw=;
 fh=74brzzlKqdDknsZ3tC+tqzCqN+eIvq+d11JDEG3Mw4Y=;
 b=SXcp0nU8yRNRoi6q1U3xajobqVSMLGvq8x36GU1NGQMIMCisrbMs6bINuAREyvZOZi
 RLrPW+josRQDPNKgmyyOkI4NR7Oao4C2YomfNjzEEbUCdRDdMDILBKVXYZbDdg7LcUfQ
 XeqLbjPPUS2xQplk8eeHmw9JZ0XfuBHl+G6LAAF5QcwgTKmSeOFxxbQDm85Qhv2jAbQE
 M1zeNbV11GdANt90p9SZaQG7M79DMDNy40MAR0fF6Wya8GG6t8xjuTPzngdjNAIgZOAZ
 kQml51xNcCgVCS0wx/dksCpAQH+0bYggGUUqY7YIpsb0gRongiwzX5IRbCYyt+GWjzO3
 wFfA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796982594; x=1797587394; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=k07s8y/MGnstg7buQSJN93rdjWK3AtF1qu9xrhNDDxw=;
 b=aXId69dIXvTZk3XNT7+3G026sQ/HS4kK/epySPxbQSOuhReUyc3PTB52S9/LKqYfMs
 3AWXctb9qHtVc4sQfZKouHxE+3FPT+YZLFpAfrQLpSgYdH/nVTYK6XON/mgUwU7sQi57
 N74d6Qo1mRj5Kx18498Iv8pXOQXVdDKFkfaPdKNBvvTEGxXCpeN/mS2r8JG+/95fPTE6
 p4KyRomzdrkS6VbZpszjW2HwB72W2KpMJwCQFHnhhcM9qyEXAz1X3rHmwZ3KPtt6ZZc5
 TkaTnW5spOPede+sNvv+82TPswejxbQ/dBponT7VOyhrKC3tYr10WZkcTEXvT2Nd0X1Z
 rDOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796982594; x=1797587394;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k07s8y/MGnstg7buQSJN93rdjWK3AtF1qu9xrhNDDxw=;
 b=mtcwsmrvy1pivNihqM6T2D9jGslbw+XWvkz1g6u6Ai9OqvqqxRhmOmKSWIytyomSlP
 7zXQ+DEyKrE+f40YSaC5cbhco/0WVePHDFu+9VlBq6FMtbLVIYHwra2JedPPKkrcQWd8
 zVZbxl6OnAVh8hKG/lAvx6Ql5VT4a/Gfk7j3dsrsM8SqlMXET3q6a3NLvxeeqyb43NtA
 Xq2mRTGi7iK5h2ZhqL/w67LPu4D1ov8TOCprr5RhfU9AedMm//w1f6ukSaw9F7bjzd3t
 MPfMoUeedJO2v5TYzbICcEsPkOZ/ww1hSaPzsszBNIpHROY3z4GIECG5WzPJ0Gs1pNa7
 k4EQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFO+/0ByvKXXFy2G6ka0hLyjq3wezvRbp37CEVh+1Cfhi915PXSC2CBeJpuyIcgd5MAmQLTFJvv7w==@nongnu.org
X-Gm-Message-State: APuU4Z91q8wFKvGj8LEZ0S1OoUooxZuumONEb6TiQaEBG8JRTiYULmY5
 7OuKH5kG/D14/jecuCKjVhf+bkmWGxrNxBEnd7oy7oN8UxgX3mXRolxSHu3Va3gkY2AE4ju8m8b
 OrADTk/lH63vpX2OFBFw+aIo2sdd+QIM=
X-Gm-Gg: AZFdTZcGtazRHaFGeBbzu8YGHq8KqAESlSRJ3Ehq2z2UoeIq5rGWhOPRK0+Mr9wUpXu
 RhLotBtbSwAzNhjN4DNj57jzIhluxpRU0wQfb+tIppEA5MqMqqQcgsYweVwYyMiT61Vyq/ZsTeY
 vrLax8GRwzVAi0dBb67P86tSCsIBo9aYjNnwOwA4aqJF7t4ySvliXiPXboz/UcylmsZGbE/DjXq
 iTDhmfbsmI6pYKt4StR5dL5akQ4Zwc42s4/oPqphHDrsiTnkzP3KPcFibZP1xJLH5M7Mzu6wRTm
 BQx5wKQkg+FWkzjhuFMo6qSmqacZz9aQP6QAtIXNu6l71HvXq6sG0PUvXpIWCbL6welCQIH93NC
 neJS5W1Yk1Dh9xDAd/ibYtVV+I0YfAAVxGA0IPVHhFazyZKbzKFsXl1brcrUEf+os6VxTJYNo75
 CRDoXcqyfyCPniNbQD59+4PockTzBu1qRM
X-Received: by 2002:a17:907:80b:b0:c55:5645:dd03 with SMTP id
 a640c23a62f3a-c55d120892emr160970966b.37.1796982594093; Fri, 11 Dec 2026
 01:49:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261211074640.1458998-1-radu.pascale@nxp.com>
In-Reply-To: <20261211074640.1458998-1-radu.pascale@nxp.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Fri, 11 Dec 2026 03:49:41 -0600
X-Gm-Features: Aa3M54rXtC0-n0GTYCzbehXnCbMVpWOnDCqrP4cjwdDaUDplQ3miCAia5Fgekvg
Message-ID: <CAHDi9trXyDQSiDCnJt_t4qebZ8D0QWctDSH0n3nosFXX08MWWw@mail.gmail.com>
Subject: Re: [PATCH 0/9] Add i.MX95 machine and EVK
To: Radu Pascale <radu.pascale@nxp.com>
Cc: qemu-devel@nongnu.org, Simona Toaca <simona.toaca@nxp.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 Peter Maydell <peter.maydell@linaro.org>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?UTF-8?B?TWFyYy1BbmRyw6kgTHVyZWF1?= <marcandre.lureau@redhat.com>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Bin Meng <bmeng.cn@gmail.com>, qemu-arm@nongnu.org, qemu-block@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x632.google.com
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Radu, Simona,

I applied and built it with ASan, LSan and UBSan enabled (--enable-debug
--enable-asan --enable-ubsan) and runed the aarch64 qtest suite.

There are a couple of series-wide items worth noting here, the
test-hmp fails under
LeakSanitizer on imx95-evk (info qtree) due to a 106-byte leak triggered
by DEFINE_PROP_LINK_ARRAY("a55-platform", ...) hitting an bug in
qapi/string-output-visitor.c (print_type_str), and all the new device
models introduced in patches 1-6 use device_class_set_legacy_reset()
instead of the ResettableClass interface (rc->phases.hold).

I will follow up on the patches with specific findings regarding
MMIO bounds, VMState completeness, and memory mapping


El vie, 11 dic 2026 a la(s) 1:46=E2=80=AFa.m., Radu Pascale
(radu.pascale@nxp.com) escribi=C3=B3:
>
> This series adds minimal support for an i.MX95 SoC. `imx95-evk.rst`
> contains information related to building the images and running
> the machine. Note that the Buildroot configuration mentioned is
> not yet merged in upstream.
> (https://lists.buildroot.org/pipermail/buildroot/2026-December/818265.htm=
l).
>
> I plan to also provide a functional test once I identify where to
> host the images.
>
> This was tested with the above Buildroot recipe to boot the SM, SPL, ATF,
> U-Boot and Linux chain.
>
> Simona Toaca (9):
>   hw/misc: Add i.MX95 Analog module implementation
>   hw/misc: Add i.MX95 CCM implementation
>   hw/misc: Add i.MX95 SRC implementation
>   hw/misc: Add i.MX MU implementation
>   hw/char: Add i.MX LPUART implementation
>   hw/watchdog: Add i.MX LP WDOG implementation
>   hw/sd/sdhci: Add missing i.MX uSDHC registers
>   hw/sd/sdhci: Remove FSL uSDHC from page align case
>   hw/arm: Add i.MX95 EVK board
>
>  MAINTAINERS                      |  18 +
>  docs/system/arm/imx95-evk.rst    |  83 +++
>  docs/system/target-arm.rst       |   1 +
>  hw/arm/Kconfig                   |  19 +
>  hw/arm/fsl-imx95.c               | 873 +++++++++++++++++++++++++++++++
>  hw/arm/imx95-evk.c               |  75 +++
>  hw/arm/meson.build               |   2 +
>  hw/char/Kconfig                  |   3 +
>  hw/char/imx_lpuart.c             | 540 +++++++++++++++++++
>  hw/char/meson.build              |   1 +
>  hw/char/trace-events             |   7 +
>  hw/misc/Kconfig                  |  13 +
>  hw/misc/imx95_analog.c           | 229 ++++++++
>  hw/misc/imx95_ccm.c              | 424 +++++++++++++++
>  hw/misc/imx95_src.c              | 399 ++++++++++++++
>  hw/misc/imx_mu.c                 | 404 ++++++++++++++
>  hw/misc/meson.build              |   4 +
>  hw/misc/trace-events             |  32 ++
>  hw/sd/sdhci.c                    |  43 +-
>  hw/watchdog/Kconfig              |   4 +
>  hw/watchdog/imx_lpwdog.c         | 292 +++++++++++
>  hw/watchdog/meson.build          |   1 +
>  hw/watchdog/trace-events         |   5 +
>  include/hw/arm/fsl-imx95.h       | 361 +++++++++++++
>  include/hw/char/imx_lpuart.h     | 174 ++++++
>  include/hw/misc/imx95_analog.h   | 139 +++++
>  include/hw/misc/imx95_ccm.h      |  87 +++
>  include/hw/misc/imx95_src.h      | 221 ++++++++
>  include/hw/misc/imx_mu.h         |  99 ++++
>  include/hw/watchdog/imx_lpwdog.h |  74 +++
>  30 files changed, 4623 insertions(+), 4 deletions(-)
>  create mode 100644 docs/system/arm/imx95-evk.rst
>  create mode 100644 hw/arm/fsl-imx95.c
>  create mode 100644 hw/arm/imx95-evk.c
>  create mode 100644 hw/char/imx_lpuart.c
>  create mode 100644 hw/misc/imx95_analog.c
>  create mode 100644 hw/misc/imx95_ccm.c
>  create mode 100644 hw/misc/imx95_src.c
>  create mode 100644 hw/misc/imx_mu.c
>  create mode 100644 hw/watchdog/imx_lpwdog.c
>  create mode 100644 include/hw/arm/fsl-imx95.h
>  create mode 100644 include/hw/char/imx_lpuart.h
>  create mode 100644 include/hw/misc/imx95_analog.h
>  create mode 100644 include/hw/misc/imx95_ccm.h
>  create mode 100644 include/hw/misc/imx95_src.h
>  create mode 100644 include/hw/misc/imx_mu.h
>  create mode 100644 include/hw/watchdog/imx_lpwdog.h
>
>
> base-commit: 7223ad1c9ba358d5ead37c5b536061dfe2b3257c
> --
> 2.53.0
>
>

