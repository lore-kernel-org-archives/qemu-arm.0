Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15BEA606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 14:53:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mZvBTIpN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeCqx-00086I-3E; Thu, 17 Dec 2026 09:53:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCqr-000838-9F
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:53:04 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCqp-0001Jk-L2
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:53:01 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-680b7e35fc3so704439d50.0
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 06:52:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519178; cv=none;
 d=google.com; s=arc-20260327;
 b=GkNOo77Pc7/mdGDivEMxfoJ4qtJjTcPA/X6CVnUO0jZOm2hNf1zTVqnqKEoCmjjib8
 Ql/a9vcv2jHW2be6VF9OeGqliYDMi8VvV1f6Y5DlW9Ga3RB/Ze25b9nQJUT5GXowbngk
 +F/pV5gvvnBghsGK0dDLyC1vTDs7uHukZf918nArOTsWQp0fJwjlWDv0hFNwIm6KTevE
 r6NLNxUitVLo5smjOU7Wo1ZqmPnuzZar4cVqyasnVFjmo97MX6BDZ+EQgTKt6LmLKR1o
 dz574uqmTJOyZTayMpND3H849YxePFH8GLthX/GbNDdLkAjdlrGnZlUyOl8q8haGTttT
 We4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=0e1Yo2G8QsYsln6hVwfAgH0s155fN4BtDbV00IjpSCk=;
 fh=U05WMkHQsZjITPnEYXLy62e/8UTysnpTaGF9DlgAa7I=;
 b=HvgsH/Y05sZjvtH+SyTy1nX2lrSLMgSIkV/P3ie4VBx3Jc7xNs8r9Bb+gEogrN+nlD
 QeJoKRWhM0/T5HhfwYWQXy8dGHn39jF2VmRmJ6YV1ylQ8s3bi5/u8TVB1W0ENiYyWiky
 64q9l0iCK2MpKw1Q3BW18blGXW0ROk/ek2W7FZUpQ4zawo2nXtUyjEtgmrNGDJuhfGtM
 EW4DI2xiesgk3XMYKG6P1kOk44WLouGFcamYz8WmB0U8Ovg7Vc9d5OrVkEdHapTXf4Yx
 w6Y2yr2LY384GgKnL1lmCO39jMCeuPvqhj4M/qpV5fTspYdNwxlpdQkdclGT61zytmNx
 wVUQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797519178; x=1798123978; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0e1Yo2G8QsYsln6hVwfAgH0s155fN4BtDbV00IjpSCk=;
 b=mZvBTIpNktMGncnfnGKsXvvMB+JBcMALpTypGGk3MQmAcv5S1lSM1Towhok3X3HAtn
 kQOayojFnbUQTLlBQFHMch3R0AYt6b44NpaXl/ZoElqF3VGKnZXowADPjA3ihBovNTMg
 aDMeYL5xzy1CFWUGIOq2nV/uuuYyQ9QupqazOSmC/eT/8OKldQPxg7Ll0iaQUL31Yezv
 VQjyc9/x0TGEunaPHMoRqFzZBCh4immi+yk/HgFiZkzjAqxb7KiGpDaEqBSGCQaoliyF
 uGMaNl81Hm0TGoRpO67O3uCkj0kV2Lgb3BztaGJDbmlO4DaFGihfhdWx97yO651hLnXb
 3sJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797519178; x=1798123978;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0e1Yo2G8QsYsln6hVwfAgH0s155fN4BtDbV00IjpSCk=;
 b=I3npSzuxOa8Hf5EwOtphYdakdFQoJIOnElLHsrtPzUwPgWKI8QhnyVkja0jI638Bic
 /fP9vilA05gHX2CsCqXyImbUEdzqLKAUd2PqwTmt1Xesx/jF0F0hDqtfyk8wRY9NUEP4
 v/uOwgYuViLbxEdZkhTETWddos9niUZxJMOkN1lUFMczg50juuq+fJdUsOnAnMUrpIbp
 7q3iBoXnq9FtWwFhRsuTKgz7DL7scf/KByz9z9DNfXOrZCf3LDW2PlSMzBXw5TTiV4Y7
 LWJSZ2ikDPUBMfe4NMyWxrg22s+mhfBIhKRdKQsiO36uD+I9rMPxmaGXKQbKC1AZ4xsA
 fzcg==
