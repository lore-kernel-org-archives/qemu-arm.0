Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7621B606A332
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MGdB3uWS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPj3-0001Si-Eo; Tue, 01 Dec 2026 10:25:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP8p-0001BJ-54
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:47:35 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYP8k-0005Dn-TU
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:47:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136450;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zM0K1OcaSa7PgTNioQXUvOkxt5ZPL6X1cg62/nSCxWg=;
 b=MGdB3uWSmRez4/e71lrJkjeEcKliq5VxkDv5ORhgeH76Tio5R22zbH7VPeql8KWC+xyOKk
 vN/FAaCxW2aHu2ZokYaRZWiBhtGkkxe1mj98jQDdPNPkzVGY4AT8zGch0eUOvCyRNMqVF7
 1rlfmonY6PkdOtlyCytVMBTftlnDQ/Y=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-439-5O3nWMoAPN6fpnmoPwovUA-1; Tue, 1 Dec 2026 14:47:26 +0000
X-MC-Unique: 5O3nWMoAPN6fpnmoPwovUA-1
X-Mimecast-MFC-AGG-ID: 5O3nWMoAPN6fpnmoPwovUA_1796136445
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a204ac318aso56628495e9.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 06:47:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136445; x=1796741245;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zM0K1OcaSa7PgTNioQXUvOkxt5ZPL6X1cg62/nSCxWg=;
 b=Tm9H7aISshO+e3QRmb4F06N9MuDX7B+ZatNqT/s2qE2ma7gPYTzKyWjxGIGLPR+2an
 97CbUiLGjX7rHEU/cqd0eDRL1liwH0E+aRBizHMM/e2ZV2/ZbbOWnYtVP3Cqjr4M0luH
 hYiQ9AVy4iJzPv3ZC3G4byii8ciJT7re73iGEbbJXew8afBvdfhFmGtNDG6Lam3/Vqd1
 MdPXfhgT11ETigZvp1mlsfPrUpmKGonKJUt7yMAvIK5S4bJSVLjJTOxLhk6/5QvvkycS
 +LjgQMZxPliUACaIz4C66iT/71V8AkpYlXA1bffsiuuHd+ybV2DElzDN6JpNVeQW+trt
 YSOw==
X-Forwarded-Encrypted: i=1;
 AL+hErHN4WHMZGnMsQpDVtl2lbpydrD9Hjfwp1+HTO8kKPVx0vfa91IIa+wrH6+hFEtU4B7ounJVK24ixA==@nongnu.org
X-Gm-Message-State: APuU4Z8ObpMqM3NV5gOtD3Y1XkklEoMrdDYUjvS9R1YCYQq0MS4vusou
 PdMyiBl/GlKHpNKFDMJ2YxhuFPqnd/MMrWANAhZjd0N0+16l3zWu5wkNFC93xm4IovAR1zUf3p4
 7zEsqFBAmhPvNb/3XFi2M2J+YzyoItamGf8gtOtMb+DDyZOZ2+N49VA==
X-Gm-Gg: AZFdTZdBFAknIARhRcC1bjtVEl49vE3Iu7qmBxKodg+3+CJv1d0DcJaJgfcPkwOnuuL
 ISShNCVm1M6IZYLxXhYrIB4RkWwgs6CzCr4H+M+3jsw/1fbj6OA2ANsOKZ+5QTMgq0j6rnqzcDk
 uyKSOClSE5vCbJbmyl3NOOS0xc+qkJDGrywfyweEdaDGTYl8xPEKdvRMowHUi90na5HrvXMt5vP
 SMHaqbSj3mDT2fsUQShu3sKg5ZXvkCKFY7ChNwGr1/15ocAh9LR/Iu5TO02RcNT+PFby6XtOR4x
 LLLAM7WzwS2GUBPJPBWmfFM/D2H4WDUUUDBvWuYUb/b2sLN3sspEXFN+wBW98spPUDhtIngDRh1
 4XTH9TKhL5d+3aVKkgKsDyGV0xymJl1J6tPE=
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id
 5b1f17b1804b1-4bb889323a1mr728368085e9.25.1796136444812; 
 Tue, 01 Dec 2026 06:47:24 -0800 (PST)
X-Received: by 2002:a05:600c:1d0a:b0:4bb:840c:72f2 with SMTP id
 5b1f17b1804b1-4bb889323a1mr728367465e9.25.1796136444366; 
 Tue, 01 Dec 2026 06:47:24 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b3415763f7sm42377589f8f.9.2026.12.01.06.47.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:47:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 15:47:22 +0100
Message-Id: <DN9H8ARIEPEG.2RWQ5RLT1Y2R0@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 02/11] hw/usb/hcd-ehci-pci: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-2-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-2-2ee503f50c8a@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: _wySfCh1I3BRgS4It85SqeBhK_AaWLrBFj0bsB3Sx80_1796136445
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
> usb_ehci_pci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-ehci-pci.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/hw/usb/hcd-ehci-pci.c b/hw/usb/hcd-ehci-pci.c
> index fd35d25..31bee22 100644
> --- a/hw/usb/hcd-ehci-pci.c
> +++ b/hw/usb/hcd-ehci-pci.c
> @@ -111,10 +111,9 @@ static void usb_ehci_pci_exit(PCIDevice *dev)
>      s->irq =3D NULL;
>  }
> =20
> -static void usb_ehci_pci_reset(DeviceState *dev)
> +static void usb_ehci_pci_reset_hold(Object *obj, ResetType type)
>  {
> -    PCIDevice *pci_dev =3D PCI_DEVICE(dev);
> -    EHCIPCIState *i =3D PCI_EHCI(pci_dev);
> +    EHCIPCIState *i =3D PCI_EHCI(obj);
>      EHCIState *s =3D &i->ehci;
> =20
>      ehci_reset(s);
> @@ -154,6 +153,7 @@ static void ehci_class_init(ObjectClass *klass, const=
 void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
>      PCIDeviceClass *k =3D PCI_DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
>      k->realize =3D usb_ehci_pci_realize;
>      k->exit =3D usb_ehci_pci_exit;
> @@ -161,7 +161,7 @@ static void ehci_class_init(ObjectClass *klass, const=
 void *data)
>      k->config_write =3D usb_ehci_pci_write_config;
>      dc->vmsd =3D &vmstate_ehci_pci;
>      device_class_set_props(dc, ehci_pci_properties);
> -    device_class_set_legacy_reset(dc, usb_ehci_pci_reset);
> +    rc->phases.hold =3D usb_ehci_pci_reset_hold;
>  }
> =20
>  static const TypeInfo ehci_pci_type_info =3D {



