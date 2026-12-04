Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFB9606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfbNDl2s
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLtv-00061P-OJ; Fri, 04 Dec 2026 00:32:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLte-0005uU-0J
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:53 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtY-0002Ko-T6
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:46 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cddc250d815so287388a12.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362302; x=1796967102; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iAsrAXD8FBv/uK/t3YL3r7tcb+r9R5yAH7J88v5FK1s=;
 b=XfbNDl2seVERNE/m0EWXrn04/qQjEMWfnbLTgefrV4HRfFPVH2dtz0dAwzAhs8w6nq
 A3lgW+XvQdzMnzMW9zDIgJKWBMAOPNvP8a2UE4QHpO2Xj7AYwVJqrBad30l8tpe/YSWS
 LI5gu9VRv/TuU9SxMgXg2f66ahFvbvKlMCLTlCD7feOTHtRk8hmS0yxI5P1dXFrXZZMg
 iR4ND/svpMqPGT+lcNROV7fnzDO/jHbLVel3p+f9CeMXaHaiPPXjez7GlEIf40tKCM8x
 iSB5DjLuI5KueOA1cban0JKPnq8ccVpyLwk0SMUmWtGSVwPnLHPl7Pd+e7N0rx9AlAXh
 pYgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362302; x=1796967102;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iAsrAXD8FBv/uK/t3YL3r7tcb+r9R5yAH7J88v5FK1s=;
 b=VD9nQjuTsjUaj+0ef5NrO28OKL7xk9FLMbrU2g9lnPuZaazqx6gVZQXRDky15TlFSp
 CU2f2rREBfdoFJxxxdLOAnBE+Rcl8P4Fd6GJ4PaS9RtC+nRuQKf7jQufNql747KixAoB
 vV33PBHbKHT7o3EZ4FjbriB8IUioycSuU+K3kaF4Eoze1C6ZLj8ZU7/abs5MFIySo+wI
 0D1do7wgqi1tYiXRO1nVTgjvVwpBzsfbYNmkbIJ/7muLGUKhDKggMW5pn+PMoL+A5NrG
 1UITQwu7/Om64+WK2fDhJAsp1pl7qFO8rqoG2y4qABIyiYRftFR+f2J+8dZ2J9VG8m7E
 bKMw==
X-Forwarded-Encrypted: i=1;
 AL+hErGU6nfzPLZzGbB89EbM5Y3qiiBskEExogSTdVMdNS6+Vh0Hr43Oo6T60HQJeRfEOoeB4JuucJrQdQ==@nongnu.org
X-Gm-Message-State: APuU4Z88P1y22EDPTNgg1/dzl2o3Tpmfl8b3e4uort34UokI7Ct++aqA
 msOOJWii79tt5dEd0BRycxJmU4LBvrFgr1SkJ3m+WsfhXKsqEU6fyVWC
X-Gm-Gg: AZFdTZcDH8aiovslWN8GHbMvNMbaMRiZAXctY6R6zDgEEdwHAW7rrg4qxvAR4fIXV7b
 L3/Id6/QntVRgzNz+jK/OUmHrt047JwSOqoE9eNraZhgopYcTN69nDB/EgTRWWxXemIod2LuMxf
 lmyVPcyqYFGjU5yrrYPkLMvVr2vD6btKSmdpOex6qa7H+h2RepWc3IaEmjux8q8F8h/YeiD5emL
 V5rUVFZMgbD9cSNt/EEuyA67IJz4zJzL7hJi0NW7vbi5KJco58a5hKppszvJAaMQZV7WNdhTAEB
 J+ESy1DDnzG8mLydMTH45dIDR8BhrbxzethQYY/GwsE3WrHWxBGH5w2m/wkV3nl608iX9ORo6Fn
 DmhJTyQ8RKttdQIAHEAP2q18OxDfHSjHRQHcNFrl4hti0mZPP0rQ9yvri1yvosU3z8X45fA5GJ5
 uBvv7dAwUHHflusk5BAlgVgbgthpmrkb40kRt3c2V2WCgru8QhRpAVZ9NKgtsRn1vCY6Yn+WR8l
 ul1e/0bNXx2WXy1sfl4EVQL9PeR7jVcn2LqM5ECJ+dJrzI2K932KG6fzavZvi2St0iOoq3rQW3b
 Ru4r6b7i95ipeuhxQZnmaLyIjaANfTAyf6/Gw6uPIFgd8PO4KbH2VXZNOB4vh7RH8wgyhtfTDVe
 CLK5+95T5jIx72qshjkZjjx1oRXbHJU0=
X-Received: by 2002:a17:90a:d607:b0:3b4:1220:36fa with SMTP id
 98e67ed59e1d1-3b5e0567aa6mr768860a91.5.1796362302444; 
 Thu, 03 Dec 2026 21:31:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:42 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/misc: Convert STM32 and Exynos devices to
 Resettable interface
Date: Fri, 04 Dec 2026 05:31:39 +0000
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBAF0KuQWTtJWwlBr2Jc0PLRMVJMpxgI4
 e5WXb7N20iRBErnaqOEt6hMscAeKgr3Lt7A0heTM66xztQ8igZOUOTc+SdY83h0jGWNk3J7Ghr
 vW2N7OCrFK2GQ5ddfrn/r7B8I+XvSvn8Af/qBOoAAAAA=
X-Change-ID: 20261204-misc-resettable-stm32-exynos-89f6bb801de2
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x529.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert STMicroelectronics STM32 and Samsung Exynos4210 peripheral
devices in hw/misc/ from the deprecated device_class_set_legacy_reset()
API to the three-phase Resettable interface by implementing the hold
phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/misc/stm32_rcc: Convert to Resettable interface
      hw/misc/stm32f2xx_syscfg: Convert to Resettable interface
      hw/misc/stm32f4xx_exti: Convert to Resettable interface
      hw/misc/stm32f4xx_syscfg: Convert to Resettable interface
      hw/misc/exynos4210_clk: Convert to Resettable interface
      hw/misc/exynos4210_pmu: Convert to Resettable interface
      hw/misc/exynos4210_rng: Convert to Resettable interface

 hw/misc/exynos4210_clk.c   | 7 ++++---
 hw/misc/exynos4210_pmu.c   | 7 ++++---
 hw/misc/exynos4210_rng.c   | 7 ++++---
 hw/misc/stm32_rcc.c        | 7 ++++---
 hw/misc/stm32f2xx_syscfg.c | 8 ++++----
 hw/misc/stm32f4xx_exti.c   | 7 ++++---
 hw/misc/stm32f4xx_syscfg.c | 7 ++++---
 7 files changed, 28 insertions(+), 22 deletions(-)
---
base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
change-id: 20261204-misc-resettable-stm32-exynos-89f6bb801de2

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


