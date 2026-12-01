Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A928B606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:50:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LayqQyNl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYOFd-0001Yl-L8; Tue, 01 Dec 2026 08:50:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOFb-0001YR-O9
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:50:31 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOFX-0007I7-Rk
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:50:30 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67db35e7953so11764210d50.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:50:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796133027; cv=none;
 d=google.com; s=arc-20260327;
 b=gW1Q4mbR0zMsBFW1Zp9/TZRTEQvqo2YNdk4cv6PLN5QaWXKyH9RM+6TiU10LqL1P63
 yoYq/XWFNvlZJYuxayEyHkW6//m4byadTreqex2rYrWXxkDcy+pcHmA0O8dGVmhqaCac
 NGP43tp5LiqWIFp6YwXtcbXzkXzkLQiz9qRKpfCnp6khiGAYY/4wLl3vKFABycOmuqZ0
 g0BlyUIrCc1LcQK/LjGl2t+VaAEfXsFkpnSh6CLb5u1xiCm7HPQ45aSfvSRzRgRzRC3X
 tddaL3Z8xwKvvX77NpcFENUZQmXZxfE4dyzRj1qnwbmJcDuDhGHKlzpICdPMfRKwIboc
 b6jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=oJHvS7X1gnpgTSAA85/H2gOS/mldI7d0ARH3F1MCS/o=;
 fh=eeMYbsE0J+iz7IBsK27emWSyatR22II2JdWkwfGU2D4=;
 b=VyJZD7XIa6mKcw7XAsOTZtxk9H9e/O7HVmxlgc+qRIj5bRCQIEGwLIifAqKLdT5HKI
 L2eMcLY7Y+vURrY3co2Sk1hkyttM61dbAEqm3UmMFbs3PnSplNDfG7cNY+qLPyv75Fy9
 j0AqY05LMocbOshS+EeemqN+aU//AE9OewQTjyMf5D55AxNEsyMci9sCX6qJfYU+knHk
 BfD5BPNLxB1PfHR4rWjMhKADxFxQ1fohniy1BJPeE3LQg81D40Rsp0lQXgydRM5+7Ejl
 0zqp0fXgSgZG2DmbKNmEOdjjNepM7R3oTJURqT/7XDnGLkCkx7mluInsu/dGPLkQHtAw
 X2hQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796133027; x=1796737827; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=oJHvS7X1gnpgTSAA85/H2gOS/mldI7d0ARH3F1MCS/o=;
 b=LayqQyNl4oYrBacZHpujwY7JLcf/oqBIaxXOfL7dyTvdvAVTJ5e4BVvdd9UJBHMCOB
 b6xBdE8EBvSdJJy8liRycscDuz6Tt25pVWBLWMrvnupsafy4RKEtB2SmDGhtBDVg06IG
 Iw2akYxBaNWfo4nGPciI3nGUSySta+v+fXP3yY7TFzLkZNkPrUf25cDJ6Zz/oV5zuJ8k
 JxCeBw0w6PjiwLLYY3hZCw39zLGGPvn8Jor0SKbpnXLPEYzEPCBZJr9huXG2oBWmznE0
 Ccr1MJNShde3Ym5VC1QVo7BcZpPR4l7VM5BHPIjsRJAL2+fFBa1esxqQkb9qXYKs/MGq
 uMHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796133027; x=1796737827;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oJHvS7X1gnpgTSAA85/H2gOS/mldI7d0ARH3F1MCS/o=;
 b=HZsBEKabrYgRKNyd7HhqhqOkSSZnrByU/4Jpsq0QOv1z7jnrY6pMCdykfbJlUJCdTP
 C3IV8WRl/83+wtjZvWzx2RyjmEdZZbTYuk0qxkEIe1/vFwJo4Ed+GDvu3NK1oHw32SLz
 b89+k33wDcTMH51eVTdkfhqnWDZKiu5CUBwZrjen8pmoNulszaze5iwnYl7Q15+EmpOV
 TwgqJDkNWoKaSGDqECZ9JAOlB++bdUCzD+T31+VDfDkHceBIUw0TRF5iUW4SUBZ/2wWE
 iJjW8diQ2pF/alSOMgjQCHR55+UIrTssGR+R3UqJ0BniBaNrzJUoEmnNNlM4nyzDUYI4
 FyuA==
X-Forwarded-Encrypted: i=1;
 AL+hErEu2OcfAQXdhVcyHHLeH/lJf2Tw6qMxIL8lsHnpAoqWhx9F9p5+ONIuYTBmvglGqLRKaAAiSVsklA==@nongnu.org
X-Gm-Message-State: APuU4Z/Zmbhk//2hcdRds2V/qt9rzFNOlf28NAMUTX8ygPLma2WE1GB9
 m7BQAYLnLXgL/DuU2WABC+I1VlbDvXLsLeGQTYThRDYEkj6O1KWO+6PCPabzwh2cUsJxwCAewjp
 PxHhmIZ3bsiHF1R5RlRuO3i6oPg/7xJc=
X-Gm-Gg: AZFdTZejOwATjq/4bUqvNmiheVwbYCm3TtaAzRflhD/0naw9wWqqICw9sEEaxALVZCN
 HgDt0Tr8vw/MBq56sL1n+M7xU7eFr+oH00enc7Fzi4UN90cKiduEYsLK9YLa0g7gdY23XeCJKNe
 7aBw1zGzQw1M8lwrIwM3VV2TYlKEblO9W6hkYz0OvAAuymucT4UTjO3GDbkVlvLmrC1uvL1k4L/
 C6Ic1DoW0TCyfl40KXSiPLHGguXzx47OP7WpuP1JMLLBst+lNn+SGyvX3qEJvhHTfkTU+KH6+CJ
 RsPtIOqFvOk14tUaDSdYTZEu5uRK52l89tjF7S5DBjlaV/PTxf+1CdUUbE0NmPlV/TrCzhmG/oq
 y1j0PtmAz2t2/5R+RqAS3GHZeBkIwPlVPWTkQ9d4V6bht+rdjyyhrOEDVm+Y6DxlLYfQ=
X-Received: by 2002:a05:690e:12ce:b0:67d:b309:a242 with SMTP id
 956f58d0204a3-67df4422c5dmr14526548d50.16.1796133026794; Tue, 01 Dec 2026
 05:50:26 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-9-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-9-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:50:15 +0800
X-Gm-Features: Aa3M54ry9nHD7qu37ZwPEM6uMDbKbZTfp49c6QzytE-7ltj-ULJGA1nelT9YUVI
Message-ID: <CAEUhbmXYKMdCwokhTpYKOpDKDn=gv_2f9WyRRzyAa3x31xDmnQ@mail.gmail.com>
Subject: Re: [PATCH 09/11] hw/usb/hcd-xhci: Convert to Resettable interface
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:09=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Extract the core reset logic into an xhci_reset() helper for internal
> USBCMD_HCRST resets, and replace the transitional
> device_class_set_legacy_reset() wrapper with the ResettableClass
> interface by implementing the hold phase in xhci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-xhci.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

