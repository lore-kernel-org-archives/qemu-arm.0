Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B715606A33D
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BOqGmoP2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYNe2-0007v5-A6; Tue, 01 Dec 2026 08:11:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNdt-0007m8-AY
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:11:34 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNdq-0005ZK-Tl
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:11:33 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67db5e13b0cso10801488d50.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:11:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130689; cv=none;
 d=google.com; s=arc-20260327;
 b=kMpikNFtFuBdvyMDa+lrlPOukeHCTw9cyt9/L9KNq07o+YnHODDrQhIrhzjAZRbfar
 qySUXu65q1QZt+v2BGlUiIpdVGGTTc5LPHBPvmvwa8us2BoVMmZ8gPvQ+Tw+POYHcEFw
 LWL47+mfRf3iXXugcuU+8ur82KuiVY6TI/Gj43HD4c4m/KNsIbhsdPqkSlEX//JSAztm
 dH1aM0jzS5vk8zh+AeRcZFmAIAxsihd810kHaGjGRsUAc1rvN9hpE8S7XH/7vsfzNYEZ
 f83xsxagn9kyszNDX0jPdySnz46gqlfYPy+S8NvH+fSVVKzOB0ACbCzb1ykqJ3GI290z
 BxKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=XTv2M7MU8l3Xz7lY1CnhqJrVqtyt+Kst4AT7qU69Wak=;
 fh=5lW1uo4YKnrAyRkD/vqZ2JpjJy4LBl5WqOmK6oeAsh0=;
 b=HzQJUaCNItCYSJHG94STkNB8GCoiqZhY8t23NRbLux00FmcP5uAdYUROKEZuYwrf5P
 WqN15Op1jE0FeMv/6nn8qzgxirHii9uHsFGvJX67uQ0GZBEDMgyYNZIB8Ia/p/FH4BIo
 FDnC7Ib0pc1sC0U4crbW8fzvdE0nGhj3ikDt4t4+chJbdzCmk/8vsIwluh2rCdyVkDwJ
 xT84YrJMArF1b9h/fabt15MLGCU/I2XKMRjuKw8i3yK0oGXwmI96DVN18idQY/3c5T0r
 +VV2bfZpw9u3pP+9hHJ7mbUObQ+cYNKCBSPgwIXPknoiaYyr9u6hyJfvxRDSR7bN/Nnc
 i6HQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130689; x=1796735489; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XTv2M7MU8l3Xz7lY1CnhqJrVqtyt+Kst4AT7qU69Wak=;
 b=BOqGmoP2IACw/U/6PrWormpj1g4mo9PYr9RIeKZXpolS4LtQl+8Qn5BhlLChHPEea8
 hioUVIFVeC9A/jp0OnEAA5gcK84kw6TNyipJAfNY0dgJOR9S7arFfptMb5qMSpq3/Qm8
 nM1BKU2eWNgAy05VgoHwWhBIv0oP24uNDsZLFbLWz8SadsXYCRsV/MHsy8b6/WTVgIs6
 sFmAcZgBYNELBylgMQYv7FpBFZUU0ik3y3Dz6Iky9lcyKyUkZJn4rlEwEXqcZwYhDKF+
 FPyvcl20KNIyDLTj72afu1WCcbX4cwsnJrTqz1J3/3JYK7Lfb0WHX7ihaCs7N/TeQrL/
 GDOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130689; x=1796735489;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XTv2M7MU8l3Xz7lY1CnhqJrVqtyt+Kst4AT7qU69Wak=;
 b=tnh4y9GRPnjqFa/DSv2hNSNCXqnxogecTYbWFaSqOi3JWNmjckFbpcmmKTNpu+tR6X
 p4bswA9QYizqyLuW9zl4BjwfP8HneN4aCp8qJ8HZ6Ijowkp7FEeNGEfUk4LENVm7ovWM
 namBVXqdm6r9OZ9oDvtJfNF78PkDMFp1riXTgGLIlUDJ7+4ZI2mlRTvH7sd+VQbr15Dp
 3X1f0mSX93PGqb5Zmp2Ged08d76ST2U+KEmd2kqPTimx2PDmUGC+FA+rltinkhgr30DD
 ucacAxOo6n01xivHvUwoTpGDk0I4DI5wGNS9qjusFOiE4fcPkiQ9gfK8s1b83jMtNY1k
 Tmvw==
X-Forwarded-Encrypted: i=1;
 AL+hErGBqtETZLq33CbX2qW6riRG2vb7A9X2WgIZMDBGHPFzdmon4VcAaL/UDZWjnIYTzQYWiZ0hJ3FJLQ==@nongnu.org
X-Gm-Message-State: APuU4Z/j3T6qxBBNEN9JpxxbLFojbXp5MGCwro3daBbQkC6xrTsWSPP0
 bbypUmbVw/w7JAcmFJm9BYadqPPGQnsv8aBThYyXhhw29aVCwhK94wJFd0FB2E/VglnwTit85Vs
 HDo0vkIkNU6JyX1VrJ1xR+364wz2gopU=
X-Gm-Gg: AZFdTZfLpwL9pzvSkmSlFAlIO9z7RzSd6y1gbUsokXswXqvfbS28UKFHxgONpMgXZxm
 OTByDODsWVUNLIWWq+dTTIrIKIcuai+aqv9M5cY7ycBXwgjFW3w0rvWE6NqYSzvqTf0rsFFLN+P
 RaBQk5TSWT4heGIXJr6yYAmt3MLBEVMlpxXPOZnXCKtQzmDLhE9IW7kcDsUEdSouLcCmit68zLz
 Ws5Du291gYja5oD6bhfWGFsw6OlN6MpSVsH9kLYtp227TGkiUOj8FYd2LFsLpDZrG0SKPRwrImR
 v90o/njBUOHuJRFOV5t/qhpfX9Kf006QxZa/mIVJ6j4zoMGTEXxx49d3aM48qfbXqH3ibCgUozW
 1wU7GlfxGSjjjvMLKS41hJAqkGsjJdUGuvVV7SgiSA+mCz45bCZHP7fxlpbrRrdqG7rA=
X-Received: by 2002:a05:690e:438d:b0:67d:a676:262c with SMTP id
 956f58d0204a3-67df45165b1mr7804241d50.98.1796130688566; Tue, 01 Dec 2026
 05:11:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-1-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-1-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:11:17 +0800
X-Gm-Features: Aa3M54prL_ezgizBfDYlZQE451xT8zkaHFhg2Vl8EBRFD1W1wQEbTDDG4KyrtLU
Message-ID: <CAEUhbmWvnq2ac1Z4zhw4cUtiZY9mrJdfzzhHpdPHJ6YCb+rcwg@mail.gmail.com>
Subject: Re: [PATCH 1/7] hw/i2c/bcm2835_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:03=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> bcm2835_i2c_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/bcm2835_i2c.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

