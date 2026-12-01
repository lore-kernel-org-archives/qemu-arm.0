Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E586606A330
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hARaUjyh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPj2-0001SZ-Sc; Tue, 01 Dec 2026 10:25:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPGO-0005II-P8
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:55:28 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPGM-0006hc-3V
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:55:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136921;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pAtaCQh5NXRzKbOULkVI3e1Qq+aTyOenr/WI+LYndSU=;
 b=hARaUjyhbaF2enNsI358GjDCwnnrVtSur8zEPVUPCR7B4M/SntTeTkFd1n8yx94m2YOifz
 bC28jX4YfSukSTGZ56Qu4IJOwlmhzLS7ZWp6QgrUd4MaAAif8D3jaikkLinKTZ6Z1X0S1Z
 Yndhp4hduBoanrZZiEroHpYTl06qe0Y=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-287-M1dmGV7LO36f8K8P5T8ayw-1; Tue, 1 Dec 2026 14:55:19 +0000
X-MC-Unique: M1dmGV7LO36f8K8P5T8ayw-1
X-Mimecast-MFC-AGG-ID: M1dmGV7LO36f8K8P5T8ayw_1796136918
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a359c7f47bso98978975e9.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 06:55:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136918; x=1796741718;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pAtaCQh5NXRzKbOULkVI3e1Qq+aTyOenr/WI+LYndSU=;
 b=zaljlYU2XnfExhBVXTqIJljuxYxXt0PaHTUETFHnZjkOEGNTTuq7+Aer5l/JWlsrOu
 R7JubahIl7OCVQMSDvOD4Qumk/WShxA9x8m5r3pqO/YmyPyLWEa2t0+o+wcHpPmDyR+a
 LrXsa6HZvyXV62T6UpxTDuPkyGqgIR8hnTHzcftrDUX46aVrIVHvoxUF9kqu+VcF8RDw
 IYbMmteJf2d9jX5yXCGwB0CHa7g+1/34PgURJ3J1jC++tpuqBBEzQfrp4BFcHg/jmbAL
 8TPrWT6faG7zg7UUOAxlQrXCcB1RBiVfH5dkFTL0MNfKitJ5oNSBNasGWvYmnaXu9FCV
 7yPQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHgulOXYWAHnbiMCdyHE/tZ449srDIMOPJ+ILiXaL6J+IDrWlZHwJ5+U0ZYI21Lh3I/8JseSct+Ug==@nongnu.org
X-Gm-Message-State: APuU4Z9eJLaRzNQOrYTBJBFLSdNhOW2dNf3Rj4zXWDe6IYOnNWXcAHcj
 GZMBKszHOLV9Gqyh5nhp1GV9Fc2C1tWnT7xAux9Shgfis72rz8lCHX20Ur0/l/l6ejlL/y2e7US
 ds4SZ9M1VAuoaX3LZSm+FsV7OQb61l8AsxMdqlZuuFFjR+RJ2ULJG+w==
X-Gm-Gg: AZFdTZeeGAeX6+Njw8E1VQK4uEeu+GXpCzAy/Uog0Bv1iGv2+zMkSZDtytQPXjljXB5
 jFCjBdpLctu5N+fI+cpP12J5ltO+LIjsjMXBRQ1KM6AYhr+CbxodxeTyRPgUKgojCTw1IlLWc6W
 iCvxW6X6sjsyOouuGg+gLY5IeBB0ZfBHB/4Zg/ac+aU5pijEgHP4qNKMgf5GlKqIzWd3LCB0ei0
 JUyIdnYjJp3/uNIM22zFlYzLjPdZn2dy9XpCRPfGfqDoOkWEwst+3Nh50ttkDS3vSpp8ylNCvy5
 PZWCY3y7+D3zxOozkKlqMZVhL0gi+xECGQ9JH35f1jdkwlpyMmPgXg7PfguHxoadpkvr8ypbCAh
 K8yLayNAHUqPFPwZT0+mSEZp6mmbpRoxtaz8=
X-Received: by 2002:a05:600d:6512:10b0:4bb:685e:cc41 with SMTP id
 5b1f17b1804b1-4bba3e35821mr313793115e9.8.1796136918003; 
 Tue, 01 Dec 2026 06:55:18 -0800 (PST)
X-Received: by 2002:a05:600d:6512:10b0:4bb:685e:cc41 with SMTP id
 5b1f17b1804b1-4bba3e35821mr313792845e9.8.1796136917675; 
 Tue, 01 Dec 2026 06:55:17 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853b216esm1081489735e9.12.2026.12.01.06.55.16
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:55:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 15:55:16 +0100
Message-Id: <DN9HEC4FL6AL.ANRO0IEWQH9O@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 09/11] hw/usb/hcd-xhci: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-9-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-9-2ee503f50c8a@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 15zYC7J_CgYiQYjgDjPyN9hAiad9j6mYaibeKGh1Ido_1796136918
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
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Tue, 01 Dec 2026 10:25:00 -0500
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
> Extract the core reset logic into an xhci_reset() helper for internal
> USBCMD_HCRST resets, and replace the transitional
> device_class_set_legacy_reset() wrapper with the ResettableClass
> interface by implementing the hold phase in xhci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-xhci.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>
> diff --git a/hw/usb/hcd-xhci.c b/hw/usb/hcd-xhci.c
> index aac7f67..3d70f42 100644
> --- a/hw/usb/hcd-xhci.c
> +++ b/hw/usb/hcd-xhci.c
> @@ -2716,9 +2716,8 @@ static void xhci_port_reset(XHCIPort *port, bool wa=
rm_reset)
>      xhci_port_notify(port, PORTSC_PRC);
>  }
> =20
> -static void xhci_reset(DeviceState *dev)
> +static void xhci_reset(XHCIState *xhci)
>  {
> -    XHCIState *xhci =3D XHCI(dev);
>      int i;
> =20
>      trace_usb_xhci_reset();
> @@ -3005,7 +3004,7 @@ static void xhci_oper_write(void *ptr, hwaddr reg,
>          xhci->usbcmd =3D val & 0xc0f;
>          xhci_mfwrap_update(xhci);
>          if (val & USBCMD_HCRST) {
> -            xhci_reset(DEVICE(xhci));
> +            xhci_reset(xhci);
>          }
>          xhci_intr_update(xhci, 0);
>          break;
> @@ -3702,13 +3701,19 @@ static const Property xhci_properties[] =3D {
>                       DeviceState *),
>  };
> =20
> +static void xhci_reset_hold(Object *obj, ResetType type)
> +{
> +    xhci_reset(XHCI(obj));
> +}
> +
>  static void xhci_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
>      dc->realize =3D usb_xhci_realize;
>      dc->unrealize =3D usb_xhci_unrealize;
> -    device_class_set_legacy_reset(dc, xhci_reset);
> +    rc->phases.hold =3D xhci_reset_hold;
>      device_class_set_props(dc, xhci_properties);
>      dc->user_creatable =3D false;
>  }



