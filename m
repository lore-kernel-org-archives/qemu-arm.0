Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A134606A32D
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 09:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LWsObE04
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeUbi-0001mD-7F; Fri, 18 Dec 2026 04:50:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeUbh-0001lt-6L
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 04:50:33 -0500
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeUbf-0006xM-Il
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 04:50:32 -0500
Received: by mail-yw1-x1132.google.com with SMTP id
 00721157ae682-8b4cd576f2aso13280707b3.0
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 01:50:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797587430; cv=none;
 d=google.com; s=arc-20260327;
 b=OyoR1XqsL/TfoWzFZT8PmOgHyiVgDWJIZsuq7Kfgd5mRsV3LpdICiurIGzx0odv92y
 M7OQrsv5yDnTSHPETJPwX24GX+RutC1yDjNCKPWhlQn/urMRcbmNr0gzSZ1dmD21DMw+
 ruHvt3cm3fQmd1ykhw4RcvOf14GX5bf+73q4hoBWUUqXgaqZty4s91jAcVyeX8W+3gnI
 anRIuyk3bvBnhsZ+X8r3Yh/wRIN2tHoKKSq0NxItLkDQjhnbXEiuv8yakGnVWmxnqRE8
 8h49oOgKXKcEwbWPKuD9DLJzHUsQ+dlUmriUxVwdK1hhwGRLJT/JK3mk14edkILWQ84/
 Bqiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=GcG9Dv2ACibzhCH/GmKTXdzdYmNYlabGE80S4NbJz9U=;
 fh=4EobqTfpPOBNDhGfocxOhGdj8bW3TPGvmUKswyp2SE4=;
 b=kpRwcT9U8KkziU8Iy3PuIP2H5/JQZpswQD6gOVzGSvT04HQO1EbscT78Lh9Tc0AD/v
 o3hZ0uH70zRxk9ndoKKcKG6X1qW8Slho5H21mEHpTsTGksFBEvaxpW9yJcP/F3DUZD8R
 RvcfYQDMQErnm1HF6MklFPLQLnEf59EmSRReQeC7yAJTZf1tehZnaTxhTurPBEKPotYU
 To48jHRtvnmNk/+pKFHzcZaCgRsUfVJXWrbP/cnoyMUj/Mw/2M9ET3nwiI+Sw8419mlZ
 r58oRGQB4z1MRMFojon1YHCJgRtHEMbYxMdWlEj+zbOAYWBo/XN9GnxSRGWfs5P3EtVQ
 NECQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797587430; x=1798192230; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=GcG9Dv2ACibzhCH/GmKTXdzdYmNYlabGE80S4NbJz9U=;
 b=LWsObE04KvU1cd0rGuaqwes2Ej6roCk1qajwvP5LP4/SWJNa0ITerbQRi2EKhtO0B/
 1BEpKtC+wNiRAPdypAIbRPNqXL+qrKfCOI/D6YyrWIaSaocoebj2yBYu1/Yc+AHmTCwQ
 Wt2niSJAHZIEFnyYydkkr0mi/QF9fWIVR2WPfgYGiAGC/IaXubeb5XcwZI/g/sPrGNNc
 AARBr1zBOogk0Wg1aoPLI1zSTXONRIyntqfn20G/J/LtvCBGR16QsXcpoJSWvuPGtCxq
 N9HSqxOJ7gZhgfXUzkxj8nHIb/zAT/AGC7EsYGlWUDTOViAEYP8MevBUGbMjFw5eRr37
 FvwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797587430; x=1798192230;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GcG9Dv2ACibzhCH/GmKTXdzdYmNYlabGE80S4NbJz9U=;
 b=nMPTSq1R6y9b5P9zfIHXoCeRdU9xfP9H0AHzQr9ZkvlqNxXDP6dlgiK2c6a51iWqbS
 7oRXLQXZ0rj0A2YOzToB3mnSZEgovo6YIJfqJB4oxaHIqtkUtzJQmXBearKoltgar95f
 CjK3t2dwpd/AsMF30TlcpNffFYN3DIFZGWV1pIsGW1JYLxzj/0q+94rGFS0BZZmk6zP5
 tsusJrf6ZN3QR2xIsPYUxk5wcVBVNfPbpnX9BwR+7rFoKeEpi0Xz7hzz4I0f6iYewwKu
 XzcbYdP3I6i+xKrJoJicmi9f19V7I7QeZmpy7KdTUq+8/jH1W/ikv6M0UHbk0+KTPvur
 Tf9g==
