Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84585606A32D
	for <qemu-arm@archiver.kernel.org>; Sat, 19 Dec 2026 03:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L6R5fD4k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xelHZ-0001DD-N7; Fri, 18 Dec 2026 22:38:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xelHX-0001Cs-HK
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 22:38:51 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xelHW-0000tk-2H
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 22:38:51 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-3282db206d3so6431848eec.0
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 19:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797651528; x=1798256328; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jLY6CdcoshvkZQfel4jwDGghEkKtJj3PfOtaltqzBKc=;
 b=L6R5fD4kfCw4nZjRLiE/AtGafu41vOECF8zi3JwQvis78R2FvUQPrte5y+eanqnvhk
 16F/tNOlY3Nh0mr3rfTt8MBtKrce+AdqYUIhtKnodlGbWTkZndsap7gnwkanxzwmXbYw
 mAfAel504/wraQ6dS/AyIqiIQy7hqI9jv0x6p6ZXrnLo7uM94hf0VPsI6co0C+P0hMsy
 cseidkRCdhOxLHkL4Fp1O+IcLkC21IcSjkrrdd7ezpzZLcmmiHayG/t4GAwzMHSXi2Ej
 TLwyW73J/GPKRcpo1Hojd9TxdV+pcXPC0omHFYuOR8QkXmA0qFXkJ59iW3uOftspa2+p
 C93w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797651528; x=1798256328;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=jLY6CdcoshvkZQfel4jwDGghEkKtJj3PfOtaltqzBKc=;
 b=fD5ofQEf5CzR2H+oIsXiT9Mb7OlZTLx1n4ecFAXZ5i3StxQ6nmOLadDfTJ45UOlX54
 AKr6PntV9KaKiMNkoRq0xjYy8ra30iOcG3hs4xusdWbFHT+gjy2/EFbLsCK55IJlcaUK
 jp2DCGAvtr0L/vFzqh9bS77tlFt1elHZvd0TYoo6SgCl9SLUs0VyhSA6FAeAJF1ysGAJ
 tanl1hENmOnlyu9xmPlBstSGy7pzjkuw0nlKD1neZgi0wpMKFMeXkpAJgjIR2jDdVe4d
 gQwjJrNVTI2Fg5XuIWMh8oRCdV7AlDGPIbvh9dGBNdLhy+ZqZISNe/yrjfCsYsyb9S92
 zZvA==
X-Gm-Message-State: AB4q+uERnH2eaFQWG2O+B4OzaHkUbtI6ftubqE+DTyOir1e6ZvFzXSJ1
 y4GeXRHaAl9XH9dXt0/qPE4gYafA4yrUkPyQcdw8PlsXbZtLdXYSDTfc
X-Gm-Gg: AZFdTZcB8wnp4eBqerWDrWOW0NeY2vfKuW0f4hx34gJji+CccnupjCl4Nbnrlns2066
 gNLesTiZFCZJPDhoAghbcQiVb0sv16cX/l1eDUsHl/nqRX8m8hNFVoGtEtdd/ZG5UJHkbdNOCJX
 bUM96d43T0KRI4kZjkSxuNymSmHR3PBxX3w0DjNCg8Jry9bHizd6bGiazVi8s/NK0xBM4c07v6B
 HxBBj7J3TLA67Dh3AKUE/zHt63UMin2GcgvZ21LdeWAv2Bid3aGpYeVThdb9aLA2uXJaRp9V8Ih
 LIpUd+6c7yjzAh210SqDHdqLxbovVS9txiRdBNZZ1VCzjv1+y/mgJJ9gcj8DEL+X+1vvUQkxk3M
 Zj7AMrk/EXT9E8abNljx2/5Ra1vDpN4F5xMJpOiw/i7fEEOdoid7yr174QYhKqWr9zS6BRga04R
 KGxik8g9uM5k0gpuqx8dtjyyEF59ZdLUCeDkS6DN0OX5O3+efuvq5DlB4OE27hyMCVg+yuFjQcs
 9/Msb9CMrbOEh4XdVNG6K5PrFmklAtUvRN7mlLejVTsHaxVvsQjJZfCu2rWAekf+kMVgM9i6hPJ
 ZwLu6bdaQ/oMRepWxpSrofkQyqnqJNxpSzaNzbCedwMCPBKZlPVYs0PmQd+/TOB6O6DZBo7bv6P
 VspGV5g8=
X-Received: by 2002:a05:7301:1e8f:b0:387:4867:8052 with SMTP id
 5a478bee46e88-38a99ce1df1mr938078eec.0.1797651527444; 
 Fri, 18 Dec 2026 19:38:47 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a394451sm1743124eec.26.2026.12.18.19.38.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 19:38:47 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, richard.henderson@linaro.org
Subject: Re: [PATCH] target/arm: ignore issuer TBI on broadcast VA-based TLBI
Date: Sat, 19 Dec 2026 11:38:43 +0800
Message-ID: <20261219033843.3162575-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111037.3402046-1-boxzxd@gmail.com>
References: <20261203111037.3402046-1-boxzxd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Sender: qemu-arm-bounces+qemu-arm=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Friendly ping for whenever you have a moment to take a look -- no rush
with the holidays coming up, and happy to rebase or rework if needed.

Thanks,
Xudong

