Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E47D0606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iGUP8PeV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyrS-0006P2-Ha; Wed, 02 Dec 2026 23:56:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyr9-0006Jm-1a
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: from mail-pf1-x42b.google.com ([2607:f8b0:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyqv-0006aA-4s
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:33 -0500
Received: by mail-pf1-x42b.google.com with SMTP id
 d2e1a72fcca58-8a4c72951b8so8759226b3a.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273726; x=1796878526; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=sCSIULjABWxvTGngnfPdD+gDPD6utQx9zEmEmE6vUlA=;
 b=iGUP8PeV3Qid+omia12agM+HTaGBRYxtp1brFPfySi5oD3bYB2/AaEn3p/6FKNRQxe
 vMwWXHS80chnAaZW6xSFGY8Zs//NjHcqlFUn9gaa3EZU0mUA74jxrpqZerROwo6ZpC/t
 P9Pav/bIn1Vp+Jh/ZNdqU835zXItmAg+upKzkD2icipqCTcmh/JusUSyMAZXcSCT7a/o
 ldkpTJg7oP6WmX0/8lIsZFOXbiiqIQaPAinhq1b5L8cT34l+02lwk2DbViqGqI6nLQSO
 dmm4SG+zjXXtMYd00o/c/eL2vT8D1fS0ZFUqt69PF8PNOkWu07eQbeX8iR407lxOtqh3
 vWHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273726; x=1796878526;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=sCSIULjABWxvTGngnfPdD+gDPD6utQx9zEmEmE6vUlA=;
 b=bBTLHmotJBhkUeLqBXwvXZLRHvtESMWdMZb9pYzWeC+7UjEoBBQeYnDoeQ4MJUbZW3
 HvNDMjm2iu4SGDmZnwpKHG5pIv0SHlKalnr0FTImqlYco15YFGFlHLaX5BQK/GALjwP4
 hxTHQviKZeFRjRm7OSpS7rTfatReEwdN2gJshu9WGQCNZCMALQPb9nrRAbGte+mYK/Vw
 J9TplaSrN68ulixT1fQVG9vnvkivOwkA1czJgmVEEj7DvzyCDn/97vIuMMsvSZ4h3BgH
 bjdTVM05bRY6PqELuAJN22l9qbZv5A24BxJroeylWzq6Murl9YS1bGYHirA9RC5eStMi
 5LZw==
X-Forwarded-Encrypted: i=1;
 AL+hErF2/hOwPPufoN1fCodN/6VsP/ooiBcNGBdcg3ApLzGUayD57PiuUo9CRwp92h+UHqQogARJIek4CQ==@nongnu.org
X-Gm-Message-State: APuU4Z+TFPxtpeW1L0PXLOAUtc2kH1Jgi6Ces+X2A4KCGrhIf0aoEZEt
 KULKs7+UVK2Qe6yKSovUw2Z4jiZuyqytjdT8beHkGv2g4Sko200P18Hl
X-Gm-Gg: AZFdTZcYYQWt2ennOLN+L2lYanyPTXnpkiWBc8+G4uXbCGW1mj5vPLXvR8HsSabnp+s
 6D+NpDmIDtcUvTfOTROyLbtBQx+xaokYptCrnzw/r5Wu8ip6O3r7mAO1+83L3E0p9NFVkbwXdOr
 RxX1Jo3ge4shViAmuCBK4CilNEQ0TqJkRhmOxmuUv9J4l1TqW95s+ypOSesQ2b+3JJIY1gU6J50
 3DDeVziQ/1TIgI1I+jvX9om+9YkrKFc9Vrc4BWz85iAowo0dgAbb1oDDw6ftlJeb9X8SDgMZ4Cn
 3zTy9mVvgKoQuzm5gepgkQXxRlOaQ1xMk+5apm777vmKjMavEhc9BNAaPSnCzmIx0WWEyOGngAh
 d5ODNeJ17WpUW/JaND1fTkEGGO0Ptit2lI/Mnj3BdXblcVaSvoHeCIzVAnb5vr5T+AwjE9yByIt
 +iGHIt8TWWAEt8eZJHrgod9PGeeEDXwJPC1boirPklU94J0nnniZwWOI5Bwb341HiZSExHQC9Fm
 /AMcknQTlTDGaRUgg5rKwNP+po4aPySiIA/ngpLYNew4NYr6a1GyV++ALOSMIsqPgRx3svcvIp+
 poW9zOOdmOiemn6nGpz7ilxkJLrREE7xj7vm+PeTOEbWQZBwEwdz2TLP4LHl2RDxl1PM5tgSHgq
 /iUXqq6CuB9k7Gqb1GKb7+4/EAK9QYxI=
X-Received: by 2002:aa7:9312:0:b0:8b1:e8dc:c8a1 with SMTP id
 d2e1a72fcca58-8c87bcbd110mr45950132b3a.22.1796273726298; 
 Wed, 02 Dec 2026 20:55:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:25 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/13] hw/timer: Migrate ARM timers from legacy_reset to
 Resettable
Date: Thu, 03 Dec 2026 04:55:21 +0000
Message-Id: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwrCQBBF0a2EGqcg3REVtxIy6M9TS0iUqo4II
 Xu3NcMzuHclgwqMLs1KireYPOcK1zaU7mG+gSVXk+/80fmuZ4WhcJEJykEnPgSHmHOfTudItXo
 prvL5H4dxty3xgVR+G9q2LzNaJNxzAAAA
X-Change-ID: 20261203-reset-timer-arm-4a1ebdd3c78b
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42b.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FORGED_GMAIL_RCVD=1,
 FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series migrates the remaining ARM and ARM SoC timer devices from
the deprecated device_class_set_legacy_reset() interface to the
three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (13):
      hw/timer/a9gtimer: Migrate from legacy_reset to Resettable
      hw/timer/arm_mptimer: Migrate from legacy_reset to Resettable
      hw/timer/armv7m_systick: Migrate from legacy_reset to Resettable
      hw/timer/cmsdk-apb-timer: Migrate from legacy_reset to Resettable
      hw/timer/cmsdk-apb-dualtimer: Migrate from legacy_reset to Resettable
      hw/timer/sse-counter: Migrate from legacy_reset to Resettable
      hw/timer/sse-timer: Migrate from legacy_reset to Resettable
      hw/timer/allwinner-a10-pit: Migrate from legacy_reset to Resettable
      hw/timer/bcm2835_systmr: Migrate from legacy_reset to Resettable
      hw/timer/exynos4210_mct: Migrate from legacy_reset to Resettable
      hw/timer/exynos4210_pwm: Migrate from legacy_reset to Resettable
      hw/timer/nrf51_timer: Migrate from legacy_reset to Resettable
      hw/timer/stm32f2xx_timer: Migrate from legacy_reset to Resettable

 hw/timer/a9gtimer.c            | 7 ++++---
 hw/timer/allwinner-a10-pit.c   | 7 ++++---
 hw/timer/arm_mptimer.c         | 7 ++++---
 hw/timer/armv7m_systick.c      | 7 ++++---
 hw/timer/bcm2835_systmr.c      | 7 ++++---
 hw/timer/cmsdk-apb-dualtimer.c | 7 ++++---
 hw/timer/cmsdk-apb-timer.c     | 7 ++++---
 hw/timer/exynos4210_mct.c      | 7 ++++---
 hw/timer/exynos4210_pwm.c      | 7 ++++---
 hw/timer/nrf51_timer.c         | 7 ++++---
 hw/timer/sse-counter.c         | 7 ++++---
 hw/timer/sse-timer.c           | 7 ++++---
 hw/timer/stm32f2xx_timer.c     | 7 ++++---
 13 files changed, 52 insertions(+), 39 deletions(-)
---
base-commit: 3c061218fcf37a98c944ecb88cff56f94f5c0a43
change-id: 20261203-reset-timer-arm-4a1ebdd3c78b

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


