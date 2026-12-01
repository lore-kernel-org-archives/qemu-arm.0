Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1B4B606A325
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:14:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aYMItUI8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYNga-0004g2-64; Tue, 01 Dec 2026 08:14:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfz-0003FV-11
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:13:45 -0500
Received: from mail-yx1-xb134.google.com ([2607:f8b0:4864:20::b134])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNfv-0000LZ-KG
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:13:42 -0500
Received: by mail-yx1-xb134.google.com with SMTP id
 956f58d0204a3-67db6d4054eso13055702d50.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:13:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130818; cv=none;
 d=google.com; s=arc-20260327;
 b=U2rUDY3I9R/2urRNvrkY75/nKyByXlhCu9I+WxSmnjrc6iIQys0VNSfsyIjavHcGqe
 xHlpOL/CcAQLWKwx2z9HS4J/v7/JTx/0ptqv1ZtzE6oyKI7LFX6GCXx8y9BMYp0UR6GX
 LDJdg4M8OUDxW/usIk3NFRZghevtHrN/05doKmudQW3aFI1p/v2KI1xVgVunVvHtEF3i
 LKy8Q2PPID4dW+D5A32EuOx7PsxL285syx9960/Z9/PtHowVvyHLFW/gZVxRgvBnqzdA
 58se5xce8SUsXI+j34VB3zYN3OYzp8VPxQoRFlU+K/6Hy575qz33n7oKk7Q5G/IdjgQG
 A1CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=wKm4i4bJuUMNx6KlBV/1AlTTxSwSmRuCxpzyXQmysuc=;
 fh=KQwldYG7D/PqgS6Qb4P6ac1oqE9O9lpt9jTC8pVXTU8=;
 b=aRq38JlDlT+c/Tkm/Iv2gxkCrtot2fytgK5WtqL25IxaVnKyzGCOVQjJtRtRGyiccS
 LiahuddLN85crjLxyOMTfNwnrZqH12Auuky+GZRW1ce9nYfeG3r892O0nCDZCDBQK9Yc
 FZMSrNVZDmIJZB8nbBB/+04TIHUjH0sVcowhz3DzurdfxdOibpVN3ExBkxTr2yG1LHpl
 8xvnIqCDvATEJFtL0lbdKzVo0PNouTKFD05UBf5VQ3dfHGcH/3o5mmLNAJ7ivwLQFbDS
 k/N0d2DUVcnLSnGyRID2WZWqxlGMKHNN6Vj+cLX62cYTtCJV1iY+FC5OlAVlVeNCPQ0B
 NwHg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130818; x=1796735618; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wKm4i4bJuUMNx6KlBV/1AlTTxSwSmRuCxpzyXQmysuc=;
 b=aYMItUI8dodd9k9ZZyA+fxBra7AK2siYcld+Nt8AMsaI/7BldhurLqtnoEijPk7kr/
 hsIck/zYRxeT4JnLFjdzD2PZD0ZxqDsQdMYhi+atMeCVgv6hefiSdQsKVuIwBNT+9Fdi
 NSIIqTX0k8pOPfF+4od97uFtsnyHJ6DVsqEwt5n8Pyu7T3HzrYgE8AE95riduIa85ngI
 NQ0kXZfUMPzLoIrso4JC368pWcRB9Hsm5FwpB66Im/9t7YiiBSBv/Bd0w+JmYQdhrGTH
 0QOWe5mFjHXoXEMXf/b6F4aEsAM7+yzaM615XiqjanckwJaN9QbeLK68ZD84HCSJewyd
 QyhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130818; x=1796735618;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=wKm4i4bJuUMNx6KlBV/1AlTTxSwSmRuCxpzyXQmysuc=;
 b=jZaaQESLF7FflFc1SJ+TQDJu46eqONwvhcP6/RO/ZNgiDlE87JzgyiSAMzDOnTqU6J
 bhOOuH+up+GgX2ny5QUjv78IzdEhz4gECiAcffs1md+w4KNlW8mZEhFDRcKzLxwQIEtM
 AkJxGx2Kw83dCM6eEs9ttVS517H185yTfPzXc9pu9lDErVL1mZeG0hK32ajgpmgsOwSI
 3odpAufwz7moFlfrzkEhJ0B/wNWnUI0JONzNObCr8uvN94hWUhwc/90WUDqhNWob558U
 KrmjqNnbj+7i5Woxh73j+SvIj8Kr7RUXw3fARCIJNerTSFYcAxx+IDsrxrG/9zJeCpg3
 uU0g==
X-Forwarded-Encrypted: i=1;
 AL+hErERNetFRVPrHKJhlRLx/4OQk9HSp/VXWtnDvXQBAvGpxWM95pfk5UDOWwNC4H3z4kAa7fv3+aAdVw==@nongnu.org
X-Gm-Message-State: APuU4Z+kUwPhsz44lnrXwRrzBl8qOqQZxvwLPsOqiX093pmZ/5XrFVgP
 wwsqqPiGZVmXDttpLN5wxgRN5zgBtgVJ52N0oV/6+/V9TFw7qRcS52ezbWZDwiBNv+beThHHHJj
 8SgYa2jEekfJfFaFdNvsDE3GSa+sLt6U=
X-Gm-Gg: AZFdTZcG4R2r6GveZ81On+NnAANAEV1lPIrdUTmVZFVGp9BxiOkKE2gd0PNmbi6VVL7
 wKb6cZlNonTRvRGBSPR7P+ILtJwEdpb8jp9qbr2d9xsfxuIgGAfoFJmoCgs9CLGsWAByHX4uL1S
 OyIZrta/7226MoJsoQASneFWNwusfLXuBBsuKlZGBkU3hmzkEh2g0L9J8TZ0WxU6hGa21wUiL0c
 xOZBWpkF6y0PaYYTZ+jYRBLuOeezEUFzfcz4s1cb0aUSf/hXAwpanpoJxHIE//8THPdVgHsGuXM
 VeeszDXtYZlbx0NqvWXFPmPJwk0/rAGqmJ/TfQCY0uEBsiv8SzrsQIz9qBExClWHDZmb4XyjsNB
 MD8PmTuyV4p+QTBibVNzfngRgThUbKm8qot9XV7KegIrKUSKGFByYORf30VIR2l0iAX4=
X-Received: by 2002:a05:690e:4006:b0:67d:b262:92f8 with SMTP id
 956f58d0204a3-67df43fb39dmr17428816d50.46.1796130817816; Tue, 01 Dec 2026
 05:13:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-7-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-7-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:13:27 +0800
X-Gm-Features: Aa3M54oBYRTAOS7plnHEBahWUSbXPGv-gdmEs-J4kxnJexkBQkK7HtYw-uQutdI
Message-ID: <CAEUhbmW0KyjZX_+0YY1wEqJP4NQR8qPohSfAMNGrBcovgntXFA@mail.gmail.com>
Subject: Re: [PATCH 7/7] hw/i2c/ppc4xx_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b134;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb134.google.com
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

On Mon, Nov 30, 2026 at 10:04=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> ppc4xx_i2c_reset_hold().
>
> Move the reset logic into ppc4xx_i2c_do_reset() so the soft-reset bit
> handler does not invoke the Resettable phase handler directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/ppc4xx_i2c.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

