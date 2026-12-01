Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 877C3606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qe5wJZ4A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYODM-0005Uy-R4; Tue, 01 Dec 2026 08:48:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYODL-0005Tw-0N
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:48:11 -0500
Received: from mail-yx1-xb129.google.com ([2607:f8b0:4864:20::b129])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYODJ-0005z4-8P
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:48:10 -0500
Received: by mail-yx1-xb129.google.com with SMTP id
 956f58d0204a3-67c6a0abc2eso12463388d50.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:48:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132888; cv=none;
 d=google.com; s=arc-20260327;
 b=rYWwai6vcvQuOc5K9EBmI1hOgzr+jwfBtA2sDZJUFqlJj2cKPiXGOZH32BEwUD2ujP
 tg4GlQbuMyELUwBCOwoB5NQe2tBQ/X1pbZtkGOuJmlR8CBO4iI46tC79bUQ6s+2BKiV5
 ojWaprDFB9ubsOi62Ou6t7jAgJeiZwbgkOvUuW/aU75fk8+Ya+gbgb8svefOSpTOuux9
 pAtyiL16O+aj1vTvO08u96qTo8GDQFEKKx6WRL89nLlOaJc/xwiIQvqslewrcetyvpRX
 c1/kbNFJrNHC1Dczqm80AYbvjVb65LATMI3P3hAZsrgSsZG9V88duxNIyWAoidy8ueAs
 QgHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=PKYl4M8gLFFufRU6cZ/Y8o8nnNqUeVf+1tqRndBh3OU=;
 fh=QNjDD40w39V0GlzJLI/JMR3TuoPQIImJ7nD6s2U1XWg=;
 b=foqJRbBj/1WxpQHwrJJMNaPQqeYjoM5rN3LyTzGLdhRyM/y2e4UZ1A4H+iN81kHfKO
 Bvhn4gftAuDqWKQauu+vy3kEZj16kxzJy/BmYs5H4QS0lDdgBY/8sE1sCOxQR4upuQHk
 DwxffrMPCtjeE906oh7q9o552oBaX4gZE2Wp9bggI+Ec6s62V7tz+bFJtiudmixvlbNh
 iHdm+jwO8CKqK0+v38ari8NcXH8kPwhQFTSPQZrUkW5/5ymNIL3DfNW1cD22UjM8rFE0
 e84gMJRkaDx9gEQmNrY273yO0vWAz2goxPZwB0FDID+SutF7yhRsS9VWgSazaGfA448z
 61Bw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132888; x=1796737688; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PKYl4M8gLFFufRU6cZ/Y8o8nnNqUeVf+1tqRndBh3OU=;
 b=qe5wJZ4Adm7btIC1BuM0i3WuuhosCzcUHFM2Vg9bZjszeYuVtL4Du3aryYIQhmoy4o
 YBDOAHCFu3DCb+gKc8qM0+rzeijMfLRMGfV3KLwS8OB5fFOGoDgQUQ7jzXOsiowNtVn1
 HLm+Td/1LLHZfptr42/kLFoN7rrgYWRBfc/hQrcjaV1zmAp0WQXoO+6bU9PCa8bosuL2
 vW6dz3L4Rvfd5qrq/N3LwZxHw5e2x5JJ3VPhdb60hmWaaNZwWNPtudw/4PsTVZIF2/xW
 T+L4ryXcfRtxxhPTXtEwqVtqs/pqbu9phJQ/A5KN7coYSmSXrsmronH9bgusrhwD9UWv
 fFUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132888; x=1796737688;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=PKYl4M8gLFFufRU6cZ/Y8o8nnNqUeVf+1tqRndBh3OU=;
 b=HcJvuxWmujl4jyFbrVrnI+WiHr9HwxeUCjSYDGW9nKLeXF9S+n+gjMnU900yYHzDqm
 T4Qo7c298P69Tbc8hHRPsM20IzXWXVCZ49qqAQWEXpiKpi3qG0obYmuH6j0Yay4RFcLA
 fFHIptD2OJ2i2UZ6eYzj18S95lrQjcsH2DeS0GiZnRl6g3WK3l0YN/d+GzcCWKB49Zii
 kq8crznRYlWrRDlgOD4r2rXswPFjJ9qZP669jV1+yAKxQ20ebQNO13Er7pbCxXJbTGst
 hWhgTXNAfQhy0ea1NGjgEgiKVqycbw0wDa0H1PlLQ3Ou7ovFgCOf36cgWBAgfm8NWsX5
 FPOw==
X-Forwarded-Encrypted: i=1;
 AL+hErFjV5inxGQ1pCL0a8n/JO7tmZgNE9L1vpdxHtB0PFkMt4cYG+wjQ8hTfkWvsyRBPt03tfZFVRBfAQ==@nongnu.org
X-Gm-Message-State: APuU4Z+9YHsI14ZKsIuocoPDXHpK+WXUBZx/0YCyo7vBo8jBbHyRV/XU
 +gNRBUaiOGv/6wb2vtk8qGhwChP3mCR4lKy+GbgUvKB0x6qvwx+WnBU9ongalmA4x1CSe1LJV1S
 EonZgvRGAaikaTpcGE1rjCB5XPBOhbGI=
X-Gm-Gg: AZFdTZeI9cdpBsZdRvUndIbssiQXE5WKvvpW4T1dwRLNlY+RvhSYbqvpQiUe+7Orz5q
 YfvV+2UPM3lAWSAJZ1DlL9ZgpDZi5WNsT3lD+fV1Mf0Veq/9bU9xFN2hqJktDfz3GWBEr2OCYIq
 LIa1oEPGGl4PihzSrKgsbL7DW0O7eYLTIvfFXZf8W6PRGOBgqk3kDqFStf+rVmwnlj/sPA52uMW
 gMcyP/vKBVV0ZjY2GTUipVdQm8ZnU2bauUJANdxYDxzHlzkRROuD6LVFSBy6OKZhgRtEETKIlyP
 RLJglpvKiEwy2fbLtqwig8Y+pxJS68ztOAHf6eyx2OdP8PImQQMsKbav+VYomPmi7gRN2T9zJWJ
 hvoBUKWAeKYNffhGlmN/YhfVivE/7IDS398/nYk91xfgcFKCV1p/xV/bfvTZvkJrHevs=
X-Received: by 2002:a05:690e:441c:b0:67a:2ca2:8a39 with SMTP id
 956f58d0204a3-67df42c44b5mr8302447d50.3.1796132888112; Tue, 01 Dec 2026
 05:48:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-3-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-3-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:47:57 +0800
X-Gm-Features: Aa3M54rfYtTE1084YhtPl2nMIzI2ZiE_Qo3yy_S7n6-GK6TcV4bhnO--P_CTFhQ
Message-ID: <CAEUhbmVNjH0DoxuAauR8HF7DiPR22-CCVuRG5twtiDKYxj1pAw@mail.gmail.com>
Subject: Re: [PATCH 03/11] hw/usb/hcd-ehci-sysbus: Convert to Resettable
 interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b129;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb129.google.com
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
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> usb_ehci_sysbus_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-ehci-sysbus.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

