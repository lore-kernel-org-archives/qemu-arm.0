Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 977CE606A686
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y+AHWj0k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYOEq-0007Ds-Fw; Tue, 01 Dec 2026 08:49:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOEf-0006pl-Gx
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:49:35 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOEd-0006oo-Am
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:49:33 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67dc7eb1442so12629147d50.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:49:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132959; cv=none;
 d=google.com; s=arc-20260327;
 b=epG4KZqeCMfYk4NJYvUsNoSipBteZPRKmURK81E8CUfTzWdk4Q0LOCH8Hn4mcEBDtk
 7M0X6SJYLEqKRIOueJQ8q62kE7vNh9IuUc5mh/RYFxnBBE0jy/0EAcYW2pqN2hreTQcj
 8SMb9NzZN2irDWqF/QxDK4psUoYRoJ9fEG7f6IQHUmOVUtR6EotrqWPL7axjIpPhZb68
 tieeYuEnBWmeCxKC0WyXvGklMBgj7MY7Y79ZAsd1mo2Ng0yvYisDiWzKnVsdQ9HCZuwP
 Sj/A1hiKuPOlrrYEWqC1a1N98PxJqqgF+tNHo7WD0ckNsqad2TzCWpDzBGnPn59ubEUt
 sZNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=O5sjByHlHnZlVKamnkkonbbF4TLRGi2upEHkHC3Q2/0=;
 fh=jETCAELSDLBivwR8iZZyuYsigu1nuJ2y2pQlDXRgAfk=;
 b=UuJ5eI/bThwLy/X3Q6s5B7WZFd7M9ANBcdPdXsuDPJKr17CoSvIeUX7spuHRoFy33J
 jAzHogS0AZsBlkf3x0IEV4geL0VKJn5VHUxI3h9GsXefA/Q5dcIt0xlEzsIKGL2D5N7X
 P7O8MelGDqSLsdquQeZ1/MN85iJWzXE73CsPfyvrUXc4q+fYaqTHY2q15LDQHuqRE/RQ
 DtWdXmEndM3oQI2QULFZfBjjGxVF/XbvtHeKaWi/m9IES/NrnCHNeSLaKXnjfx5mnNtu
 PgnPcSQl62/bX9SgDJFSSaChUGV4kUjjBFPcJiSB1wO4udUE8LVN0EY7ajb8TLa3UUeR
 TPWQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132959; x=1796737759; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=O5sjByHlHnZlVKamnkkonbbF4TLRGi2upEHkHC3Q2/0=;
 b=y+AHWj0kXpPj9ZKl6NXCDN8jMMlhnHbA96IgsKVr41SC9StG2y6AxeKA4mCeCyaD07
 BY5r+xGf8Wzmgb/jpoLiZ/uFiBfU/OTaQRQYBXVd7Cl/1NdSm9dL1xbF6ZpqFn5ocxvk
 4LVyi3glOyo6ZXRdTtutyAdcKnpm0CK3ZcXGT3DVEv0v77cRM1rMHh82wH3IFb1uHx1m
 dh5/GDFVSYwCdjDr6Hib0lJoAyVCEFp+Uy2K6w4Ndxd5P4UOCpps3d6TP4HBA+x19Yvf
 fOR3nyZ7jBFnAZs5ux6jISwCtPhA8FBkABKnaVhzE1M2yEVGKAG5qk7gqrhoYLhc6ukH
 2nRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132959; x=1796737759;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O5sjByHlHnZlVKamnkkonbbF4TLRGi2upEHkHC3Q2/0=;
 b=IabsceZFtr9qiExN+Ie7a6Pc2vL6XBMjOWCLM9zteLlEPVnBOgMRRzJl/cuAJsxP3f
 Z9L9AnVU4PKWujbqbTbsLDVZ7ndL2CEzU3P5XXfrldZMXrIli79pHDCMmINflf90DiAK
 rPqg1RFZFVxSTA3hWqS0sMoriB2TI4Nc6OWBWzV2JKep/F/W0+A4IpVrjcgrNHKu/AWN
 mT4u64kMtwT9LsJW8dOUFoSQMblCBUekqUy32hotNAdbaM6/SKIIDsl7+cz/vVXKbdQF
 HCKEsOaSskEptcOGY4lEY44JWCXhi6xv5wGdd0UmBf/6U3Tq+RmuozNI9YIVqBuP4gE1
 /8jQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGHIzKfGL7xxwvD3jxFXWbBty+HE4L3Lo7zQbWpSJll5hNniQ25FDSbotTId5Y8jTVxpZWwQdXZ3A==@nongnu.org
X-Gm-Message-State: APuU4Z/oQFPP2Acv7qFJvmbppkwBjDl4aqy80aX3G2DMGMqhTpNl156L
 R+c64SefauCPdn1WOCCh01AdAWJSTL4cyV4vxrPbgeOntAtH2dum4PZHhp2LgDSBUFIEQzhqo9G
 JpA8/zNOwtJma/bLZur65cwzAOcPTDmo=
X-Gm-Gg: AZFdTZeJ4c3LHMG0k7g77OgxNcCU5XkjUEkehs25O9i2rrduS6cs/E6E8ihXaDxlBJJ
 hQHC8fIQ9VO5Ngsb9eULE9EV2ylMfMo4JrOSOK1yR/3aEMSX6EECL1BeFxziWIUase35Jst9E/h
 yqtT3JXqu1ah81djq9+uZd++yrNag40Uw+HNSJrwsKhHnx6ddTqwXZomXb/5KxoerHNqecyPJLa
 jwSaBcQ/QG3CyaW3Z+oMRUcomcWck1P0/r/wGIXuUWnbQCOVIAF8MSXnhO+D7KOXQz2QegzUrny
 OG9OVe8J9V23SI3MGkf79zEulpbuW1U3ssiVZVnsnYZO4sxcN1pH+gE/YW6lyFoyJVU3b1CqGLW
 8PgRFiDGxb95KkjWYPAgUPvp3angifsi0zrHugo+o1uNiCSKPsZueyJUj2r7qsTCJIrgnnJv5rp
 iFxDKTIgMc4Efh
X-Received: by 2002:a05:690e:4806:b0:67c:6cfe:877 with SMTP id
 956f58d0204a3-67df43f35d2mr11114011d50.19.1796132959250; Tue, 01 Dec 2026
 05:49:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:49:08 +0800
X-Gm-Features: Aa3M54oxOQT6vzrcPSx1qSoLvEc9dATb8-H0dDgeO16g5uv3gWFVfPSAqPb_hxc
Message-ID: <CAEUhbmVgUqOkhJOryXiynmyV2ujmdcS7BuwYySZ1CLQP1+4nxA@mail.gmail.com>
Subject: Re: [PATCH 06/11] hw/usb/hcd-uhci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb131.google.com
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

On Tue, Dec 1, 2026 at 4:06=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Extract the core reset logic into a uhci_reset() helper for internal
> register-triggered resets, and replace the transitional
> device_class_set_legacy_reset() wrapper with the ResettableClass
> interface by implementing the hold phase in uhci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-uhci.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

