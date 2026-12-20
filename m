Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF91A606A31A
	for <qemu-arm@archiver.kernel.org>; Sun, 20 Dec 2026 11:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pYjol9uq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfFUW-0005Ux-JY; Sun, 20 Dec 2026 06:54:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfFUT-0005PD-U3
 for qemu-arm@nongnu.org; Sun, 20 Dec 2026 06:54:14 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xfFUQ-0006TJ-5Z
 for qemu-arm@nongnu.org; Sun, 20 Dec 2026 06:54:13 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-680bbcc9b6dso2553848d50.2
 for <qemu-arm@nongnu.org>; Sun, 20 Dec 2026 03:54:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797767647; cv=none;
 d=google.com; s=arc-20260327;
 b=r3L3bkOnI7ULAKPm8VHVm6TKnpFbnkkSXZocCR+9Ai5md2djAhh/GrsYU2w5xp41/I
 SAuixNjvyHkNgwiGfaNOtp6mv4U1ASLf2wObm+YGzYPtJ3+Om1ahPyyqohHbWSCRCjST
 dV0gtNsqBiFmq1wwRccK5QVwG+LEv/EGwmngjil6HXi3r2zWjUfSdw+xTcv65n3eP6eX
 5yEc6XXOugrffLXdWxRBsBZBrSKUmboZDN3Hpsuo7sJBjhQXvXT+yxUWhjniU1BqOuSe
 zTrOs3YxXAbJnb/nxWQO6qOjRiZC564E+GBSFfsuylkHCqygDMsRHom6h4pWUAX0gg7C
 HfuA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Mm0p4ljhtlIAfdO1GEQkNdPQw2aKdoYgEv5AHRvO/FE=;
 fh=oAd66VRueAWBMzqHKmC5YVqnwj8FkjBSXGeTTdV3R8k=;
 b=sTFuO0UOHxyhDpo3S28tD33UPlzjw5sBgT9MO9egAMupVE1x/09ryoT6B4yvGGkAWw
 vIqYIZI3LkU0rG6NrgYT3aENBh5Tk9awzwLM3cenY3N/DzUHG7AVWIoG/Pg9ZbM6L4+n
 JNK+JpYYyBrJG9uz0/3ictuF53pN36Y8uRWKgHywOHkHs2W7rfiopiYXB5nYaqF61tJc
 uTavFdus7ATM7uK4vtgO5P7O5CxToSDkewixmnnPBiX72FqSQypfadZWA/5IzvoeSXtP
 sp5RsuBCPVhY8K/tmBv6no3pK6wPzpZf+RptNEGLsfSszNQ90PkJKcNjqHcZQJgaZjA2
 pRwg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797767647; x=1798372447; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Mm0p4ljhtlIAfdO1GEQkNdPQw2aKdoYgEv5AHRvO/FE=;
 b=pYjol9uqkTpEOL4ial22KAD9XXkLZsqY3dTMvkp+OQbQde1EMewWOt2w045dHuy5kS
 d/Ru1sxvtMRKcJQPYRhcJJN7wFeS1tRGnWyY5gM+G6mw49bFYnMVV20c6rbAH6d9rYWv
 OeoTujD7DwqGsj9f6BkosyfXO5XuMfXQ5HdIWKWNCqU33J/hVAyS1JC0h+HQSD2vHHry
 8CElT6DwDnw9A2nM59lBUd2KeBr23JBXYVu1PSnG4hz/k1KMTi3ubC1Y5CHdvow3bsnA
 fvffOU+qKwj47top8XM4mPvVxrjul7nzFAj+wnKAovSRuYExu0gnB5yecTbx0iwbwcYR
 uHjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797767647; x=1798372447;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Mm0p4ljhtlIAfdO1GEQkNdPQw2aKdoYgEv5AHRvO/FE=;
 b=XVpcWNojrf1J5I+i+gHTPsxoRsZbbMNpO58rqwDqzMtcTPhbl3LUjdGTR7UljVLDi9
 jt+nHqNDaJxP8lEoslIhyOvMncYl19NON+4d4RVEWBU/EheJM4raj0rWWpiIBa4CfJfQ
 GnylteThEx8h4jN6T/NvU9GP56c7Y+mDvQKdg9Vi5QANUbeyUtKu6EdXfnOwELE27e52
 DTcGBTWGJFfIWjEJrw7cQz44mDPlbH4Bo0lSUTU+Tir27Dz0bCv4kFoc7vfCKDMDapN/
 tczpfon1PU83R03yhHGH81wXe8oYKBlS2DA7pxY1F3ePY42lr6zOZ3rszddVZI1265rW
 0oQw==