X-Forwarded-Encrypted: i=1;
 AL+hErGaSOwouLe3ANAWmb0VyVxrYXEv60NoiAnkB7Dk8CCU/Jw9XDIzfslolCw76/EglAzwqcwHX8EC0A==@nongnu.org
X-Gm-Message-State: AB4q+uGqy1/m/yBuVqm+ehVMNZhDtuPqJVKQ/+dgz0TpqxlEIU9XP2Xj
 HejxXbeluuCaKcR0jLl602jDIhutuLFyB4rcRrMwPtzpjSbY4vsdpGBB+3S2St9GYLq5eAzSquE
 FtSlzJ3AmmHswNoc6SYsyDNTWC7PO4y6wGzro/raedQ==
X-Gm-Gg: AZFdTZcaTi1UJNLPGjGHHIR1voovdGAin7pHvip7kJly8cmZYWVjBBMVV6FaLajpEJD
 uE/FtSOf0vbrHXnweaXnMsObFFZLBrPRN6xkX9CIOEBZvMM/2BCPe045eA/LH6cT3qRltT8+XVp
 /FJAVWmALMU/i6ycFvoCC8+v36wsxi5S+tXeIjTlgY+K+kuJGkV6XvN81GY7WdH5kFI6UzqAoVW
 +p0mDdob6rX0d8WCusKyVV8/2nAS7CyJKJYmXoXBAMqDJ94y4y+YK9MTdtJmCKp78pTnaL0T7cM
 JreW1ntAHT1B/yZs+ZSJG5DGknkC0FDkbiYT0onFG6GM/LeYzrr7RnupMhNrCr5+DSFesJ6Uguo
 DyjQlkQqJPl/s+cv84Wyb/KIqQxPJatknTOFGUt36X3SbZUAnA2CjFan/LJYLU0dOCGUYqRjR4u
 uaG6esvp6VgmyqaduwN4JXyqn+Sy9DasDkYlvS3105+w==
X-Received: by 2002:a05:690e:1288:b0:67d:e626:cb95 with SMTP id
 956f58d0204a3-680bd5d3617mr756581d50.88.1797519178082; Thu, 17 Dec 2026
 06:52:58 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216142901.61930-1-philmd@oss.qualcomm.com>
In-Reply-To: <20261216142901.61930-1-philmd@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:52:46 +0000
X-Gm-Features: Aa3M54q666cOfOuzAim1UGJrd9MNdD2LZzIEY9_ZSsUMVpcFePS-9rxwiNLOxMk
Message-ID: <CAFEAcA9kj3qdLktM2uE4b+gZdD7di_WyDi3hrxg=0bpLwfPqBg@mail.gmail.com>
Subject: Re: [PATCH 0/3] hw/arm: Remove OMAP1 dead code
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12b.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 at 14:29, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> The unfortunateadjective surprise while reviewing pre-QDev code
> in Pierrick's per-DMAC AddressSpace series [*] and realizing we
> still "support" the SX1 board motivated a quick audit of unused
> code we can remove.
>
> [*] https://lore.kernel.org/qemu-devel/20261208225801.1458801-16-pierrick=
.bouvier@oss.qualcomm.com/
>
> Philippe Mathieu-Daud=C3=A9 (3):
>   hw/sd/omap_mmc: Remove omap_mmc_init() prototype leftover
>   hw/i2c/omap_i2c: Remove omap_i2c_bus() helper
>   hw/arm/omap1: Remove McBSP I2S codec support

Yeah, we still have the omap1 SoC for this one board; thanks
for finding these bits of unused code.

Applied to target-arm.next, thanks.

-- PMM

