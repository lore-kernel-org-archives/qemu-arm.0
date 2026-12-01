Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CC8606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=P2Jdc8KU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPj5-0001TG-7D; Tue, 01 Dec 2026 10:25:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPAY-0002wY-RU
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:49:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPAX-0004Od-9o
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:49:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136560;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=wUl19FZk3eknvVheYboUW0pBrS2Le0Z6ok0Ya30Ys8A=;
 b=P2Jdc8KUBzsmtSapkjw3XwP5yFzzTH+2F2CuH2ew8bUYn6+GM0nFzL8+TY9qNnomeLBp7T
 5CM/w+Wjsr/SjVfBFCXeLR4CEFRZK7Sqw+njgBM2GwV/VxFLbP3teCnA6xDTmzwrVx5TjF
 fxb4qapf2MmIXffB2P08VfYwsc+bUuw=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-172-CCBAD2NQPUCsOQv3Y5T5iQ-1; Tue, 1 Dec 2026 14:49:18 +0000
X-MC-Unique: CCBAD2NQPUCsOQv3Y5T5iQ-1
X-Mimecast-MFC-AGG-ID: CCBAD2NQPUCsOQv3Y5T5iQ_1796136557
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4b9fde3044dso87585415e9.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 06:49:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136557; x=1796741357;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wUl19FZk3eknvVheYboUW0pBrS2Le0Z6ok0Ya30Ys8A=;
 b=EfSnGuMjUOxJS7FPdMC8eEodyynPHEwjciEXkDl3rUzyAmuoDZbRcUlOkznXAj339Q
 UWcQrZM8Q31MQTG1FbzNCjnVd6yRz2wQLJuPsGog0XAXTXd6LVTmNd8oPZocL2Pu3cL2
 +1RS4TUTU/zXFmvP16kvxu5a4pqUgV/zfyCrfuWWhGUiwmehMclMaN++p30Gx8xOKNFb
 C1mqBkfj0H3u9QiOoR0PrfnQgmBn09OMYlm9NeoOaUPYl/oSPrhhfJ5eKgF1LBRvzwE9
 Ooy6tBAAanuNYHp8q4W2+pe+9ZxQQ7uLQpufJhzkyySMpxeTO4POmT0KNkUJTNPOlGO6
 LXYA==
X-Forwarded-Encrypted: i=1;
 AL+hErHpcxsuHh7XXpHITbnTq/EHo+tzcBk6dietexhmJH2Zjg13qLXqdYmKakpJvRJ8GSB70KfO5Sgfnw==@nongnu.org
X-Gm-Message-State: APuU4Z+zD2dLE+ZbyPANhMA8EF4dNLAvLQLRQjTLy+/1GxWhk/ByegLd
 FJUfUlnqD/vfGZj1CpHyh+Hz/zihKF7DQU3eLJ8Qri+vvbJrLcf7QHDD92V9Q+K/uZtP7r55Qcy
 i73rsK+GayRQt9nT++03Ug1JDwTrQxgXp6zUraVIb4eu6nD9BwE9eHw==
X-Gm-Gg: AZFdTZfeN4trauTKqu/087xS++9osBKTb+utJp2TmlIg7633BNaSo+TXI3ie0pYFGaL
 ZgXAtqSx1L7dIosILKs9YDZ3evioanD4EX4yTJ7PadpuN6ltAaibP5gB+8Er0myQod2mDhx29CG
 RHL2Ni9STN1SvCSMC42rJWOZlUcfoOLpF6BLNBdIb96rWBmEjBmbdn04xlBGXjcdiQrwkwEr87D
 z1BogzdJv4bj2ZD7yLY6zAPVKvKHI40mqJjJA3gd0VlPQUzp8kPF1dik5Qnxk81zyvnYEo4VT3f
 tip7kPWROF5CeliJ8i9XKefV9zwJkyD0n8qUudBdxUOrR8Exl4Q1VPWiQwdmyUgRHTQTSOPLj+y
 X0ga7vovtmzRli/BMV6uqn2CwhaYA6booqxY=
X-Received: by 2002:a05:600d:4:b0:4bb:abe2:bbd4 with SMTP id
 5b1f17b1804b1-4bbabe2bcfdmr333886175e9.19.1796136557384; 
 Tue, 01 Dec 2026 06:49:17 -0800 (PST)
X-Received: by 2002:a05:600d:4:b0:4bb:abe2:bbd4 with SMTP id
 5b1f17b1804b1-4bbabe2bcfdmr333885795e9.19.1796136557036; 
 Tue, 01 Dec 2026 06:49:17 -0800 (PST)
Received: from localhost ([213.175.46.86]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884a15absm940400645e9.9.2026.12.01.06.49.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:49:16 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 15:49:15 +0100
Message-Id: <DN9H9QJ2Y291.BY81CS5KBJM4@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 05/11] hw/usb/hcd-ohci-sysbus: Convert to Resettable
 interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-5-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-5-2ee503f50c8a@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: wHDtORZcNNRRE7VaX0xIzh-Sm9LS3xWy5DegPKRwi2I_1796136557
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Received-SPF: pass client-ip=170.10.133.124; envelope-from=tcalifano@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 10:24:58 -0500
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon Nov 30, 2026 at 9:02 PM CET, Oscar Alejandro S=C3=A1nchez Lucero wro=
te:
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> ohci_sysbus_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-ohci-sysbus.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/hw/usb/hcd-ohci-sysbus.c b/hw/usb/hcd-ohci-sysbus.c
> index 4f51eeb..de3e688 100644
> --- a/hw/usb/hcd-ohci-sysbus.c
> +++ b/hw/usb/hcd-ohci-sysbus.c
> @@ -48,9 +48,9 @@ static void ohci_sysbus_realize(DeviceState *dev, Error=
 **errp)
>      sysbus_init_mmio(sbd, &s->ohci.mem);
>  }
> =20
> -static void ohci_sysbus_reset(DeviceState *dev)
> +static void ohci_sysbus_reset_hold(Object *obj, ResetType type)
>  {
> -    OHCISysBusState *s =3D SYSBUS_OHCI(dev);
> +    OHCISysBusState *s =3D SYSBUS_OHCI(obj);
>      OHCIState *ohci =3D &s->ohci;
> =20
>      ohci_hard_reset(ohci);
> @@ -66,12 +66,13 @@ static const Property ohci_sysbus_properties[] =3D {
>  static void ohci_sysbus_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
>      dc->realize =3D ohci_sysbus_realize;
>      set_bit(DEVICE_CATEGORY_USB, dc->categories);
>      dc->desc =3D "OHCI USB Controller";
>      device_class_set_props(dc, ohci_sysbus_properties);
> -    device_class_set_legacy_reset(dc, ohci_sysbus_reset);
> +    rc->phases.hold =3D ohci_sysbus_reset_hold;
>  }
> =20
>  static const TypeInfo ohci_sysbus_types[] =3D {



