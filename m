Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEB2606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:25:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XE5xY2gC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPjA-0001aN-GQ; Tue, 01 Dec 2026 10:25:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPJN-0006Zw-JU
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:58:29 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tcalifano@redhat.com>)
 id 1xYPJL-0003Rh-Vl
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:58:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796137107;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=cDcd0rvtEtn54WyIaUBucXe8F6pYOkSCapDpbHEjQH4=;
 b=XE5xY2gCLIgZx7L36pFwdErbAxTTQErObEO31/d3fwksxUieMN9yw4H6cf+nC3xHCCn8eT
 7LY9CHBvs8RjOY/5pcb7S/Jut+zP2tCirO+lk39hO/NxbOFBr4m1AS3vqFpBToraOq3VJt
 7U/SoOcfuFZLbCQaZcYiUU2z1P87GQQ=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-552-hCWwrxY4MWyMeNzo-kHGyQ-1; Tue, 1 Dec 2026 14:58:25 +0000
X-MC-Unique: hCWwrxY4MWyMeNzo-kHGyQ-1
X-Mimecast-MFC-AGG-ID: hCWwrxY4MWyMeNzo-kHGyQ_1796137104
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4bbc86e1eb0so5447635f8f.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 06:58:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137104; x=1796741904;
 h=in-reply-to:references:to:from:subject:cc:message-id:date
 :content-type:content-transfer-encoding:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cDcd0rvtEtn54WyIaUBucXe8F6pYOkSCapDpbHEjQH4=;
 b=frp0TnIRXIniE7Xk7xA5XQsIdGmwLFiYweaqZpaj204ndQP7Tmfci11B1yMToRNH4b
 LtgLupy/MSIBDS73S4D9wmWw/ZstZpZGA2pQXRpZrmcIGXl3+HPW2VD5dZXLk9CQfZq/
 /UNGj2wgN1V+0Cc8jPc7NOLNvBIcMnAKgjoEu5jeMZ5R/QS9WzulOonI4+Xw7hvelAhc
 9A3QyvOdyo5lIVHn+i/3o6wuXhBYWBOZq3m+xFjU03W7/AwRD7yWfxA1T/4mgbd18PEW
 lN3a7fGUwVIfNOCziB/UR7KR0Zb5czQH35HCUpsc+9mAMNwUPg3dS7ZowL8x8xbwXe8b
 z1iw==
X-Forwarded-Encrypted: i=1;
 AL+hErGJJbboKtYUZrdN8WjGZJz2kooo3crYKrgi29oLNqQCFAbVHdOx267R7RvVZsykcusxWz2kIODJeA==@nongnu.org
X-Gm-Message-State: APuU4Z/O/CHfDV/QG9gbvt2j62CAfrB7wUodMB7SsSdWp44H1kc2bjpq
 QFdILFeC1P73rkp+2L34QCPl4UnJVkIKOVVGm1onh//co+L0caTq8tj8cL9w44b/rfGQzyPLCxc
 hm2dA1Ifb/VLNd5OzCUXp6JsABVZhRlczP32uXbhd7Ho9kP9lYy3H9Q==
X-Gm-Gg: AZFdTZcovoUMvqfHgtuk0CICUy8449Y9tXNf4kM+dRuQFNA1v0V6WRWiQsXWE0b+I3S
 ZHUUpwiMd3fZB0hseKxhsu6ndshXAD3oO9s9vyu0bsiQ9+o0itIpvt8ZmIQ0auf+06IG7LjQHjb
 U+JWXiPNxvZQ7eJW+MZMOQmkNkTRY4ZeeSAVGWXUfTR1uLNwgB4M9RVo3qN9iEqUlFKsjje8FLJ
 4V3ZpRVEzCzPGoQitkFTDrxVkCaKeVK8xrBzWNwqASGxQeypVXtyb/zNGwiLJxiYdu4PSlYnn51
 MZW1zNLpXLSRc54wLHRA9Zrx+aOLEyfKHCDXnzcaB5kiZpZjK8QVEBlrT9M9sk+p6A21JMmWjuu
 46uvOaaJgy+XvIH3vsBll
X-Received: by 2002:a05:6000:2409:b0:48f:d7cd:a5af with SMTP id
 ffacd0b85a97d-4aba56f5488mr70448527f8f.0.1796137104027; 
 Tue, 01 Dec 2026 06:58:24 -0800 (PST)
X-Received: by 2002:a05:6000:2409:b0:48f:d7cd:a5af with SMTP id
 ffacd0b85a97d-4aba56f5488mr70448479f8f.0.1796137103620; 
 Tue, 01 Dec 2026 06:58:23 -0800 (PST)
Received: from localhost ([213.175.37.14]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf685asm73682823f8f.20.2026.12.01.06.58.22
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 06:58:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Date: Tue, 01 Dec 2026 15:58:22 +0100
Message-Id: <DN9HGPNB35NQ.N6NSDNVUVQRB@redhat.com>
Cc: "Peter Maydell" <peter.maydell@linaro.org>, "Jean-Christophe Dubois"
 <jcd@tribudubois.net>, <qemu-arm@nongnu.org>, "Richard Henderson"
 <richard.henderson@linaro.org>, "Helge Deller" <deller@gmx.de>,
 <qemu-devel-bounces+tcalifano=redhat.com@nongnu.org>
Subject: Re: [PATCH 10/11] hw/usb/imx-usb-phy: Convert to Resettable interface
From: "Tommaso Califano" <tcalifano@redhat.com>
To: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 <qemu-devel@nongnu.org>
X-Mailer: aerc 0.22.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-10-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-10-2ee503f50c8a@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: CMF7j1vyCW0JidKi0MeCBqb52FATU6ncCvGnCvEfeko_1796137104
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
> imx_usbphy_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>

Reviewed-by: Tommaso Califano <tcalifano@redhat.com>

> ---
>  hw/usb/imx-usb-phy.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> diff --git a/hw/usb/imx-usb-phy.c b/hw/usb/imx-usb-phy.c
> index 2b2913c..5b28f14 100644
> --- a/hw/usb/imx-usb-phy.c
> +++ b/hw/usb/imx-usb-phy.c
> @@ -34,9 +34,9 @@ static void imx_usbphy_softreset(IMXUSBPHYState *s)
>      s->usbphy[USBPHY_CTRL] =3D 0xc0200000;
>  }
> =20
> -static void imx_usbphy_reset(DeviceState *dev)
> +static void imx_usbphy_reset_hold(Object *obj, ResetType type)
>  {
> -    IMXUSBPHYState *s =3D IMX_USBPHY(dev);
> +    IMXUSBPHYState *s =3D IMX_USBPHY(obj);
> =20
>      s->usbphy[USBPHY_STATUS] =3D 0x00000000;
>      s->usbphy[USBPHY_DEBUG] =3D 0x7f180000;
> @@ -217,8 +217,9 @@ static void imx_usbphy_realize(DeviceState *dev, Erro=
r **errp)
>  static void imx_usbphy_class_init(ObjectClass *klass, const void *data)
>  {
>      DeviceClass *dc =3D DEVICE_CLASS(klass);
> +    ResettableClass *rc =3D RESETTABLE_CLASS(klass);
> =20
> -    device_class_set_legacy_reset(dc, imx_usbphy_reset);
> +    rc->phases.hold =3D imx_usbphy_reset_hold;
>      dc->vmsd =3D &vmstate_imx_usbphy;
>      dc->desc =3D "i.MX USB PHY Module";
>      dc->realize =3D imx_usbphy_realize;



