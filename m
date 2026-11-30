Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF9AD606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0meyhyk2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2hD-0002sL-2o; Mon, 30 Nov 2026 09:49:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g9-0001wr-Tr
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:33 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g6-0005JU-PX
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:28 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67dabd38cdfso10708538d50.2
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:48:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050106; cv=none;
 d=google.com; s=arc-20260327;
 b=P3abmVAPPInskbE2N5JJv/9EKobCdpAt2qcE2hMqJqH8xQKIuCUzk9PuKB8cOsB1mn
 BrJ5Cp4h8M8tQCfUDd6j+1MjFz9I1k3Pvhzv/zVo+jZCG9rETBUUroEwHen7MoFlpE49
 Q5fyDkGXePvz7zIRaJ5RezMnf+sAWfiQtxMFHuxRRF2FmokAqx2/Scg0g2k27UE1d85w
 +d6ZTapFuKWRrEzkWtQ4VaMd60vT9f8joWBrdfwoWSZsZdZIby9QeZzNfqllbcnQNNGo
 Hn8NcFTdJIvzVfv3hK/JzpX79bwWUqrLq1CH+k9VgsdTL7MLcobkuSjN+92VUX/lo0Qi
 K//w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=5dyv03VxIKvNoUqlJHc9yy6LwbDhWC73pL+2O/URji8=;
 fh=YoAH+R3D6ldAVooodMgUL1snjbEKtRj7MfAmNFTs0/o=;
 b=gRJF7kKZ4lxnBIA65U1lvxDcZfbcEkzQP7CxA6NDb/Yof2zu8HBFwxEgRCzAIu8rVA
 HOkVvzW/9gTCxNYcBRJsNPt2m4y+ciBvO3JX1YXgwyGHWn/zgM20Z90HMgQIdIP6v6MI
 u4X6sJzH60FS/r5SgMDWYl7L7kPrMlhMtgylzHDmU7CZDVP1SSuIfVoTV32wenAnhFOA
 ruO2NuCpolCtKLrY0c9MPQaXWHHyMfD1TZvVUUrxXh0yWn/H4WbjL5h+KQveRjG+f7MP
 RNsNgXCvKxM6vsv9XguCPwuo/fOX2Y2SnQqsC85Tg+VPYyRQhIAxbGtCrcrEHmxsj2Ec
 gWJQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050106; x=1796654906; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5dyv03VxIKvNoUqlJHc9yy6LwbDhWC73pL+2O/URji8=;
 b=0meyhyk2GFT/q3oIZ0rEnuIhkhwNjdaUTiKanlzZynDPjI77CilppGRh46uXNtVJoh
 RfpmxzS9zg6S7gZ4Rfj3jE6qNqUnujfN2Wj9+Bzc0aUUjX/EmK1vNtd0o8Bv0E9nf6Vh
 wpcDdu1xCevL2J2XuwwhYiSPfAoPuPSuEdrm4QDFvCGoRIDXBjdXJZTRMXERRvb+Rlqe
 yJfggd1ThTw9tEn9JW56qIr/Mt10jb5KP6QnUUx2UUh/2l3nm2TYRDXOqTPnSu+oXHT6
 Tg6IH8kNaKJuEcyvLsExGNlZvpRII3uxUfVQiz4XuuU7U9AFzsnJxKo57/K5JEeK62vM
 BRBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050106; x=1796654906;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5dyv03VxIKvNoUqlJHc9yy6LwbDhWC73pL+2O/URji8=;
 b=mzNT6n/WyWoWeVWpefe0k/jH6wetzSbbEq/B/IZudZJ6kurV26hNWEE+Ke7oEDxUsL
 oqXSYe44dbx9nUkhfvVn7Irfwt9CppDJcRulDPNT3u81wTjbkH8nAlunkGThOVN5TfmU
 Ss3Zvk17jmiHWblYKovekwnb6uxqhc9ChUEPc6jxtoK0Dyi5du3Hraw4H+lO+XVFaQbx
 /vwQ5sBhyKCnDMA1r0a6FrutLlAE0QPTxrQoV6ouqQ3w9qjz844qAwmYetiAUAaHGH/A
 5Ut/eaF0jevig9B07gwQIcmYbIyFoRDVr96jEJeExKJNA3b46lMY3/tG6j98jdPqfQhi
 ID1Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGMxmy7+dWofDI4ysVtyBXgjfv32Qh/M2WiHCidC/g/tGaih2g4Sqw2Zc+KkRHaC7Aej5K9HmgqdQ==@nongnu.org
X-Gm-Message-State: APuU4Z9VEFQLEk9hjAeOCWm/ik84OsqDifQoS31nTKFGqeYZ7W5SNvc7
 KF7N4UabdbIBUHnk8D/L0PLMJ1/D9I5AnCARyK0RRAwv9hh/cnqFE4k9F0RRZgPfje75XyWWX2W
 t4kSE8uNTi56XndGMzDqraAyStjBFXgQ=
X-Gm-Gg: AZFdTZcRbwCUlXd5DrlsdJYajUulTeYazwH9z7tCvE4kDJ2ZgcVfmXxfa4ModvU37/7
 tk6ZUs3giUGjfiwOBMgJ06RmhDwsfM07YalXn9gMLcijVPbhA8IzmHkxuaRf8uYPq7WoCBBrm1z
 FofE8cIig0FC3mWHSGN/OQaRb1GFd7fY0a3cPvZUzV2HwVfXgYWm5MFfu/zqZJ3SZL64h9cEbQl
 hQmo3HTUyZKwwV+G3GElHubEuD0gGpEXGIf3/cWxgeiKYkCzv/OedI1pM1XdoB/uzHsi+bpmZx/
 UI6ot4i+ah6yY0HlMMxTBL3S3SEu6Owr4uGttg4UQIWIHGId/lHw+SGRiNfOYO3BYiYPm1pWasX
 Xgx5gAIWo3L1Ws0NaNvGkBU5ydyZMr2oNpv04fqUpXWoal/d9I/BGqR29gjJU9f8a19E=
X-Received: by 2002:a05:690e:43cc:10b0:67d:e626:cb95 with SMTP id
 956f58d0204a3-67df44650a1mr9555922d50.88.1796050105535; Mon, 30 Nov 2026
 06:48:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-5-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-5-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:14 +0800
X-Gm-Features: Aa3M54qjzD8snmqY01HP7oatlAHnscSkzulpZmWZM1n7fKSYJESDmfdzOiY4jaQ
Message-ID: <CAEUhbmU6AFunYBepBwb=f=WOftjRzAGEaNc3WFLvxigk_X-Urg@mail.gmail.com>
Subject: Re: [PATCH 5/8] hw/sd/pl181: Convert to Resettable interface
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb12f.google.com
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
> pl181_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/pl181.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

