Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BDD3606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nongnu.org header.i=@nongnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=Axolyj41
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=nongnu.org;
	 s=lists1p-gnu-org; h=From:MIME-Version:References:In-Reply-To:Date:Subject:
	To; bh=lBwlCj8H4nk/fuMDag5TRbVRoxR5LxbJedqawXu4Os8=; b=Axolyj41yQXNVb+nBEMGsq
	m7/nCCcCHo6osoluPqsTXKcU5i6zYITlJyRfpDijaO4BC2i7eER4ild519pDpAsGh+bFk7KCRHHv6
	y0Zyxsc342N7h1aPxCyq4ZTNJK8Tv+WRR8qfeLMSWUZ5vqLeKCRwdAKUXB/F4zT4KplwOa8625hb9
	WrxCz3J4lCQONuAqUkHmR/B5Uvtw49Omxxiv/6rfYFbxz/pU9TRlpFAmhdeN7i3TudKtEYz5p8eK7
	t0TusEnN8UWB7+tfvl0E2i6bYyqvxD6ZEi1ttyDDXXHiMqPfJmwoXFfkXIfmK9M7Yk71DzA2pHoSx
	2q5sjaAUT7/A==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMIl-0004Bv-LJ; Wed, 09 Dec 2026 13:22:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI7-0003na-IF
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:29 -0500
Received: from mail-wr1-f42.google.com ([209.85.221.42])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <eblot.ml@gmail.com>)
 id 1xbMI4-0004II-AZ
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:21:22 -0500
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4a5024b3c28so77365f8f.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:21:19 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840478; x=1797445278;
 h=user-agent:content-transfer-encoding:content-type:mime-version
 :references:in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lBwlCj8H4nk/fuMDag5TRbVRoxR5LxbJedqawXu4Os8=;
 b=o7lvsYVSxmOpRvE4wYWxRO9Ob5jwOg5wCLVdsTDyCeKsRvDwJ02q7UN3mV2K318oaG
 FQQnk6dIreQcNL/O3sBRJ158klhhrdW1XyiknEVJkDGx9SWDYFx+HyIgw0s1uzzgc5Wd
 aEExB4fbS2HD2E5jrjo9uvYlqX9lLkvUT5SWN9iYtQ1+3VvbEFIxTwKMFtM2S5IMDz8c
 kI3YsMQM6ovZNWZGMWpTCeJ8xqnk906/AQaabtVje4KGmxHSy7lSA2rmen2szIb8qhHU
 I9QVPI0BiM5Aquz8Z3Qs9GGyXnI9si1QVwSj6jsi0/ZdOAPw6DjWtmQ/Sti+QYMYJeo3
 KJTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHdEgkrwMIhCXoQWLWX0i/4LMgw/EpCENMU6dLvoy62WgL6mG7LU+rAv6u3bS+RUlBq73cujs5a2w==@nongnu.org
X-Gm-Message-State: AB4q+uELGIMkk933fdQoVeWu9ZqQierGH/EPIpczk7q4fgAQAPrAsFEP
 D51hOKhjupJNKUsFnpFScieowQVK5ZaBYLeYz04jgb7Yl4SiNShC62dd
X-Gm-Gg: AZFdTZfmJmXc4FPAbRmDGw9MJntIJlFYFXDM9oMWbU+YdvuDqBcODpwsXOtbkPkeemV
 o9KQZ9IjXG/sgxW2LIkmFhEX6dXHxo0qjg3D5mUFY5SAVZ3WnIP7AADl+WGYM5kJBkEqf6S71an
 cEpLY9KDd5LQl1s9afJs8VCk2vgYO25XjiiZJA3ngajMOrz8XB5zNHH5jVg4ob4iB1SQo8q96V9
 Vm1FvfDjxeAr35u8qdSgF3ortQzkgUTXU+RO8A7CIgGLovn9EzCd3FI/dEncN7rZRViTipfNW/r
 L9Yh2um+Cfa4UPp8Cn1xsQeKYaYv8xDC01RCG7FP/Y0yUPjwC73gj9iyMkPj6QhTnR7cCA6FzMo
 1HUP1uekZX+izQvQncxhRH67bY56OLA/sPYfGIY0FiTjjLCl849D9d8q6pAm9n6XjkIwELPFDKg
 dOgpVJ6nH5okAC7gKc6LliqtSquTeKNqxb3TVfh60J1FZxvVnBmeq8bdX0L0h8DoMAS2bcezn2P
 Egm4o8ydXEplN3kNcDKB28y1g/6uQT5+cnYHn/iZW6YRbYWbIMxR812GEmxWn2ajqr1WXxQGH98
 HMXSTicBs0Bl6XiwNQkJdEyz6zRJEQqbr6aFrN/+eIbdRUg8IOveIn0QdpaYekM=
X-Received: by 2002:a05:6000:480e:b0:4b8:6c3e:95f5 with SMTP id
 ffacd0b85a97d-4e1bae15856mr490722f8f.30.1796840478285; 
 Wed, 09 Dec 2026 10:21:18 -0800 (PST)
Received: from localhost (31-38-191-99.abo.bbox.fr. [31.38.191.99])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e1c18ddc47sm349377f8f.11.2026.12.09.10.21.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:21:17 -0800 (PST)
To: Mark Cave-Ayland <mark.caveayland@nutanix.com>
Cc: armbru@redhat.com, clg@kaod.org, jamin_lin@aspeedtech.com,
 kane_chen@aspeedtech.com, milesg@linux.ibm.com, npiggin@gmail.com,
 adityag@linux.ibm.com, harshpb@linux.ibm.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, qemu-ppc@nongnu.org
Subject: Re: [PATCH 27/27] hw/gpio/pca9552.c: rename to pca95xx.c
Date: Wed, 9 Dec 2026 18:17:35 +0000
Message-ID: <reevu.1796840255.536081000.40792.29@free.fr>
In-Reply-To: <20261208170322.2021845-28-mark.caveayland@nutanix.com>
References: <20261208170322.2021845-1-mark.caveayland@nutanix.com>
 <20261208170322.2021845-28-mark.caveayland@nutanix.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
User-Agent: reevu/0.1.0
Received-SPF: pass client-ip=209.85.221.42; envelope-from=eblot.ml@gmail.com;
 helo=mail-wr1-f42.google.com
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

On Tue, 8 Dec 2026 17:00:24 +0000, Mark Cave-Ayland wrote:
> Update the filename and its associated include files to reflect the updated
> nomenclature as well as the entry in MAINTAINERS.
>
> Signed-off-by: Mark Cave-Ayland <mark.caveayland@nutanix.com>
> diff --git a/include/hw/gpio/pca9552.h b/include/hw/gpio/pca95xx.h
> similarity index 100%
> rename from include/hw/gpio/pca9552.h
> rename to include/hw/gpio/pca95xx.h

The header file is renamed but its guard is not (HW_GPIO_PCA9552_H).

> diff --git a/include/hw/gpio/pca9552_regs.h b/include/hw/gpio/pca95xx_regs.h
> similarity index 100%
> rename from include/hw/gpio/pca9552_regs.h
> rename to include/hw/gpio/pca95xx_regs.h

Same here: the guard is still PCA9552_REGS_H. It would be better as
HW_GPIO_PCA95XX_REGS_H

The hw/gpio/trace-events file section comment has not been renamed.

Emmanuel.

