Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB708606A329
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 14:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=IG/QltDi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeCHN-000488-LT; Thu, 17 Dec 2026 09:16:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCHK-00046p-5N
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:16:18 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCHI-0001TG-Dz
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:16:17 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b7d5547177so7427287b3.0
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 06:16:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797516975; cv=none;
 d=google.com; s=arc-20260327;
 b=Xx41XKIOzfPYJCIIJvEOxPyZpZwpLBathC4HEExUjFZY2LdtCn68eC+zd8Hps6xsI0
 uu+qjyft3xKiLm1qerQ4x2R/f/E2kBXhhlCdKC0yJKxilYk4dgOXnYTZ+QfQf3Jj+tbt
 owzZ4queH1XLhSCwSxJGC7iX0l2qJt7sykY6yOweoquvPbN1Z03vhSN0SnvN1X2qadAf
 k9fq5x7rT49KBgJFIjkLmn8TBh3XRKir4SXb1sPueQRBdz6Qv2pzgr83txGwUwLOY4Sk
 o9EKgyXlMOYWcj00T+OKmug5Q+tSA81r5TkpEiGY0Qfy3xtI62/Pc0lB1YZz7/RtAo2y
 c4CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=MRQp+p7A1y7AYpdOUxUq/17z7088o/Qs4vzP1+AM9io=;
 fh=TI4wlVUlscb+EoB9D5isUf30zHvtiJh1hxDx58j1Srk=;
 b=GMWo5uqsnGMWHqKrUX/DjJWZ7i9LCLFqkjL2cAhirLPEFWcvcSiOZiFXuPqKn5nCSp
 CPzT7IkUHQe37AyMvx2gGPLZfVa48n7gJmn1NS21p2+bCQdyBKXivBU/dyizTeM960Tk
 35ae+PKSjJtoY+r8zxnshnbUcOlRNpxOazY2A8MEuBLV+miUWWUa/QukheEsRTr6d2CQ
 ScFSCI38i4hRn4NAowsl4USCJhRbm6EFMjKNMCV5aHceklQEtQQEq2lCeFBoqP40rCd4
 JXkFqhPZxg6u/F0VZJrfhrmgreSgk7UHFLVUDQpnzop8Ps6dUj20XSDNPjitiqD0TLYv
 vczA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797516975; x=1798121775; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=MRQp+p7A1y7AYpdOUxUq/17z7088o/Qs4vzP1+AM9io=;
 b=IG/QltDiHD1SSrt5LIVGPwd1he2+3MrfgpFIQG90gDSCtkBgwoIqMlciko36A88pWq
 FbyUM+iApoHnoKHdRUekBE7wYK9oaWTP39jcD8UJXCpVZe2t9uShrcRbrRdRcry3dnrT
 VbmFff0FqpTjeGgvPjyo3vo012R4XjmPK1eUCAT2nmjlbCsOukzmUqjqOfzf7YfDHP8W
 rSktH1wLnCkHYCRIkLiAGmgeoAEuvwo8yWYuPL4b8f+25pJ4MVOfQxA4NE6vMRvPwj3M
 MW+M6gGtBEuLWl7FOr2g6X11CZJH+iEWeo70ikHRjum0XjXSXcgDg1PbylX1Nhj2PHvL
 2bEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797516975; x=1798121775;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MRQp+p7A1y7AYpdOUxUq/17z7088o/Qs4vzP1+AM9io=;
 b=0w7zISF+4osSI+zL85wX5E2xJPA8N6e2AnqTWFmTuNZeNxvZfEMy2LinANk8iiW68V
 thbhL2SMDXOTHFWJxuqt5hMnolXOGuYZDnrflm7wdKvOQlGmpJxPoRoOvjN9AYHuv+yv
 Se//5Pn/OwRoDk/C8dc9mWFy46k0JEHprNt0pi5UBFFWiDXAYnA+rdSC9ZgeH7sbZMAm
 1eXMGCE+A1QktDeQ+EmW2Z9klRo4/1jhslq/JVNtw4/10stcrj2u3lSujcRYFVcIqjUO
 RillyJT+zixMSfqUSfB8ZQX0IJhts87cQzwWgN7lU3ZP4SE12Hm4n7fyLWnpml1J6Z2T
 OR0w==
X-Forwarded-Encrypted: i=1;
 AL+hErEDIAgINOTgukgNezakxRfz15kB45dVO49cPOlCy6PjTqMBqJU1yBzVsyTFZEtwh7p9gl0HgXQu+Q==@nongnu.org
