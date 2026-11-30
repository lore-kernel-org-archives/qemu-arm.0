Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6873C606A68B
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fl7cU1LF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2fz-0001uE-1q; Mon, 30 Nov 2026 09:48:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2fs-0001t1-CS
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:14 -0500
Received: from mail-yx1-xb132.google.com ([2607:f8b0:4864:20::b132])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2fp-0003uM-Ve
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:11 -0500
Received: by mail-yx1-xb132.google.com with SMTP id
 956f58d0204a3-67c246c0c60so8338083d50.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:48:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050089; cv=none;
 d=google.com; s=arc-20260327;
 b=RACKR7qYq42CH755PhipX8f3EkUVk0NSGB32MWAA1pmL8WEFuSdjpIgbnBs6z+hGTZ
 S+ez2+oEqLY4xfim15HbQqzIu0ejSJuXjKUTlrn+lF9rA2vUbiMDhIIzvTxKMcIJuc91
 LsLv3DI8whPyViHzS2Dn9MtOo2pXvxiMWFF0pbPAAd5cou8wO407wK34d/xjjY2hO5E3
 07xyostbijHWgG1TyW7QWW+YO+f3/55tbuTxNose9xjQA7tovyo4fIDVhEcq+cMH1sBw
 55rn83SAkx/LNgppjimaK6sLrfaEciuZuoJ/fyk1WW+LxG8DQ4lTvDFHYzgRwWZPK8AU
 HK2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=fif2yoAh4+dIikHnRh2BAJ/baRi/lWBohqpZsrkup6o=;
 fh=NHj6oXcOUfSrzAWGjIzQjjmWZrB1VhMb4lyDylY0zvo=;
 b=n1aMUqDoJpPc4NLCgA1GQwML0fqaD1Uf30wKKJL2KEaUT1EuT8NGrVtn7E6d29dr9/
 YzIc5hUZHJf8aqRu1TVWoCHJJ44ZTiCEjndLAGu+chwH9mbqBR7XW4+RNChxJVX0Fz2M
 IYNst1yPOGRWNY2YZQp8I+UdTc8DUylPfOgeIrgth+HCGcKvusckeUw+kOYSU7RDQD0R
 VkO3NRwlGhJ+uS6uQhfHkt4M+qp4bG2muExRHIP6AnLsOq3EkkHe+7U2DI1Zw5tEDeFY
 KXV5ZCb05RW4Kzz2tMfGdw3VR3yjHJEJX9nvrFTB9/0xNVJnxrcaS1ddq4JfRturjS2b
 Hx7Q==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050089; x=1796654889; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=fif2yoAh4+dIikHnRh2BAJ/baRi/lWBohqpZsrkup6o=;
 b=Fl7cU1LFLYEYSgU5Zrn2C+B3kvIomRJKtqI8QxJVDe1LPPGD8jwKUMHe7Xmy2ExZ/E
 PdGAPhQb8pJ2qyFBy3yBn9D3sahQEeMdWZOPmR/Dc+eoKPZ2fidNMTC5J/R4L+snsLB6
 UHCr7pak7K2Vnc518mDbVBFHUOB3SVxa6r5obIQnPVo1RJf6/1XtywucyR5jPuOtM2Ob
 yUZq+blbh/NE24dBHyuLO0WTydtwSFhbXIZDzTwsNymD8jJknFS6czeHCHx00NQpqbsH
 ZH/Ev6KmwnQpp3YJ7wGSd1MHYNEULJmL+CDMLBa5O0FI7uh9ujP8MiQDpOPWGjSq2EdZ
 afCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050089; x=1796654889;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=fif2yoAh4+dIikHnRh2BAJ/baRi/lWBohqpZsrkup6o=;
 b=v+9CiV02VcktZpdB5HFdAdI/16BMt095Rb27tLb6i1qLOFJ1OljFaLE18FbOGv8QZB
 nNmiJlKuRl3o4+EFhmKH80BEUpkj7Sv+6wXHYBGT39ppI6YhX8RW1Dkc621AhNPnWuiW
 DUH2X2DpHkvnwf0W5q+kfmk+JQSD0ECc1Hpzpl3LIYPR4c/VqLl/mErBAFp1JE4r4cPP
 5dUp26/QQRkZmEMW97e6TEwz2fBFaEo/kxIiy+yv5SUlDT/MSSD7mYCgjRSz3YErRXIB
 FW39UIPPObHWHME1sAXMByiApJvRYD4TvHUHX4V4otPoSVL0ue0F1lJif96K7giy1IZc
 81GQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHdbF/QxTFZFErgmCk659hpx2+gWv1OXo2rZwK/zVLLFIbRREUIW9AJ1CC8D48m7EC/zCmkx+Nqgw==@nongnu.org
X-Gm-Message-State: APuU4Z+qRyXRd6hFqsA/t1FLLoebnj2doHFUXka9mIql4YgHRL4wYjkj
 Bfde4YMTAFp0R1AK+7PNu+dzuDkb19EA/wfAjZXJKjxYAjVNFvh2c7SpVr+UnaTo+LiNitoRgyE
 7LbF09M6qtyT4rL5LrYB/rGkO3Z8Ied8=
X-Gm-Gg: AZFdTZcWpUDQ+/RIeh8WeKwmlW9gQuMjtnBXHTl6t5ZkrmeSOuD6pQi+8XydPvyyO7K
 9kE8T0DcTQULMKStZByytxDrv45jgO5ijJyfC2dzamFwYO0mxvl+2r0d/MBTxx6XuNpYm8YAp2x
 AZmWnWus5qb/aoC+HaQM1sTRgHFjd5qMieb/6prur+7C79uSI6fhOBnem8aC0RZUoLxNvGxs7Qj
 6IH2ZZZt1TL9XBI5OGfuM+2EERHPGSG4P/kXfQJ6HTXqB1sA2DLiagnJh8WFQNkCVupa7ntRX7J
 Gxs/sqlhJmsLLzxe/TZ1mM7QbrWh2IeerSCxk5vZN3dSjedpTh2RIvUTXgYO4yZ6MMgYVqhIn8m
 GfWd2328MxPkUob3RGNhIZeDVI5Hg4/i/bkHUPOva4Ub3LupVVCMyjNYabPGTdAYIfE776SDjr0
 dFF8762fqadeR+iA==
X-Received: by 2002:a53:a38b:0:b0:67d:bbf9:11fc with SMTP id
 956f58d0204a3-67df44add93mr9312141d50.39.1796050088300; Mon, 30 Nov 2026
 06:48:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-1-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-1-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:47:56 +0800
X-Gm-Features: Aa3M54oITHZeHTOcPdTwiXr7Fxdcxyr8cUsB-3t4v9rej_6fCXmro2MayBJN-qk
Message-ID: <CAEUhbmVL8dOn3rWBRKLNkjzNf6ed+rnUtfTgj4GtDVDH5dUKaQ@mail.gmail.com>
Subject: Re: [PATCH 1/8] hw/sd/allwinner-sdhost: Convert to Resettable
 interface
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::b132;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb132.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:19=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> allwinner_sdhost_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/allwinner-sdhost.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

