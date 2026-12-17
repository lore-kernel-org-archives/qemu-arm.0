Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50683606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 13:48:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HzF+5VI0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeBq9-0004A5-As; Thu, 17 Dec 2026 08:48:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBq5-00049C-2L
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:48:09 -0500
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBq3-0008Ew-7Z
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:48:08 -0500
Received: by mail-yx1-xb12b.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso718240d50.0
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 05:48:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797515285; cv=none;
 d=google.com; s=arc-20260327;
 b=HBLYCojTThXTGWYRALQv5fnPgsss+i98TNK55Kw4YYId66YCHONvV3q4pJiYymYNsu
 +oIlW0j9NEb2/bm86upNnLB4fffhYRGKK6jZGregIUNNmoMPsaY5Eo3Efx8LZ+AdPlXo
 EA1sewiJgL7gTXRzvC0aC31EB/DGfhtHILOk20yiGEjC3yPob/PIV5Sd/mb1LCiXp3BE
 SHzJBpnFRsAbHEXTYcIg2G+qEhuEdzST75DXc+9oh2KFy2PSrP58zzWw8+nKABRv902Q
 eMisJ9fBfC4xO5bDJXGFAkiRwS73FFA62Ucw7Uyz/T6Kl1DIVIAv8nI7yquFNhxlvr13
 kXEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=zJIaK7htmiJKxpFKPFb9nDef3nkLGSQho+0o6DH0auU=;
 fh=fGFxTSc+l1R2nPi55dZaChpXxKd+oUGvuv43FHs4g/w=;
 b=Zt3BXXG4mhKKmVJoOq4qNAJ1a+2T4719b637X1rrcub6bNoQm1Dw4Os6S9ykf6/8Ys
 XYYfBF7QQVMQiIGB2gn1Qu4Wv3qjpjI5je+iGfS/CEQex3+rCPlCVKGfveEqdjaIoYZC
 Nh86kykeH7OTUKtpRrTjIzMZTuEgKNl7Z1y7j3dqxpRI+jBpIfB8mRGsp08bDkNqnRMX
 cJtrqQg4J3pEF2DoB2+9ocLjdkQDBTutPuBkVbgOULCw5CYKZ6q7duTd3U/c+RCZP0Nb
 kbw9avzl+aWeG1CWtBD7CGm2HPLvDytvf+VwCD7R2Tb8Q1zbQZCva2/f5JBW19T8mlji
 xf5A==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797515285; x=1798120085; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=zJIaK7htmiJKxpFKPFb9nDef3nkLGSQho+0o6DH0auU=;
 b=HzF+5VI0hVRt+GPDYWJeebj4W+1cZk/7W/iZgJcheiqU70Dh8DES/8gmVFU/suticq
 EpnkX9e6sHneHw582zs+4fXV7DewF4oe1So/Mu0fm6+s6kjJidRfz2P2Zymofojfs9KZ
 igho8fwuoUY8gHT7FRJhixIrWxDoq+sgZhb4pSOfvvANgZ38McCd+lHqqOWnx2RoW3EZ
 91fLK/aY16t4StOz4l79Wfj63xRX0ZoQPbem9XXKkkKVcocA8pMSvTqOd6glYmkOeaHT
 iEgO/dQeojq+4YAZx7jwDywrS4Gf0t9kzSuApdFhZd25J7AdkFMIYQwxGkhSI7zUwWSN
 2Afg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797515285; x=1798120085;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zJIaK7htmiJKxpFKPFb9nDef3nkLGSQho+0o6DH0auU=;
 b=YOG7e+iW553iPLBiUbfDHhWfZtZdIrN112/zKTU8aLEK9NB+0hCNU2VW/Gs27WB/ij
 CPSTmQlDFMZSQ1rao4UCKPn28CF22DGFOfGGxyDC/4R2D+aa28uYamiK/z3XcXeBAFNb
 YhCMpQW5B51AoYCJibq3jUNywwVk5KH4q33/L9zaIgLdZbTowoErPrIHuq0wQBeeGae9
 FGHOsGlrAp2sGpwdG3g+RI9MXaW2+VbWg5X4qNLGppt20/MC1Fny+wDilXdgIijAQ/cz
 aNXf77Gj/wDUX+Spj01mt1ZA/bgI0fT0+uCfPhjW0UN+zYHPLjWak6lUJDoCZ4wIl3v3
 kTwg==
