Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57259606A32D
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 11:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AZDLZnxp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeVtV-0000xH-7e; Fri, 18 Dec 2026 06:13:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVtS-0000wA-VE
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:12:58 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeVtR-0007Hc-5G
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 06:12:58 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-680b4095ddaso1858410d50.0
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 03:12:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797592376; cv=none;
 d=google.com; s=arc-20260327;
 b=XAMld99AiSX1FPvLCjsB14jS+D6ZS6Plwn434hypeLCNpwZ/w1Ft1SLQTwD0Z3HWVI
 yV2ACa8jzAfrfjUeNevXW9Hg5ltjSEsTbs4rebKw4AYHMREw+6R5R0/Nv6w69e/qNMhW
 x0XCXjIZXQmzryFKpuZ0Dv6qmlznUx3yTC9LxZzVjHGD0Uq3QZCbIaB0tPY9rpppFMus
 xKpayfQy/GiFI8pGrXJ4LDPr+xLf4ldbzg1NO1+BVy3oGtxH6lHxCUWeA+2KnNM1RZRo
 ECGbVWpfPMpsLgVZJU1e110c//+md6xSEICSX4b5XBSisLNc1GJ2Iao/vOGFSoF7iBGb
 O/1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=2U88ayPNzV4fv/mCr2rbLyhpDwQAlbOwgpUIMuQtC3E=;
 fh=sJ9n4NA/KlcMRX8sjF2bfq6C21X2EtuKGAkXKHqU67g=;
 b=W3/UhCVLQx6J4HKDKtbKlVAoktts1hektmZHQW/AQL6fw46b1Gxhx4lXJ+mr80KMRH
 cdMpQBEqdqAPjWRxj/rQr4IFJ0qvyvAOSC2/oKoApR5gE7CzYZ6n6Rv3JuDmxiqdC/jw
 lJXNkVWrIYdTjs1Jx7DJ/K04LwBHncnAi3Y53cqdEwWPMQUcZSdGogr+tMHZWauLtZVq
 ProV6+UyvtAalCoy7yUC/786Z2IiCXdmbuJg/P8OPyjwj+347yhErz2CX3R1us+t7wro
 J/wBGDCtaRCGAnzjlOo5E6+jpRk78l5AhESmVox2O/fEOFR7tolXuLc9FA8FqzPB9JFa
 LlNQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797592376; x=1798197176; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=2U88ayPNzV4fv/mCr2rbLyhpDwQAlbOwgpUIMuQtC3E=;
 b=AZDLZnxpdv3fCLNLdk5GZgpVN8QaUJdv6fgab0RbGEc7tJFePSXvuJUjZj4g3wDelL
 cjgoxVZ8i4BtAZlcIM8Sxl9pfXf+jNRWjyDht9NNHD+LFy/tgsy0TVqW09MrWeiVm+lm
 nTWeqhzEq8UL3NrAeIAgb7ZUSDA28GeewPg9Wd37kuC0nK9KtMJu/113Z3kfrZ6KO9dO
 7OoRouEfSbKCd9YiPX/w5BRGmJUr5Z8gpeJVEcifPo5tOEB18Z3xZmbUyKZtJ0nOxDlN
 BKxmMSIyoRxgqdGU9ciWfg0KRAUadgtNzeZ52j7sxfHzZzmQ2KGZXYIRJ2vAd3xlrUiD
 oGAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797592376; x=1798197176;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=2U88ayPNzV4fv/mCr2rbLyhpDwQAlbOwgpUIMuQtC3E=;
 b=km9HNaBHkV3DZuj2jlNCglWaVAAqOQG5hMCK8nqqh+NXr4Kn/JePQbPQUvyjSztDf1
 e4DIzSRqAFMiZXKnI9fLbF/8SWD1cOwgcXqtdyZlpIBQOCa1rOsGjwtEm9HVkQJmxQYB
 lo9bRu9wsN979/rSqgtRjVcExEltGu2xrulBKyYv2sdqS0jHlYZ9ozcZv6hw9S1Qf73m
 3KkyQv9K7CarN3IdeRhkAt/1JUmKyoHLYVg91uiovRVTaCgsRnGl4dajmpuZfeVjW/zI
 Ryt2ohVzoCtAa0oSSDdKy8RlQ3JabSWDMLJoN2+25GtWGuu5cCwAxw5KJw4pxdQajMov
 HDoA==
