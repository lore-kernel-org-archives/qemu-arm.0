Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB15606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NxX6xiQI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPjA-0001bA-S1; Tue, 01 Dec 2026 10:25:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPEZ-0004Ky-TZ
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:53:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPEY-0004tu-Dr
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:53:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796136809;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=gDlmRQH9YTiYNz0IpiQQeUARm5rGGSz5F+tUapzP/HI=;
 b=NxX6xiQIK582ExF0jbPttHNJUmVhAG2dt8xIVlpi4l4cyqWquEjAAFexKs87r1BitcjQWa
 snpefJYXlCShxw0PFgnAJC++uVfNYHtVT/OKoNIiM/D6qM0hn4PZ94OkUhVJRZsA8meVKu
 rnZC5VON1tgSrpHXave7hVoI4Uy3UWM=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-379-wMotxcIIOfy4p26_R10JKQ-1; Tue, 1 Dec 2026 14:53:26 +0000
X-MC-Unique: wMotxcIIOfy4p26_R10JKQ-1
X-Mimecast-MFC-AGG-ID: wMotxcIIOfy4p26_R10JKQ_1796136806
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4a370217dcfso11005086f8f.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 06:53:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136806; x=1796741606;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=gDlmRQH9YTiYNz0IpiQQeUARm5rGGSz5F+tUapzP/HI=;
 b=T8Oyz1HC0oy/qPv6+Ybp5CgcgB4s63SP9FKqiL54DL8dXqyp9Zagy+e0vn8DeN2oQZ
 TPLbsihYKVIP++BBkkyECV3Tttoc8w//3QuOd54zUPO5XxX+XizUd0l2e4z3AQ2nS+jx
 UuRvUrzVXq0n9QB6adjkPGhOK/DGnSaqJ9bkTD4cB/5lQpO3Yhd+0YzBVG24beZwkS6U
 SlArTJHd5LceLF7eXR1f2MDo2Pq6Tbv/DIk/6iD2YVQMZLWe3P2hrN8PtsnBYO4z6Qy7
 hYKyIOYr1nK/aVyUO+12mOdwwGwne2pH8yrUNwxfM+//ph5Wiooo5B5tr+JPJCAcWkUl
 AH1A==
X-Forwarded-Encrypted: i=1;
 AL+hErGEK28hRxtP+/W0vSECug4gYc8LE4PFPn6EpssMtSlu2V3/qZZhPRKA1+sRlzkvbPVSa7NNEpJwCQ==@nongnu.org
X-Gm-Message-State: APuU4Z96lEAunn2NLIe3EmThZE4JrmyLX6bIFp/ZVdKaZEcO7EearuB6
 wjC0lTJkBCSx1bR1eTSz1Jz+hbLPwUScHjsdNvA5cCjqhjy+2XwPUZaE+1++51xgW9pyYUlDSJU
 ecaFVboZJmRHoDAr3SnOb2YqhdlFjY48stCT0hf8vkSe1Nk7Afba3x0tCLahq3E6y
X-Gm-Gg: AZFdTZfTIrrKIJr+0CW4AB7s0AE7hDmzahhXtzFmff+sICqS8hgeHlmoTbFdurmafmM
 zxYwzOhzThWPxc8pUn9G7arTRqgce6ZS+abxseSXZtonQMwUaDkeR4Gz69gdp51iqmGa9xHPBu/
 LvEU99WoO7F3M1qhgloaII/XrXvq970XdGzurOlr/JU52bg3dc2NJ0tBhOk9HwDXEW3lE8mmBhP
 iPn7EBPqLYYOWhnUHFVoP2aHG92jY9s8+Af0vObRh7kbDk5wHqaYFwslo13Z4OA4uivSVdKvZsn
 QlUm6riXrI23FxpENiA76jPnRQ68jdS2SusPKivDDeAPUws3ubBKjNraCGKYOuMvNI2m4455xOQ
 0qhNBfQb4BD54CYUyyYZhMrpU2o8JgHTKrVw=
X-Received: by 2002:a05:6000:4617:b0:48d:f464:6989 with SMTP id
 ffacd0b85a97d-4abb18cbe2cmr72461018f8f.27.1796136805605; 
 Tue, 01 Dec 2026 06:53:25 -0800 (PST)
X-Received: by 2002:a05:6000:4617:b0:48d:f464:6989 with SMTP id
 ffacd0b85a97d-4abb18cbe2cmr72460979f8f.27.1796136805188; 
 Tue, 01 Dec 2026 06:53:25 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6c4353d6sm68457228f8f.56.2026.12.01.06.53.24
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:53:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 15:53:23 +0100
Message-Id: <DN9HCWJIXQP7.17U58MSTSPLVF@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 07/11] hw/usb/hcd-xhci-pci: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-7-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-7-2ee503f50c8a@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: nhDcNCDYd7ukgt6Wh0m7bd4pHnQsXtQmOuiv9r1f4qk_1796136806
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
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> xhci_pci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/hcd-xhci-pci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/hw/usb/hcd-xhci-pci.c b/hw/usb/hcd-xhci-pci.c
> index a3615b2..0a642d2 100644
> --- a/hw/usb/hcd-xhci-pci.c
> +++ b/hw/usb/hcd-xhci-pci.c
> @@ -97,9 +97,9 @@ static bool xhci_pci_intr_mapping_conditional(XHCIState=
 *xhci)
>      return msix_enabled(pci_dev) || msi_enabled(pci_dev);
>  }
> =20
> -static void xhci_pci_reset(DeviceState *dev)
> +static void xhci_pci_reset_hold(Object *obj, ResetType type)
>  {
> -    XHCIPciState *s =3D XHCI_PCI(dev);
> +    XHCIPciState *s =3D XHCI_PCI(obj);
> =20
>      device_cold_reset(DEVICE(&s->xhci));
>  }
> @@ -245,8 +245,9 @@ static void xhci_class_init(ObjectClass *klass, const=
 void *data)
>  {
>      PCIDeviceClass *k =3D PCI_DEVICE_CLASS(klass);
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
> -    device_class_set_legacy_reset(dc, xhci_pci_reset);
> +    rc->phases.hold =3D xhci_pci_reset_hold;
>      dc->vmsd    =3D &vmstate_xhci_pci;
>      set_bit(DEVICE_CATEGORY_USB, dc->categories);
>      k->realize      =3D usb_xhci_pci_realize;



