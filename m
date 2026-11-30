Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6192E606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fT3Px6Sb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2gV-00026u-Pu; Mon, 30 Nov 2026 09:48:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g6-0001wR-SQ
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:31 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g4-00055b-CO
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:26 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67c6a0abc2eso10988666d50.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:48:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050103; cv=none;
 d=google.com; s=arc-20260327;
 b=YhUDUT/cZlbc8aC9qcL1QbAEBj9G2LeVl5LYilmujsNAhFFAPrJNtlSeG/e2lgpRdv
 lDSUFmm+lwnePysOW2vF3dNCwEMTZvGbzYLdMvHRN7GOJ36pRt7eBwPLylswBMjPdwJI
 vsXdekl1JAxU38PAKUZywfz1vP5EUXhVuCF0u3P67Xh810XgInyQ48DLdUhmkkT/f3W0
 UTriyWD/OZc4miO1aLbNzHUb4zBd2HrLhpwxyNxGQ44DpJiRAwR9VDRY+fFu6U7DkJcI
 kp5fkqLYHXwHK1+cosIze6nh/1YWVi7JBx2ZZ6Z/DX5yQwVlPaEaY8TMWjD+8YnpAQyP
 aHjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=S/ZL4xi57KoEzMZuWYSLyb4/26hCl9hwtIJrHhOFyHo=;
 fh=jY0uFDwzMz1AAbC1WAvbssBRj9kIIKDcdBMUTKTHBMc=;
 b=ST/bLTVNa4fLG4Sjg44rH+RsevkoMCa3C73wJ7KsYUvh0Vmv4RJNS3zlnMrb50Zqpw
 IPiftsXJwvuFjgW3/fpkdrNYAW//yvNTHzCcaEJNdhoH1xfDIERaKFYV4h/Sq5VrHCZ+
 Wi+twrWLO+69jIbtvUhNSkhWBBpfwayql37ACrBGYxP/5GolCvQgeUMLPuaZPDlrumLY
 bn5hYGODZXOXs9tHZJR9JDepnd8u9yXR55Q69V7biQ83fVWwrySLWauITJjZ1RPM1xC6
 uxdEteyfg0Y/Y/x96ROGgGFFIFzvlegI62YE2A9S2qoaXFHasOMATEtWXmbAyIR5Iy6b
 MaXQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050103; x=1796654903; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=S/ZL4xi57KoEzMZuWYSLyb4/26hCl9hwtIJrHhOFyHo=;
 b=fT3Px6Sb/aawkUI14J5MTULZkrMBCqNLrMLf9vEvOLFkoQ2gG6kXVF5bW0c0rmhcR1
 wbRUIcoIaMJDptxvaRg2J9qB5IOPdf3lxkHTAK2R22yjn40Nh+9m6nhDjBHtYSDzZE1m
 lddKZKey3NqGWS/lvemZ6ubrfmyeHyJiC7ouUJD/gUhHxkNSDAfxHxpf4JGbVJEd/2d+
 /bwc1c7BBIcgPui+Z3gMl45XHp/K5H/YffXPESL108V33ObneeIe3U6ehYrfd3/dIlAZ
 dUhCwcrAZzE9cqA6aik622sQPUuFQnaCSS4GNOc3gBzvZ3O9ETlfCIQn95XCvZ4GDN/Z
 qxdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050103; x=1796654903;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=S/ZL4xi57KoEzMZuWYSLyb4/26hCl9hwtIJrHhOFyHo=;
 b=DiYriKeTOgNMzYYNn7cLmtGSyXhB+vqHcVhFEdpW4f4TwCwQiaVzNh26bu2fY26oKp
 vCj4oub0OvNsqJP72lpRdGe5LY/Wl+gLR/yhXo4ZWTBKF1kqtESr7dNTUgpecfmVv52N
 tudTeGHEw3tUOVLV1oRZg7Ljms4qso/jNwJ7vPV5gUZAL70hbcL7VZ6DftVUB1kBjjZ5
 OpiV8jwmLc1nDDiu2kBWvbufyFtWseDINKPPwDgm51CZk5+4sVCZphEeXv+rtR6DYnIK
 k0YB51+e7kaOk+bJFycqVO7te0ElpFb+BgOci56hYMSgov3AWk+R92w3OYxNzpnfz8tQ
 7akg==
X-Forwarded-Encrypted: i=1;
 AL+hErFkoAmgYmc/+TGeVPS8okl576a5Ij/bNXClequ+PX8YXNksb9DWpSzujVi9ko4kWxgLS1zZnY0LjQ==@nongnu.org
X-Gm-Message-State: APuU4Z9B+de74jTs4kMRHMU/HRZ7NOQrcGpovgMz/ZsX0LXthmjECyWq
 U8eb3RxZ+fqrSTiS/B8PM4AMlQ0tEezX10cAHz5XdobT2bfl3zYUddSfa1ae2qUplq18eTpxJY/
 FIsY2WKO8CzZqr44jn99SlClUg/RiyAA=
X-Gm-Gg: AZFdTZce1s2KMufrljtngsoYOMpXN7yBWtnc8l9zmNIvyvB7EBNKNY1tbgqDFPIeP61
 I3yTOlecSkjmya/ZXawxtPykQWqUkdBNoadLOfQMWpKjZR3T0lAYs9udeAJU7Ro1aoNiKlSr5Fa
 x37zKrB1osm6E4OMHItUaCahFA1bbKL/D0U7yh6+Mt+xMkch9iFIS2VuJbGMJzLQRf4XYY/q8H/
 khc6ShEp2S/P8CaZk6vBcYq6b3mCzLDhdDJQlU+3sbtxSzlBFKIl58mtaRd2BrdXOnkH/jR84MA
 ol+VVyGnJ/CLtgocTvBKSNF2CZnSo29umwdNua78dDclQNsw+aTX4fQNOowOqnd86oo75BwUsVO
 aIldzApOu3R9Fj0P0crDnFqwckVo0z3BUAMOg6520i5g2rtYj7KWubWc3WUPx/KVY0nE=
X-Received: by 2002:a05:690e:1445:b0:67d:b120:2cd4 with SMTP id
 956f58d0204a3-67df44556c7mr12939698d50.52.1796050102962; Mon, 30 Nov 2026
 06:48:22 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-4-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-4-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:10 +0800
X-Gm-Features: Aa3M54oDMpSclsXNCrz6XjnTVLKDVkGjlJMw1qamWt_I6GSPT3rtCRbXZFNpXkc
Message-ID: <CAEUhbmV5KTyKyVNz19oTsgyabG91F13E0g4JV2=danThhac_-g@mail.gmail.com>
Subject: Re: [PATCH 4/8] hw/sd/npcm7xx_sdhci: Convert to Resettable interface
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:19=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> npcm7xx_sdhci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/npcm7xx_sdhci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