X-Forwarded-Encrypted: i=1;
 AL+hErHiLhPvR5992ZM7i1c58YfvZhg1QDzE110ND0A6C/LgehXFofi3rQFI1ExuILL5XhPHoxwxa8AytQ==@nongnu.org
X-Gm-Message-State: AB4q+uEOSuasEmGm4jCDQTwdk6xcUNspy7ZXM0pBv2SFIcWNZx330jkP
 ZE1mx4yWuKBOPqMOexazy05pZorWQJXL/p/XOPRKN+VBRiRke90bwglv+0VoWfN8oxT1GxAHPqc
 tK+ubZO8Hn/6aWPyV18ppDAPwPcP+HGsH5NigzBu+UQ==
X-Gm-Gg: AZFdTZeYwOZTnlhD2onPpZKkrxsoQQP695LaSvL9IKPO7Puq3nHNtOqfUDzV3A50Caz
 9kWzf8GMNNoVMvxUosSjSnYk1Zkpo8qUaALC3P79KkY/b9rhA9ZJXM7cti7+n8PIWNYm6QSKELN
 dg/YEQ1yS6YeGuFPUymkyXp+B8+Zkq5RXsIX65z2L1nNrId04x/Pk3l2+QeV+ZbdVEmEB4HFxlz
 ybPONsqZ26VyEZFxvdzJk4U5hQ0KX2khZuFOCJv5Q8cBCOT5po2wHV5JT24gYDBONRnS6bNFfIe
 nwBWuaZ1L9zmev8Ynxs5Hp+OCymVKfj116s/nqMKIdLokuR4bmD+WVyr6vmFqz5oGEdjsQz2Ctj
 JQFQb3XtMTqwbNt/P8MBF7+J/GjI1V78y0u2tB6OrdJxHlfvwqR4M9GURc5Gsuo19qehD9QxeVm
 ykKOkzIvoCvrw/vyJaCLDjdgZJuvSUGEYY5TwHAowKLJkwYtICkD5tjvY1NNEH4gw=
X-Received: by 2002:a05:690e:4804:b0:680:5852:e1f9 with SMTP id
 956f58d0204a3-680bd617a37mr1413141d50.99.1797587429970; Fri, 18 Dec 2026
 01:50:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218090732.91321-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261218090732.91321-1-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 09:50:18 +0000
X-Gm-Features: Aa3M54ql1tq4uWCP_yQfrIMhTGs-9hj766uB7NHXnO1Kw-lJE4aEMKfu1L1c7lc
Message-ID: <CAFEAcA8m_bynePw2m4HFpzDA4DDaSZUszsu8uDhFdPvm0Li4WQ@mail.gmail.com>
Subject: Re: [PATCH] hw/gpio/stm32l4x5_gpio: Keep external pin levels across
 reset
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Samuel Tardieu <sam@rfc1149.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1132;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1132.google.com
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

On Fri, 18 Dec 2026 at 09:08, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> The pins are driven from outside: a reset of the GPIO
> block does not disconnect them.
>
> Fixes: 1cdcfb6e936c ("hw/gpio: Implement STM32L4x5 GPIO")
> Signed-off-by: Philippe Mathieu-Daud=C3=A9 <philmd@oss.qualcomm.com>
> ---
>  hw/gpio/stm32l4x5_gpio.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/hw/gpio/stm32l4x5_gpio.c b/hw/gpio/stm32l4x5_gpio.c
> index e3e5bc46e77d..e0254ec79064 100644
> --- a/hw/gpio/stm32l4x5_gpio.c
> +++ b/hw/gpio/stm32l4x5_gpio.c
> @@ -87,8 +87,6 @@ static void stm32l4x5_gpio_reset_hold(Object *obj, Rese=
tType type)
>      s->afrh =3D 0x00000000;
>      s->ascr =3D 0x00000000;
>
> -    s->disconnected_pins =3D 0xFFFF;
> -    s->pins_connected_high =3D 0x0000;
>      update_gpio_idr(s);
>  }
>
> @@ -424,6 +422,8 @@ static void stm32l4x5_gpio_realize(DeviceState *dev, =
Error **errp)
>          error_setg(errp, "GPIO: clk input must be connected");
>          return;
>      }
> +    s->pins_connected_high =3D 0x0000;
> +    s->disconnected_pins =3D 0xFFFF;
>  }

Where's "outside", though? This is where QEMU not having
very well defined semantics for "reset" bites a bit. But
mostly we take "reset" to mean "machine was powered off and
on again", so the state should go back to what it was when
QEMU first started.

-- PMM