X-Gm-Message-State: AB4q+uFTnH/A4HluzyTZDaOElZWV76Ys2Xjvq077RS4htsUoIAS2wr/f
 NIr7313AQ9V+/bP6tem6DOmlpiIhrlYogtOddwEPPMrE2qqeuyYUJkUZKJzjeLFA1AQZJp8hmqM
 Ce7fzpFzTkn8y3FDS6ywgV9BkMkE1y8ETGgN0u66iHFqIWNOzJgaRNwTQ/w==
X-Gm-Gg: AZFdTZeI7ThCoKp2r7HuUDS+HMc9QG3cBQl1ZUb67wJ+LoxPgb7N558jlnoiHgBSxiN
 PO1Pof4+B53fntSVlBLazzgfdTp5ScftRQUxTl/ezmh4ToU/jjDQlq0SfkULZ/M6UbRbINJ+Ye8
 zwcYbVPWEGzBMm4W9T0YWZ466e9YiqfwCkQnixgRnsHWgZrvF0cFmLg2/JKBw5vf1cycEYIQ7+f
 MftVTUY16ynhc7+GmfmTcRzAIHtR9eb7tng81U40ZlMNtGZu7KpYPdOs9ymx6BI68A2QT34WkiX
 lOvkf5P8h3OsyzYYn3dvOORMHkNlY52D3kbZyUjT3JK3gSZywptTqCPTPEF5QuSlq4AS+4SILiT
 2i9sPFHm1rb00b3TbEfzWY1GSO0VmFnukPTwTb1TSpDUVyjx7xMfTmty0D+C4PREqrWJXKmycki
 y5YXHNb00K31XAWsUtqexhxQjqxwjQTzjwIAYQMdXWZA==
X-Received: by 2002:a05:690c:8013:20b0:8b5:9d99:4ced with SMTP id
 00721157ae682-8b7d8a143a3mr3710047b3.76.1797516974869; Thu, 17 Dec 2026
 06:16:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210094649.5121-1-q1969730106@gmail.com>
In-Reply-To: <20261210094649.5121-1-q1969730106@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:16:02 +0000
X-Gm-Features: Aa3M54oJ5VHQUMNV81xP8ffF-APjSM_HpQ4L2k4f-9AgMyxdryo_iJGPhy0h4n8
Message-ID: <CAFEAcA8hA+b83w1dMm9mocU2nsUc_OPeGbt8TdF3z+NshwpXfQ@mail.gmail.com>
Subject: Re: [PATCH RESEND] hw/intc/arm_gicv3_redist: Fix LPI bounds check in
 gicv3_redist_mov_lpi()
To: Wei Zhang <q1969730106@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112b.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 at 13:19, Wei Zhang <q1969730106@gmail.com> wrote:
>
> pendt_size in gicv3_redist_mov_lpi() is computed as 1ULL << (idbits + 1),
> which is already the upper bound on supported LPI INTIDs rather than a
> byte count. Dividing irq by 8 before comparing against pendt_size
> accepts out-of-range LPI IDs up to 8 * pendt_size - 1, causing ITS MOVI
> to read and modify guest memory past the source and destination LPI
> pending tables and signal out-of-range LPIs.
>
> Reject INTIDs below GICV3_LPI_INTID_START or >= pendt_size, matching
> gicv3_redist_lpi_pending().

gicv3_redist_lpi_pending() does not have any check on the intid it is passed.

> Fixes: 961b4912c133 ("hw/intc/arm_gicv3_its: Implement MOVI")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5121
> Signed-off-by: Wei Zhang <q1969730106@gmail.com>
> ---
> Note: Resending from Gmail because earlier attempts from 126.com timed
> out against nongnu.org and never reached qemu-devel/qemu-arm.
> Omitting direct maintainer Cc to avoid duplicate noise.
>
>  hw/intc/arm_gicv3_redist.c |    2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/hw/intc/arm_gicv3_redist.c b/hw/intc/arm_gicv3_redist.c
> index 90b238f..0ec5a1f 100644
> --- a/hw/intc/arm_gicv3_redist.c
> +++ b/hw/intc/arm_gicv3_redist.c
> @@ -946,7 +946,7 @@ void gicv3_redist_mov_lpi(GICv3CPUState *src, GICv3CPUState *dest, int irq)
>                   idbits);
>
>      pendt_size = 1ULL << (idbits + 1);
> -    if ((irq / 8) >= pendt_size) {
> +    if (irq < GICV3_LPI_INTID_START || (uint32_t)irq >= pendt_size) {
>          return;
>      }

The fix looks OK.

-- PMM

