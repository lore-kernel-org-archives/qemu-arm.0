Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CA04606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 13:28:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Op+mU3mm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeBWY-0005FG-VD; Thu, 17 Dec 2026 08:27:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBWR-0005Ci-FB
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:27:52 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBWP-0005D4-Ot
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:27:51 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-6804a308d57so652303d50.3
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 05:27:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514068; cv=none;
 d=google.com; s=arc-20260327;
 b=foFgt0Xgv2NPvWX266zMFYIaMKZCChVnHBnwbQz/0eXy7usJlDo6tns0rjrJsP8sDP
 0mgxdD8xhIj6RUreNjeuBtI0BS192iMHSSsPDp/r74UeuARrcDC0Bm+2/TVM6cjNdO5a
 rYOq/J2nf5YAbdFkB41/vPlHzkiOPhPC6GmjkfOBhm2Z5s1k4ERrDVnwjjr0u7o8qFOH
 t1KTmtjMiqOHto/AGHW9Rj/SUw2bS/9PVrFPF1nL4fiOOs8w6CoWFW/WPoS+2kU2MGQX
 zW3VP0sGhJGtbDC0suSjwf6DSji7yTZ1+Ml7Mof3d+nRy+S33OxRA9FP1VRrJKLm/gV1
 jiCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=fZ8/hX01ia1YLauuXtbwW+aQVnHJqWqFOr2n53/2z8E=;
 fh=eXSrgJ5UBkr02uuDkxaJIaB0W/t2ef6kEqHfgVpPX1s=;
 b=KGlZB4jRl779xjmP9+pHySu26va46JmPsn2LkCJnoWZVhhKwrNK43lYce6Fr8wfEsP
 mPLPKWgGkl6bexGLk4iI5tklpkGOXGpTH3RSdZLGw0wzKFnQDHe1VmOFR8GMM8xxXbDb
 uANdYrZw7A8+Q2qY5RuSp6kgpjEfTpXZg8CEiiyG4REACoyLbSUaDb5DmHj7mGBt3geq
 Wjh0PapNjNKAK5hSYJpgqrB9cQFgemwKsPyM1iMCkGSF2uF6JAjVW3E3+dSuoUfoXzSN
 uxQe1kyXPw8rq8kBLQJEXbU6iI2+W1VaSWF6UDCTJjr8rihyPu27rqnAsXlmXyEGalZG
 VduA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797514068; x=1798118868; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fZ8/hX01ia1YLauuXtbwW+aQVnHJqWqFOr2n53/2z8E=;
 b=Op+mU3mm7eNXCAXZOJmZUbfoSHNI2ptarDcfYFam/jlzN/+g7rmxqbLkqMyAxS4K4M
 6mvDEwxhScigt3VCrCBO876qq82jRP7bnxUITv33RS48qo2I72B/s0TX/vCWuInIH9TH
 9mYAX8DSoSVhhtF5Sg+Vjp6rpQWakpFj3pL3+NiHBcI5RlyvdxzIzCW+X2iuxcqcBfMG
 ST8RJzW/UI4IrGi28TjC1+FlZflIv77tU3WkeAxNUYA/jIrERgjnXX7kGe7auGgyvRCb
 jO0eDNVRF16ZzuUY3VH2tc5+wgf3IvrdqSylb1VMhj3ywofM1aWQfEc4GAaW16loy0Gv
 1wUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797514068; x=1798118868;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fZ8/hX01ia1YLauuXtbwW+aQVnHJqWqFOr2n53/2z8E=;
 b=guYuixIBXoa+FZobM6m/hNACRmWBN5N3Ol/fIfRSdvFEbi8G0fojIev610qYZ03Q+d
 PEliHms7XnSO/eFTTkGkJQ0jQObU4tRlC1C8N86MRPqZXnkj3hhY81qnFUL3Hd1zMK1l
 mYjglHHAWIT0whuKTCMzHOWPPSNRc9ICFcERtdv2kXCeXQ5diIUuz45qIPCmOUKCvi+Q
 xOmHBtel+KE8sxGLuBiavv44bN0WtWWnX9IPDDFMed8o+1jdaevr4w8gtUt/THEXt4ub
 G7zjC2GIkjLqXtX1MDpm0dagjiV0WAkvk2E+7VPTczakmiiwS+zMMz+t2Q+MutWT6rfY
 0mNA==
