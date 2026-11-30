Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9C6606A329
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:50:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ww+WWM7j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2h5-0002R4-M5; Mon, 30 Nov 2026 09:49:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gJ-0001zD-3O
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:40 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gG-0006A9-7T
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:37 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67db35e7953so10341309d50.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:48:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050115; cv=none;
 d=google.com; s=arc-20260327;
 b=jn3Jn9+H/78DMMhu5UZ8sHgXCcIdyw6kEyN4ZLfuwQJx6dnjz1Izp5hVULLvP60ipU
 V4yULFyWn34eCPKivq6hUXzyWykyGMy+JfqVJnWJJZaj4UtEAt2vbQh/vg9ysquSzT4W
 5ox1IjctxhCOOVHgMYtvrUq8p6zOHy85r4dCw8s8OuAKgSB+O/6nZGmbLbqt/iSNmI3t
 LAkIM2UIrAprjoY1pNhNCGg096zYNOKeQY+y4sb4viJwfGOLlyww9LZRJfT8rNQkKmmM
 0kCoPWvo1ysw5KKk7mBPOYo9QJbWfNzNkGBYp66xXBwJwbqJlek+vUkg4DK3C0TAxnwQ
 GwGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=QMhLr4g+r5D/SUN/juR11FfkmdbrL/+hy8kiiPSlW28=;
 fh=4Za6kXOjt+3ZUvKVvPydCtlkZJofQukxwXG7fwvkSds=;
 b=QImvTk8vuzIgDDV9B5tSggPLM2KmfzFVj7TpDWzqsCpDOUtx2z8aB3dDcpG9NV5EiL
 5E/9/gJHKqXU233aDKq0plsvxg1w+WXrGsd2inol9azu68rWhiX2MAmiM898IVpcMY8n
 HLYlT3vi+8eoplcs4t/1EpHM4ffsI7gJ4eqx3rX7Op1UYI7Ebg8nEdocKt/Iw28h6l/3
 +TqtjnaAWUYyCTEpD5ovEM5YdkWIo99Vdno8WxcesaxNiTJZJzS7SNjC+fDDMj+U3RUZ
 6VdhWZEbk5zkqIlS5Q4NNhB8C4qR/UDO9MqkEbCRcxQi3BcOVP3NXSm0ifX8s/8HsJSX
 rKUQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050115; x=1796654915; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QMhLr4g+r5D/SUN/juR11FfkmdbrL/+hy8kiiPSlW28=;
 b=Ww+WWM7jpuAJFqInO6MLH6rcZLt7M5ewEG4P6YJANTYR78gzEl9br8Fr0xuMPyaRB8
 EQ3KFeBa56Tg0HgpcWbVRuP99pD2sCsWf1ngux4HnoHxeuSNQ7RCrkH1AwoUcdqGPjiJ
 o32s/Ztq+Wmf2zXimt50QRasOAK9wDT7fpAkTXCBZEGESoTkYFtRYtyd56ACLsY4uNol
 Ft/EM/AKB026iLqTGIwROSstfHTtVKR2QkAo8J+n7jedwkQlyaWhxXJ69+CvrPcZlWxb
 Bi/5jwV3aqvh/9pAiSH3V4KuBnfCb5mlkEhuEilFb1aC5G6OQcCLtTIKOpiLnWvXLhHq
 dYJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050115; x=1796654915;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QMhLr4g+r5D/SUN/juR11FfkmdbrL/+hy8kiiPSlW28=;
 b=FGtQEDkWCmmcbsLhaWMSeunv0EsUo5qo8YLSTkW3yBwF+0a3AD9aSnOZSVUvlr623r
 xDjFaDhuRzfMhekbPQH8Z0hng3ceskWp806y5VyHn9m9cHNLLEDB6ZzMwsotm7sBe33X
 Im5YU5CS9pkdeLLyWC5WXXyTgHsfSvSyU6G4cRPmm4QMm+jrkCWsVZ0VkmAwEbK1YopD
 40Ws94YFIPpVTPxufILmbFVQvTJZHsGul/NOfRv3WtVexJDMJU+8losYErDgHJ6wiHIW
 kk2QKIAGRXAk0bDIaakMFBRiygsw7LsKnCX7jUjv4AxEqWeZeNEhHwlhYGL530zIdrqs
 M4zg==
