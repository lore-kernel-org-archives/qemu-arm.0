Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94442606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:24:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=lp+KpKfv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=l5/YlqyVC2EppLtI5s0JcER4zpBCA/Q3rUTyBKvzVZA=; b=lp+KpKfv0wRvo/ISIYTDeO
	Ck/32KOej8SOfZ8kcPH7ai8vpjBTaycnBVkgnZI1B9Z4CvbcDcJnAQwQXz+gNcp6OuFJ7el3lKlzh
	IFNGRP19cmtcV95vtbMHPn9w84XPDzGf0rc2bNlBnajcB4BIbBavizOVO9bPazsBHEc4RHat5+U1w
	SqumX0MVo8rOfCz4mhcOhpXxAnIm+8PugkZGpDZjn9yyZO2QyhUvSQN6EI8w+2rkpG7J4KKTmfry8
	j0+M/2AAGc2m8V6UO8ji33g8i479D0Fc7MMC+BXuKzEHzG19DN3QaOsssp730pSGOUEJe1rEvHMOg
	jJJfuVud5vzQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMHr-0003aW-26; Wed, 09 Dec 2026 13:21:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHp-0003a2-Lr
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:05 -0500
Received: from mail-wm1-f49.google.com ([209.85.128.49])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHn-0003B7-P8
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:05 -0500
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb61185057so8358895e9.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840462; x=1797445262;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=l5/YlqyVC2EppLtI5s0JcER4zpBCA/Q3rUTyBKvzVZA=;
 b=pJA/HzXHogjxyUbBXoNSXJsDsXSlpgMephdA8PWprNRdIhLSSv178YoLuL/mNAKwTS
 sjpA/m7dSqiSdm/0g2V+tAYIIqeqUjwEsQNV1e7v5pJBlgt4yYPyvgU2wKn6ZgwIQn3t
 7RgGVj5dXKsV1X/TQW1JiBMTnWg42X1hYi5/qPvqElTZ/Yuiz6YSCHIuOvSdb+rS12m6
 1K8IkOlNeiSYjKPsT/fFhEEnPivST+4FWMtsC3spkmaQ24jq4VgE1Kh/kioOnr3H0xPI
 uGtoHZnn5iTc8IoSeBRM1FnKJ414B6mWo0zsqQOJC+rbyYqoMqfdWPjHH3GWmxwEJ+Xg
 wvjw==
X-Forwarded-Encrypted: i=1;
 AL+hErFM4aJUNXDbiE0ducGvoeZcd1J+9QHIVWeSRo7uhKq1+p8wUduwx8aF6KJujST0tLxMrRNZxd888Q==@nongnu.org
X-Gm-Message-State: APuU4Z/msi0ipk7LGTKzultXYcPTSvVJczvl8mvBrcRgp4W4yHBHt6Ds
 nQV0xpH1gcHJYc4EC6MR+ZzIvCZzdrdePZ2XJzNzUqRGY2nOmzUQudNT
X-Gm-Gg: AZFdTZegRFiDUH523tl5HxHfnvNxaLnDe0dfWKWR3SHM9uUzmLb/AksRm/ZM9Y/thCi
 zXhvHUpOgGvjHXOCxcSQ4oze3K3TjSrqWdeRMyuiXGuxIrYKi+6FOeWaFAiMHP3kGVf/Ed0RQgr
 kiiD+IjKFABGJMzqRFBIo5LjclYmgu066L7a2mCzJwVeaGu/Bns3z1jIkOxFUNbS00haiSFlRIu
 npnLUtFdo6uzevg6WeXPs5oIlfS+TTWDRmdzY6xGWdAXMxEQhhfZihCRhdmQFP6+/ugtc/fcePL
 Vo45ueYll6IRMlRWzJ21KFqnf8LWBcJhZAJNuMAkbXMFG7Qx2LThxhgtIwORF18A1menVdapCGT
 IcrCr0l9RQHvGhwuu1C+NP5KwggAyfXhtUUjKf4cc9K5Iyp73n8ZaG5d7a/VdoHGRtHhd9+roYo
 WE377qaAaHgdjkEGoVLiVJQ452sSN+Oup2MtOPB0BKHK04oFQw+tPrYFnN4178B2LnO4adXfSJN
 z6bEdw9A2sVpYlH2KUTkcSnzpA4cqYTNHcVipEXGv/1GYD7kaVqo3Eex4UEWgOko1p32LGemtdv
 rBV9bzKK+qlNaViQiNZ4RxVqVhVlFNy7yl2gjmyc7ks9/2B5d7lgJ+u5JW6fOI0=
X-Received: by 2002:a05:600c:524f:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bc0ed3522fmr72874405e9.17.1796840461476; 
 Wed, 09 Dec 2026 10:21:01 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5b8bsm8001927f8f.9.2026.12.09.10.21.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:00 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 00/27] pca95xx: merge PCA9554/PCA9536 devices
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.533636000.40792.15@free.fr>
In-Reply-To: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 16:59:57 +0000, Mark Cave-Ayland wrote:
> This series updates the implementation in hw/gpio/pca9552.c to allow support
> for PCA9554/PCA9536 devices with lower pin counts, and then trivially merges

I think there is an issue with VmState naming, where the generic version
takes the name of PCA9552. Why not reusing the actual device name in
VmState?

> these devices into hw/gpio/pca95xx.c. Finally the state, class and filenames
> are updated to use a pca95xx prefix indicating wider device support within

The pca95xx prefix also covers the PCA954x I2C muxes, which live
elsewhere (hw/i2c/i2c_mux_pca954x.c). Worth a word in the cover letter
or the file header saying the name only means the GPIO/LED expanders.

>     pca955x_autoinc()
>   hw/gpio/pca9552.c: add autoinc function pointer to PCA95xxClass
>   hw/gpio/pca9552.c: rename pca955x_pin_get_config() to
>     pca95xx_led_pin_get_config()
>   hw/gpio/pca9552.c: add read_reg function pointer to PCA95xxClass
>   hw/gpio/pca9552.c: add write_reg function pointer to PCA95xxClass
>   hw/gpio/pca9552.c: add update_pin_input function pointer to
>     PCA95xxClass
>   hw/gpio/pca9552.c: remove dependence of pca955x_cmd_reg() on
>     has_led_support
>   hw/gpio/pca9552.c: split pca954x_initfn() into gpio and led

pca954x is the prefix used by the I2C mux model in
hw/i2c/i2c_mux_pca954x.c

Emmanuel.

