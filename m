Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 631BD606A32A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kkg469uP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYh3b-0005f2-2D; Wed, 02 Dec 2026 04:55:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3Y-0005bb-55
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:20 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3V-0005YK-Ar
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:19 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so5122585b3a.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205316; x=1796810116; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=oSxw7Bhxs6+6PWPgSQaOAU4HaYBupJlN7WXq745lkbU=;
 b=kkg469uPycwilZwLIBg2SdtcjxGdl4oKkfMMDSeJtgQxNxUzX8HxMXD6CSzcpvVFma
 uk2S+d8CoK6SslOZQXN8eCBCk5wvp4CasNJyV2GR6agqK7MUQ9OJ6re3mTjT8vmT/L/M
 UccXe+9NQQ+nbCpgwnj35X87rduuggdrjVFFIaGr+g0mGyTmqrwNvc8jrUVTLAETYs1s
 1vx9vUe0oTxTWSHO/E2bdbJTJObWcDdiOKeJfckcjzaS97KccNI8YWFTpx0TMiK3+Zj4
 GxlnZP3jszsOqhfiGYk9Z1SpDMq6GVRMpzEY0F4rZLC4cy6D99pghWJ+t2mTnRtdAApS
 GSuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205316; x=1796810116;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=oSxw7Bhxs6+6PWPgSQaOAU4HaYBupJlN7WXq745lkbU=;
 b=EMbROU6EdyvrWqefsGDzIEuDb3hLw3YKfxSLCKXeJs1uUO7Hp0ftmm5YzP1RXCUSHQ
 ihG5I5byJS7De0QNH/J8GrLuDtGkukGypTc7mSruqsD7XWX0lZhhuWA8o2RLy7EKzUaN
 X/iSuuARxWJCSCYbv6V2w9IzHhbMcSzbNDmDEqOrhILBqnXXphPkcn4epvH7Ob/zWxuC
 T2v8eUUZ/A5phc0KTAiBWTryc2qb1Cqc2BlWHY0+ni3AP2EncFrRvYHyXfiujQ6QPm2C
 Bp8adBVCFRx34HfZwXa4ZrM8sgnkUbtDmruThNODKsWgXFN32uvCnYJpkl057MXJFDos
 Hd5g==
X-Forwarded-Encrypted: i=1;
 AL+hErEf3Wyj6M3voCven4xPiXzUIkLWoG2Al4faEKY+kbJb1qhTHyihUMy5sSVR5XmmepUE3MTYltqEpw==@nongnu.org
X-Gm-Message-State: APuU4Z9x/9W3z+IJ1T1W/kLVMr87S+8wl8wScO4YIRgzdJxiXzM5QLfu
 OSALp9QG4sj8yH0UfS8uE5UrmaMxq9QIUeum4A8c1RF2aRYsvxpNnLf3
X-Gm-Gg: AZFdTZcbtin+kvUBI6WkwuItvrm2s11nzsDEUCI7sYlx/+rIByScWGhAB2+4Qj5s9XV
 +GtC7zrBHWIvmKmBmt0TFtihFXM5MFM6KlJohLorQu/rZ0+Vaugncu0KaWUOje4TiUATF+SMUD3
 SyuG3n7u7dwf4T5d3jhKMel4/UwiDmAEhTHq2HRWtveZyzVLU24syGbonPGoIeKDaHPVP6XlHK1
 VhDhZ658evYaYdipJmezee+qO/jmTh5n5fl2Yvz4WOzMg9fEMXLrI3Gx94sm89tZz7b/PBuW27D
 u3lEbxmaqsEZ5qqWxVudJAvQ4V9JNuYa/zGXKUaUEkFOiuB1ENt5lQ5cjDb2zheNf0pVyOXvEE8
 EvmwjKDxGDPXoYzKKrl3ixfrS70mt5h/UEMbredd+33vRL58W7pt7XWDfNHYXhhVX8YVZI7J541
 4O1yMqZmwCbV+rN6W6usLs5ij81ueqID10akoaXA5jXpKZrX6NmD8WChOewFLYu9nKrIaA+d82i
 Wvchyd/SKUpbAXW9exx3ng9fg+eXL+dCQX/fChSvcucBDZBNeBX/RRac8q4aSvS+rfpOxPWIAFn
 Fei4n7fHSnSRU9qiWzMp/Bs6fTDVcHFVfjTh0yqJ404gA+M/LXeKYXzcZ5xc8oExHdm1gIr6UCm
 fLR3Vs1ealfhKacKWkd1Nhz+M5PQ4GMM=
X-Received: by 2002:a05:6a00:b8c:b0:89f:9ea6:1dd9 with SMTP id
 d2e1a72fcca58-8c87cc43d09mr37726689b3a.38.1796205315636; 
 Wed, 02 Dec 2026 01:55:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/10] hw/char: Convert UART and console devices to
 Resettable interface (part 2)
Date: Wed, 02 Dec 2026 09:55:12 +0000
Message-Id: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCUAxEf6VkbcBGLOiviIv7GDUiVZKrCKX/3
 lQ3A2fgnIkcpnA6dhMZPur6HAP6TUfllsYrWGswyVaGPobjNTY4Wkv5ARbeH+quSs5pkELhvQw
 X/f6ap/Of/Z3vKG0N0TwvfZXkqHUAAAA=
X-Change-ID: 20261202-char-resettable-2-59d3d2bba62c
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert the remaining character device models in hw/char away from the
deprecated device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), moving towards removing the
legacy_reset callback from DeviceClass once all callers are migrated
(as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (10):
      hw/char/mchp_pfsoc_mmuart: Convert to Resettable interface
      hw/char/nrf51_uart: Convert to Resettable interface
      hw/char/pl011: Convert to Resettable interface
      hw/char/renesas_sci: Convert to Resettable interface
      hw/char/sclpconsole-lm: Convert to Resettable interface
      hw/char/sclpconsole: Convert to Resettable interface
      hw/char/sh_serial: Convert to Resettable interface
      hw/char/shakti_uart: Convert to Resettable interface
      hw/char/stm32f2xx_usart: Convert to Resettable interface
      hw/char/xilinx_uartlite: Convert to Resettable interface

 hw/char/mchp_pfsoc_mmuart.c | 7 ++++---
 hw/char/nrf51_uart.c        | 7 ++++---
 hw/char/pl011.c             | 7 ++++---
 hw/char/renesas_sci.c       | 7 ++++---
 hw/char/sclpconsole-lm.c    | 7 ++++---
 hw/char/sclpconsole.c       | 7 ++++---
 hw/char/sh_serial.c         | 7 ++++---
 hw/char/shakti_uart.c       | 8 +++++---
 hw/char/stm32f2xx_usart.c   | 7 ++++---
 hw/char/xilinx_uartlite.c   | 7 ++++---
 10 files changed, 41 insertions(+), 30 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261202-char-resettable-2-59d3d2bba62c

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


