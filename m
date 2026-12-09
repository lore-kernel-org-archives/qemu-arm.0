Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C246F606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:24:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=du63dqI+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=s8T7lNqNm6SE9wj+q2jM2d8O/nRS74462GnhVqtpYAg=; b=du63dqI+2ljPdhmex6Z0ah
	IOaQ8OndVY3Cufx1i6IIqj510I3TkpHRd9QVpfbFHmfj5d6hmIBKecmTIS4rMCtXlM8aQDkRC4Mff
	SLFS4AJqizArZEuhgXIooIwLtbcMvKwf47MP4wFBUtXXcI/oNe1TbthKgvBbnxliQeN2dGAnIOGLL
	EvXuL/MlIZY5YtamG5tq7Tgou3n6vm2dyiYXV76kZFwsnGvxGRZKlnrrSkkFM0mDxcpVNREumGaar
	0lK+wTLX2zV7bhhV17ABNWVKewMab5JdCG19Hl9AkbICi5DZWFyaA/eQVS8ZusjgxPODzblSfOml6
	EFY/3shUqQbQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMJD-0004ux-Te; Wed, 09 Dec 2026 13:22:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI7-0003ne-JQ
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:34 -0500
Received: from mail-wm1-f46.google.com ([209.85.128.46])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI3-0004Du-6Q
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:21 -0500
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so6426135e9.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:18 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840477; x=1797445277;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=s8T7lNqNm6SE9wj+q2jM2d8O/nRS74462GnhVqtpYAg=;
 b=PkUzIF4Pxpru4l88JaNmEx8PIizO8/JVIYe4iTj48Rfd/UdPWicqnZ7LEzLYU4AotB
 FhVERaqzQfxQDg2Qzg9StEAWgO+JI3tabhti5neJHcBP1mzScmiLOi8OEH+V3DRDp1dX
 ObWMpq1NnOeehnIowuBRx8ACHFurj+ZM8nm9e86s5TezzHo10S9GBoejX1KlEZdUGp8t
 YRS5/QO/UTrqvwjjyx8Lm25wO27o+AolfdABVU/zsK21o2kLB+UmDoVAY1WSfPb/3juz
 1wW3X01tgQS+SE2etiMgk3tbGAnOd4a0+d/sXrP4BYf/P/nqXtNwB/B1gy6BVewLt7vp
 wK1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErH+rGi526xRwDTqxxVF7cViml13al41stZcsDHGmUZWw4YSJ60x59LwLdPP9Ovl9jdcBxAEGCcqwg==@nongnu.org
X-Gm-Message-State: APuU4Z8/uoRoIGe3Mg/h9c3LTx/ElDm7Yu5xM39Dd5AQN45eEoxxex0P
 rWGv3HC40XURfw3jVMGibyC7pLZWWgimVAJChjN7SFMT8HQ+NxOGW+f6
X-Gm-Gg: AZFdTZfghJvN20bmLuqCglYW0acTwcTTWJM2LtxPXmVYPlELjkm8Tw4oFzqVNJ7m9YV
 EIFeINT0Nw/NKB2hohCoe1KZ4DQOprvmqUrAknZMrHbdOuE4IJ72B0ILSvxlOpzgRPmb2aRd5KX
 Rr5HRTGvi8TSpyz7yDMEHMRe+5Yjo+Q1gr9xBGoTOq38QfXlvZUAIageqf7EAaR6PEkjA5AgwPC
 UMyslzEseYSAhDuh+0HgU0LOj8ufl5KddxEhYijoJSLD2ybEgJOGJc0VfCgcXAN5C/Ho9+7k6xl
 y/SPDXwkveQzMkBcHQb1vNKAncm+xSHHebGbDfInpWekiTG7hjmqnISNAIcU8ZDxgs6ShFcvT2y
 a0B98behtZqkG3pzpgZpLMLRynGnSQUXx9CFE4Wdtl9QniKe5icdAoQ0nulBof3fdv+0xoLpcyK
 kmPZD59jAL5oRuXyWN1XbO35YBt04lL9bSBLhn3S4GdrB9KMgv7WWUAQ+6jq9+EuiHE1+igMCi4
 Kc8Dzti7dyrv/8keFbX6kXxLz+tGcVAlYkIVb8nWOzKv1ykHjU+r6m+hnnTQ7u4oOcAwmn79rbV
 yP1gA/TDGLpR05pHN5B7oN8+rK046nH6wHtmP1gciej1xid9ErKW6pbosoebTbo=
