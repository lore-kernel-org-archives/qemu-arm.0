Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2085F606A325
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvZn+eQG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYNSu-0005PQ-MY; Tue, 01 Dec 2026 08:00:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNSn-0005M1-2N
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:00:06 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNSj-0001vx-6i
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:00:03 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67db23d8892so12474401d50.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 04:59:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796129998; cv=none;
 d=google.com; s=arc-20260327;
 b=cfNk0dagscy4Yap5xh6iJj3VDbyeCIz5SCdFFuObYFXG+Lptt9LGjDydBvQY2PtsP+
 KlqDuNFUrzLx1D2BhLTkZPqyJk6wPND8lQhQQUVFsjb2OlJxlXO0GBt/saZrwe2zw4ly
 oH5xfswHiOaM8J8peGSvreF0yH+X+FQhSQoGHrytEMcX73VLuRdUpMhv8+NZTkOeK5fL
 ubloUnK/SV+EN5QmL/9jI+P/VQKwauGd1857684qO62aGyX7rzg/2NmuT1++NmDa0tvM
 yAOIP5LagqIKoaikSQ2YrNqSmB5r/N4eZifZmlh1jceP1ky1g1LXZ7jYIGIE3xcwouXj
 tCXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=g3FNA2I+3MS56jF/gLA2J18qTCo3djNSpVWF3fIj2VA=;
 fh=GbbYPfBZgKkDejzv2FRBBg93l3zcGle3VyS2bGP5QX8=;
 b=CedUfbzRDpHEMGnKN1BKZwSOLXocklLWWoz8s/bfEoJM4mXPVcAX5FDcEvG3VDd12w
 pHBhy5v1KAEzF9hcyUWNnDrbyRr+YG3fOboSieeBQmDk7Uj5T8xJ1nbHRUMseFgSMOPa
 DJQwtnW4UL/WL0Pa5YS0hGGWNv96sOV0Vzkk1z4xCTQCDKKVG0mVLEZ17EvSC6+0DdCH
 usQzt16HvEtJSU4PWokSru/sR86F/GnNgRh90gLzzs+LJWG6mA4JbmthL812oNv6wz6E
 41xXq15q2WeiSqUsKsDcDDeg09TXJvR1lJHMVepqhtudR9Lm7B7ShNTK4HOy8crJrtSe
 qUoA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796129998; x=1796734798; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=g3FNA2I+3MS56jF/gLA2J18qTCo3djNSpVWF3fIj2VA=;
 b=vvZn+eQG1MCeUqaUht8V4x6ofNrJjWhDsJP3fGjnkDJwHj/eH976tkPUWlhCSCA96W
 QeI0Fy6SxWdSPN74i+w0FLEwkC7p43JJRyGGRd5je9IidM77dCgStg8d2H+cu0q3i3xj
 8n3LO/aIOeyDahN0zMtfvqDkDoiP3k/Xa2e72AfuVTuNr8TQuc5q6nM4y9zTte9v0AS7
 k4qN2/EAAirxKThnKlifv3gOxtewK8IENrs+RZIzY2WsAdmQVJD4wTQaRq178zDUkigS
 qN8twS9W/O49dklmZMW+JNkYKTYbMJvmD43hagn/MWz86yFrpNAAsCQJHXkLKsZZZnZy
 R1ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796129998; x=1796734798;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=g3FNA2I+3MS56jF/gLA2J18qTCo3djNSpVWF3fIj2VA=;
 b=d3KEbFCOroXL3b73fyIEXeuLB1cgMqjjmkDiZ/VSxFmVrlK2zXnYRoO8IH00QrQvpU
 8hlF4LHVHiAU6j3uTKgvOlEBpD/XftYKr+4/9VUvovatu7jGO0CP3jNYYImManVRkB+d
 7TFdWoaYhddeyNpKvqyDrWv/lY1QV8R5msthGDEy7ryKkcpniEAqvrAFk/HBOtWMBLH6
 Ir2y1qf5yEky+Z91rPDRaSNS4z2bIjQAmOPRdbcQQ7ML9O5EFlVQ2Gkqjkr/s6IcUgvv
 UM7aIw76WZp5X+e1NOTtMqNrgyt/dq5qjy6G3cOp/7HV6b+eNzupQ8s6scXu7PkgFC4F
 agOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHubAxnaFefS05dpxbAdOMCVLREZmAj/NOrwbL1d2m1stU/r1PPsWB99whP0HGurGXK1fSJ7AaPRw==@nongnu.org
X-Gm-Message-State: APuU4Z871Evnutbe2Js/MCQfNiojZHdZSS+S+dI4vthVIEsnv//pFE5+
 6G8MTt60X4isJjqvLYA7k/aA+FG8kf5hxbmNemRjP/05czK1ZrAk+0F5QUsOJunLkyHBcG+Anmh
 NfWnbi8QnWxzLIWwrfadq/x7KnyVhj08=
X-Gm-Gg: AZFdTZdPu5cffw4LXa5q/hRKo8IkNwnPrp0G9ZHwIALT/owM25Q9ipbGiYMRLlukDdm
 D/Z67WiqoS5MKQfy+w23aJlVrIsuQ1XBf8l8IRGB0ZGsPlKA1wLtSJQqDgTi+NDi9wmcbDgj/bY
 SDlF/qS2xPW87w75glHqCkfu1fOOYULQmfheu3g1A8DvkYobhk0TnfrOvk23mZ6W1fiMEc2E3uf
 1lYT3iYgkS4KEt+kLU03oBSedjEf0/qBUtGPABZaDv9IEdaZwyNYltK58I2UuUyUCh1Oyu5fqXg
 rBWhODs04y7D/AuRTTmza78kaJSV8Qkb+HhUkAsKLRzQ10Xo9jvtV96mklYfeP7qCGrPUzTNZTK
 neYn4I3asuc7d5wRZKewE9atwfzV6VncksiaQIy2/OT0CE5qsFngi4cNfhaihjhACMTI=
X-Received: by 2002:a05:690e:1689:b0:67e:9b9c:e8f5 with SMTP id
 956f58d0204a3-67e9b9cf15cmr3201532d50.70.1796129998378; Tue, 01 Dec 2026
 04:59:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-xlnx-csu-dma-cleanups-v1-0-6a56557f5428@gmail.com>
 <20261130-xlnx-csu-dma-cleanups-v1-1-6a56557f5428@gmail.com>
In-Reply-To: <20261130-xlnx-csu-dma-cleanups-v1-1-6a56557f5428@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 20:59:47 +0800
X-Gm-Features: Aa3M54pNu_xJphooayQhdzCtlYngkf7VXwKs5-YWqvEQA1oDGM29zXCXu3ieNNA
Message-ID: <CAEUhbmUUBW2P-iKetYiAsfiidjuxX2uWqOBzYYqUZqEXUDvOrw@mail.gmail.com>
Subject: Re: [PATCH 1/2] hw/dma/xlnx_csu_dma: Use address_space_read() and
 address_space_write()
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12d.google.com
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

On Mon, Nov 30, 2026 at 4:31=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace address_space_rw() with constant direction arguments with
> explicit address_space_read() and address_space_write() calls.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/dma/xlnx_csu_dma.c | 12 ++++++------
>  1 file changed, 6 insertions(+), 6 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