X-Forwarded-Encrypted: i=1;
 AL+hErFl/9LU8w32edlxnA0Wu6LmquEtxpdol7k7Xnw0OWqZ4xnwVZLiiXG2cjevWl7lieX/xv6yCBBd9g==@nongnu.org
X-Gm-Message-State: AB4q+uHDJxv6qiTQjI6rTzjIDor7aaEQEvee548U9K31urc6SrYeIiat
 jcJeYW+z4Z0Q9z2/8pv/0AxiKZz18KLr8e4jKN9NnsFVr1y60nFz9CgCKmu4DlUJ8+OFgHvaOee
 nuVa9j//NP9tdHXa6CMOf5aSHv7qBS72efPhFXmXuvjIc2sRSo+GZxD0=
X-Gm-Gg: AZFdTZd5Uzq/TASn45YryKrh+LnQTaKt/tTsUgLtwnKpmXAQT/NRVMyoraQxFnyXrby
 UWuH1GN/x1fPbeXkNBsy+5b01ImhDkxCOHKiXq8/GVK00B2NcuweY4bHi3KIRVM1IpIEUf7lKLf
 TWVQdCLCqahqO+jwWuoWxg/UKwGQKdKh50vF5oj99tombUKNEIMLRyQ+OwXjiRX5k41avSm1RFs
 luo08kOrZl5Ue1uBk+MCSxHRbIQBrN2EUGC6SPGY3Q6I/W2qRIIE9f4nFmTwR97/BPUi3RN1Twj
 2Dj/NiOY5LV8J0VnyenDAf1fbgjZOQjiaGFyy0RyyWNZyDpLHXgA391DKUWAgvZ3/Xri8TB1VNM
 TZlvwabnT0M8o+J3WGpAe/yHMGycR3B7JNwDC91ICD/UoKZJ+6PhfwCr3E1GlC4RHLOYMH0s8rt
 k/5+SNJfmGc4Fk0qxzm+6AU+Hm01Nv8ZKu3wSKcwxHFA==
X-Received: by 2002:a05:690e:d52:b0:67d:c184:8f9b with SMTP id
 956f58d0204a3-680bd376879mr1481866d50.8.1797592375886; Fri, 18 Dec 2026
 03:12:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261217163238.393451-1-boxzxd@gmail.com>
In-Reply-To: <20261217163238.393451-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 11:12:43 +0000
X-Gm-Features: Aa3M54oHK-VbZowlAQh14pzIIk6P_YE1UrBZ2blV6q_pv6hRvFc8Fhx0aR1LYaA
Message-ID: <CAFEAcA-g2NMBGU-hLPNRCMctcoK2yb=hvxcNjwCnzZuQHZk_9Q@mail.gmail.com>
Subject: Re: [PATCH v2] hw/intc/arm_gic: Filter GICD_SGIR target CPUs by
 security group
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb131.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 17 Dec 2026 at 16:32, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> When the GIC implements the Security Extensions, writes to GICD_SGIR
> must only forward the SGI to target CPUs whose configured group for
> that SGI matches the write:
>
> - A Non-secure write ignores NSATT and only forwards to target CPUs
>   where the SGI is configured as Group 1.
> - A Secure write forwards only to target CPUs where the SGI is
>   configured as Group 0 when NSATT (bit 15) is 0, or Group 1 when
>   NSATT is 1.
>
> Mask the target CPU bitmask directly against s->irq_state[irq].group
> (inverted when targeting Group 0) before setting pending state.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5100
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---
> Changes in v2:
> - Replace the per-CPU filtering loop with bit operations on
>   s->irq_state[irq].group as suggested by Peter Maydell.
>



Applied to target-arm.next, thanks.

-- PMM

