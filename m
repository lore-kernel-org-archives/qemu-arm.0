Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97712606A327
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uw1iHCgP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYOCn-0004w2-KH; Tue, 01 Dec 2026 08:47:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOCd-0004sR-F1
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:47:30 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOCa-0004JT-9S
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:47:25 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67db35e7953so11760295d50.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:47:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132843; cv=none;
 d=google.com; s=arc-20260327;
 b=IcY1AFf3kuZEhQS2KKYzpwzs8EluWR3BSg2D+oNk4Mc4mmFWY7PN0tHxr8auKr8tmN
 rIXDHH8Qo1wnxa4aJENe8/H56Y7PrEN9iFAqNERp/iyJgk929qGZ6JkscBygKdfNCjDG
 ANJWPAJeYB4jvUukTXJCfnZiKmthJXyyVYn6anpohFQXYZQQOCSjwilqMJaJucWUsxwu
 ODa6HfAoPd+54cLOk2pYn977bIiiMzcRtPCN+zvmhQceWYSVgahc7fNJp+a+IFHnqt5T
 ZMJwGL/hdOazdL/kklOY3ZfQ2jGRmhuy+fwoLd5MdU5W/IXA1+oRi0hPj9VtNZ++9zwj
 CWmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=dbI0otQP45fn3VTGVrCsMIqhnoTCx/nGro9ZR4rDvWA=;
 fh=hNYroCZu9bT6zq8uh+bxvVvCPoGIJVIjrM+u5ne3Htw=;
 b=i7ttNL7x55MJTEhNEuERQIf/ofuaooPlfP04RzknSISTYtU3zPS1bjYqfvlkitP6fC
 tsOFu2wNaMA7R6b59PWsBeJ6JPjEZD/D72xnp/BeiFi2YKzzP8BYhNTXKt86gfOloiIf
 AmNpgbj8PWYBIyPMc0r5BVdMcSpn+2TkcNxaHXjCnUHrpYC62cNch+ZLthKStIkxdvcT
 gaeEpKLqFsaz5p3VXfuv3VXzUNRwJjjnLIqPag12N+FE+Ua6l10vmmKoTiokx1MlwvcZ
 GwHvBj/Jse1RCIQ5A1qlx9h8Feh+ELHKDyXR7QSqP1HgQ9ntvH2FjDPDNZ8/wFRZlie+
 C1jg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132843; x=1796737643; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dbI0otQP45fn3VTGVrCsMIqhnoTCx/nGro9ZR4rDvWA=;
 b=Uw1iHCgPfb6uIi83BNjoxlu7x2TcXZKM8IOW2Xa1su0TLb0qXLLG4LC060zJdPDEFT
 zyfV0mwBO5BpAu3tDqaZLO/2Qy1Rq2VAw6dOZqoazXfoq1ixctc4CJIuMMqarz/YaSui
 hLlHpfos0jz56yeQYY2JjkVeKhH+2H/4CzZbCln1Fv6tMDZvzv1fd2DHizVRzW1OD8nE
 qi4mly+3TuhKFByxB04CtDaDylotDHXoCnRKxI8M5m3LRO9rgEQAFjP0gD7yGn2wIhmS
 Z1+VR06tTorDfFogaaGLbUwO/mG6kJJ20hRxcUOK3Cm31I/lsCYLU2L79xIuFon5Gk90
 84NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132843; x=1796737643;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dbI0otQP45fn3VTGVrCsMIqhnoTCx/nGro9ZR4rDvWA=;
 b=crSBxiE3Tbq7ricBQYFGys/jOx2ySfYWoqnW1ZDbR4p+QmBZY6+yQNSUvkyp2UK6Us
 1isdk2U9FxC1fIq2oFtlwOw0hlW/UDn2wioOaNNKZbBeqcvSmIjx60aOE0iBtKUMcJI2
 HgROCCmWgdXBcZ8jsWGAyMPn6W9zFv7be+lWwxI+WBOWTONxIKpGUBeF/vzPtPdcfaoA
 cFmud3Ukx6kEKe9VYE4pycxE5lPoTY58WR8f1Wlb2EAKP1gkezdRo5ZGn08Q1Wy//2Yx
 kog+n6tPt9w4H11XbvoWPNAS6dRGXx1UaNoC03COf18XThNX3teu41dQFRPb+dEnFWSx
 s9Qw==
X-Forwarded-Encrypted: i=1;
 AL+hErFdy/nNo4ISDGzzLzUCEnhiSUR8E8/iM4KGfkjPJiC8PCv0WVZN1Ob8SkgnAha8zEP1alwSzLGFwg==@nongnu.org
X-Gm-Message-State: APuU4Z/wiKSXJZIvlytM2SIvSHrWiqLWVTfmi/vVJXkEYqpVeftRlVck
 jhCsDXi8cFrSFQYnCMWrd+Hhnq7VBVfJSpxOU80FSaBSBPPSaG7bpiplv0Yi2+1XlFciAYJNaHq
 xry7IDxdBOdUctmm5LRxQHAhJj3+6dl4=
X-Gm-Gg: AZFdTZfCppkPztXXprnXJjcRgOGm6gUT2hrM/K+Hl2p/30/g8TeiLKKIOdJvhWwYo0j
 OLWKiQ0c6IebT4g5UwrDyxPU/94rODvZUq4ssSFQRTn15wII5uhhqppyjl+mj1hKFErecVoG10+
 XSqfIzefYAgpo9klSHX0a2p3HHOMhBgzUelq/Ysiv37MMV+YCOTvVuT3QT4/4rltkczCeqd71f8
 1sPBFjbEvbSe3GhsouulOxNLlu6e/WFC7CsFQgWGRbnTaGxGs9bM397LKTFYY/PBmW9uYE80uY1
 zlbtBBL0gTYLpiRKRPphv/ab6BcXrhBsRq4sxRNbJOZA0NmmYf4bwXucJMobK6gC+TsqyAlPYKN
 mC0lJViL9bj+AVwizuMxCo0zlDHQlH9L95igapvYU7B/PRVqrlvf3Cq+MatkAnKC7/pE=
X-Received: by 2002:a05:690e:4811:b0:67b:fc8a:51b4 with SMTP id
 956f58d0204a3-67df44d8ed5mr8376726d50.81.1796132843099; Tue, 01 Dec 2026
 05:47:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:47:12 +0800
X-Gm-Features: Aa3M54rfNjDBr7wpXpFdoJ4srRqFclBUrr-1YkNB3ZLXQ5qw3u370LEPm-WwLiU
Message-ID: <CAEUhbmWZiyEP0tb6NJU6hHJ9FcmKDhLqzEM8N0ikHdbZut5HHA@mail.gmail.com>
Subject: Re: [PATCH 01/11] hw/usb/hcd-dwc3: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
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

On Tue, Dec 1, 2026 at 4:07=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> usb_dwc3_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-dwc3.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

