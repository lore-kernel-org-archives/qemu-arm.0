Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E47A606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=FZJ3/YWc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=LIC3DbXIhgz6ee7ozSn5AUDx2hlD1PRD6wN2VZIObHw=; b=FZJ3/YWc1v1WGEnrckSNfG
	C8NgpR3QlmwRPyYWRfQ+C2t8OfVP0c41Nfblmmt7QLQgL81RlfPsdQoX8UzwnSloazK2NwKD7Ok6K
	Rh9mJzszHC+LWE14ERqS8S+OGQfBHQmK6vEgTPGxv/Bk3RZ8Go9g/mSICIRYhghzUW7FzQ1aJg5Qc
	4QqOPUebgF/2Uq9kuCxXTfUQZjk3Pkk753pIsiQdiDnHCih+5HKEnDfMnjeVY0Ww/VU1qlelABTNj
	7wIPi5x2tjgM7eq50PJ0ALs8UEJX+0I9DO3Bue2OFcrjpfTZoFREJAAil1a0dW36yAVI+hObUgOA1
	UiMK7TeBmk1A==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMHt-0003dK-RP; Wed, 09 Dec 2026 13:21:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHq-0003aL-Sc
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:06 -0500
Received: from mail-wr1-f51.google.com ([209.85.221.51])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMHo-0003GT-DI
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:06 -0500
Received: by mail-wr1-f51.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo105715f8f.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840463; x=1797445263;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LIC3DbXIhgz6ee7ozSn5AUDx2hlD1PRD6wN2VZIObHw=;
 b=OBxhswm5UD87J+P9O/0AQVmE9dm6RKaUJjZ8+tTuVnS5t9o3dPDNErtr98CzOb+Gnw
 Zc3dCGv+zlcVQlOVGJmb5Qdbugy4PQ6aYb1QZCBA1LBh/u0pvWsWaqRBkRrRdKcoSZ14
 rCv2SwluSEkkF6exQw52ngpOny5Aoa6iMMBS4qWpytSUA/PClJE3ybUhDoD0Js5/wclb
 Uv+E62P4+qX7rS3TUuXOX0akmpE/jM2QPI10at/QIYVHe1XNp0SaJPQuE7blv3oAsqI7
 kSkYyRnxQAn6KssGvkQQP/z9Mb5zKoR7CSTivTTFgsVZw7u7XjXYPmo6SeRtJjRtYkDq
 pDNA==
X-Forwarded-Encrypted: i=1;
 AL+hErEpcDm++O20vfPUiC4bX8pWlC/VMavZAvHY/jsHHs0fKaLqaDIEC1O96olNe/Vw9s2+biWrjT36Gg==@nongnu.org
X-Gm-Message-State: AB4q+uGkcoNLhmLEOvkvIaL5LFqbwtSI0X5nqzDrB55/bP+FHd5LoAal
 KJWCnlyHcWxuTYajKUcJK3YhCRm8Bq99d+u1R2H1T/JEl1R12jjgY/NS
X-Gm-Gg: AZFdTZecxQaAkyIFd3PMSHD+H0YMPVUrY6jM/XUC8gF316x3yqJoOYSWEHsVWLzdDcU
 xnVPn13893eMcxcHluotq+N4oSRrTT1GQWsQkatlz2MnyjSPA3UfqcHTIa5nYJOMgaUzcA+cmHn
 XYpKzctcvY4TRmnM3kfUJyEL2MLdNPKDPk3D9OnwINg1acNMCwKupjY4i2klPsRZBbyfgfm630v
 y7ALPNSVLZweoAdCPNYnn3rLOZof78/umUyddb9bhO/o0AEfM/NRjb4jpqB558HjVOFs3nifHtN
 +WnhBtxYsHKrZ09UO257R4D16bp696waFbRHKAqcRCnkddyvjs890dDHkHcjWsTWARmW3L4fw5y
 7iKi1bx/xoggD+KnX/5R3lwR9JyhMaYQT2c96PzDl82Wi8PcmvJIBN1SSCAindSPsfYYLfoA9hM
 bgK+fFjcAs6effmdTao6S3V2kcbur76rh0qFxaey0Ecbu7lood5hDvpE02ZjyE5TFtQz+sIxwHX
 58zdc11OtuYfy30QWPOAtUJY+7qTvpagPYEfxFbe1ZPVwn4K2QVUZx9FEG7uFkYMpqR788m6nig
 hCqzPbNc6dAsGsneTy/dLa/oMmi/WSzI0NL368nzPtVwo8gIpIzjvqqLnCSNS4w=
X-Received: by 2002:a05:6000:2d86:b0:492:aff5:da4d with SMTP id
 ffacd0b85a97d-4e1b930b831mr418034f8f.7.1796840462509; 
 Wed, 09 Dec 2026 10:21:02 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e02885b26bsm7551958f8f.28.2026.12.09.10.21.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:02 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 03/27] hw/gpio/pca9552.c: rename QOM type from PCA955X to
 PCA95XX
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.533809000.40792.16@free.fr>
In-Reply-To: <20261208170322.2021845-4-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-4-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.51; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f51.google.com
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

On Tue, 8 Dec 2026 17:00:00 +0000, Mark Cave-Ayland wrote:
> At the same time rename the register constants PCA955X_NR_REGS and
> PCA955X_PIN_COUNT_MAX to match.

There are other changes, such as the property array. Maybe the "change
pca955x_ prefix functions to use pca95xx_ prefix" commit might be a
better fit for this.

>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca9552.h
> index 5299c13829..618b79b367 100644
> --- a/include/hw/gpio/pca9552.h
> +++ b/include/hw/gpio/pca9552.h
> @@ -10,7 +10,7 @@
>  #ifndef HW_GPIO_PCA9552_H
>  #define HW_GPIO_PCA9552_H
>  
> -#define TYPE_PCA955X "pca955x"
> +#define TYPE_PCA95XX "pca955x"

The macro changes, but the type name string is still "pca955x". Is it on
purpose?

Emmanuel.

