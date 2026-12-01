Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BE57606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 03:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUwN75UA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYEWT-0005kM-Qh; Mon, 30 Nov 2026 22:27:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEWR-0005jT-To
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 22:27:15 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYEWQ-0001Jy-Ci
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 22:27:15 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67c6a0abc2eso11919294d50.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 19:27:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796095632; cv=none;
 d=google.com; s=arc-20260327;
 b=hg7e2stRt9Uuawxd1KTHDqO907OT1KorUUy9StBXxaCijEWnfFStG/2s8CdiKfq6hM
 OwjAofY/di03wc/CgPjZVyb6wZKaNRgka2QGnvx+NZFxvN6AQVbxfiRjSwaEzvhwbmR/
 nfZz3AZq6WeF7iKr0vU9LU1snk5P2oQv3WEfEkmAhyPJZGIURYGDsXADCENJGsp45oeW
 RFGweRvMhcSwBTJR4mXFxoJ+H4fCoGWxGWzkei9XWeGmORV1tTAKGeYoeNEcFBA81KFC
 ipBa3fYy2y6EHTag4jYQKK2Fcab5vEAzJZTYL398qu0YPHIKOdMW6iO+pFxbpDE451q8
 ardg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=IbR7nDB+V/ChR2GCpQM0n/u/Z3+uTwbhdHrRGujFcUo=;
 fh=3CDwIMaHNLaV80zAIPN2pevxilH3qfIKEAPWLZZVwSw=;
 b=Hmhj1YvmwpI3MiQxXjeIIm7fqj19tezNPh2annlH0nBFDMFB+Au2pCN0SObg4VpsPn
 DC1vsZFmcnKLlTCy4qtZYg1nCGpFWV8Mfs6i/0821sxK2iqaiLWXUa2U9jWDZBtkag5u
 JGaxwsVZWTPKZxXBl5+SriB9DddKJC8sQNHq1C555ZVLEP910Mqf+IU2BkBt+m6bL7ed
 xv4/9kMt2MsEioYXTs09ozENATkTMpGc+MMR+wC35ijaayZKdNH02/vNxwd5JXOS0m13
 bl9YulY5yOR0DzkyHplG+Q8VfqkSs/BYkJQDlIzPFMy6YQ4mlOsDdAbPuzc0YbagyKg/
 zUGg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796095632; x=1796700432; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=IbR7nDB+V/ChR2GCpQM0n/u/Z3+uTwbhdHrRGujFcUo=;
 b=dUwN75UAMNMZR7HChvN3AL7m1woBB6RYoxIX+/b6VAMBmmrlicn9bDSFi/m2wKSLlx
 HMw9mAdeUweGAhDealgExC9MELWSM9uJKR+75r9DGwlsnP+EG7HXTQUSbdWKUZJ8eO3o
 qDIfutpm5AEkh+MaHI4/C664nvJhjiPH4pujnOosOag+/+HmwJM70F4rkHp6qdFafGBq
 tTpcaW+u6bPbRKS6aeVPRK0qJHZQoRqqWQO8Uq8COFuKoAqE/VEy5Lz9yZkCXVKoxr87
 4xJ+yb4aZRxMDZz0tBCjSIc5rgzzxYy/iEgicaGSWFv/XPSMVGCFFsGZsdKhrKM08Dfh
 KI1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796095632; x=1796700432;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IbR7nDB+V/ChR2GCpQM0n/u/Z3+uTwbhdHrRGujFcUo=;
 b=QC7egt75IE6vBepF8Z06tPTlFVSh4UPfT9cNZQxtPkKAvsRoxSy3ibJUtiQ7p0qzlz
 uQBhzKyODutgf37BsSiyqLPrLS6WZLKEOdJdetB3dfOw7QKSticW77SrxLA4a4xiNWDG
 MlBryAehjw9DO7/JioLXUh5b1GShhdoEuaIIthvJVqqgolrPNYCtZdwMKz4UbZ6zJHbD
 pjs/32fxwLPdrz1f05RJIw0CP9sFc1p6W1IN3iJ6P0XvI2f9il6uq4b8f2SmD4Pq5Ec8
 /tz+Bij+noGjNC1+NnrvHjSeuIYMIFmIvPfEsS95B8vZMtYqAcUDGxbLU+ks6XCe7B9f
 +CjQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGm4t7ih7wavIuYJqvMfkpqSXmLLnl/PRwVv61aPChrNjakGWrdo0ifY1HtcWKeSuYpgevVsBEq4A==@nongnu.org
X-Gm-Message-State: APuU4Z/pDaR8nWaW4V1/v3C7B68zpcEaSnU1bl3CsHzXX42qSBsfxT6f
 z9GJpOofBBQoXkfDEe2F2VMGvskXu4jL+la8SjdmREJ0XCHsSPysKU7OLH7bClHPVPkfn4dwKeF
 oE0VcS5nGvfOJehjfLSuTYIjBM8JiD0o=
X-Gm-Gg: AZFdTZeWLKw1Kvm52TkNHcny9cUPXdydYgO4fKkeLn2eqBCXP6tAlDawnEgGdJYnb5Q
 9PyuQZElNEWfOK6598zmIceHn8rIkfizZvD6cXpFc46OOySKrg0TVK5ySkKZ07rklfod+ANP6kz
 x0cp+m5Wlmq8rXX1yWY4N54ewC2KXBS1nXT0bJtI5/WdSu+TNYbw08ODgRDszbJhw4EPGkVyvEr
 h6t5hYr3dnky74cIuOX05zHpPgUIp16YhD7CyGRpcVvmu5fcJcPBdT7Fud5Wjz39rfQ5rx+3/rk
 7Ie4T7/umeTU4K0oywQStnJeqQrYsFF8OHEhWdn04v1RwvgT2kcOz76KYYj40ZBsR9/ZXXJoszK
 eW5hgqru10HPlQRaWCGfV/PpGNKUBJn/3QMTIqjqx3CwtEYn6yZp3eKTqL3Us46R6f+Tf
X-Received: by 2002:a05:690e:450c:10b0:67d:eb6d:7458 with SMTP id
 956f58d0204a3-67df44555damr8898256d50.55.1796095632247; Mon, 30 Nov 2026
 19:27:12 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
 <20261130-sd-resettable-v2-7-865a72f1ec6f@gmail.com>
In-Reply-To: <20261130-sd-resettable-v2-7-865a72f1ec6f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 11:27:02 +0800
X-Gm-Features: Aa3M54qUHJhGKI5E4MFI2ulf6owhjNKLMUdvxs4oTkmDh_J--5wOAX4L9-j6qVo
Message-ID: <CAEUhbmUzEtU=zPHZrBAHpDW85ZcF1vmS_X9mGGO8QS67=8xAYQ@mail.gmail.com>
Subject: Re: [PATCH v2 7/8] hw/sd/sdhci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Alistair Francis <alistair@alistair23.me>, 
 Tyrone Ting <kfting@nuvoton.com>, Hao Wu <wuhaotsh@google.com>,
 qemu-block@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:14=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> sdhci_poweron_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/sdhci.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