X-Forwarded-Encrypted: i=1;
 AL+hErHav9wdZ5dpQsQbjxboEAkol+idv8gHpKyogGFAYZxQKbiYer1KL6PA5TE0/iubQbsJ17A56Fa2BA==@nongnu.org
X-Gm-Message-State: APuU4Z/M1LhIXX/Ote3oDYUNYSh6sJa3XP7EcJ227ZmdISy4KoJhPkp1
 tnfi2ZuoaVQ7A8hD1arPBM3zvYDTc7lCb92qVsjpwNdiKybfIUmT2kBtNpugFfhDR4/Y4fixQcE
 9a7t6uX699aDqetM7ZnmE77Uy0R7gbEQ=
X-Gm-Gg: AZFdTZfvbMsIWDMx74FbK6vMpgQmoWp3Lrjk5BcsBY7KRSHZs27sH0dxz0xiqDQ+P/I
 br4mzyzv20eSLDkMJHjN61uS54fOYTeH6NCYl8M93z3tosacQyw7CxXxLpeLlEN/B7lwe/2/l9a
 hO9zD07q0DdIgiyn86SXUHb3/rW5GiT3a8JQlfjfQwyuHmQi+VcxK7Suns2vu01VJxtFJQsrg8J
 YIZZvkfKl6wdRQF2CvPpFY5cDbzEckT8zt9cCn47rqzfjdF+ULG2qJMFqzkSO0lWVSlFRtyDM89
 Xfb9lrsH0saVcSISnB0+M2m1/mVf52ePmrJ0L9Ju7VszWZN7J+6WbjMnsjloCIUGVN5CYM4cNns
 uvK4rrVCcwS7dmfyvggEz63bc2jjVzfRMe162hSFzGVy8PwqTsCHgsdx52QE4fwhlkMSA
X-Received: by 2002:a05:690e:1209:b0:679:9971:e851 with SMTP id
 956f58d0204a3-67df42cd939mr12940864d50.2.1796050115102; Mon, 30 Nov 2026
 06:48:35 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-7-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-7-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:23 +0800
X-Gm-Features: Aa3M54qV7_mi2YdVC2ARt1QuazUJRzYlWt_xGVr8zN4z4YlImdmt5Ma0Qol1qGI
Message-ID: <CAEUhbmV695XdS4_Q2A_0rZ1dV9nftO6OLJDfEzrTuwbjKhk6bw@mail.gmail.com>
Subject: Re: [PATCH 7/8] hw/sd/sdhci: Convert to Resettable interface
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb131.google.com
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
> sdhci_poweron_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/sdhci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/hw/sd/sdhci.c b/hw/sd/sdhci.c
> index 1e70e1e..277bd16 100644
> --- a/hw/sd/sdhci.c
> +++ b/hw/sd/sdhci.c
> @@ -332,14 +332,14 @@ static void sdhci_reset(SDHCIState *s)
>      }
>  }
>
> -static void sdhci_poweron_reset(DeviceState *dev)
> +static void sdhci_poweron_reset_hold(Object *obj, ResetType type)
>  {
>      /*
>       * QOM (ie power-on) reset. This is identical to reset
>       * commanded via device register apart from handling of the
>       * 'pending insert on powerup' quirk.
>       */
> -    SDHCIState *s =3D (SDHCIState *)dev;
> +    SDHCIState *s =3D SYSBUS_SDHCI(obj);

This callback is shared by the SysBus and PCI variants through
sdhci_common_class_init(). Since sdhci-pci does not derive from
generic-sdhci, this cast aborts during startup with the default QOM
cast checks enabled.

>
>      sdhci_reset(s);
>
> @@ -1696,10 +1696,11 @@ const VMStateDescription sdhci_vmstate =3D {
>  void sdhci_common_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
>
>      set_bit(DEVICE_CATEGORY_STORAGE, dc->categories);
>      dc->vmsd =3D &sdhci_vmstate;
> -    device_class_set_legacy_reset(dc, sdhci_poweron_reset);
> +    rc->phases.hold =3D sdhci_poweron_reset_hold;
>  }
>
>  /* --- qdev SysBus --- */
>

Regards,
Bin

