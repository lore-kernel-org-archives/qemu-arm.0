Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAACF606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:49:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rtBYUQI3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2gf-0002Bp-G0; Mon, 30 Nov 2026 09:49:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gN-00022M-2e
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:45 -0500
Received: from mail-yx1-xb136.google.com ([2607:f8b0:4864:20::b136])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2gK-0006UI-NC
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:42 -0500
Received: by mail-yx1-xb136.google.com with SMTP id
 956f58d0204a3-675617e81f9so12163017d50.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:48:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050119; cv=none;
 d=google.com; s=arc-20260327;
 b=DYgGpDTNceFDZRSj4Rh9uJd80hbowffFnCWKE3X5Cub0AJc+iawiF6na+UGNzkZSEo
 y0nNdGW3/rNtucPC+5W9Q9rtZLZxBDKeMPVKocHwLq89U0j1+vMu97FevsLdEzojptin
 7RICYTiUClGuNsoSgP4syposjy5KX0rAPAlmgRHi0OCOjGnRsB3O350tUtvijm9xmc4m
 5F9cnj/hm28hF9dBDwebvv4qt08F+sMSchqjNJZWH5cwiLubZ4DV44ZDq0zFW1yWgGcY
 GcNSPuOp5cP6hyDY0rUFliSdwoFB/8+RSHCAaeEAo6VIPinXUA1OrNO4LzcanRvLWwkz
 MdYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=LapLcVm8ju6TEuny+rjYUtXBrBwtYRIa+7G6p+M+LDM=;
 fh=aHee4Qm6aiMSZ6qm8R8WDyRbmivvyw09mhLaA0aXxoY=;
 b=nFhDSscu5U1T5JE/vqkLEIS9k6kLAyIFSrZX8qqgyXtyalJSC92DMLfnbFcbNNH6Fr
 Pe8LZGyEwNI10o9fBoKFTGN6ddT6zfqr7KfkhkyhbUu0FhZFa6ufCduzUbyFu+PsUTNo
 9736o956cdpY0ugMHF6fXMerlAU+vxn0KsKhMXz7/ALUXxkJ61/S2QN6DRlMknEgMwrj
 EouxmQVGmR3CY5TWgmLmqSX27ley5cbCgJglWKkWeXy78LfGHyvf62idAV82HRjdACbB
 o3hnZrhFA3p2UrU6CPaOjwlCdSunD5PyNPfMpJbIW8vOiX65SOHC593VrRLO1Op9LGQn
 LZGQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050119; x=1796654919; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LapLcVm8ju6TEuny+rjYUtXBrBwtYRIa+7G6p+M+LDM=;
 b=rtBYUQI3pbVi+uwcp/8LJY+oscPmEJSqryvTOWkUhLEqGE2E7UK9woptcLPGW4ofKL
 L04ZEt3wng9cwXXyXh74ygA3spq0X5V2YJBWIK0tO5bBJ3LrHcFaXA24BhPnnuWoBhRN
 e0uEfzGxR2btYZ+8O3rMBqnaUvqOxR8X++1VcMo+f643SugdQOnqU39YqWt093sxtTwS
 jQQRlpNn7w13108zGQJfXPGFZmyaFK96SlPIeVO+nv1pvi6B7a6+OUJUsKAIZevutiCK
 rGl9Aotp+snwjQnQeeTN8FA2vRmvIbpt8KQcvnILFOMpxbCwzfNjhXIu7wrvOhuBOeHS
 m6KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050119; x=1796654919;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LapLcVm8ju6TEuny+rjYUtXBrBwtYRIa+7G6p+M+LDM=;
 b=AfI8PCg/HbDaxHIuGFUlmd/39kCapkzH/l2KrNbkq8/ifHGwXVqScK41ujLLVgi0bb
 gQudgT9JL4yj29ZYORF3MMOSWoLjN425NGXSw/WrrAZ+1r6LMhJxkoO/ILLs4CL549mw
 qEb/1dpYhPdRNxk5pFXzLtC2jL+GISuyHqsWnDqZEIZMMAIwvudXIwZRaArJTDQ/OCYB
 WPiZHqBP2EGDp1STh67yzw5383jd2OcWO8kJscuaiMJ9De0lhpXosBrM5oHHHLPerk0J
 AoWhX6w4TTvaIfLDJJppFmqJRG52yKv7B7wGHARnpmhJ+lP/QeWXqF1oElaAZ8E1ATES
 7zww==
X-Forwarded-Encrypted: i=1;
 AL+hErGvUGnNPVFtqUukepAdMROJ0ESzJnUi2AV8thsmYCOJRH66nespR4pf96Dgo0ObdA7yC5ubdgS81g==@nongnu.org
X-Gm-Message-State: APuU4Z//Q0PUHPmlC3nDk5e45iEQAsC/rhgRnm+15sM0ZpfwiyuRevD2
 ZcKfUkwbW5RVVFR8Uay75rOgjsmwHUxNUndXtzjcquK0Qy7hgGN12SNd11VUC365MIUqA+N/T3n
 ja9nRWdfzgBblEQKhW9qPnBdetA9dzqE=
X-Gm-Gg: AZFdTZcKexa5Lykkhimu6RZIY4rg7Vys0BypXZI/h6Arck7FOp9I999fgNxrYDArlkB
 83ESgahw4liR/yAIK7wcA2P4AEsf2uOSEPJ6jk8RINiy16IidMIvB70te4W8TSJ7G5OBe/no8He
 D+l7NK/je85xIoyPuu24aQY7rC6tTtz3P+kffP/evzOXplagPCvUvxj9Z7r6ZVaU5eJ4AFnNWlq
 ch3KSRWAKuCZz1T+gMXoAPaljV3lpV7YiKJXDv0VPzXVPW7KgXEUy0gzry2KUXS1daViFFpSapE
 /bAyPm1LhBpfyf5eYQRWYvpfxu2kgLlmD57HeyzAnAlUd090HEeulteyAB9B9gwPcsn+rb3MuNG
 ZrZzbzyJGfkCCChZT3b8R/ouhJXX/BymvO+FCJwQbQWeXhsPMQKGcG5FjFHd9/lDvDbk=
X-Received: by 2002:a05:690e:43cc:10b0:67d:e626:cb95 with SMTP id
 956f58d0204a3-67df44650a1mr9556261d50.88.1796050119088; Mon, 30 Nov 2026
 06:48:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-8-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-8-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:27 +0800
X-Gm-Features: Aa3M54qnsN3-zOGCxjkAscOmHYOTsKjutBOKpNFhXJrFRZxOSj2Rwy-D4_YN8ao
Message-ID: <CAEUhbmUB-H=qGgOynwQr6QxPPHq6EJTFGv7wXDLYSs8o7X2nGw@mail.gmail.com>
Subject: Re: [PATCH 8/8] hw/sd/ssi-sd: Convert to Resettable interface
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::b136;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb136.google.com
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

On Mon, Nov 30, 2026 at 10:19=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> ssi_sd_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/ssi-sd.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

