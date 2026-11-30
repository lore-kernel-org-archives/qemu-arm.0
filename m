Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99194606A32E
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OMngPfdy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1vx-0004Ag-M2; Mon, 30 Nov 2026 09:00:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vs-00049J-SF
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:40 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vr-00066F-CP
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:40 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8c4cc85a315so6686922b3a.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:00:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047238; x=1796652038; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iAdIm+AqOw59tXby/44UW3ORsYVTq5yDAx0DVZ+81+8=;
 b=OMngPfdyvWM3AX2m68bxn+ftV27nHFoPumF95vQ4nojpOhO1Ay75nespchfCosJJDC
 UFQd2Ok3vtNB4K36hu/Yvne9FfLERph/c0foaToUj4//r3yQlZcZ0X9rSXXbYkhoGAJu
 CGPYQqVtrVWurIjpTWDoHUA3uh0yPszULGP2AZUAy7rUYdRvIxlcUCJFce/Czn5Yg9o8
 y7cmlMU4OTdcrnFYWsWh00herKARsAJ2Ws6E/irCuQOTuRNIl7i/neJXsFkgopA9guNM
 YpzIsRGIbT3j+IJfcnzkDkhDQhQVzu5Wf5wuVfNjzOurUAE7kAQIhsaE9DUNwGPzesVG
 HLhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047238; x=1796652038;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iAdIm+AqOw59tXby/44UW3ORsYVTq5yDAx0DVZ+81+8=;
 b=E6x8ed32rhbnvXrVG98aULzRgDQN5fprsc7FtHiKCa2OryKRCBrbupmBX6Ljlb5rxi
 GEmZtkEk8Twx61ghtJH2qO/BK4ezTpn1a1+cM9YzfwRmYeRBspZ0ORsba7CiU+hvw7zq
 zQeLnxxBZH6sJa9BkvsjP+QmrpBqz3nVRwbz8tjjsjT7muS2cNEyTE6FfoCooVg3HnjJ
 5gsufj5Hr+2YYdTNJHMUjuXy8HQ18JgK8a8BXVf4nTCM9L2R2/+xiyGNfWMNTGpUv6mu
 BIagKdmN2m87CjmpTAWa3PpnAn2Nft2ByVxmC3x7eDsRW5LfeUIOS2qO8D7KacPX34Mv
 fYYQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGY3DbESLLCl/E3SxTq2oZk22tNTP5IujETruaPpNqJpGNauyLnYS0JzVdBPM8dZ1P6dxW6KN44rA==@nongnu.org
X-Gm-Message-State: APuU4Z8FLdURyrQDQTx+4PQqw2iCHPYiojbgi+SuTn/+ie7IkaIjmxU7
 q3lCqQ6MUufq9Z4EEUt3VOdwtFZdkoDstBbmAMvurjNP5206BZ1OHleV
X-Gm-Gg: AZFdTZcOiwq/igEutYIDFi2j7d0HDUGHpo0bSOcBB1RzLghWDUbatfodlHutfBRPXGd
 QO/as0TUAREhH6McVNhkDtkE6ABZVDK3dNs9WkDHUoJIhaJJhhNZv/qal6Aq48KOaGtFhowdWh3
 fEN2ksI1XZLcP4SVhlPQ8PPhH8VCU7nETjIE7q5JuyGLbPMDd4KlIMNhHxX3VPM0NIUkIUUyG8n
 4m6SX3G1wqvHX8t/7GkzUBK/8eN3BdIwoEskiM9V0d8Cp28eovRO+YpnlYrqc7CBnVEV4XzW7C2
 zsf2lkld+3RAqFhqDQjW7VcGGmI1XRKHO/cTwZ6q0KG9GOoeB1GZWcAx4A3lFr+opr8TcK63fjN
 P3wzdSWVaIw6jy9oxLe0j8o6l5FIssZEYh/oCxBOXIv9be5mawN6UoQq3DfLJhkB1pRaAY/nn6a
 KmJiA/qCM8xt8T8rZCazakvGXA/4IAmwQBTcipzsqpnrnhBtvLW/cHBd7m5AnQHa7px43wJZNqe
 gwaP6UXNn5/fjs/QumREkfYN8j/skqgQP8EM6ZsNaPIKSI7p+BNTiOuCPsN7/8JrMNssD5y5+OM
 JasIBCc8Rg4kXqOEVaQqFMpuHfKCJT2xkcaEvkptKJg4Opq1g5sGPdHFKIBUxjLH/g1I5BkQ2Fm
 4VpA7J9fZMNgwQy7PtPkyMi/lQHNr+3w=
X-Received: by 2002:a05:6a00:4299:b0:881:4b67:ffd with SMTP id
 d2e1a72fcca58-8c87bfa7f89mr33226458b3a.26.1796047237520; 
 Mon, 30 Nov 2026 06:00:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/7] hw/i2c: Convert SysBus I2C controllers to Resettable
 interface
Date: Mon, 30 Nov 2026 14:00:34 +0000
Message-Id: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWdukLVKMVzEs6PgDYwyaTiEmh
 LtbZfkt3ttIkQRK12qjhFVUXnOBO1XEUz+PMHIvJm99cK62RjybBEXOfXzCNC3bcDnXITJTid4
 Jg3z+w1t3WJf4AOffhfb9C7x8bk5yAAAA
X-Change-ID: 20261130-i2c-resettable-57c068436bcc
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x429.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the SysBus I2C controllers in hw/i2c/ from the deprecated
device_class_set_legacy_reset() interface to the Resettable interface
(hold phase).

For controllers supporting software reset via MMIO registers, extract
a helper routine so the Resettable phase method is not called directly,
as required by docs/devel/reset.rst.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (7):
      hw/i2c/bcm2835_i2c: Convert to Resettable interface
      hw/i2c/exynos4210_i2c: Convert to Resettable interface
      hw/i2c/imx_i2c: Convert to Resettable interface
      hw/i2c/microbit_i2c: Convert to Resettable interface
      hw/i2c/mpc_i2c: Convert to Resettable interface
      hw/i2c/omap_i2c: Convert to Resettable interface
      hw/i2c/ppc4xx_i2c: Convert to Resettable interface

 hw/i2c/bcm2835_i2c.c    |  7 ++++---
 hw/i2c/exynos4210_i2c.c |  7 ++++---
 hw/i2c/imx_i2c.c        | 14 +++++++++-----
 hw/i2c/microbit_i2c.c   |  7 ++++---
 hw/i2c/mpc_i2c.c        | 14 +++++++++-----
 hw/i2c/omap_i2c.c       | 16 ++++++++++------
 hw/i2c/ppc4xx_i2c.c     | 15 +++++++++------
 7 files changed, 49 insertions(+), 31 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-i2c-resettable-57c068436bcc

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