X-Forwarded-Encrypted: i=1;
 AL+hErEeUpBPfv/DkDW4I/zA2rm7xpnoiJ9fnq8VxR5sPfZRux8pp2UbgfJ//8gjkavJty9X+4VLCXOOSg==@nongnu.org
X-Gm-Message-State: AB4q+uGt1ZkirISqqvvX6TlyJMhE9pdx18HOzVA2b+gvNKwX+ANL5v5r
 +irvNVRzOD+5zMfHBWCO0bZHHQohMdmNGl9jFT2n9DGEaekNWI9vDE12uB6RBZ/tVMVZaxW8sTG
 a5YSrtMomtvZ0yGtbPlQ5vYWIym77FmeOHBBcF/kw0g==
X-Gm-Gg: AZFdTZc+bZjXuS8cZmZwed5NWUBs9SLoTcsSn6Y0Vacv2jVMv0JWYjGD8ZDM63i39hW
 r5TGa+Al6wDJX4Qr/gpCRsx+Xob6G9XIDCplmtrC0xIJB75en+oXskOW8UAyBkLWvGc4gA1+BsQ
 IjViaiQTGPKpcMpRFkngPbiaQNZz9/Ya+0giMOS9lz0LehpsRSB0SkwARGUWRQcj6Dgsgz/gQnK
 aRhEPifPLo97YkdraIkjJXyMNWCvFclJ042iwIxJYTu22TRuQ9LI5Gg8fYO6tl4NCUbqv1n6tKG
 8zHhaUAQgH93mJpKeQfGioC0V6QM+fJlrOfYGrxrA+B86JWpvvjBRaY4xjZVoVvQax92q26u+Ew
 XSkvTz8+bfbJcbUn7/zQfaTvsnO34kW/UoYEch6ZdF6laL+z25LRSXXNJygLuZDQXN0YITeq1IZ
 N9BZrrxr1fCG07pB0s5LG43irO3ZOu9bADmzMWaOd1wQ==
X-Received: by 2002:a05:690e:1286:b0:67c:1e14:4fbc with SMTP id
 956f58d0204a3-680bd3948edmr665106d50.11.1797514068446; Thu, 17 Dec 2026
 05:27:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203174519.177013-1-boxzxd@gmail.com>
In-Reply-To: <20261203174519.177013-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:27:36 +0000
X-Gm-Features: Aa3M54pNYa_FoDZlvp-Zn9Avax9I-mQdZljPN6CR46qRxOHn8D0-P5rDn0xLOOc
Message-ID: <CAFEAcA8xH+qnxe-tGuyoGh5wVygd6Kahv921ikx4sYmFsZ19dw@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gic: Filter GICD_SGIR targets by security
 attributes and group
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12c.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 17:45, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Enforce GICv2 `GICD_SGIR` security and interrupt-group filtering per Arm =
IHI
> 0048B.b =C2=A74.3.15 Tables 4-21 and 4-22 when `s->security_extn` is enab=
led.
>
> Reproducer: https://gist.github.com/canxin121/14b3145235683801f21323d69b1=
b24a9
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5100
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
>  hw/intc/arm_gic.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
>
> diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
> index 0236f45c3d..9d7b22421e 100644
> --- a/hw/intc/arm_gic.c
> +++ b/hw/intc/arm_gic.c
> @@ -1522,6 +1522,21 @@ static void gic_dist_writel(void *opaque, hwaddr o=
ffset,
>              mask =3D ALL_CPU_MASK;
>              break;
>          }
> +        if (s->security_extn) {
> +            bool nsatt =3D (value & (1 << 15)) !=3D 0;
> +            int filtered =3D 0;
> +
> +            for (target_cpu =3D 0; target_cpu < GIC_NCPU; target_cpu++) =
{
> +                if (!(mask & (1 << target_cpu))) {
> +                    continue;
> +                }
> +                bool is_group1 =3D GIC_DIST_TEST_GROUP(irq, 1 << target_=
cpu) !=3D 0;
> +                if (attrs.secure ? (nsatt =3D=3D is_group1) : is_group1)=
 {
> +                    filtered |=3D (1 << target_cpu);
> +                }
> +            }
> +            mask =3D filtered;
> +        }

You don't need to do a loop here -- the initial mask value
and the s->irq_state[irq].group are both bitfields so you can
do this with bit operations.

  bool want_group0 =3D attrs.secure && !nsatt;
  int groupmask =3D s->irq_state[irq].group;

  if (want_group0) {
      groupmask =3D ~groupmask;
  }
  mask &=3D groupmask;

-- PMM

