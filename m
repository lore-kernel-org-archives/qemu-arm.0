Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A601C606A327
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:24:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=pVeuasdB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=YFm06tTDjdibGlFYo8HHndtX1y+E9ORpir0Sl89cu8U=; b=pVeuasdB9yQOvfr2EANUec
	bIxgPqiDuBDVmLAFrAFXI1Qa1Ag7olNNYlHjkUs2xN70lhev7xtVcYktzAqcbddGwLJnHXwEZkUuh
	NY7gJGYx8rniVIoq+HOcjOlRtdKjbeHpuYfYE4dLryv68LMlKD/yrnRlWlDLAtj6nLhenrOGJCmyf
	VF+ZvBTZZRj+iTHj0MhauFdCfSUsk5TTpleSIuhEH1kcJl5vZEIYiM4fH5uoAj6hxewXElN0hUCxW
	AlCXKmb52xXYTJ6UDcGE3HWjw847qc5LpU89WtFGEvB/x5H05JrX+raH1pqpS7kUr6CeqKShHNxQl
	OA1i7pp34blA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMHv-0003fn-SZ; Wed, 09 Dec 2026 13:21:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHt-0003dB-QC
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:09 -0500
Received: from mail-wm1-f44.google.com ([209.85.128.44])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHr-0003Pm-6U
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:09 -0500
Received: by mail-wm1-f44.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so789315e9.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:06 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840465; x=1797445265;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YFm06tTDjdibGlFYo8HHndtX1y+E9ORpir0Sl89cu8U=;
 b=QHXqvXu5Xsb9Ml1qaaoBN6qHRiJxXi1A8txwdzMp86QqCYVjzkf0aUd0j40MaMrZAY
 cJOwR6Dj1qwEVeB94PVveO5yn8JRy4TUkmK4Imk0VFGRZ2vNwtCFmebicSp+MJ3bbVL+
 oZIS6YCY8Pnb+Oof5XJn1T8lCSYiLjU21rCZDwfluzWoYGBOYrXemFjMf3wbbSGcBzbq
 qAMb1/S/NWmC6dn/8NtdpfeRA+cOvv3XTNqU3zaNji22m5+XT1xmD51jrJ8o5ukLWgai
 MJLBcR0OALuVqKqSpVLT/8gwLtysIw3djc4UJ/OuORE79xmNgMuwiXR9CYU8IfBuIcRR
 fRjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE/0DPNqkyf6YC4KTfU29JnOqKJUBSiw4QXKcua/xzKGXft3Kx23SiimUbZTmKyhd1adI4c6Yn8fQ==@nongnu.org
X-Gm-Message-State: APuU4Z8nwmIshA5lvoYjb80Q4D3RTeWvG+pjCPVpRKc5h1FtMYlsp8w3
 Z7b+4148kjKKMiVLWNIE2mVmUyCZNwXI1NQ+Nod6AeSdbYRaD9LgOLOpEHA7xg==
X-Gm-Gg: AZFdTZe6M0298JiSs8WflNG+uiG2r5VYDyEvEaTMpXIaxBvWn0wAW3IWxUJB3gIiQko
 q9IdQb4ksK8qZ5OIwb+2gEawS8WdV6hx0gm0DYTIF83knuDQmKAvdLKxMzmFVtN194q3TYSa/m+
 0CtZSS3i1t1Evc0efDZU7kvaMgGdfCNb8wDsXraC7Gfv0kmA+GED1odr3kFvOAEMpiyAlkYZq6u
 hCmJE8kjRjuoYnBS3pXm0O97dwYYJ97rdCKfBsAjNozzD1RysBBDVlEKRp7HYAPJP1cxWCUJXpa
 0h17pSf49y6zGGtdILIv3pwTJxGW3JlEVVIrGSqr9X+7HQvAZJHqum8UeNIDmwXjhzefIgOsF7D
 Thaeuxq20tOlFd+DqxYG+F5JOeZP8+mUWLGOA0vk0OV+EkTSYWwZWupbCNhHHqXOAUcELv8qWjP
 GLLV88dJPHFSHxc7pLoxQ0FEDHbnUG309j8gA9EnLR7Dq8frmZN7P2QPV8g0HWobGZ2HNv6rMLD
 rD4/jgcK7X413cbgxY9C+iGYj9VLXL7vCJadM5LVEbUVHNw5XauC1Thna0t08lhH77F8B6nNWfl
 GkJsFEEdEgdgypIIzrhC0ymznJDVHarPuGZrCRAKULsfvJu4kZKMeI1LqgbQALA=
X-Received: by 2002:a05:600c:810b:b0:4a2:f58:9a82 with SMTP id
 5b1f17b1804b1-4bc19db02bdmr6380135e9.13.1796840465503; 
 Wed, 09 Dec 2026 10:21:05 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0286718easm7951691f8f.29.2026.12.09.10.21.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:05 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 07/27] hw/gpio/pca9552.c: add read_reg function pointer to
 PCA95xxClass
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.534165000.40792.18@free.fr>
In-Reply-To: <20261208170322.2021845-8-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-8-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.44; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f44.google.com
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

On Tue, 8 Dec 2026 17:00:04 +0000, Mark Cave-Ayland wrote:
> Split the existing register read logic into a gpio variant pca95xx_gpio_read_reg()
> and a led variant pca95xx_led_read_reg() and use it from pca95xx_read() which
> has been renamed from pca955x_read().
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 12a2ca3248..b138627796 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -174,7 +175,7 @@ static void pca955x_update_pin_input(PCA95xxState *s)
>              /*
>               * The input register holds the raw pin logic level; the
>               * polarity inversion register is only applied when the input
> -             * port is read (see pca955x_read()).
> +             * port is read (see pca95xx_read()).

nit: the polarity inversion is no longer applied in
pca95xx_read(); it is applied in pca95xx_gpio_read_reg().

Emmanuel.

