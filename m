Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36AF606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HFf06ANG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2gT-00025F-9L; Mon, 30 Nov 2026 09:48:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2fx-0001u9-Vf
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:20 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2fv-0004Ou-Tc
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:17 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67da564d9f2so13517354d50.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:48:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050094; cv=none;
 d=google.com; s=arc-20260327;
 b=Qt86SskSw3NUBmj7mtazKwhGbf2Fv9BHZJ0lxn7X/6NgjSrTPMFQmWDpahJE7lvWM/
 0oPcAigE5HvKpxB/UCsE4eBFssUmQmvVW/O426ytlcFKb31ywWVtlWTnryMlSmsWGkaT
 Rv/c2rUuYQ7i7C892pK/bRfc4sERuzKXmSZqdUiYbIopQV9Y4GamOyojuG+WPh+qtgwO
 6BXrsEGK1JmRG/f5AOZHPMcqdUdD6RbXIdJLPx7WCKnMTE9l3BCC7mK+US5PhiuMOqJI
 bXyzhVyOUCjuVQaTGJC//L5uTquvwHUOGO1vERFt754HBTlHcStv36qyiyFwMMq7iqQy
 o65A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IyiSjEMrU6EvZ0nZKLIKd1grpiPmJmZb6ARR5rzDYJc=;
 fh=9sC6NVIdyiJttkV937fLk61tDvU5v2wqQt5Vv40f/zw=;
 b=qCVu6haZdoQajCoLMpmlTWG1r49fSXauj/sd9pyTWS58j359xefj0OF2prSJUMFJIg
 HumDGTuUP0I/BIGMsItaWfi1pby0/2bWXEVQF5wT4OCSTJuG2gsqYrb5exIV9j1ad08h
 ZQJC9a8arYlypySZx22UiYM9L9xZB5XDj1CUVJGJvC6BEeSyKhu/5Um2u53wgJpHB0XX
 U1TvNbGBiB7jRDktyGTuLmlIRWikjJ+AcVlX5x0Tp4F+VpqqJ+oT7QT0KOopWmoAdTDf
 yxm9OmWG13CoQowHccclP6wEYZzXOcEWOZ6WiYgdapN0FG5Hcc5KF/fm2iX9kcPn7Y/O
 SDog==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050094; x=1796654894; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IyiSjEMrU6EvZ0nZKLIKd1grpiPmJmZb6ARR5rzDYJc=;
 b=HFf06ANGEEcG2s7cj6KfhpyI26xXMr/29A0pszrDc5O/s9T0PepSphZFej15PkbfH/
 uFXqEllGemK/ICl1Pa5s4FYrUBJvYSvUMHzhghe3cl03qxmazxFXJRkwLJ1Jw8A/7fpE
 cuJDMSX9eJpoJSM6Q6lcZqlNAzCuR+Zf+yGnuVN5vDw2bc12iXJFMktR+/doGjN18vts
 VQrsHI5Jb12cugv64HTnSvEN3Gwp3+ra3t/SOOYHPMhac6jxMtU+zWNrpjpVTlGD5QmG
 EdIF+/hgCDeLtL/h1bYxuM69x8WnP/Z8JwTTaUv5HtU+julJq4epSJekGVNGMDV6tDtx
 nndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050094; x=1796654894;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IyiSjEMrU6EvZ0nZKLIKd1grpiPmJmZb6ARR5rzDYJc=;
 b=pre+qlDS/fEjLZjYEPho58nkiU1Yj8N7pd2mjTbugCM5TfFP0J4Et4/yML5Bqq3JpD
 6r8ZQkKPHCt2FebBBGcWYTyAjL8wCOeBAuDXrpQ9DMYs7TpuuUI4VOR9GE0rpi4I6vuj
 Z7Lvk9SXJuU1HcB0NiDqW8rctEFlZIa16unroaWqvYpTmomkSuqfseJj5jZbI8ZQnD75
 55BN+kkUj53nzxk9m400Ul7Dj8H82pNvQ3omAcCOVCIqC9D3+OVNvEys9+5vhFHcs4DU
 rGcv1c6bOltK/HfrbFfm51p8u3Wk9qZoV6fszISEAdIgauo65IgsGLnUAjps+eAu/d6k
 FMow==
X-Forwarded-Encrypted: i=1;
 AL+hErHgLIhpdkRSXa8vOpxy4Z6gW07GJfLY47lsE72o1fHwpc3Z7b9YJ9L+9SWPaLDeZ8266Lfq9cbBHA==@nongnu.org
X-Gm-Message-State: APuU4Z9eR0mB/UW0g/MhJv91lGAxlR3JxqeaDh2vg1D7iX3bvSzoZF5B
 Hulhv8xMtIuwiN8snIuwkLTCzwf2IDf9oqHHOL4N3yPNsSRpzKyqq3lOqvTSvffb1tOBmdz8E3T
 hZdlsiQGgmWW4vU2RGfhnRNWjdPJM9yY=
X-Gm-Gg: AZFdTZfF607BSk54EZeu2lQ3bhQRHlgP51bkQ4C8R3JEMVygt+psDl5dHRYBtCcHLXk
 674ezwJSGiOqKq9q1oVJnnpuRIzLse3ZwoK432EY2ak5awIScFPfgzlovFT9wR1zIJGlfR3v+l9
 ttlIDFHMhxJPC2enBcakRwQI/6OrR0CfBqd3iSYizqJyH/mXZzFH2K8winwnTKJmPQSoZxukjov
 dJy3OcqG3hRF5neIMyh72a4s5gnpEKcNyEJLtkOTSq7dQMYPnTG8B6myPKobcwNVaCJJ7Tuz7ew
 s3kLYPJm2AeNk6svkj3iNFruGatHuVCVpbihYXGJ0Cnb45YbGMZjvoZlqBQehMvmAR3DaWGP79A
 WR1sU2V1z/XJc9EAL2B2Jqx1nEI4bww2qizJNdGwd52PivH18jGl2LaZKv2PlrzFlUDk=
X-Received: by 2002:a05:690e:400c:b0:67d:e6f2:bd03 with SMTP id
 956f58d0204a3-67df445191emr14515880d50.68.1796050094530; Mon, 30 Nov 2026
 06:48:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-2-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-2-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:02 +0800
X-Gm-Features: Aa3M54qgnhv6wwR-Mv55lNVcDRgKBLWMIX0Ma6Ya78PJblZBr1A2csLfSNLIS5k
Message-ID: <CAEUhbmUNA_ZRWO3UCMifBBBmh7rx4fsw36-5S1-jwEXUsF9+mw@mail.gmail.com>
Subject: Re: [PATCH 2/8] hw/sd/bcm2835_sdhost: Convert to Resettable interface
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
> bcm2835_sdhost_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/bcm2835_sdhost.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

