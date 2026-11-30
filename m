Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C89606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qXcbGrg0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2gW-00027K-SQ; Mon, 30 Nov 2026 09:48:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g1-0001vB-T4
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:22 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xY2g0-0004k3-Ax
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:48:21 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-67da7d18f2fso11726711d50.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:48:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050099; cv=none;
 d=google.com; s=arc-20260327;
 b=EF6SgauDB3BCxOsTAe1A+G77LrKNZTVdfBDsjYsuWUzkQC7/p/Xe3/a7MW5U0KLUQH
 85NZSygaXdWwhN23ziRRuvVIQxYy7enu5FrzInWhzPQKFr0D4vlfa1LpHDE8b7CWchBN
 SPfYYTqzvzeZpCy0ivV8GzqKblsF0hKFd+OvofqJEZmJ1h5oYVsOIpTZrss8xpJL0ihR
 DLZj4NpogSJ9obPMbqNSCRcw/Bpbm70wUYiEu81LU4g4xLGbsoR3H9fzvROE84Sz53If
 tIz41ajc1CyrMSqrdmADSpuG2/5KDKrT/kpoMQC6dOfeRArteQxALAk8Fbt2VDGYKMx6
 KO9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=oN+TKXMLX1qWz6TWKSShEaPbX5gwbXzsGFdDF2dhFyk=;
 fh=kdNhcRc0rjd+7FIM/lQm2F+YKpfnrodYanadS1h4oa0=;
 b=IN1gM6bFu3XaXHbLSSWHSKNZCKIQRlwCbSjC6BnDNKaPYx75NeBiDvOIP889xB1FKH
 yU6vLGIVLAx/MeReD+U24wYNaHwVaRlu/w3o1feeq3ykHa9+/M+6uoFDHOpRYUXNea6/
 OzS/W4tDfIQcdZrIjs/VKHRopmJniK2waGZ8Wwj0zj3RuQ/nFNb0GsBySgLiLivcYpmu
 NkzpQ6lJXkij07xmNYD9JZG1L+ZWQwTaz71jHHr6kqp02cHThr+ZodCR/lUsC11W8EAm
 LPPNDdBxO9otry595XxDO7I0t1KD5woASR4l+EJq6OWPUWYBV8HyxJksBBA6VNkYLxge
 iTuA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796050099; x=1796654899; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oN+TKXMLX1qWz6TWKSShEaPbX5gwbXzsGFdDF2dhFyk=;
 b=qXcbGrg0hcaUM5qLG8unHB8UO+E+k1cyEepxPRVyhsCN593zosWh2Dll1rNoKhapuK
 BebnlzrORXMtixaW7w1aB5XOWEHYTvYN29VOllcA87gMYlvf2a36NxE9yt+vyLzXoIde
 5zUWRdPNzwQYKTnLhq6xE/3bAreOYA/lmdmDFuHrrU+3HIwZvQF8wpXL4vIdwrX/xhii
 b3nia2nEaczXSbeRJeagIR+0uEWMZ+vGemtdkq4wOfR8XF7R+KTAqjHGZaiQlj+zC5xJ
 tWy3BeIpb8Uv/GNed33oc5FB2uQpN+VRyY5kk/pozMVbusWVCu2uAOoauXBQepHF+ZJ6
 q2SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050099; x=1796654899;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oN+TKXMLX1qWz6TWKSShEaPbX5gwbXzsGFdDF2dhFyk=;
 b=UAnkSyU2SgTa3hrCqZLAaRhVnsWTqaK91qqm8JWzpdQKpPWAR9qwI5NdybkFjeo28R
 yPpIVEv1FtGHbyvcVPhHEvCHOYpXhWvcEobtrDo1V9AVeJQBjmNFbkHU5ea6N7iesA5e
 xgd2+2NNguODBUU3iso5qOqJpmzdPYU9oaevolaVNFbO2qZEH2DiHI3qoYQnDJWtCf0r
 JshMP8RDw0zdpje5W/YNKGe3KDHpy3gsaJtCc7Unw8J1yOtpLIEJ61Ny+AcJ3xpYTxm5
 D+WIopTeNIvUqzoxbx+m8A5VH25OpcFiKT4p+OMTl6AxEchaF/+bz6rNe5Qk+xdJ5v5w
 q0dQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHIY8in35i5oJPMhl7SpIHs5znlGvE2ZigLyhNcDvF5375l9brwp2Ebw3aBc6O0gIc5N2dV0S3pVA==@nongnu.org
X-Gm-Message-State: APuU4Z8gbfGcECxrOXCqLWtxmzhBAqiWrGdCGRvN7TgdZeo4WUXR3u2b
 w1oasa9yCX/eQDHMo8FjU04CMxgn2/qXXESMZfhjX5UosPI2L/HDJ0RXxnXIbpeFZXv+wZmlMlJ
 aEul7mre9NShxqrqop6sEmFFYLyq5u5E=
X-Gm-Gg: AZFdTZfH9s+jsSzJCKJ5Katz6SsI7+OSJgh4yWmdAP3UE3FAHS//Hprz9zT3d7yKgHN
 GbTXtiIAE26HjeHeIi/R+h3DLoiW0seGpFborbnh4COKPFdbwBkbQ6KC2LJvrTzWctjAcmCR/+m
 VVHIjtj3vD7MA+6xgbZwLn33zHEuElSnVX2GLJw434OXYN34gLtg8AElokFWKuTz6d3LETa/uZi
 toCrCxyXcLvF6/RopvAYSl1uzK12z62XIBP+bXuSIgcVQQR7ShClkQfdHjoX/He0Zr3XSAXuMRK
 DYDvjnd+xMMvImBO4DAMsu43sJCuCuD0vHbkwU/d6FQt+Su488wD6oGkkIunBguvc1gM13TiP2t
 s1BKei4R/zj825LstEZVUPgTaMlSlWKK5JwU/2gcjRPyI+rgRMSCn2vLJ5xtJ92kDqrU=
X-Received: by 2002:a05:690e:450e:10b0:67d:bd80:3dcf with SMTP id
 956f58d0204a3-67dec46cec3mr9045438d50.27.1796050098917; Mon, 30 Nov 2026
 06:48:18 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
 <20261130-sd-resettable-v1-3-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-3-363b45b4769d@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Mon, 30 Nov 2026 22:48:06 +0800
X-Gm-Features: Aa3M54rHc0a15PL40dYVXeQztacuA_qJFShUA6HY0WxXJJ5WeWLrGWkwjPomrg8
Message-ID: <CAEUhbmUMgN9+SSKCHH2RZcmP0nf1ZQpbzpFmGc-1+zBExF8eJw@mail.gmail.com>
Subject: Re: [PATCH 3/8] hw/sd/cadence_sdhci: Convert to Resettable interface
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb135.google.com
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
> cadence_sdhci_reset_hold().
>
> Extract the reset logic into cadence_sdhci_do_reset() so the MMIO
> software reset path does not invoke the Resettable phase handler
> directly.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/sd/cadence_sdhci.c | 14 +++++++++-----
>  1 file changed, 9 insertions(+), 5 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

