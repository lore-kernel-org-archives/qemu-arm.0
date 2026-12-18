Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC611606A32D
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 13:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gjYeOJAj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeYT0-000827-QX; Fri, 18 Dec 2026 08:57:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeYSz-00081P-Qq
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 08:57:49 -0500
Received: from mail-yx1-xb12e.google.com ([2607:f8b0:4864:20::b12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeYSy-0001JL-5S
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 08:57:49 -0500
Received: by mail-yx1-xb12e.google.com with SMTP id
 956f58d0204a3-680b1c496b6so1952856d50.1
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 05:57:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602267; cv=none;
 d=google.com; s=arc-20260327;
 b=IHEChbvbYxlMu1Qvl9iSZspdqC8k7ZNT7j58PIz7ERmWrQd52Zqh0BAcZHt/RLkOWw
 mW3XZ4Nmq/w6gwPRIRvfPwtGZDnKVcoz0JzuIUOI8T6iRZM7BznV9cspSK838CuTyKip
 +mkiyxP98zWe3fK4v7J1hFg/gYDruwEiVa+y5tSZqjba43cQzczn6vOZEiguVJDN2qDo
 OzhJTIUnJ19P7K/J+nKqLGFXpzunm856xRIdbIuPYI7VFXawvt6cWqk0ha7DFEFJNesU
 fFyOBBErml/aCfVh9E1pmmQo5s5Ep0HEiXhWQO9zt7P0P8p2LdKF920K4qVZLXTjgMAo
 45hw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=12Qb8XoWpSCExO/MtIlElJSnjUkpQm7Zqiz1y4lUc9A=;
 fh=dQpH28Pca7DOW4Oba2d4q1JN9aBemkeZaD6tIIvhFB8=;
 b=kGxi3Eq8yUJsyuIGyFsyU3AE4msrZtexKTy8AXgAVewsMGEfhehUza0ypg29e+ARtr
 bLFCK4ByBuzlYq26nZUX+vK221gnykUN1G6LBdZeGSH6nwLAzHNj8UlJOegCC1B/ssfv
 /1oG+Wy5HJLX3X/1JK5OCTSxj62vZJRqcQqpVnrMaaCBPY2ENV2pAXWVPpLCjO+edyO8
 NWwmiS4x0rXYLxb9o2aLyAHqrscuAbcfiT0W0MFl3ynLEkQjTps0kX4zkGzjL8mWacfA
 O744KJ2+/WtJYTJ8KSQS2C2z3futenVWHb+tb7O/jUagJMUmEb+zOr2SZcRBF8MHPgDp
 9x/g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797602267; x=1798207067; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=12Qb8XoWpSCExO/MtIlElJSnjUkpQm7Zqiz1y4lUc9A=;
 b=gjYeOJAjNtNcUzCRlenmjjm9xJCw9GJ52CQCmINAHVAKGTRcQKQ1paWOltzolIZZ9+
 ztgG+3aa9lLyr+yOTFxRdkzQuFU44CrPppe6Pn7r273piyk7Wna6in1Mx2z1FTK0zDnb
 WzPQorMgx4C4Nl1ooY2aJzFdycjgErqPIpyfHBsGVAQXryhGxrCM0NQElQOGq/zcAdBH
 G4CuCA2IA8r9A66YxhS2ikUvqxyFWbZYgDO6bx5EUKTn3P0+YhxTbaejvHqhYeJGM/bT
 zj1duhSvLCVWPIAtql8Bs9+79mckyNPkRVuk+TDEVSwdDlckLBWwQn/lfGb4DhhcQH1C
 +FJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797602267; x=1798207067;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=12Qb8XoWpSCExO/MtIlElJSnjUkpQm7Zqiz1y4lUc9A=;
 b=1CMYnz5opLa68ucyYg8+uARTYY5vpaC7S4ZOsSpmUGVjFAxCx+AOXpAxPsVQHmYH1e
 pSZ0/aCwlnzI6TmAYKQwFq3dmQtALojAu2uEPEc2r+cAXV2E/RmOTRr4NxDXA+tdt3tU
 hm8HjYG09ogwDkBcQP7SISJah7BtEHS/z7Ro0UeC+iPXvjjduEp1fduHHQHM5I7aAhwN
 ubhCJIoempnRcMa6elVc5XYXiP3+W67Mlf71wCWnx16ipkpwtPEZ5ZR8TvgMh4om1sbt
 llUHCc5z9xSx7Me7M7kX5uhbUyUPExgJuzSjWCChZ2SHX78V+NuPEgJEMbsjC8rjA6V5
 4mRQ==
X-Gm-Message-State: AB4q+uFCIuQ89flDOqd/Y3+KZODCNUP4IsouKfLu3mEzLLVh3oKpVGH1
 y7u5NZUNFC3QweIVVFCV1DSP3ddXFZHuvfPfA+9zYgTaFRPDobzE/d4WQzlQ7PPBybFQzYY6tqY
 d6QpAV2VJnhrLJYC+kHFo5+wB+O8wIhyGmSlRKn9wcg==
X-Gm-Gg: AZFdTZcgPa+j10cUGSpgjFklS+rq5S6A3OkYpqOYTRmB/lF2i1FCsk1MZSrIES681Q4
 +WTrvHxK/wPCpIQiqGMPcKe4iOQjBeTikOf+5xPAY1xLRmq2eGnvHSnLJTnwZ57cW7MKGvqY2iM
 1Ik2IS4IcvXJplpYmJUK10ezCT61jtXPmjKwi3M1QljW/T0hxJl30C/2/pDQ7Aun+B9pb4GPexL
 GCSxVFmRdjJ14h+pDyZnVmyqr/oL65esyfdRGx24WU+/mROlUEEmvgItZj7gSa/zvoY41DFtOYL
 nGqrddYbgD0WRWRsMthLMG8Ev/PptZxzd9i19FitC//haUfQS+ep6vBX7zkErFf6dQDk+wSRrok
 MuM0h0MB9E3hpsUI6vcp86ywD5QHbq1XEVa+wZw4Gtt4YZjFH2qYFOBk2APLd79a9/34G+pvcb/
 w2WnzUuAiFPyNFUwrjZzgO0yp3Bqojdbunmtz9Bl3RfQ==
X-Received: by 2002:a05:690e:d5b:b0:680:9545:f14a with SMTP id
 956f58d0204a3-680bd49560fmr1743620d50.32.1797602266585; Fri, 18 Dec 2026
 05:57:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215161930.243705-1-fuad.tabba@linux.dev>
 <20261215161930.243705-2-fuad.tabba@linux.dev>
In-Reply-To: <20261215161930.243705-2-fuad.tabba@linux.dev>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 13:57:35 +0000
X-Gm-Features: Aa3M54pSLnJI0uABI-uvRHBZh-sGGVW7qHp-FGzpdS9_sC-6gHwDk3cdnuXM1sc
Message-ID: <CAFEAcA8B05zBDFQzJZ=mFsQKgPrCLndcOaratPQ5v_VC=eeMfg@mail.gmail.com>
Subject: Re: [PATCH 1/2] hw/intc/arm_gicv3_cpuif: Record the active priority
 at the minimum BPR
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Marc Zyngier <maz@kernel.org>, Xuheng Li <xuheng@cs.columbia.edu>,
 Fuad Tabba <tabba@google.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Sender: qemu-arm-bounces+qemu-arm=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 16:19, Fuad Tabba <fuad.tabba@linux.dev> wrote:
>
> When an interrupt is acknowledged, QEMU sets the bit in the Active
> Priority Registers for the interrupt's priority masked with the current
> binary point. The GICv3 architecture specification defines ICC_RPR_EL1
> and ICV_RPR_EL1 as "the group priority as if the BPR for the current
> Exception level and Security state was set to the minimum value of
> BPR".
>
> A guest that sets BPR above its minimum and acknowledges an interrupt
> can therefore read a higher priority from ICC_RPR_EL1 than the
> interrupt's. QEMU can also fail to signal a pending interrupt of higher
> priority than the active one, if the pending interrupt's group has a
> lower binary point than the one the active interrupt was acknowledged
> with.
>
> Set the bit for the priority at the minimum binary point.
> icv_eoir_write() compares the dropped priority with the priority in the
> list register, which it masks with the current binary point. Mask it
> with the minimum binary point instead.
>
> Reported-by: Xuheng Li <xuheng@cs.columbia.edu>
> Fixes: 227a8653669a ("hw/intc/arm_gicv3: Add IRQ handling CPU interface registers")
> Fixes: b3b48f529fe8 ("hw/intc/arm_gicv3: Implement ICV_ registers EOIR and IAR")
> Fixes: c3f21b065a41 ("hw/intc/arm_gicv3_cpuif: Support vLPIs")
> Cc: qemu-stable@nongnu.org
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>

thanks
-- PMM