X-Forwarded-Encrypted: i=1;
 AL+hErHGvj0YBS8lHLdIEDnc1mbonYl+5lS7c/rpM6H5yPMGuJhD7+96YQ5exFXsf1Cyuo/greQQcj3HuQ==@nongnu.org
X-Gm-Message-State: AB4q+uH6YIwzxRn2IQhWkV99PiHTJWCqUBA2b21DtKeCG+G6Q/IsXHIc
 E8/jVx7z+SDO+xz3CgQVDUVYc3CcZqRHkgwjqOn363aSMPmOwCiJYA1h1MjAquRw8FkFCpxHI83
 EklzeUeHufHigaDce3ZQCczhbBpoBstkxIOt9aTu0aA==
X-Gm-Gg: AZFdTZfyjjLnomYJow/qXW0jadgif5BV5TZO9KNF6AKY17oPkOtG5CDUH5RGIIIumEn
 2r6/tBqSQPunph/Z1oL9Wh5sQRF6d9mY00LgZYyDYfzqnfQ1Sqz5X6MBvZG7w8VTwSmO1eSnf1s
 ktQ5+y/Q+dTXv6KnUXbyLqi1inIpoEjBc+w/UqaoqiN4LWQZF14caJ8WQxmcXTBq3o0BMGl2GkT
 aviyOQJI9/k3x8pW9Qd08xGt2W47IzcMxRG3tWS62oLAY3rvONP9Dgp0PzCahO3K8XRrpUEPGG0
 IHXcaCvJniECUjO0zzHo51aQLi/zAvbUQD5hf1B4AUAp/vqY0oQr5+BCpR+aPSp53yxPWDy4Rf6
 aQ/UWtc6VOOp5G5RtX7Mh31yC5X94/KdFbAGWRQUKMmn0dK+stdS479TKW8vqNsYuQjjvkWpdcY
 vYSnVCLEVSkiMX2MTjDQgYsTYvDq7CR1pcYgfazWaak6Y=
X-Received: by 2002:a05:690e:1289:b0:680:3741:9731 with SMTP id
 956f58d0204a3-681da608fbbmr1279493d50.48.1797767647146; Sun, 20 Dec 2026
 03:54:07 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203174507.165714-1-boxzxd@gmail.com>
 <3fe2e1c9-a0e4-4336-834f-8590255f518d@tls.msk.ru>
In-Reply-To: <3fe2e1c9-a0e4-4336-834f-8590255f518d@tls.msk.ru>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Sun, 20 Dec 2026 11:53:55 +0000
X-Gm-Features: Aa3M54rbFAvi2qrPbdn3VsKyAf0LppxgasSpPokGvQjpQFiIO2h2PsjauF3eeFs
Message-ID: <CAFEAcA_xLCMFpuxzV7=5_=h47ZM7MFuSyPCBA=mbOD_aqHqZoQ@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure
 GICR_WAKER accesses when DS=0
To: Michael Tokarev <mjt@tls.msk.ru>
Cc: Xudong Zhang <boxzxd@gmail.com>, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 QEMU Stable <qemu-stable@nongnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb135.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, 19 Dec 2026 at 21:47, Michael Tokarev <mjt@tls.msk.ru> wrote:
>
> On 12/3/26 20:45, Xudong Zhang wrote:
> > Guard `GICR_WAKER` reads and writes in `hw/intc/arm_gicv3_redist.c` so
> > Non-secure accesses are RAZ/WI when `GICD_CTLR.DS =3D=3D 0`, as require=
d by Arm
> > IHI 0069B =C2=A78.11.26 (Arm IHI 0069H.b =C2=A712.11.42).
> >
> > Reproducer: https://gist.github.com/canxin121/dfd77677accc15c852d8e8a69=
c03919c
> > Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5098
> > Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
>
> Is this qemu-stable material or "don't bother" one?
>
> Picking up for the stable series, please let me know if
> I shoudln't.

It's a bug fix but it's fixing up a niche corner of the spec
that guest code shouldn't be trying to do. Fine for stable,
also fine to not bother picking up.

-- PMM

