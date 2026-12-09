Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC28606A323
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=jHP+wIZn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=d4RUdlqoZHe673Hy1GRVfjjn+v8bwSZvv3WPOLQW9To=; b=jHP+wIZnAY2m5TDvUPR9sf
	mSYp5IMRxflMsOw/Rp+waRj2z+ATCwiY66thIDEHwUmZbm0NSQlYnmFVDgoKiHCVypjz5y4DWZu6S
	57sOJP8yMWUWM8nBKoL5o7luw3uQq+kZ85fpbomz3llycXFfydw+luHcqlsjdDqz4ZXGZv+mdExgK
	dbnJNrVKPb2uf/RIxANcX4+EJdKWg+d+UJ5d6wL/0ObEVNJyuerF2a2+QbTnF6Ky74+HE3dl8PoE1
	7Ey2EbV97BxFRYq2QKgDlBeJudk7f2VyGpgxKuxjrKMickVTcBkoBQjZiCntca5izP9A/DYDLMzGA
	mXGDXOdGovIg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMHx-0003hg-O0; Wed, 09 Dec 2026 13:21:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHu-0003eO-KN
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:10 -0500
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHs-0003UZ-EB
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:10 -0500
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so789455e9.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840467; x=1797445267;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d4RUdlqoZHe673Hy1GRVfjjn+v8bwSZvv3WPOLQW9To=;
 b=OWWWb6hl7ovX/JB4XezQK8ZYXyM+fE8jmttkjsLzw37vIFiO4ORK5EINga4twVSiV5
 tKmWoaxffYk/GK9hsfTW/GVrVJhatQuz1MkJgCvjtN0B1FLiKOPLbklyrRRFDF1hT04c
 LY0c29qt0aKrccFUu+U11gdJW7gIxS3tHS0YpEMtyrbWGsZhf6zlf54pCjdljwsXXRTs
 Wov7KIX1yIK+Qk95IlermWu4VKQTeOjzjlUVW7npzmlmBUDpBna/aH4saVM7CjyaWrvo
 Y/gZRQHp1/d7mkLn1MVJK0x0fqv73+s6B/YhMBt110vRAyMJiCSXD7uyGfHYA3jxoT/l
 BvOg==
X-Forwarded-Encrypted: i=1;
 AL+hErFJYHGF54GrwpBTklGGy3fkyOiYVo/VSnhbzt+vVpYoIJhuIvLgfg+mK58v0BrhhL6V0rpYGvgcnQ==@nongnu.org
X-Gm-Message-State: APuU4Z9GlKphdaYoEnZyThG92s4M9wuCcj6C2Da68Vxdctw7bLxN9956
 3VNtDNIa/wC065tzw+XAQODPa24CNgM7K10NbdUxknZk35LqrEO+0tHW
X-Gm-Gg: AZFdTZfrmrGjBX+X6hdpPDvQ1aqS3iBcVL5chaorBrGlWk2YA1eR3H8YoT9+HH1gPMS
 pG7D0uwol1KARTo88zTDWiwKky8zdXuukLBYsrQ8T/kfvjOTlsbu7ClDYVEEGU/KzGi2bFPimCx
 v39hOtRMVQaPb/elhdLqE5J83UfJs0i1+csVl6paS/C7EWqRV0XiTYlAlf+dpIXhiad1NOyinUS
 KvRKqOocJzKD1YGkpAl3p7NJPvtyNg6UbstpQe1KDauWxeSk3FTDBRXMIKGCxFpQoQ6ZHTJpUUE
 Krj8uxtIXdaxMB/gZI22J0G3wwiH6v4SKk9wTQFeTEdmjbRr/+Oe+yKHXeJjFhvf/wUr6G0eW9X
 k+O0S2hsfv9zv+1kKn9QXBOdZQROMzO60QMvG4iqgjZG9dI9Tb2KrjarZEa9/bmWUcvyIeAfFXS
 NuqRJ6RwVwR4nUm0hV/NyyqMZVhn4nMqpX6ZVuHhHaxnBPGKJOpxUl4pzwPUodlBaki6pr0ZYb1
 SeaqcMRY0Np/e8dwH4YQAVJG9RN15PHsva8uBimNi/3isskjrD1z7VEVmETv4bNKAXFCy78+oP4
 7y6Jz2MLfHJg00YQ4lDO4o/IBmus9sRZBYaiC08iUhDBPYtncer9ahf9JTiuZWg=
X-Received: by 2002:a05:600c:c0d6:b0:4bc:78e:3a81 with SMTP id
 5b1f17b1804b1-4bc19d5a37emr5742585e9.3.1796840466609; 
 Wed, 09 Dec 2026 10:21:06 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed0bfd8sm56525925e9.0.2026.12.09.10.21.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:06 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 09/27] hw/gpio/pca9552.c: add update_pin_input function
 pointer to PCA95xxClass
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.534339000.40792.19@free.fr>
In-Reply-To: <20261208170322.2021845-10-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-10-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.49; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f49.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9,
 FREEMAIL_FORGED_FROMDOMAIN=0.001, FREEMAIL_FROM=0.001,
 HEADER_FROM_DIFFERENT_DOMAINS=0.001, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H2=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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

On Tue, 8 Dec 2026 17:00:06 +0000, Mark Cave-Ayland wrote:
> Split the existing update pin input logic into a gpio variant
> pca95xx_gpio_update_pin_input() and a led variant pca95xx_led_update_pin_input()
> and use it from its relevant call sites.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 4fa4da2624..6852cf2826 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -141,55 +142,72 @@ static void pca955x_update_pin_input(PCA95xxState *s)
> [...]
> +}
> +
> +static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
> +{
> +    PCA95xxClass *k = PCA95XX_GET_CLASS(s);
> +    int i;
> +
> +    for (i = 0; i < k->pin_count; i++) {
> +        uint8_t input_reg = PCA9535_INPUT0 + (i / 8);
> +        uint8_t bit_mask = 1 << (i % 8);
> +        uint8_t old_value = s->regs[input_reg] & bit_mask;
> +        uint8_t new_value;
> +
> +        /* PCA9535: Simple GPIO behavior */
> +        uint8_t config_reg = PCA9535_CONFIG0 + (i / 8);
> +        uint8_t output_reg = PCA9535_OUTPUT0 + (i / 8);
> +
> +        /*
> +         * The input register holds the raw pin logic level; the
> +         * polarity inversion register is only applied when the input
> +         * port is read (see pca955x_read()).

pca95xx_gpio_read_reg()?

Emmanuel.

