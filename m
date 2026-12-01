Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49A11606A684
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:12:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VTAs2IWo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYNen-0000VN-OV; Tue, 01 Dec 2026 08:12:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNec-0000BI-Ta
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:12:22 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNeY-0001jW-Km
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:12:17 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-67ea52372f7so614504d50.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:12:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130732; cv=none;
 d=google.com; s=arc-20260327;
 b=ohKM7Evt88M3bwRKyrS01e6/x4oKPmbM95KkEM99CW975hRi1Ei/wrFfW0g5ZRz4/I
 jLMoCBS2pILGz98tvXC2Ohw/WmXYNz7YEcEBeRFac4XyklFJM6xYnNZepJ8Bu3rKIx4S
 VVjTS8e60/5avxPqwBtkTvuTcYyK2vTzhbz+qQCR0hP6BzxsxVlAoka5R9xd3HEAsRpm
 F5OZMrixIZChb4xV+qyWZtPJFfe24Gdj94oHvdkcrf+r8YCTS6seDVFtZ7JZoShYtKcv
 Tb4SOZyJjP5Kq4alvpq1912yXJ/GgeQQNlyUl4RsLBYk+6rHnkwoSUESF0lA1OqnSZDW
 tJBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=tXRshBTNw85INYfiZS7NHwZY8CzavSarf93m1e9Xm1E=;
 fh=WnX1oKKQbvjxwuXK+moO+skRif+PlvJbV4JB1H8S3lA=;
 b=QsjwtxfwGwk7oHOUdHmP3ktTrq6mMfyrbLv26IPL4tPQ5taBuC6FP0sRunsYq1V6MU
 az4kuZE4Q7JjZTGIOJL+VL8gJrGu1Z+hqdKVssWIVea64A3AV0eH8hLcJwsnrWN42Ci0
 zABUyNAnx5FLNF3D9n4JvYeBnTsYL86qykdAjOciuYSvk9GhtKFhEvyJ9BmkFBa2p1Sx
 V9ewyqbHAMBd4O6bxxNg+6JEwRbCEIJeGkG3ZWkuv6xe6CDWCXQg/XN2ou6Z5qwQ4Cxl
 N4idmDTYd2L1zfcokhYOnHcYdBGPkV+bR62zUeqeSebHxszv1OrWmi17hBtUpBapUGKW
 RK0g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130732; x=1796735532; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tXRshBTNw85INYfiZS7NHwZY8CzavSarf93m1e9Xm1E=;
 b=VTAs2IWoOeuMWh/CjbHDx7kIqpWPhSSM46D/QA+uV0bB/xPpLHimaEYuFFV7DTZzTq
 lnS7s8byHEOnERIslmxwcimhj6Eotiy/vfr6zQIFTZVBeAdOejjJBLWq/1qRX6jUiBO1
 HsLxO4WIi47hBSuB0mbeJoGWunmQW4ouwuHF++6QUzOboIhjv+1yY+NUgWMq7jrIASI0
 qzYYmB0AX0iGgkfYi4wmZM4v8a5B4UXfPOqOC2YV62SYiISrsFJy7/JxZpOvVZ68uXVq
 MzJ8QB85S2TO2mBsz9oPK1fUp8i0BqaaTX13tA2DuKQuaOZSVJUA8eCOIvc4ual947sO
 ZYbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130732; x=1796735532;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tXRshBTNw85INYfiZS7NHwZY8CzavSarf93m1e9Xm1E=;
 b=1LOAzIGR2hC9nQFDg7y2MtQNopeEfsMSCn2SoMBGBAAfCdbALroq06T6XLbBCweSPE
 1rXXGV26KhIqp3Prp4yQj4jZCP0nS14U3WNSzNB91A/hjal2qthRagPlplgAjg7hp3o0
 sAvSGN7ONp0U/FgN1K3/mFP1+d1MQt9xcpUx/lfqQpIiFcnZT/aXTcKmME+SYEArT3Yz
 VG+1dlbPwoOEa1snRn7mfxL01WW1VTJ527BdEJ6wzs73ssaFjkx0ja0YsqFCp5577gCV
 IRl3Kaxf2XJpvi4AEvGOZK1C7iiIfrqB3JPcgp/V+NiWichEEzgoaCjQteAUNvAn6BuS
 eiTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFMi3CwlRWnPDgyJGXWOHPzBtI/AVsA6WWT99bJOVO4/YQYBsU2LS8V2NsKTuMow8vzf1LA6p6WsA==@nongnu.org
X-Gm-Message-State: APuU4Z+zJH4w9JUXFUoIaskjm+ZbV1wNUYCHZMhgB8N0ei4zTGJ8ET0X
 /MxotgNzcD25eDlO1cdYfXObkJzSPuC0MWWGvQ1/JveOKP75oYyTsU9PUhcwj7LEZ660UWIS/6P
 qYkBrBPXKdd50UGHq5dpY7JudEN1OU58=
X-Gm-Gg: AZFdTZfd7+B2qbhXu8Zr7B/f0bdDB+lWgdUa/mZc8Na6iIAAwXSPRJgB3+mlXeBX4mj
 +cE33KSN1fxlfZQmFZMD9nz+AJm8lxCeRjlUnSNqv3RCdtrdod2fMg2cGe+7rzgCvExfqan8Mw3
 BwDO5Yh/WwyYvPm7/AylDn7yUGL4dtBnPF6f8SOo3hO7miIFETX5jnumPbabev7PLZ/kR3SHDo+
 WZPqbLQOIwNdcl1nxqsiOrazfaH1S9uot9eZx1AXm5gloKh934aVgte7vyqWeJkWnj3+HGnupGg
 g+A5LXtSJg4Bm0PRARf1ET6rfb/edpHO6ic8k7r3WRiOKHqNaXXnWppPN1de04zO7TLHMWaI54M
 jCQpJhCi35aZMQDELVELqDYSEnoCn/wis/KM1BzNu7rz0Zn1kk6ocjCyVI0u6rdl6GkgIMuED4Z
 6lTZJlmX+2XCW0
X-Received: by 2002:a05:690e:4391:b0:67b:ea3a:1543 with SMTP id
 956f58d0204a3-67dec42040cmr9816573d50.14.1796130731742; Tue, 01 Dec 2026
 05:12:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-3-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-3-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:12:00 +0800
X-Gm-Features: Aa3M54pkO_FXAof_XSjOTdRK2rVLeZHwI5s-uXLhlsEWEkOwHzwNgGIR5o0UfCA
Message-ID: <CAEUhbmXqF0xkGBGcwZZcTYm3Q1nqDfRZkK0FuspTA5Hu1y_GKw@mail.gmail.com>
Subject: Re: [PATCH 3/7] hw/i2c/imx_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb136.google.com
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

On Mon, Nov 30, 2026 at 10:03=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> imx_i2c_reset_hold().
>
> Move the reset logic into imx_i2c_do_reset() so the soft-reset register
> path does not call the Resettable phase handler directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/imx_i2c.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

