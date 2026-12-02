Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79532606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 08:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yh8oUc2I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYflJ-0002Zb-MN; Wed, 02 Dec 2026 03:32:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflF-0002Y6-6T
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:21 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflA-0001C0-KV
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:19 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so6059506a91.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 00:32:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200334; x=1796805134; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=t4tgij6iHUH9vcQ89wPSdguk8ewH8fg1KtJb0rBuzCA=;
 b=yh8oUc2Ip+KPzvgM38UHB7oBEl3YtXpS6hCEo6w5B232Z9lyDE5zqrkwf6J88suvF0
 70Vzj+nXdBaiRhwrLs08uv9i88LFCWJjLwJq3gVu5FIUuR0CtSYPZC5IWy0nQegO714v
 wQC6c5j9qAv88nDUh9b0Org36CT+brkqTfcRnlZ2sAzYwrJlyJzKOEdg51ZTDBOVIu4H
 dNNy06BA+3h5eca1gAuX9roy7tqRsiPXfcNrBaCM+ScDzUkWnToeHnB8o6X/H6TJjMq0
 aTTehEk4ffktrpgmU24ybl6Ev02PYzQyB3gym6R86MdAtHf9QmzIVkrkLSoLQQUVArov
 I6Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200334; x=1796805134;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=t4tgij6iHUH9vcQ89wPSdguk8ewH8fg1KtJb0rBuzCA=;
 b=PMtI+gpRzgirxwC92ri2ra8MYgIyFUHxH6IiEmw9B1YVdxP5ZonVDcY0JEMqzbbMQV
 SHTGRjoI7ibRiSokxATsHVjnzUt4GYj/EhdISjiHdx5mo+uvbfegZTRpt2fGmKtaqzQ4
 s1+aKcLFHwJCHPSM2G/cpVZPigoE6Kdm1M2YIy0Sa9Bm6hcDpH/waY6q45NsAwKNyrXQ
 vfu0h3HoEZ4lCCPUsDwtF/gCSt4gL7b2cHijKM3MJ42+uZwCHQ8UlUdZ8PHM2BcprzrN
 4bV82ZJsOLc8YG/aBdYYw1AsImTGLBboDS8owL72X+seLM0TS9/KuJyFozmvCgc66+/g
 JoMg==
X-Forwarded-Encrypted: i=1;
 AL+hErEqhhS0DNWR4WqHZk+z4VtbsILdetQag6t4HVaAiekULmYczB7hy+OcS3RTGz9RaRC+a9E3mhIzrg==@nongnu.org
X-Gm-Message-State: APuU4Z+yKj3XSE9cVYdqQ9yDXMPPDberJs/ekOwTnhCOk1u1WBP/1j1y
 tkZiF9yfd6ct1Aw+sjtYrJL9GTHLLmv/qa2l1dOFGE5/Zp/rr88nltBM
X-Gm-Gg: AZFdTZfE+FipDfjnZ90bE2Ok7PLwHjGdnnOv+RGWtJiAu2YixI/4ihGEKzpCLpQsoh3
 BQvBtpDlpoNG0ogw6Iu4qcNql+Rb0vlCYAl8F+j76Lp8ehneSL8l9YJVhDrj3oinESh0V2KXOXN
 iLxhby9wUpR01+WXnAPak7quvL245IkpXwvsZQ90Z5gi/ESG202p/WKmzYxY6i47zXA3DEXQUmA
 tAcoTwNr7Fo5A8YZSLNhaxoJGyzqBZdi+OUfva1NHpSaYO1ayV6/pz3DOdzTiuLunfExoalOVpb
 mxLpK9w6SIZXoviikzVpLpihRnKPmBbBiF6uIlSYKHi/qnOy4C4PKphoMvS7l4tv1XffRry1iPX
 aahHpSo2CWPfJ1u2RefcQqXfpqn48yhVhay4C/Zxqu4RC0xKsa0QIh3RYU4ifdeh2YrxYx3DnBs
 fUGg7ur5WKPTNg9emSovA+2j80bEYr3mucsw7NUdqBBy0gkbAQMnyx48hDkuDZ0NR82ikk7KCOD
 y1Vg0qFPx/uoRh7NKRG1M16d7TZjJ8m3VPSkE0DbF8OL+BLdhSrfXYYRxRhemGqcSihYYGvMuxj
 mhbIV4Svr62sf3hlqj9+1gqqzXDdmktJtftNcd2gJziGya+UmxkIe8bGLtfX6FCvH+3H7ihC7/F
 2wx3k0WYxISEb3ypRbhWIi6YF55L1riA=
X-Received: by 2002:a17:90b:248e:b0:3b5:9a2:c8ab with SMTP id
 98e67ed59e1d1-3b509a2c972mr17246592a91.67.1796200334225; 
 Wed, 02 Dec 2026 00:32:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:12 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 00/12] hw/gpio: Convert GPIO devices to Resettable
 interface
Date: Wed, 02 Dec 2026 08:32:08 +0000
Message-Id: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMzQpAQBTF8VfRXZsan8mryMJwcCU0d0jJuxtsT
 v0W53+RwDKEyuAii4OF18UjCgNqx2YZoLjzpljHeeRHDRuvykLgXGNmqLTojE6gsyJLyb82i57
 Pr1jVv2U3E1r3Zui+H8u1c3NzAAAA
X-Change-ID: 20261202-gpio-resettable-48db03e05854
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Glenn Miles <milesg@linux.ibm.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert all remaining GPIO device models in hw/gpio away from the
deprecated device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), moving towards removing the
legacy_reset callback from DeviceClass once all callers are migrated
(as noted in include/hw/core/qdev.h).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (12):
      hw/gpio/allwinner-gpio: Convert to Resettable interface
      hw/gpio/bcm2835_gpio: Convert to Resettable interface
      hw/gpio/bcm2838_gpio: Convert to Resettable interface
      hw/gpio/cadence_gpio: Convert to Resettable interface
      hw/gpio/gpio_key: Convert to Resettable interface
      hw/gpio/imx_gpio: Convert to Resettable interface
      hw/gpio/mpc8xxx: Convert to Resettable interface
      hw/gpio/nrf51_gpio: Convert to Resettable interface
      hw/gpio/omap_gpio: Convert to Resettable interface
      hw/gpio/pca9554: Convert to Resettable interface
      hw/gpio/pcf8574: Convert to Resettable interface
      hw/gpio/sifive_gpio: Convert to Resettable interface

 hw/gpio/allwinner-gpio.c | 7 ++++---
 hw/gpio/bcm2835_gpio.c   | 7 ++++---
 hw/gpio/bcm2838_gpio.c   | 7 ++++---
 hw/gpio/cadence_gpio.c   | 7 ++++---
 hw/gpio/gpio_key.c       | 7 ++++---
 hw/gpio/imx_gpio.c       | 7 ++++---
 hw/gpio/mpc8xxx.c        | 7 ++++---
 hw/gpio/nrf51_gpio.c     | 7 ++++---
 hw/gpio/omap_gpio.c      | 7 ++++---
 hw/gpio/pca9554.c        | 7 ++++---
 hw/gpio/pcf8574.c        | 7 ++++---
 hw/gpio/sifive_gpio.c    | 7 ++++---
 12 files changed, 48 insertions(+), 36 deletions(-)
---
base-commit: bbece0805c03c25f51a8cd89c39142f4f76a6567
change-id: 20261202-gpio-resettable-48db03e05854

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


