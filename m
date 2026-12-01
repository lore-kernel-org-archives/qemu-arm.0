Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C8C606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:49:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EuKvywSK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYOEe-0006oB-8c; Tue, 01 Dec 2026 08:49:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYODh-00062i-Gx
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:48:38 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYODg-0006hj-1q
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:48:33 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67da564d9f2so15231758d50.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:48:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132911; cv=none;
 d=google.com; s=arc-20260327;
 b=OiBzWOV6iefZoVXd7IgrrV341dKQXXocKutB6wOKIjVuGlWvmAEmJuX5bMeDo0YCHX
 nuBuzkDZY9W1V7ViI1F1UqBoveQqvRCNPtp/hNUh4a7DXmHQa/C3BMuVG1pvkDOiehLt
 v8XhEbXo5eFOxxuRKqAYyHqw1HVJi9yLZ0d6FnbajsT4A47r6hqToxstuWxyz1WzbDSI
 sLRHsOMbgsfMI9AajJU7YaBYmrCIEjNWK7ur0ZAoOQeuWvgjcou1n0D+Qq7zr5zoxjZe
 8uxGNlqF1PhycBR0mLOUG4uvuhZWqoBt+TsOFzNFBOOvXogeyHz+W9InFsNioueIrRe5
 PDeA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=i6ra6tuGUQ4ZsHYmU0FHoDy6lxhVBK7A185/JetFMHE=;
 fh=Lyhwx1GJXgYDPJRMR73xSN+axszZg4b6fDd8oiwvJZ0=;
 b=BDy8iJwFkrZgTxhAbwsLhcSb+B35fN/s5yPJkqvx+jzsPLhIHJWZPtz9uAU6ScEyLU
 XO4CgxHzlrGNFCWsJvENpAj5lIn1H6axJ4MRHQRFN8titfwT5Pz1uuJyaHfm4Yo6q/kD
 +8CGnDPqPjU2ujzQyrJOisw0Ol1H5AwFaMVzLL8RaRbspQo4OCu8NJwuyMOaKuyO1neV
 0i/E+mEjpzrQxz+rtat77R/fVQXg2zqfscDHJYByg1yPgjHR+1UWxH0cZbAYkfSSzZrt
 +D538OfBbACQxU+AB6S8b5jjieE1yOPPZWc9/I6NwW0I6LM9ntq7Kwn1epeqWKTxHv/Y
 OYEQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132911; x=1796737711; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=i6ra6tuGUQ4ZsHYmU0FHoDy6lxhVBK7A185/JetFMHE=;
 b=EuKvywSKDJ+8ymGWm4St/klr3fjij/rYKfMrld3ZLjIrSsnE6/FRfybQS3/XJHhHif
 GBBn5JmPH88EqEWNz6bq5lWqWj++9Go7zl3w2/PGnkAtxQPkggPwqbzYh0go9ZyEmoA0
 vIwxVKACLSihejQkJ9QpPtZ8AOpCfzqsqhHxaf5JZjiUBaB6l7++4gsqmgNHSFqFiZET
 kC2K9XXJMANlMvu+y/lHIzzYBWoBNpdYjHDLXSuv5VscWgPsX6gT/hbOSyTG66DDABOq
 DwNXwDf9YfMVLUwbqYq9a6N7c0m6r6tcngWnBa+hYz1RnPdz091d8CdFR3as7DmFhEIo
 HvrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132911; x=1796737711;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=i6ra6tuGUQ4ZsHYmU0FHoDy6lxhVBK7A185/JetFMHE=;
 b=HSCvaLjbah6it5KFBfRimi4qBknBy7IEKPnDWa0jNPg4ktirhXrsP3OQtOM2mzyqGN
 aqevjmy5a+M/cK2YwkJwebI9Npte7spxodrlU+4fWD1yy9CPYfrkf02n0GM2zElsAJDT
 3gu8yXvUSf9EDY/e4XBUMAt1oxhTSBGxLnE/c8cB712H4bW1Mq+Wp0HjIV1iDwOLD8Dl
 jBp3f+TIFQZJ3FAH0c6lFfWLAOdxAnsveKqzfWluhtI4awtd02+yng8Vc+jjDoXH3H4T
 mLfEVwRlSqd199thSEXsMxadV71Y+g7bh1cQvWqs6ftDZey5Ol+PIr3QBZdvhgtIVbJg
 D1OQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEDY+2PxMVuktDd5o6Lg9eriVhyVrnNF2boPv818khM5yn9bF690afhQ4wpbpUTFSXgUUPi3HF3NA==@nongnu.org
X-Gm-Message-State: APuU4Z/Vl/YnuC3bAOp0AFtcovGVzxb76HtdY7lGyImFONJ0w50HkcSD
 JHdoeclJLUjDK+C9UWmEaWkgARX34nSc57LFwlOBU6zMLybMkMXxh2rKo8rYa7+I8nVdjLXDSDw
 DHsKlupxabMdungsHYY01vNM0aOUWcfY=
X-Gm-Gg: AZFdTZdhsIU3OyAkO/LlKhybnkK/QZ0imdFpg7dHNYyvGwXVSWq/axu+t4jAbdC6puN
 wBYT/OFPjLugOYZIOJSLOeDpCR8mUnOyOejbNZ45KbRw4GYYvB8W4akhno3jMihr3QQafZhXHnD
 W64MXVPtBMFB0vz1wXBDDVeAV1n9dFxSQisV1gZzLTwNzXTcPprbSnuez/PzjLPyHKCKaIDKF4e
 UhanrZjqvb4nsJCHkySGfxkl+VL/e8sZW98SwUB8+qPMLFWTmpQFZ8AeSUgSCCHgj9ouhbuXzAu
 xY60rFfh0QvlFJ371LcN3uNtyATTBukAwlrAxd5q8ENxzcz1Fa1URLVLAlXMz3WgP75p9M1yveq
 +6BY9aviw7ZgfW7BaUWtOTGqT0q2IWWq9VxeZjduG8VP4rLru5jgQ08DIIueoJsPOOukf
X-Received: by 2002:a05:690e:12c6:b0:67d:b4d7:6351 with SMTP id
 956f58d0204a3-67df44b86fbmr17777116d50.95.1796132910979; Tue, 01 Dec 2026
 05:48:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-4-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-4-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:48:19 +0800
X-Gm-Features: Aa3M54pASNu5I2PnZNa9C6QQJEvvAgAh-LqsI6K7D9McFQYEkJqc8j5h6OA0jCQ
Message-ID: <CAEUhbmXcHvsVqusgmaps90MMQy-9GpbK+UoZu-WDSpU_AP4u+Q@mail.gmail.com>
Subject: Re: [PATCH 04/11] hw/usb/hcd-ohci-pci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12f.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:09=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> usb_ohci_reset_pci_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-ohci-pci.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

