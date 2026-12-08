Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A83B606A32F
	for <qemu-arm@archiver.kernel.org>; Tue,  8 Dec 2026 01:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PWnmPqoB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xajkm-0005gx-Ml; Mon, 07 Dec 2026 20:12:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xajkj-0005gG-J5
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 20:12:21 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xajkh-0007E7-Vp
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 20:12:21 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b4d07494b0so4807047b3.0
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 17:12:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796692339; cv=none;
 d=google.com; s=arc-20260327;
 b=GtWyGhnAVe+IVJyCfE+2eJmzQMYmAs1uwmkGwbPGygPZFiDzkoV/yfBzsB2QDFcE/d
 nPDQ311L/G3AAQZyFQ0yFfyZd68G983h4bTt1BF2S2chjD6eFWLoiCx1NsJ2h84sTZHo
 IORDroEuIgEgizyPOvBEgk8pQkTVO8KaltXnJ7BQ3NwmYbb0HItr/G8t4/6OFq9cqOLQ
 bkz+pfidU7TXGwpZMbVwolsu2INPUTz2Sjsb12cUsBPDbCmQCuN7H31E8LE2scmsWNGP
 N5ZMkyWHKTPjOkfh22va3hX704GFKsXBcPmIkcbiiz/lzf/lLU4POruaeUzxFvUQt5Ga
 EIzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=2xkICxLXlRiCCRHtuYjv/wRHjg2JI55F4Qxe5lfM7vs=;
 fh=DiuIPAD+ph5+25rB9gQogdriDQchy33Q0XGSu1lkQUU=;
 b=dvtkreasiBzcfx3/ypbEE6MJDHeE47xHH3T9OPf91Nv0c435Bq3X9fnbAiQ+HWsbqI
 QErKwGAzcRDE5TupziU4sLB8b1TIDPy68tbemND4KmltrOEAw6C89l39FJ+mf7SDmsDv
 MkftrpvXomPJczyGV9NaS5qyg3NxJF1Ewsm6YSPTQzriMmXfT8Lvtu3M7o5BUdXeOLyl
 EJjVkAmFjSGvetsk1nQsEMnwYceAAcfLmSzvA27o5ZfDy9Gh23ZsQMnfmdJKWVchYsxZ
 4DjP97EJjGi1kyXgl59VxP9qMxLMNzUcJtFLn0LWcNvmIJIQjPGynpExjEY3qwhsT6KK
 hj6w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796692339; x=1797297139; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=2xkICxLXlRiCCRHtuYjv/wRHjg2JI55F4Qxe5lfM7vs=;
 b=PWnmPqoBDT8nbIEgUVP4SKJnkJKXHBXk8ANUJdjr7UMots7BesXD9a+rOIU1fb4Pd1
 WPr0hCBevAKjSlQmiTjZK+ZWYD69tWjV48hnAJ8x12XTeFmqb8k4zy1lmaw9gjnMFPWh
 2E72h8xJzMSnOGDLZfKCMeB27OlVwZ4N1lU8TkCmjUzdYWkKMwKAiO4xQ9VzI4TQ+6t1
 7wh7bvxe6MAkSRFVzclAMvkQCBWktJbqIwIrACSYxBRChsQgYUfGbL/jUIlg9814B9oo
 C3DgfGJePKHfyxHeIMWha7Nm+8ADCPv4cwCR6GpuPEiHSLyY68dVwh7Vm6y12WpFVFqQ
 yzCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796692339; x=1797297139;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2xkICxLXlRiCCRHtuYjv/wRHjg2JI55F4Qxe5lfM7vs=;
 b=V4Drrq8ThSE78c6z4ZXucqP02trdlya+wRGvcCfcG1lOiipSxPY143syEw75k+Ps/E
 bI2hSzoABHr9aumNVKhJjJ6cnmDOflLbwIg/qmQLKNHqrX5Y6tWTawN3XW8SEHPuHg3i
 /cDBSpJTNkn1TcyT2M8sPftRVaR4VhK9VV+ZB9xoiKZK9bR90fj3gLPh+KI7ly5Y6JxS
 L2y0F/DsU1ADqu3n3nHKLlTiYetgVJEaxH4tBCoLEZM4PxRZwyI/JO32U2U9BXxDtbq6
 p8zfjR9ybN6iksayua2doOWIq7jm+83ZMyJxd/YOUnRCPIyMJKta1SLxG2kjKibV46QI
 iJgA==
X-Forwarded-Encrypted: i=1;
 AL+hErElEgzfgUFbIV7ZPAYzJoNvz4iWKH8cUTlAj9V2zSpDIgeTI4QbsUq6GAMY/z9ELTU1KIP2DKJVzg==@nongnu.org
X-Gm-Message-State: AB4q+uFe/YMWmKmjqq5UqJ5l21fgH/YJtnxO2sCI4WdKysGP7nzAb8ex
 5GvhSesTzl49nMCAJF1Uz1QlgqRT4BIJzqEBcGqhciPVN3sWLZjxJGklevwiXNJb1Bc//IXB+m+
 ZhD8TSnWFAjvqqtbm/V308dChh4WCTGg=
