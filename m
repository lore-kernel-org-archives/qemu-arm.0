Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E188A606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=CctMMRsN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=UypbJWBAKZAAI/iPUyw7HVJ9EfGudvcSG7OS423SteU=; b=CctMMRsNSTokvpKioTwrnQ
	6UAM+bsxgn2Y72BrseqR1wr9iU3R1UH/2krzffPNGBmC11IbaeD3RrpnutfBV8dx5u3eIm/C430Xx
	CF9V7sHf6OxP8h8qjwx9tlWl1NdTE/H3QzZaF7MZmjxoBf6v8JKDoQEck1TFJBmv4KLeI4pFey+rO
	YM9bAcEnB8kW1u08ogWGtmdmhB/Y0pxdmGxspIGjzVcsb61EBupOW0662marL+V0Lmg8fo+Yg4YZC
	wdaVs2XjdG/5nZsCz2hxaTc/mBbWAazZWxu/0yf2NzoPT/tMA6a6khXGEQddWnosQwLewax/Ff8oj
	97wBJlLFSoFw==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMJA-0004nC-PQ; Wed, 09 Dec 2026 13:22:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI0-0003jP-1B
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:16 -0500
Received: from mail-wr1-f46.google.com ([209.85.221.46])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHx-0003sY-Nv
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:15 -0500
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4ac08f4a0b2so1043279f8f.3
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:13 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840472; x=1797445272;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UypbJWBAKZAAI/iPUyw7HVJ9EfGudvcSG7OS423SteU=;
 b=Zeng960hku8BUSOoq0PkThkDBEo1vcL17CoUPScJMz1z91IHTzkbwUlwpqlwn8FG2v
 UNbh33TaWNlnyJJBs+6asgqLW3iSQKiTfR61R5/cUDQaykr3kwOHBZud8PBBPVZlltX+
 CiVVJcTj0exGLZHAp6ZHmbs90EuJiE4WXpIXw6hPWFB470fU32vL3NuNKROF/0TRFgSN
 WWdZF+8ptTRTpAYvvGfXacF572XD4zPTpYfzcYXpY27o/NobaZIoHACAl60fDRyLNj+6
 2FKSjCIHY5np1H11DBkSzrMqBfm11gvATjLFRNaQIIdKXjZjKexEvy6eUzWIBr66Lrf6
 peqg==
X-Forwarded-Encrypted: i=1;
 AL+hErGYOwjD47sl88HTfx8VUEAHdxsNn/Xs/J03mOQtXeVz2UTpmixesEo2evKByrYa4T1c92DjOgkqPQ==@nongnu.org
X-Gm-Message-State: AB4q+uGbTdzFjBRqmsSF8VIqeIoY+Y22k3IBDwg9B8dCTuLqK11wOiky
 E9BimXUJgIiM0xoFgkATlztyLqoSOUKzNFWDt4GWdER5qXpCIbdRhzM4
X-Gm-Gg: AZFdTZfz+CQsAZyPxhfdCsaxxKn4dfhpzHdb3wmUGEyIZbaTybFbb89l62u7f6/d1BY
 1c5x2/lvbDE4lDaYENqRlE8602E+N1017fPVKvEpgmmG0BG+sAXC2bfUSjw15xjVCqq25t1Q3jV
 o9/S1OXQvhYhW+j2PJcE0j3+kLel7Oy6nktuqMgZVM3pgNpsByANMruobn+xQdppAq65WUSo7KZ
 ZAGLDhehEKNZnskAnGUIbo61n5UOGHzWgjAPWMltfECKUBi87oj2B3YjFFQFFxfDrhwviTOT3Aa
 YTZbtD3o8s/sw+ZMUWMSfwVN6XGaygG3153HUj0SYoCH0YvKiRe6iZUDhW+xI1UlU2Rvi2ZzoBX
 I0FX0cwyMo5M+EzkgFykUipx9WheHwXAEKtEfszkX5e/0B9LAt+BIqWgKxMYE89UU2l14sF3yKB
 /Ynn/ZBkwsnhysS+V/PlhRXPjTBvz2nTvtIHJPXp87yh+f4kFnQhXHDalOErPdGDwiXBEO4r8Iy
 brNf5NLrZaaLTyrGurP1YG+1vGCIEM/TVmIXluqHWnemVs1+iuxRKKpRdxzq+9LURROLbg+zyyi
 yQeGCvbwM4EVOWTx3dNjDfrP8oCxCOvgnNPxyzL5mXjr3SKB/63n6gnfS/RGvTk=