X-Forwarded-Encrypted: i=1;
 AL+hErFu4P7vc4/N+gDdRxtsUMMhn0FT/UFdJT1s3YbztAo6MB+/0TVXWBSSX9y/RH8xJICJsmOCpKWsrw==@nongnu.org
X-Gm-Message-State: AB4q+uEIMzYL+6nFbPb/42vHLUhfEBEasfmZ9Q5TdIFZUVcQGxtspUBf
 GTeTIyWRAb7PJmOZ6J8EVRqqhkCHQRZOcjaQiHjQjJdIdoQBl18WRWrGhXPjzCOagduCOd1vv0r
 s7c6HlipaxmMrEkiKpxWF0Ljq5NUZZlZqDPPAY9Cvpg==
X-Gm-Gg: AZFdTZctLyco5rZ8tMu2sTByeQhW3Bha6axWaDS7nR24r3SU+yiw7hN7fGO/aVNr0Rm
 tY9GzAalGbIE/Zc59t1aLm5pVAvt/JpeKq+deat7jhPDmZ2ykQWzZ6WUFhhCSooAfcRRdJjbhQT
 JeaMlVY/X+yWpWBaqJe8EodprACp0f68YSuKpAn3/5QBT1fK51xvY3RAf+lvf6+5GMY52g6drwU
 DMlMnVe5ObOn5AoytxvMvHGmSn0ZJMNTN97D88amKxr3FWPF1C1uNBoVI6DStNcjtI1oN8ZBHBo
 v1HICAHeXyXuRAUEsDCFIlM8jzSY7q4VrekiHyF0xtCUqd0JQA/g5wHbYjTb02vb4WTkrmis5ej
 478irmUPCf6IWUeWa67qudfw23mPYJ9+FNU6W0XsLcG31wjxGGtDuLvDyeOrltfqjLPSdRT2ZYm
 6bRbIwblsG3GSCk821AzKga3pRArlkpRDKSBi9B6SEjqo=
X-Received: by 2002:a05:690e:58b:b0:67c:2350:f9f with SMTP id
 956f58d0204a3-680bd60b7admr497309d50.45.1797515285257; Thu, 17 Dec 2026
 05:48:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203111104.3402089-1-boxzxd@gmail.com>
In-Reply-To: <20261203111104.3402089-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:47:53 +0000
X-Gm-Features: Aa3M54qx1iTxFJQ5laQf07MXAn3kBuAT1rigrQYS87AzXZYSiDqSH81BV6KVikw
Message-ID: <CAFEAcA84BcuPadFEGxBRYg_Sqgdb7U84fnL4nR5VhTP4n8YEwA@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gicv3: enforce Non-secure WI on GICD_INMIR
 and GICR_INMIR0
To: Xudong Zhang <boxzxd@gmail.com>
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
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 11:11, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> When GICD_CTLR.DS =3D=3D 0, Non-secure writes to GICD_INMIR<n> and GICR_I=
NMIR0
> cleared Secure Group 0 / Secure Group 1 NMI bits instead of treating them=
 as
> WI. Mask Non-secure writes by Group 1 Non-secure bits per Arm IHI 0069H.b
> =C2=A712.9.18 and =C2=A712.11.17.
>
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5094
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
> ---

Applied to target-arm.next, thanks.

Where your patch is a bugfix, it's helpful if you can include the
appropriate Fixes: tag(s) noting the commit where the bug was
introduced. In this case that's

Fixes: 44ed1e4b9a4d ("hw/intc/arm_gicv3: Implement GICD_INMIR")
Fixes: 7c79d98d2e4d ("hw/intc/arm_gicv3_redist: Implement GICR_INMIR0")

-- PMM

