Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20F45606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:23:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=Gq/ZwUx9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=p1ZzyPisYhz8g9i5EqcThbYrNf8dnOlRUiXnptrMSJI=; b=Gq/ZwUx9exmamaxVI3SNtt
	6FNMbAduFLLsvzBMs8jrTYxTzw2kkR8bdfgMwsxziqrQYGXACSc+DiBdGUb5O+OLdwprE0DK31FbF
	2wAoJxZn+SPIxDQ+11SXRLPvHPVFwuqGKFcOd/AGaU0Vkf/ej/l2S2MK5HK1WBj7EUooenQcoYHYY
	KAxAXbQJwM2WJpNfETEOSc7WGcHiYv4dASrNG6r3CC97mbAXh5ZmXY4JhJuQN4JB7AjDfHUrubApO
	ikbd5A1zMUy5JeHCUDpMh2VwKDOboUA1xtMTCAg8qOTsUuMaqJZE59w00uZ81jBJvRaIiBy1Ssm0t
	W8yTHlUe3pFA==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMI4-0003nI-S9; Wed, 09 Dec 2026 13:21:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI1-0003l8-BM
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:17 -0500
Received: from mail-wr1-f48.google.com ([209.85.221.48])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHy-0003xa-To
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:17 -0500
Received: by mail-wr1-f48.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so1111623f8f.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840473; x=1797445273;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=p1ZzyPisYhz8g9i5EqcThbYrNf8dnOlRUiXnptrMSJI=;
 b=WkGUtXljoy7xJMbwN8CY04VrRYuvPTtgW2bYfmHcRKqgW+zD77ghtzxKJzhVTItj8c
 msM3gaYn3+crBmJds+3mTq69K005RfZs47UGZLzvwl83XufsI7h+c93j8FhfwhEwNyjK
 HA2Ng2LldoHFrbDu2qpmebOlWOWkAELaxjATpOOXGcTyKgTRkf8Mq3aOLRo2C8MKbSf9
 fQnzT3xp3kT0HML/XNFGaVTpEnL5jpMSUfGYSJJLgB8VNrsDGzXw53CCHshKikq3I1xq
 3uqmbAGSxL0GMPhMNEnR37Xd6OXDmQrHUCiVTAgR70Pt25sn/28XXT9W55I5r4z8j+JM
 w+PA==
X-Forwarded-Encrypted: i=1;
 AL+hErFWv4FlvBHdranja/ABvJA0qKrPeK5QMaVqC8FOdmFXKOdxT2fU48kOwOJw2zxrr8Pp+jBA+CgBng==@nongnu.org
X-Gm-Message-State: AB4q+uGnwV5C+fTfH+We9swTV270fBdT8OSji3nRC0SgIP/V+OEyzvrG
 zJHzzgQCHAYpUxUi9OPp3kHxoEBCl52LJXatQ2HRBc8kPGEG4tju7FTr
X-Gm-Gg: AZFdTZe/coz+PonbagiwPn7jIxejeIJMJZbaTv3lqKfZ8LYF6FVYCx7TSvvH7jNAJLg
 daJjnbrw4j9CspKaC9C9OPFP+1jrn2MClORrGfT0JI0o53h1qCJ2oZ2Ptk0EtmytKUuZXSDLNfm
 Cs4b2PmcLWeRUM4M0W2ApCHGvYQiyGSp0aKEqxahX132WnSaZQucTwS19KdMrZzkTOoceynZaow
 u1MzsPZx6+Yp6U5TuCXw4yXel4bcRphlit/edBf5bdqogUdyAweV3m0SWZIpfM+EQ3yrmIqf8mb
 CnRlDxhC/1pcHL4/58T8w5Qir2MhCnH0Lt5DEiLfNslGJH9fN6rlDhvQnDQUWjXd5f4PgleY9OS
 NSqFx1BQBJ2IpmnzHAUh2WS93JfY6S1vskKWWdMoiNJCH3BQpxPaPqOgGrH2iFP2pVSjCI1p95Y
 KDC0I74jDVPo+3Hm3iUxHjfpBL3vNe5TNIKP00jTQ8NVaArxZqhd2s9jBmmTqSSrRBTmwA2RJ2R
 lPl5rUMWgJouVL7a/lQB6gVP7KqRl113M4McT5mMzo8PqspP9/pISm5jxh58RY2Rdz7noxEGrCG
 4WzwrWu+Z+OrMJLxbyG7U54xk/h037S5W2iAcqScqpYvJYrVKN33xYm9PW3/L+Cy
X-Received: by 2002:a05:6000:1cf:b0:4a6:d298:8328 with SMTP id
 ffacd0b85a97d-4e04d345afcmr4943940f8f.54.1796840473146; 
 Wed, 09 Dec 2026 10:21:13 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e027be5a66sm8047824f8f.10.2026.12.09.10.21.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:12 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 19/27] hw/gpio/pca9552.c: prepare pca95xx_{gpio,
 led}_update_pin_input() to accept lower pin counts
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.535206000.40792.24@free.fr>
In-Reply-To: <20261208170322.2021845-20-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-20-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.48; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f48.google.com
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

On Tue, 8 Dec 2026 17:00:16 +0000, Mark Cave-Ayland wrote:
> The functions are currently hardcoded to assume 16 GPIO input pins across 2 8-bit
> registers, but this will change in future.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index f1dc7ac9a1..d6183d5f83 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -206,14 +207,17 @@ static void pca95xx_gpio_update_pin_input(PCA95xxState *s)
>      int i;
>  
>      for (i = 0; i < k->pin_count; i++) {
> -        uint8_t input_reg = PCA9535_INPUT0 + (i / 8);
> +        uint8_t input_reg = pca95xx_get_regs_offset(s, PCA95XX_INPUT0) +

nit: pca95xx_get_regs_offset(), which itself relies on
PCA95XX_GET_CLASS, is now called up to three times for every pin. Maybe
use local variable(s) and just add i/8. The same applies to
pca95xx_led_update_pin_input().

nit: The line breaks are placed inconsistently with the '+'.

Emmanuel.