X-Received: by 2002:a05:6000:40de:b0:4a2:dae8:ca5f with SMTP id
 ffacd0b85a97d-4e048a79527mr6983438f8f.36.1796840472018; 
 Wed, 09 Dec 2026 10:21:12 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02a338ef7sm8265599f8f.57.2026.12.09.10.21.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:11 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 18/27] hw/gpio/pca9552.c: prepare
 pca95xx_pins_get_status() to accept lower pin counts
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.535021000.40792.23@free.fr>
In-Reply-To: <20261208170322.2021845-19-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-19-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.46; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f46.google.com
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

On Tue, 8 Dec 2026 17:00:15 +0000, Mark Cave-Ayland wrote:
> The function is currently hardcoded to assume 16 GPIO input pins across 2 8-bit
> registers, but this will change in future. Introduce the supporting functions
> pca95xx_get_regs_stride() and pca95xx_get_regs_offset() for use here and soon
> in other places.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca9552_regs.h
> index 5a6bb03396..01636937ab 100644
> --- a/include/hw/gpio/pca9552_regs.h
> +++ b/include/hw/gpio/pca9552_regs.h
> @@ -9,6 +9,13 @@
>  #ifndef PCA9552_REGS_H
>  #define PCA9552_REGS_H
>  
> +typedef enum {
> +    PCA95XX_INPUT0 = 0,
> +    PCA95XX_OUTPUT0 = 1,
> +    PCA95XX_POLARITY0 = 2,
> +    PCA95XX_CONFIG0 = 3,
> +} PCA95XXReg;
> +

I'm not sure I understand why PCA95XX registers are defined as an enum,
whereas other registers are defined as #define'd constants.

> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 1d8fa73b9e..f1dc7ac9a1 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -82,10 +82,34 @@ static uint8_t pca95xx_led_pin_get_config(PCA95xxState *s, int pin)
>      return extract32(s->regs[reg], shift, 2);
>  }
>  
> +/* Return the stride in bytes for each register */
> +static uint8_t pca95xx_get_regs_stride(PCA95xxState *s)

pca95xx_get_regs_stride computes a constant for a class constant;
however, it is called many times in the next patches, and it relies on
PCA95XX_GET_CLASS(). I think we could save useless CPU calls by
computing this at init or realize time.

Moreover, that would make pca95xx_get_regs_offset a very short static
inline function, as it is also called so many times later.

> +{
> +    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
> +
> +    return (k->pin_count + 7) / 8;
> +}
> +
> +/* Return the offset of PCA95XXReg in regs */
> +static uint8_t pca95xx_get_regs_offset(PCA95xxState *s, PCA95XXReg reg)
> +{
> +    return reg << (pca95xx_get_regs_stride(s) - 1);

nit: reg * pca95xx_get_ref_stride() would work for any pin_count, not
only for pin_count<=16.

>  /* Return INPUT status (bit #N belongs to GPIO #N) */
>  static uint16_t pca95xx_pins_get_status(PCA95xxState *s)
>  {
> -    return (s->regs[PCA9552_INPUT1] << 8) | s->regs[PCA9552_INPUT0];
> +    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
> +    uint16_t val = 0;

Side note: I think the realize() function should use a g_assert to
validate 0 < pin_count <= 16, as several locations in the code hardcode
16 bits as the hard limit. It might be useful to consider using 64-bit
bitmap type rather than 16, as compatible I2C GPIO expanders are
supporting 24- or 40-pin versions, and we might add them at some point.

> +    int i;
> +
> +    for (i = 0; i <= (k->pin_count - 1) / 8; i++) {

nit: This is i < pca95xx_get_regs_stride(s).

> +        uint8_t reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) + i;
> +        val <<= 8;

This seems to reverse the byte order compared with the old code. With 16
pins, i=0 loads INPUT0 and then shifts it into the high byte, so the
result is (INPUT0 << 8) | INPUT1 instead of (INPUT1 << 8) | INPUT0. That
breaks the "bit #N belongs to GPIO #N" rule.

Side note: I think some new unit tests are required to better validate
16-bit support.

Emmanuel.

