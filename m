Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8AAE606A330
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=O6l3bb0I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPjA-0001aO-Gl; Tue, 01 Dec 2026 10:25:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP7s-0000FK-VV
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:46:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP7q-0001Gc-TU
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:46:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136392;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=ZdzbJoMLPFpmv8zBSTcYjU/mdRDu1zIsjjdBZ8+qGfQ=;
 b=O6l3bb0Ic+/SaYlcBgrNUvKhddltPrVqfTPbCAjv7RJoa8AlEH74BBd3/nsWenoIOxBBqx
 OUKvNNdxLkvt+aX6JqG9pq4/wmpg9yqHyeoLS8fknjFEP8Mzg1kiodVlQvDID1/S08GnQf
 wxcQSjYYKO4j8BoR9BTEyhw3IdQRE9I=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-385-X3f5XUa7Pp-ohP_EYUvBjQ-1; Tue, 1 Dec 2026 14:46:30 +0000
X-MC-Unique: X3f5XUa7Pp-ohP_EYUvBjQ-1
X-Mimecast-MFC-AGG-ID: X3f5XUa7Pp-ohP_EYUvBjQ_1796136388
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4bb66fc3aa6so99326475e9.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 06:46:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136388; x=1796741188;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZdzbJoMLPFpmv8zBSTcYjU/mdRDu1zIsjjdBZ8+qGfQ=;
 b=rLunWEs3KpX/stK4NKgENiRgNFycTY3F7zSR9VxelZkjX3jqDVmDTci0S4X7UgGQei
 iCyjFvSqC+CslBCErhAnVCinJyBn18CliOEWsqbM5oXK2t4x3JVqDRbUxHAOfrxegwCX
 tFlUyXtfesy56LeWhuQpWWi/PKEbDLSAY9U3VO4VFpnBqno2+8Y60NRCZ61b+JLa0mE3
 ZGxctCqeIFNuOHnKfJeJnstuic7Aqn2lFv0APMBx6NBoD7j9azlrDN3vEI2ygaOrwrCR
 L3y+NTqJi8a6EUv1Y0ha8n3uKKTLmsuR4hytHXzPyaHgWiW2hKdZ0WbcRhj2+tIDqvhn
 pLXA==
X-Forwarded-Encrypted: i=1;
 AL+hErGpeOrJgiRAT4COEdI35Ox9SOytpSGjmKFxGPIqT2dPwGb85ifWEqVeLzRg08jZqAm5K2kVXclVag==@nongnu.org
X-Gm-Message-State: APuU4Z8nrwEdPnBqN38+lLoXk2sz5ztBtY4LfswNGP1m7sXsrVJ54hjt
 uxcWK9K3pqIxKRz12jFUV04d55K+/rvxY6SI/JPvVy6aH1hP6F+OLCixXpBKwj/t2lfkWAwHErI
 DRWhCxj150m++j6i3ypx7VxSoc5PfpSrzykPXTlcvexWdUy9ZA3rP3w==
X-Gm-Gg: AZFdTZeZGz4o6b32Ksg6pTCW4B0sLAzexWceTBFgTN5SSOMoL45YnimO0LI4Ahzl6l8
 TUrEh+YyF4Hhgm0g01ihn9GNKipESF+czGq0ir0K0GHjIHnLWb/v66qfewbUniH2Q0eGfQcdos1
 ddcXp8Y9Yrqnwn7pNpXaEReTiH5OzKDmBBZ4Jlx00Uf+NRwd8e0Zb1rgONWAsi5RfADT+xrulC3
 /vFYJRWbbADlZY3gxf1ZE2QBTDOQO3Di0uSgNokN+jh0Ya6Svr7WYLONPBq7tac3ZNNEkgVDZ6+
 nF+/OyEfejaEi9B/yd6J8TKl2nCWcRwBlAbAD6NQiRzmR1r+WM3/YrDrSfuNwFqSyOIDDh2vedJ
 P9eZ40xpP6St42j2jXH7yvr0G1YchrqsnTWU=
X-Received: by 2002:a05:6000:1861:b0:48d:f99d:a0d3 with SMTP id
 ffacd0b85a97d-4abb8f8bfaamr78270139f8f.46.1796136388161; 
 Tue, 01 Dec 2026 06:46:28 -0800 (PST)
X-Received: by 2002:a05:6000:1861:b0:48d:f99d:a0d3 with SMTP id
 ffacd0b85a97d-4abb8f8bfaamr78270088f8f.46.1796136387640; 
 Tue, 01 Dec 2026 06:46:27 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b70c05b9desm47184908f8f.54.2026.12.01.06.46.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:46:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 15:46:26 +0100
Message-Id: <DN9H7KPY4EHV.7QV313HDHD8G@redhat.com>
Subject: Re: [PATCH 01/11] hw/usb/hcd-dwc3: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: l2dwzY8AEzZZYpbxLJO8Z7Nrmd9LDMrFsoiSBo8RV6g_1796136388
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Received-SPF: pass client-ip=170.10.129.124; envelope-from=tcalifano@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 10:24:56 -0500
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
> usb_dwc3_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-dwc3.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/hw/usb/hcd-dwc3.c b/hw/usb/hcd-dwc3.c
> index 785732f..29328be 100644
> --- a/hw/usb/hcd-dwc3.c
> +++ b/hw/usb/hcd-dwc3.c
> @@ -568,9 +568,9 @@ static const RegisterAccessInfo usb_dwc3_regs_info[] =
=3D {
>      }
>  };
> =20
> -static void usb_dwc3_reset(DeviceState *dev)
> +static void usb_dwc3_reset_hold(Object *obj, ResetType type)
>  {
> -    USBDWC3 *s =3D USB_DWC3(dev);
> +    USBDWC3 *s =3D USB_DWC3(obj);
>      unsigned int i;
> =20
>      for (i =3D 0; i < ARRAY_SIZE(s->regs_info); ++i) {
> @@ -669,8 +669,9 @@ static const Property usb_dwc3_properties[] =3D {
>  static void usb_dwc3_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
> -    device_class_set_legacy_reset(dc, usb_dwc3_reset);
> +    rc->phases.hold =3D usb_dwc3_reset_hold;
>      dc->realize =3D usb_dwc3_realize;
>      dc->vmsd =3D &vmstate_usb_dwc3;
>      device_class_set_props(dc, usb_dwc3_properties);



