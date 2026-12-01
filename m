Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85563606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ST+cCYpK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPj8-0001Wa-Ql; Tue, 01 Dec 2026 10:25:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPKC-00074I-R7
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:59:20 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPKA-00070M-O4
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:59:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796137157;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cE8w5PjjRGgXFYZdcHge1NCqeE+c6XEyzNRn2D4scqE=;
 b=ST+cCYpKk8BFjzt//Y6yJxz7WEvvwUZgw/U3jWqdgT54j/ON5gUK1x5N1sGpiVlONl6wDh
 C1J8wSQ9evDbTDuoOYhwN0LUdZmnCYrOb7CYo/zLhxvp3KKY9NBU0F3wWGHGeM1RCrmUh0
 Aawog4ixPC2rreumteHCen352R1q9n4=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-479-6Nv5FKyjMsKje2CojEv4tA-1; Tue, 1 Dec 2026 14:59:16 +0000
X-MC-Unique: 6Nv5FKyjMsKje2CojEv4tA-1
X-Mimecast-MFC-AGG-ID: 6Nv5FKyjMsKje2CojEv4tA_1796137154
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-48e1d839ddaso6879051f8f.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 06:59:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137154; x=1796741954;
 h=in-reply-to:references:cc:to:from:subject:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cE8w5PjjRGgXFYZdcHge1NCqeE+c6XEyzNRn2D4scqE=;
 b=b6EnkZAndj741p8oc/z1xl2LUBaeVwPlsr/mZNC4/huigszGP1UAjSiRwQYyUMmKp7
 7eQM19ljVvp7pjwUZ+wPey0uKqc1BGV9PaWcykjCKPM2C8FcQEQTVpmg7Y9tQI7ftpEi
 yYlermFikIE0g7+ScpDt9TDV5hsd7ODe6BeAXpQaOyVGc5uUIpLYPmmOLUNoPIeIvSAf
 cXl/TxGvzIpqOku3rCpHpf/2wNFpgiTq7o9qPoih/kaMR5eAMtymzOGQzmlK4wsZ4gC5
 mHli0ckU91B5un7Hl5UmTUUm5vL1/koBTNirqV+XCC8dukGkUEXOL54Kvn+mCLwRZlrW
 4RMw==
X-Forwarded-Encrypted: i=1;
 AL+hErGUyeqRuW53Qt7cQvh/Hp1Y4ad7lb0T9b4kRXmhUso70XlGTyumz017DidTacYIasteWzrRtdci6Q==@nongnu.org
X-Gm-Message-State: APuU4Z/MechCKbbMNM++49/fgvqvDIkLGU9SKXlgo2gD7rdR8LdFjv6j
 RVqtrPRJJd2TFeuA5/DAIN1ySKiw/WkolHF6VUf+cuVoK6gXgzpMXj5bxfyFc6PaHVTuDDmVB8H
 DJoxKZRWI2QCtuBuaAm+Ftesz9cXl+6QeuuvTgR3nj7vcl0EpgAUnwQ==
X-Gm-Gg: AZFdTZcx9NTO+GsQa/VKUN3Ezqx9IfP6UGlUqtPT7YDciejHYYJPgsjv8YlR2KVTHcn
 hVWAUSQBFUqNf3ofE9XVhgOUAMGygLMqydCvo9Sg6Xw+Jtvn87rknWAcQFQi/7y2htpwEiaVwrr
 pHfqeVDOaKlQhu2VvjnSFIRKkTQsaQzrTYChjc609e8NviSnW5AYkYcPYrT1Qv3f/GaOyh5uYY0
 PXXCykgyD+RVDyPYwsbEQLW4RlYCWG7F+MC8NyxN3dhCiS8FSmFytzlramIW5ZDkfbABUi8n+xJ
 QQ8c35Q3gSoXfhUe4DFikjy3MdBseqBxUmogtn/ahxKKwCgb6dXRO8rCfgLiqd/URFIiRQfT+Gs
 WJG+xAX/wg8UMePYdud0ScADZv2S7fBL10rU=
X-Received: by 2002:a05:600c:a086:b0:4af:c210:5b3f with SMTP id
 5b1f17b1804b1-4bb88817ef1mr773356265e9.24.1796137153972; 
 Tue, 01 Dec 2026 06:59:13 -0800 (PST)
X-Received: by 2002:a05:600c:a086:b0:4af:c210:5b3f with SMTP id
 5b1f17b1804b1-4bb88817ef1mr773355875e9.24.1796137153619; 
 Tue, 01 Dec 2026 06:59:13 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb853a9846sm1181245885e9.11.2026.12.01.06.59.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:59:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 15:59:12 +0100
Message-Id: <DN9HHCMG6T54.3MIQV5NUR4YNA@redhat.com>
Subject: Re: [PATCH 11/11] hw/usb/pc87560-ohci: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-11-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-11-2ee503f50c8a@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: xBAbOH-P2NAVBT6PFhuekBGUwnYMrcE-KRoeYiqA58c_1796137154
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
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> usb_ohci_reset_pci_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/pc87560-ohci.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/hw/usb/pc87560-ohci.c b/hw/usb/pc87560-ohci.c
> index cc00f6e..5c18206 100644
> --- a/hw/usb/pc87560-ohci.c
> +++ b/hw/usb/pc87560-ohci.c
> @@ -280,10 +280,9 @@ static void usb_ohci_exit(PCIDevice *dev)
>      timer_free(s->eof_timer);
>  }
> =20
> -static void usb_ohci_reset_pci(DeviceState *d)
> +static void usb_ohci_reset_pci_hold(Object *obj, ResetType type)
>  {
> -    PCIDevice *dev =3D PCI_DEVICE(d);
> -    OHCIPCIState *ohci =3D NSC_PCI_OHCI(dev);
> +    OHCIPCIState *ohci =3D NSC_PCI_OHCI(obj);
>      OHCIState *s =3D &ohci->state;
> =20
>      ohci_hard_reset(s);
> @@ -315,6 +314,7 @@ static void ohci_pci_class_init(ObjectClass *klass, c=
onst void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
>      PCIDeviceClass *k =3D PCI_DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
>      k->realize       =3D usb_ohci_realize_pci;
>      k->exit          =3D usb_ohci_exit;
> @@ -333,7 +333,7 @@ static void ohci_pci_class_init(ObjectClass *klass, c=
onst void *data)
>      dc->hotpluggable =3D false;
>      dc->user_creatable =3D false;
>      dc->vmsd         =3D &vmstate_ohci;
> -    device_class_set_legacy_reset(dc, usb_ohci_reset_pci);
> +    rc->phases.hold =3D usb_ohci_reset_pci_hold;
>  }
> =20
>  static const TypeInfo ohci_pci_info =3D {



