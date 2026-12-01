Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 145CF606A332
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=buRObIKU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPjF-0001n2-6x; Tue, 01 Dec 2026 10:25:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPDo-0003z9-0t
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:52:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPDm-0004oi-M7
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:52:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136761;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=vAm198ZO0MPUHjugxtnUYTgm/NnLnQZ6i8HsKDPPHXc=;
 b=buRObIKUoiTVqD7sraRqU3HCwpnZaYY4RLBVAf6JYldtB27/Xnr7YgERqvtae4tdE7vIuz
 oByeKXMdxPVFcsyycz5pfPXY6e4Q9T6VxVKwG+Cixia2fNwlxW/wyYy7wm8r6kuNUD+QsD
 hwAhIL82cbs5YgzHUROP0gL3+WdwvKw=
X-MC-Rep: binary re single
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-433-EC75ttbdNAKz9JrUqfd9Gg-1; Tue, 1 Dec 2026 14:52:38 +0000
X-MC-Unique: EC75ttbdNAKz9JrUqfd9Gg-1
X-Mimecast-MFC-AGG-ID: EC75ttbdNAKz9JrUqfd9Gg_1796136757
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4bbc86e1eb0so5441003f8f.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 06:52:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136757; x=1796741557;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vAm198ZO0MPUHjugxtnUYTgm/NnLnQZ6i8HsKDPPHXc=;
 b=n+CcusBhGDpWRm31AXwvm5yffcnFIwaR21fAnG5pWJOCIOoU3G8HGGUZSlCllwk2s0
 glOJnyxcDlMoZU++kpGJjL6hWEeLg1HWcSSX2n4K2IqBGKl2Zqq9ryq3S+t8chMcuQQ4
 1GApzuxCkYzXRgkgVMA88iAMFvQPI4S5P7qre8QHDFQZUdK9foPZ8nHhKQFIHaEuda+C
 ib0p498yxjWwsgC45+1V4ayLAOVlMmbtQYvN9NFkyYxlzKjDUB2yEKjY2+dw4I6Z2tnZ
 +rdmDTTxaTmmxrbqNC1MJoiWnDwPTR9ynrq2oVFZKQvCD2lk/q/WYzB8BcNlSm9Wwbyj
 bCRg==
X-Forwarded-Encrypted: i=1;
 AL+hErHR11N4mrOOh0QSddhP6VyL4F+ryJqIHQq1nuykREgr6GKwOZ3yGlEs/4Cbp7XxtV9O+LbstV4MVA==@nongnu.org
X-Gm-Message-State: APuU4Z8VOxp/i+3IOmXMR2g3IJyBvUBVutiNtiH9hMixORPVH9WjuvWJ
 K/VEFwq+/5+SIBi6n9saIAUbtpAFZsaWdk/+y50ENW+zFdMqCbr22w1dspkmJpFG4xhysnqZbrD
 2AnxUgZYjTMIvuLvsefwftNzpTScgrgXpO0/3nUG4ZxEINYlG1l8whA==
X-Gm-Gg: AZFdTZddi3sBFn2bjv6UQZvWO+KWMYOjgzf5PnwAsffynM7tJmVg4OYiWbRBw+EdKih
 EvTBTTxeR7xVIpvg97orVdkbiFrnbRl9VKzJH6CfVO2vh6YkzRFA6gR+8rueWF0ThadwWL740fr
 SzuBxgIl2wUDqWWikM/28MK1p7KE1Xg6YNTsb+1mONZ9mmSOF/R4t6egPNhmETLonOQyedCjgIn
 wHHi8KDh0BTGA0s0GSppwyEvkHzxntZZUS2qzs+uy9vERCgIMc1GnFKmBcfSAbVimiU7WcciKnf
 VgtQJqXjAaq/q/2xu69PJ3XDEQ9MKy/D9zRjxd+JH6mK1Qwk5v0fdXxxPPAWPRkTO/XEZcLGTWY
 Eb0QxgmvUjRMZ1V9AK1K6npzrIko9XR63rP4=
X-Received: by 2002:a05:6000:290b:b0:4b7:8363:682 with SMTP id
 ffacd0b85a97d-4b7836306d3mr50604393f8f.16.1796136756816; 
 Tue, 01 Dec 2026 06:52:36 -0800 (PST)
X-Received: by 2002:a05:6000:290b:b0:4b7:8363:682 with SMTP id
 ffacd0b85a97d-4b7836306d3mr50604345f8f.16.1796136756405; 
 Tue, 01 Dec 2026 06:52:36 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2c8csm72296354f8f.2.2026.12.01.06.52.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:52:36 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 15:52:35 +0100
Message-Id: <DN9HCA5XJ3A8.29KTZLILHQNGO@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 06/11] hw/usb/hcd-uhci: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: wLjxH7-5R-D96Q0Hm5bkEr7tGmRcqIiZYuFqOoqIkCs_1796136757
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



