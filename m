Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23ACA606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=QLWtzl2U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=7Ua5yJiOYQTP0MvI8j6nz268CvgC0B9MmI9DgzNVKwM=; b=QLWtzl2U6e2eDvMbiXbTty
	JzFESxr1zZCviDkVSjWGByVYOlTxjXdvetNoYHgUltGCEycrFnLSo/dtYNY5D6OCF7Swp699zCBGJ
	C7FZeKltwBeh7jVTMOQ8SIU5jzgtczC7z+orE4XPGPRn+tSu3hBm3dCvzWEe9sp75VicapHQWMz5J
	8J9tfOv7D/5ZjkSye4flyFqfGbszgH7uyG9Fqv7/RrRgyL5R139G6ReW3apdnke3twllLC4VzWzg6
	/l+GPpZ2tr4pSnaSgrHQWlqm2hZHCkveoMzogCuRLWYge4FKuiBXkXemb9zf59Ko+ZI68FhY5Voqb
	yEB/h9J+kecQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMIN-0003t6-Q6; Wed, 09 Dec 2026 13:21:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI2-0003lu-BE
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:18 -0500
Received: from mail-wr1-f44.google.com ([209.85.221.44])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHz-00041L-RM
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:18 -0500
Received: by mail-wr1-f44.google.com with SMTP id
 ffacd0b85a97d-4aa5833c263so1094534f8f.2
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840474; x=1797445274;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7Ua5yJiOYQTP0MvI8j6nz268CvgC0B9MmI9DgzNVKwM=;
 b=JM2VntxZsNYjdHANdZqgitxSWgGoeZNcjh8Ca15xcu4KX98j/JxaIUYDlLmhcxR+YV
 II+6B4xOr1DR2CRZ2S+RByvSnujZ52yU87d53TX44u9Je0b+Z9F1kFIX28/Gz7RdZCVf
 TggzaH5U5YE76gBzBfsU9y8EyRZ8G5zxJsXBDJGRY3n7TlBlqrhB7o4hGTwrnmD2E1y5
 6xZzgKkUwkhrj4VsPb7UWcYVxVrsZNR4JgDgOAa5glWwfRzpf8Kda8XRrOqO76PAaMWR
 pDFjGMUFt1tibDsayu21UFuUXIMsCXvpF3jV8OHaZjiY5JSKsZrAQqdmJt3VhSp6Q7et
 NvFg==
X-Forwarded-Encrypted: i=1;
 AL+hErFdAC8UAmwNmElSs/JutG+Vw0SxQ13kADooK8UMDQovRnfeF7x+Bs0YOyyukG7fcqu9l9DJv0qkVw==@nongnu.org
X-Gm-Message-State: AB4q+uFuWq3EKwT+2PKFH8IM1DhUUKyocEgCZnba4T9nH+QSu1O4ir35
 /5kg5mhs2UoOdOU6dXE3vfhvmjqhpOCjQyycyAX1f9+yEoHF6ezPqTl9
X-Gm-Gg: AZFdTZcCgDKuItjc0MubMyjticip/lKdbh0q1FJYtD7VCI2J5jrbT0NXQVYh7/Vsg+f
 kbZYSrmHL5xkA3iVjy1KsTe/BBlRVA1QQ0bap/WVW4spX38WUvwUcHUvUAJ6Bz3G3VvmCulm+Oi
 iVO8g7yZEOMxbcFmEC1CyiWTgU9b6/FuGZD1rxPA4dl+Tv10jtwHodtLocC5oEl6dw/yn+YvQVc
 VRtjMFUc5HO+X5myQsNV3+trnR4qasHmv0KLYxnvylW0AayBUrlQJDi/juPooirfNA23RTgUCjH
 apWxuimAsfgzm7vJ/VsmA/9flqcmuFFwb1v/2gdiv78wrHUYEa9cAUqveGVnZ3TgkTP9buDLHCq
 t+2IP7upGjUNWSnhV0xONSDqxCqtZqzBBqkQ58fxL7SGbCgsnJCFaj8WjRFXL5oCwlLCDqSr8KB
 uYx6mGwpPK5/YJo8X4ZmqrTZ1MaGj+N9bbQA/4ub04ekxrvCZ6ePZ4WmhTchLGky6gkaBZrhP+n
 R2Ou3hNo8tJuaKwBimFQbdZUKk0M0AtjJcHqlCc/hvxL9aV+Ie3AKmjQTwEySejHJoN7klkcU3E
 z6h68rwOhZCM7m49KpgqdSOZAFrf0JcJGTsmIaRwkkxXzIxXUwUeuG5UVcqEMAo=
X-Received: by 2002:a05:6000:26d0:b0:49f:eb4b:faa3 with SMTP id
 ffacd0b85a97d-4e047ef88damr6822632f8f.9.1796840474097; 
 Wed, 09 Dec 2026 10:21:14 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671555sm7365956f8f.25.2026.12.09.10.21.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:13 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 20/27] hw/gpio/pca9552.c: prepare pca95xx_gpio_{read,
 write}_reg() to accept lower pin counts
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.535372000.40792.25@free.fr>
In-Reply-To: <20261208170322.2021845-21-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-21-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.44; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f44.google.com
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 17:00:17 +0000, Mark Cave-Ayland wrote:
> The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
> registers, but this will change in future.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index d6183d5f83..c40cc1502b 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -489,20 +493,30 @@ static uint8_t pca95xx_gpio_read_reg(PCA95xxState *s, uint8_t reg)
> [...]
> +    uint8_t pin_mask;
> +
>      /* Handle read-only registers */
> -    if (reg == PCA9535_INPUT0 || reg == PCA9535_INPUT1) {
> +    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_INPUT0) &&

nit: see previous comment earlier in this patch series about
pca95xx_get_regs_offset()/pca95xx_get_regs_stride(), which are called
many times.

>          return;
>      }
>  
> +    /* Variants narrower than 8 bits ignore the unimplemented upper pins. */
> +    pin_mask = (1 << k->pin_count) - 1;

This brings in new behaviour: data written to every register is now
masked to pin_count bits. The commit message describes the patch only as
converting fixed register numbers to offset/stride, so please mention
this change there.

nit: pin_mask assignment might deserve an explicit cast (uint8_t). Note
that there are 34-bit variants, in which case this syntax would not work
either. For sure we do not support them now, but it seems to be
error-prone / easy to miss the way it is written here.

> +
>      s->regs[reg] = data;
>  
>      /* PCA9535: Update on OUTPUT, POLARITY, or CONFIG register writes */

nit: no longer dedicated to PCA9535

> -    if (reg >= PCA9535_OUTPUT0 && reg <= PCA9535_CONFIG1) {
> +    if (reg >= pca95xx_get_regs_offset(s, PCA95XX_OUTPUT0) &&
> +            reg <= pca95xx_get_regs_offset(s, PCA95XX_CONFIG0) +

Off by one. The last config register is CONFIG0 + stride - 1, so I think
this needs to be '<', not '<='.

The patch adds data masking not mentioned here.

Emmanuel.