X-Gm-Gg: AZFdTZe4RTaENAapqJ3pUdWoHNy+ncxVgAX+mTUS9U1xPdcFXaxir4Ws3gNyncnD/YC
 H763WY5oH+54f6o7kQGUg9bpSo32gzj60/wpZXMJvRInhueHSkpxDZ4GkpLgEHjABHjwmvsoKsF
 Rsnb3roQB1LTKUkm+caSZER5xdNUH7qG3qchuQi3ePeHtgnrYQGVTF/ltYX8TkI1oB2ajRoVg4x
 GcVWS8t5GYcBzdMx8uwEU8kBm5zkPFaCANNlh5wFQKziQ3Hk46tmlWSXepi/DIZtm5ayDLcOHyB
 JyaFK9HWcGaZ4PVwgf8IelGepdP6kDHrgg4axusnpYD/2rK4QnKABmyx0ZnP66lai+C0CGlRqCD
 COnmpODPO1ulMTwzACg3Qem8vqX1FthixmvsJBH2eGEIUgisogq3ExYe5PG0DHZfJwHTF
X-Received: by 2002:a05:690c:e18e:20b0:8b3:4dd:5fb5 with SMTP id
 00721157ae682-8b724e9638dmr4438997b3.27.1796692338615; Mon, 07 Dec 2026
 17:12:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261205163305.1623319-1-bin.meng@processmission.com>
 <ee135b8e-c81f-4df1-894d-cd4bb231e307@kaod.org>
In-Reply-To: <ee135b8e-c81f-4df1-894d-cd4bb231e307@kaod.org>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 8 Dec 2026 09:12:07 +0800
X-Gm-Features: Aa3M54pgwwQM8CJ4gPLQSdKsaeEMnQ0IziodbKGUvSkM0FYOokbOQPe864oBsZc
Message-ID: <CAEUhbmWKYH+d9C-wowXCHKMJM9NKz0qQX=EaPWAe_Hng_n5e7A@mail.gmail.com>
Subject: Re: [PATCH 00/10] hw/block: m25p80: Fix program and erase boundaries
To: =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>
Cc: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>, 
 Alistair Francis <alistair@alistair23.me>, Fabiano Rosas <farosas@suse.de>, 
 Hanna Reitz <hreitz@redhat.com>, Jamin Lin <jamin_lin@aspeedtech.com>, 
 Kane Chen <kane_chen@aspeedtech.com>, Kevin Wolf <kwolf@redhat.com>, 
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-block@nongnu.org, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x112f.google.com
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi C=C3=A9dric,

On Tue, Dec 8, 2026 at 1:44=E2=80=AFAM C=C3=A9dric Le Goater <clg@kaod.org>=
 wrote:
>
> Hello Bin,
>
> On 12/5/26 17:32, Bin Meng wrote:
> >
> > This series corrects fixed and configurable programming page sizes.
> > It also wraps page-program writes within the selected page and aligns
> > erase addresses to the containing erase unit.
> >
> > Qtests cover programming geometries, page wrapping, SST AAI, four-byte
> > addressing, and unaligned erases.
> >
> >
> > Bin Meng (10):
> >    hw/block: m25p80: Use 512-byte pages for fixed-page Spansion parts
> >    hw/block: m25p80: Correct AT25 EEPROM page sizes
> >    hw/block: m25p80: Limit Byte Program commands to one byte
> >    hw/block: m25p80: Derive FS-S page sizes from reset configuration
> >    tests/qtest: Cover m25p80 programming geometries
> >    tests/qtest: Cover SST AAI word programming
> >    hw/block: m25p80: Wrap page program writes within the page
> >    tests/qtest: Exercise flash page-program wrapping
> >    hw/block: m25p80: Align erase addresses to the erase unit
> >    tests/qtest: Check unaligned flash sector erases
> >
> >   tests/qtest/aspeed-smc-utils.h |   4 ++
> >   hw/block/m25p80.c              |  76 ++++++++++++++------
> >   tests/qtest/aspeed-smc-utils.c | 123 +++++++++++++++++++++++++++++++-=
-
> >   tests/qtest/aspeed_smc-test.c  |  59 ++++++++++++++++
> >   4 files changed, 238 insertions(+), 24 deletions(-)
> >
> > ---
> > base-commit: 1774f2209b91274da1b83294a08ae1ab08995cd6
> > branch: m25p80
> >
>
> Anirudh contributed a new series clearing WEL. See [1].
>
> In patch 3, doing :
>
>     s->state =3D STATE_IGNORING_DATA
>
> introduces a regression, on top of [1], for AT26F004 and the SST25VF/WF
> family (1 byte program). The fix would be :
>
> @@ -1625,7 +1625,8 @@ static int m25p80_cs(SSIPeripheral *ss,
>               complete_collecting_data(s);
>           }
>           /* Deassert WEL at the end of a non-AAI page program */
> -        if (s->state =3D=3D STATE_PAGE_PROGRAM && !s->aai_enable) {
> +        if ((s->state =3D=3D STATE_PAGE_PROGRAM ||
> +             s->state =3D=3D STATE_IGNORING_DATA) && !s->aai_enable) {
>               s->write_enable =3D false;
>           }
>
> How should we proceed ? May be you could include Anirudh's series and
> fold the fix into patch 3 to avoid a follow-up ?
>

Sure, I will include Anirudh's series in v2. Thanks for the review and test=
.

> Thanks,
>
> [1] https://lore.kernel.org/qemu-devel/20261128-m25p80_write_enable_fix-v=
3-0-3868feabf9a8@oss.tenstorrent.com/
>

Regards,
Bin

