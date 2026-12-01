Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AD0C606A322
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LgrhB0CS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPjE-0001lW-4w; Tue, 01 Dec 2026 10:25:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPCR-0003Z8-JU
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:51:19 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPCQ-0004jq-0P
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:51:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136677;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vAm198ZO0MPUHjugxtnUYTgm/NnLnQZ6i8HsKDPPHXc=;
 b=LgrhB0CS5Hky2g9gc3F3iZL+Hv30fySuQFZCzmEtAvWa9UgbC2p3lyE9MK+i6VCWp+DKt/
 AyVNARWaGqYHw7paXQNbF5vqkizTS70c5xGqHQfDefjuZWoE9GmFRgQ3sLWrbF5K9sQq+m
 9Bs8y5RLQWyi2+kGvche2fpCOh8ytkE=
X-MC-Rep: binary re single
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-398-E4stxiUGOQO6S_zPHrMm3Q-1; Tue, 1 Dec 2026 14:51:14 +0000
X-MC-Unique: E4stxiUGOQO6S_zPHrMm3Q-1
X-Mimecast-MFC-AGG-ID: E4stxiUGOQO6S_zPHrMm3Q_1796136673
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-4a1f03f2e8aso106017495e9.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 06:51:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136673; x=1796741473;
 h=in-reply-to:references:subject:cc:to:from:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vAm198ZO0MPUHjugxtnUYTgm/NnLnQZ6i8HsKDPPHXc=;
 b=XhCZTvTlVtZ06zT/qigGnxbM8yIlZ+oFVW0IDM6Y/K1jbGycojGW27LdVxo6wNGdUO
 oBhqd2JnfTS4hotPq9jvK3q9ylwaqCyvs0BrjxtjP+RhxhaX5AdmtWkkXfgza3zEsBN5
 xypPWaOz6M/9P1Vol0jqbH5hnfZCbfPmCu/Z1H5yD5DjjAi7LyqUeuBsPiqPdTuoe30/
 tNy50GstSXcds30HbXx50jMBCc5E0hRBG6JiR9HO7E/l8cJ9evrpDYh6k8bFjAmqaQA4
 Uoz6qzH36kOTJFNCnQdmCBBqQ6/k3GCYpTxotYRDeEJ5uDX+txcEUH3OrYWcXt5pJn3c
 Kfuw==
X-Forwarded-Encrypted: i=1;
 AL+hErE7cZ5WFaQkTUScOs0P7ncojNrKpTaAxqzt3KmUTcrGRmp2Bp2jjU+O1eeakWdEGs2/dJv14fwITQ==@nongnu.org
X-Gm-Message-State: APuU4Z8Bcgy/tbV2WeWjHPVY/gIoIo3zxkXIyBtNPKRzOXkdbqZ1tH3f
 JCsUSMplNofdV1nadITAyr80DLX0fvgcdMlcNL7piFYL9LAG//06cToUe8SaONK+9NwV3IaEL3X
 MjDDkmO6KbKICajPPrKShkBdko/FVVzYr9alrHXgA5+ZvGWlY9ht1gw==
X-Gm-Gg: AZFdTZd0BWLqs4AnefgEI30zER166nj6yNAnLWOgqXnLh9Cya5D8MycXPI3/ILNXQWu
 PQbqX4pYIy5U28GsMt4zSBjvFTBX9tsfV7L6XdR+t/IH3Re7uwlq6GTDFdwXzuJnjrZm7bTMYZ/
 l7bRFaQ0bOR1RPKtzJYVk5uOWj3gyF5ENwNpsPDx9tPJI6EqRdCeSWG19q/OFEwVfsxwAvOWQtP
 OEJM16FpB/2I9F+9DSMZ7vvXvM5oBnWxP18oZqWmBcffY9jRzrWtmDtNXqaYCHSpTKZ5pj+oHek
 x5V6KkBmUkLkH2xJzp5rmJIfcWiMfC+8a6T0atOkk5IWlF7z6R/1ZDNhYepreYwBGeqqpsvivXs
 xoDW5OQd4RR2go6UoXLEGSKR4ENb9Hwf0shE=
X-Received: by 2002:a05:600c:1911:b0:4a2:150f:1607 with SMTP id
 5b1f17b1804b1-4bb8880a584mr746648815e9.13.1796136673059; 
 Tue, 01 Dec 2026 06:51:13 -0800 (PST)
X-Received: by 2002:a05:600c:1911:b0:4a2:150f:1607 with SMTP id
 5b1f17b1804b1-4bb8880a584mr746648425e9.13.1796136672715; 
 Tue, 01 Dec 2026 06:51:12 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb884865a2sm1064880415e9.3.2026.12.01.06.51.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:51:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 15:51:11 +0100
Message-Id: <DN9HB7QKJ5RX.1MFWXJWWP9TKV@redhat.com>
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 06/11] hw/usb/hcd-uhci: Convert to Resettable interface
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: aCMo_B2pWPXHx7phFdnCaE5bcEznxfwX2H4P3Z21-E4_1796136673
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
> Extract the core reset logic into a uhci_reset() helper for internal
> register-triggered resets, and replace the transitional
> device_class_set_legacy_reset() wrapper with the ResettableClass
> interface by implementing the hold phase in uhci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-uhci.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>
> diff --git a/hw/usb/hcd-uhci.c b/hw/usb/hcd-uhci.c
> index a7b9fe1..cfeeee8 100644
> --- a/hw/usb/hcd-uhci.c
> +++ b/hw/usb/hcd-uhci.c
> @@ -302,10 +302,8 @@ static void uhci_update_irq(UHCIState *s)
>      qemu_set_irq(s->irq, level);
>  }
> =20
> -static void uhci_reset(DeviceState *dev)
> +static void uhci_reset(UHCIState *s)
>  {
> -    PCIDevice *d =3D PCI_DEVICE(dev);
> -    UHCIState *s =3D UHCI(d);
>      uint8_t *pci_conf;
>      int i;
>      UHCIPort *port;
> @@ -409,11 +407,11 @@ static void uhci_port_write(void *opaque, hwaddr ad=
dr,
>                  port =3D &s->ports[i];
>                  usb_device_reset(port->port.dev);
>              }
> -            uhci_reset(DEVICE(s));
> +            uhci_reset(s);
>              return;
>          }
>          if (val & UHCI_CMD_HCRESET) {
> -            uhci_reset(DEVICE(s));
> +            uhci_reset(s);
>              return;
>          }
>          s->cmd =3D val;
> @@ -1266,14 +1264,20 @@ static const Property uhci_properties_standalone[=
] =3D {
>      DEFINE_PROP_UINT32("maxframes", UHCIState, maxframes, 128),
>  };
> =20
> +static void uhci_reset_hold(Object *obj, ResetType type)
> +{
> +    uhci_reset(UHCI(obj));
> +}
> +
>  static void uhci_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
>      PCIDeviceClass *k =3D PCI_DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
>      k->class_id  =3D PCI_CLASS_SERIAL_USB;
>      dc->vmsd =3D &vmstate_uhci;
> -    device_class_set_legacy_reset(dc, uhci_reset);
> +    rc->phases.hold =3D uhci_reset_hold;
>      set_bit(DEVICE_CATEGORY_USB, dc->categories);
>  }
> =20



