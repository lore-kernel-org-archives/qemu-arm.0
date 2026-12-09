Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2722606A31D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:22:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=sjFvUPRT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=PvHjwqRYMXV//l+IIuOhhG2F5YIv1EIFuWP6BBF52nI=; b=sjFvUPRTzqdvaVeRfbds6l
	Vh+88WBdV/bqLieF27vHyG6RFx9Cep2gpZa5ZnERFi2irYJXnudc79pZvjD4JU1I7CD7prBsiPakj
	mybX7GlVvt3Vk1AioWR3BCybbP/dB5qupAAet3Qxxk2lGUdngsN7/C0AJPjDB0sQLqXrSZEtnm+8B
	qXxwXSdzVcpQigffibFvK94PeWK9D4Sn7fPlfvYJdZw61MJ0qLFjq3JsMS9N6DXUnKWXcJGe8S0h3
	EAjwhQNO45vusx/WtPEM+YhFfKFPqSw3C0tKDDAYyuhY35d90UyHy6rZRwHBMtCgT0OzU6ZOy9YEG
	CasZ0XzOPUQg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMHz-0003ic-48; Wed, 09 Dec 2026 13:21:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHw-0003gH-H1
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:12 -0500
Received: from mail-wm1-f50.google.com ([209.85.128.50])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHu-0003eR-Vx
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:12 -0500
Received: by mail-wm1-f50.google.com with SMTP id
 5b1f17b1804b1-4a2000d5fb1so6424595e9.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:10 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840469; x=1797445269;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PvHjwqRYMXV//l+IIuOhhG2F5YIv1EIFuWP6BBF52nI=;
 b=f4p2Nd4+Gt81sD8CZUgL3fC5O0JLTESUbNz0g9h0OTV+QnF5Ki8fj+qeY6TjAnuLrN
 r2N6+IEy9ABu9PCeCvLlWwuW1OFxKHkoa/1pfyaVwvo51LBRTb+ZVvQEUfxgdqNlYOMY
 eID7R7xbg5s3xtq2df1PYPEio8m6G6BGYuPEx+BcrJ0U2RRT8L7gDEsh/2yxtwz3H1S7
 T0ZPNqpR92nvvNUwQ2vla9XWMbdCTvX64VsbaE2TE+82HyRc2TvwappA/PRiK1l2CtLm
 Ouoqq5KrjSXiI1tMy1y93rcE8x5oCWXHeHmCrABr1H8r8SJktQjRotn0gwWa3gkK8zxJ
 EZ7A==
X-Forwarded-Encrypted: i=1;
 AL+hErGfcM3PZikKuvi/7mmB8v7awzplu9jalZu3y2n4JREnobry9uGG1JBDor28ZkbsL76Ig/s2F50T4Q==@nongnu.org
X-Gm-Message-State: APuU4Z+QSDDvt3CPICx9q+6QAt6oWkCDh5sg85bRGObfwAzPDC2wAMF3
 dM/OC9Qih95xaFPNSt0M0O5eiBANzSw4/fPbZM725bgwZ3aAn3IdBn1x
X-Gm-Gg: AZFdTZeoGAwOGbmK/wYIhygWmvEg4D8UwHuvO5SvJjF4y2CoZepQOSDogNy2mGzLzPq
 V7TtNtMShTQCaZ1VC/SUkaYeSMj2pwubrMrkzOmPdrP9p/OgECbNgI7FLBouFcL6mXQNTtMxS7G
 KkuOdPwGm83vRoswwusLJ7qZ7F0EKT2KTntq9H0TonFJqCs80Bkiwr1leIqTNsTzhp0Ez2VzdFd
 ObAnKZtAtXAvc+otZRIhqbA0eaKJWdnxz7yg5/EViHSiY+1+mTsTA4nHqChggJ1VhZo6HDo2JGc
 nJVOj7kO3cQXdb6Ne91ZqUveHg7efRgumi3Qs1geWs/5DQ3m3B3hZPobqLD5p2WEU0J25COrKtj
 FZCpNx0PO7ec9nydQVGH1LPqMiL+VOuXv2Tfw/pNPiYH/LQGFq2jjvif0kCXuEYsZZg5Shj5YE0
 PZACKgi2bpvlgELk9reADzbh9x0BOF9ZskkHal3aub/qCByMzRnxti23q8zlTrtwugDSnZmqhcT
 zgqI04+7O9UiFseG5GLzmKylmeNCjpga939aeTsam1Tg55zf28rTBcgDPRn9UIlu+unVTfHWIzW
 kKq31ccc+MYgiseP2krmgfbKYQhavEyazw+GubVIirBA/FOv2c+C4IMjXQ97xy0=
X-Received: by 2002:a05:600c:4747:b0:4bb:6d61:af7c with SMTP id
 5b1f17b1804b1-4bc0ed3e106mr77509725e9.35.1796840468949; 
 Wed, 09 Dec 2026 10:21:08 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0ed116e1sm47848665e9.1.2026.12.09.10.21.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:07 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 10/27] hw/gpio/pca9552.c: remove dependence of
 pca955x_cmd_reg() on has_led_support
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.534516000.40792.20@free.fr>
In-Reply-To: <20261208170322.2021845-11-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-11-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.128.50; envelope-from=eblot.ml@gmail.com;
 helo=mail-wm1-f50.google.com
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

On Tue, 8 Dec 2026 17:00:07 +0000, Mark Cave-Ayland wrote:
> The register mask in pca955x_cmd_reg() can be calculated as the next power-of-2
> from the maximum register minus one.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/hw/gpio/pca9552.c b/hw/gpio/pca9552.c
> index 6852cf2826..84a9eeb053 100644
> --- a/hw/gpio/pca9552.c
> +++ b/hw/gpio/pca9552.c
> @@ -296,7 +296,7 @@ static inline uint8_t pca955x_cmd_reg(PCA95xxState *s)
>  {
>      PCA95xxClass *k = PCA95XX_GET_CLASS(s);
>  
> -    return s->pointer & (k->has_led_support ? 0xf : 0x7);
> +    return s->pointer & (pow2ceil(k->max_reg) - 1);

This formula would fail if max_reg is already a power-of-two.
I think it should be 'pow2ceil(k->max_reg + 1) - 1'.

Emmanuel.

