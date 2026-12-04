Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9774606A682
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YXQTZeZ1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLWX-0004ix-UX; Fri, 04 Dec 2026 00:07:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWH-0004dF-Fb
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:44 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWA-0002DS-Ux
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:37 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so289015a91.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360851; x=1796965651; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=KvLJPKq7EhbXOoAHvf6wHlcromIlTc+yNoJQtTsmJRk=;
 b=YXQTZeZ1Fr7TNW4VKmQRVbRN4anK6GNyH4YzMj5zK71t/pYpwvmCYmXQQaPAxYYJbI
 S35MuLfSWpBPzuYqODKc0rZ/kUuBswt+RYG3k3ujhJfZ8uvIudgQF6QBjnUMWDHCaPMx
 4/tGSsrT92UYKQxJdXssyMkBGX7YlGBt5XP5igzssmZiNjxuaakQZ+ex2BMg2/87GCFj
 ITkfpFykVC5v6XIwyKvlGbl9qf4aKWpi/QdEpzALieCu4tDhq/O/GOx8iBtcMu5XuvJp
 +XGk+UY7EBNmluvQThOYfgxkegt5P2rvMHcpESqPUOdNgRRVAvm1CryXUUDMkOwVkx1t
 OXxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360851; x=1796965651;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=KvLJPKq7EhbXOoAHvf6wHlcromIlTc+yNoJQtTsmJRk=;
 b=B6PaIpqS8VH2SN51TO+dGyrNW17004dhC2tWD3tr6XqyeMSoh6tARj6FkqbofIeSaV
 kodTdXsDDoRTP8bQPZtVsVLU3YEnUES4pFPBQwAF2YSlcSqh1+CKydX6ON/feInaeqHO
 Odoyd8cTDWHj+elJCKHXgV6J3gh+kzxNwfhd2FpDrJRXoDvWbRKLvEPu06Yi5FJDblNi
 o2SzSp0LdP9g6JhmHcxuV9lSCuA0+JvdECGHrqr2XfOP1JPRy+v9h4UBNZEc/UOFfAUq
 PAQb0WEDWLaPlmemu8tkMd/XDOYPVOqIGWeBep1ddppL5zuOx+6D8upqk1pL4PSeBHcp
 9cJA==
X-Forwarded-Encrypted: i=1;
 AL+hErEx6eJQEix8YFPRctbIt0tXCTB8GZq5+veLQlcJ1KdViztI0tm0v7U9TMqT88xcHvb4yhLoRO2wPw==@nongnu.org
X-Gm-Message-State: APuU4Z/7IxzOBUWtlygpZkK/FAtEzr2Y47hhrhgbvIp4QkXgAhNzU03h
 Of8jqMoK4VV1K1XPUfVLrTk1cXRe2+aK5T7LSPIy4kffMY66zD7RUmXY
X-Gm-Gg: AZFdTZfAP/5+wQaWwUQd26TymQQDkFzx/w28mo0T6rs5fOrGm/JYmRGhxbDd6TKE1Vt
 mliiTYuuqB4vh4s8mg1Sdif0r83wujifmXV5/8Kx/O+OGwyPtrjCErzjjqG2mKBkCs509Ux/Vfi
 8Z/UD9jQnS3jlpz01ez0SSv91vV+BXim7UNZs3/1JzvqpnwtjvXX60v2mL8juGKnQYLlbxreccP
 xa0ZVFUmcBNt4BKhT/Ug8/T3mj1HP2At7LJe1XnQuh34t3nYIpM0HWZ/2nMjcSOcx3K1vG0J6aD
 b4uOa5hs1SyzKomkSK8ZjHJF5x0c2DITnldIyxuEI3Vat4t1SSUMvpgu/91WIQtDUHbw/HrqTHw
 Ec+DSECgHAc2+mYPnQCPEEDSuTayIMFBPRBNvnrYLyCJN4JOTOA4jv2WWKCowADB25ssoZawkw3
 RzvcCDtAfyL9+gkC7/ONJ4Czq9tgqQ39QRXarwGIpsmy6uUkZ/U5/BuJmZKOyt+uBNN9iB/smV1
 SWZmJtRYiakk3v9b1AdScE5cS5rKU1fSBi6e0Dcj9y1gHNZGWKXaOiIOv6RFnycB6YUTdn3uIzc
 9dIMKTTVkEUBDu6nfOGfr5yNG2i5YRKcqP3lHpnYcWBMxoXTQgtqSUPOUyZ8pQuahClfC3ucomL
 5z+7SmXxoeXYlijnWFtPo5vNNJYbYMJla
X-Received: by 2002:a17:90b:5868:b0:3b5:a3:442f with SMTP id
 98e67ed59e1d1-3b5e067e843mr701327a91.41.1796360851139; 
 Thu, 03 Dec 2026 21:07:31 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:30 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/13] hw/misc: Convert ARM and TrustZone devices to
 Resettable interface
Date: Fri, 04 Dec 2026 05:07:25 +0000
Message-Id: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWTvQxFCoVxEXafqnjtgqM1GE0
 rsb7fJbvLeSQQVGp2YlxVtMHkuFOzSUrnGZwDJWk29953wbeBZLrDCUEoc7OOrMLvcBeQz9sUt
 Uy6ciy+d/PV9222u4IZXfirbtC6H8eHh3AAAA
X-Change-ID: 20261204-misc-resettable-arm-1f94efd4936c
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert standalone ARM, ARMSSE, IoTKit, MPS2, nRF51, and TrustZone
peripheral devices in hw/misc/ from the deprecated
device_class_set_legacy_reset() API to the three-phase Resettable
interface by implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (13):
      hw/misc/a9scu: Convert to Resettable interface
      hw/misc/arm_l2x0: Convert to Resettable interface
      hw/misc/arm_sysctl: Convert to Resettable interface
      hw/misc/armsse-cpu-pwrctrl: Convert to Resettable interface
      hw/misc/armsse-mhu: Convert to Resettable interface
      hw/misc/iotkit-secctl: Convert to Resettable interface
      hw/misc/iotkit-sysctl: Convert to Resettable interface
      hw/misc/mps2-fpgaio: Convert to Resettable interface
      hw/misc/mps2-scc: Convert to Resettable interface
      hw/misc/nrf51_rng: Convert to Resettable interface
      hw/misc/tz-mpc: Convert to Resettable interface
      hw/misc/tz-msc: Convert to Resettable interface
      hw/misc/tz-ppc: Convert to Resettable interface

 hw/misc/a9scu.c              | 7 ++++---
 hw/misc/arm_l2x0.c           | 7 ++++---
 hw/misc/arm_sysctl.c         | 7 ++++---
 hw/misc/armsse-cpu-pwrctrl.c | 7 ++++---
 hw/misc/armsse-mhu.c         | 7 ++++---
 hw/misc/iotkit-secctl.c      | 7 ++++---
 hw/misc/iotkit-sysctl.c      | 7 ++++---
 hw/misc/mps2-fpgaio.c        | 7 ++++---
 hw/misc/mps2-scc.c           | 7 ++++---
 hw/misc/nrf51_rng.c          | 7 ++++---
 hw/misc/tz-mpc.c             | 7 ++++---
 hw/misc/tz-msc.c             | 7 ++++---
 hw/misc/tz-ppc.c             | 7 ++++---
 13 files changed, 52 insertions(+), 39 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-arm-1f94efd4936c

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