X-Received: by 2002:a05:600c:4f4e:b0:4a2:a9:ed5a with SMTP id
 5b1f17b1804b1-4bc0ed12526mr77008055e9.8.1796840477272; 
 Wed, 09 Dec 2026 10:21:17 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc1a02e38bsm3947065e9.12.2026.12.09.10.21.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:16 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 25/27] hw/gpio/pca9552.c: merge PCA9554 and PCA9536 GPIO
 devices
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.535904000.40792.28@free.fr>
In-Reply-To: <20261208170322.2021845-26-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-26-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.46; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f46.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
Reply-to:  Emmanuel Blot <emmanuel.blot@free.fr>
From:  Emmanuel Blot via <qemu-arm@nongnu.org>
Sender: qemu-arm-bounces+qemu-arm=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:22 +0000, Mark Cave-Ayland wrote:
> Merge the PCA9554 and PCA9536 devices from pca9554.c into pca9552.c so that
> there is a single implementation for all of the GPIO/LED devices. Combine the
> separate Kconfig PCA9552 and PCA9554 definitions into a single PCA955X

I believe it is PCA95XX, not PCA955X.

> definition to reflect the updated nomenclature.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca9552_regs.h
> index 01636937ab..5cf3c90d2d 100644
> --- a/include/hw/gpio/pca9552_regs.h
> +++ b/include/hw/gpio/pca9552_regs.h
> @@ -46,4 +46,12 @@ typedef enum {
>  #define PCA9535_CONFIG0     6 /* read/write configuration register 0 */
>  #define PCA9535_CONFIG1     7 /* read/write configuration register 1 */
>  
> +/*
> + * Bits [0:1] are used to address a specific register.
> + */
> +#define PCA9554_INPUT       0 /* read only input register */
> +#define PCA9554_OUTPUT      1 /* read/write pin output state */
> +#define PCA9554_POLARITY    2 /* Set polarity of input register */
> +#define PCA9554_CONFIG      3 /* Set pins as inputs our ouputs */

nit: typos

> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 67d8a9ea8d..45aea7b87e 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -789,6 +828,24 @@ static void pca9552_class_init(ObjectClass *oc, const void *data)
>      pc->pin_count = 16;
>  }
>  
> +static void pca9554_class_init(ObjectClass *oc, const void *data)
> +{
> +    DeviceClass *dc = DEVICE_CLASS(oc);
> +    ResettableClass *rc = RESETTABLE_CLASS(oc);
> +    PCA95xxClass *pc = PCA95XX_CLASS(oc);
> +
> +    rc->phases.hold = pca9554_reset_hold;
> +    dc->vmsd = &pca9554_vmstate;
> +
> +    pca95xx_gpio_class_init(oc);
> +    pc->autoinc = NULL; /* PCA9554 has no auto-inc */
> +    pc->pin_count = PCA9554_PIN_COUNT;

The old pca9554 model masked the command byte with 0x3, so register
addresses 4-7 wrapped onto INPUT/OUTPUT/POLARITY/CONFIG.

This class_init doesn't set max_reg. It seems to default to
PCA9535_CONFIG1 when a guest access to registers 4-7 hits regs[4..7].
Those registers don't exist on PCA9554 and are not migrated by
pca9554_vmstate, instead of wrapping as before.

Can you confirm the decode for the 8-pin and 4-pin variants still limits
addresses to 0-3, or set max_reg = PCA9554_CONFIG here?

> +
> +    object_class_property_add_bool_ptr(oc, "hw-dir",

Maybe document why "hw-dir", which used to be a qdev property, is
replaced with a QOM bool_ptr property with OBJ_PROP_FLAG_READWRITE.

BTW, some *_class_init use a hardcoded 16 pincount, whereas other
devices use a #define, and PCA9536_PIN_COUNT could be defined closer to
the other constants.

Emmanuel.

