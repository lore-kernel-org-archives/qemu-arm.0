Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA243606A325
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DslJkpQ9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2EH-0004Hf-Co; Mon, 30 Nov 2026 09:19:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EG-0004CO-Ib
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:40 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2ED-0002Lm-8i
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:40 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f0414c1062so62406555ad.2
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048375; x=1796653175; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=iuQCd2NDqAqh/15q7znq19EShBiwepm5KFeZ/4vlkaA=;
 b=DslJkpQ9bYmfUSLuz9fcz/uX88ruor7OsSQNv16eRduBkEYTiXm9aU/RDBPL+CBtsn
 YuQOu3uOzgBICh+uxfo2tO6TqqN8YFS5wczOHmeBk/5UHrmEU3e4K5EEUqvan0gcP6KM
 DPsBg2Up43xGK1IC0kuZglrHmtHV/mTTcEPkhsKA81MOrzxUyvEz/I7r8B9jf/xtb9DT
 OVOiWtb5Jg5W7gbaDabOzgV1Wb4oln0lMZ8E9LlTD+H3S8EqNS6PHHQvkwKw7tNjY8yH
 E8VOIV/3wrO4zpHC44s3w1647kyeujxUExlWoTK1OFCgkswdhb6587DVCnIQbL4wO2bF
 HSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048375; x=1796653175;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=iuQCd2NDqAqh/15q7znq19EShBiwepm5KFeZ/4vlkaA=;
 b=oL2DLCJRVFG9eH84z3QUsxWafp+zPx/AI1yHXLw4dYf9pCIO8+GHExu5XuBJBM9+y6
 1BWAeuiz4CHz9p1RazqpX4+rbMDMNLUUQedb4PZm1NpFTGTZyeZmt5IXFbBjSfMbXsjs
 fnsTtbYwv9OvES4iw4wKIu8YLOoWCGD9WsTewfuA/a78AZxSEr+uiahLIRGSKe3AR6hP
 NV+999nUH8ysyIhEei4cs/H9jy/8cuG+0UOEYDKMmhe5WKb21qi1UzzwqTRRcXzJ8BV/
 BHMh1e5fy/QIiaFUdx+csc14cpHsV920SHDjGgOfG9d56JRETlNHtBVW4i0yL9lfkrOX
 T4Sg==
X-Forwarded-Encrypted: i=1;
 AL+hErG55U9B5v1aJTBN4G2eSNtPMLY+A7mr2EyOHKbBmqry7w4xx5AW7mesWtqjDnPzwx2YNo1AH7Od5w==@nongnu.org
X-Gm-Message-State: APuU4Z93+V1f1ZaTBBZD54BrN+7XFRE7gvrrvVyQoUCq5NaK4xsKm0B8
 C/0/I22S6OKdbyJV8xEY+HC2ZUT9x24T5UOIG6gYAK5zSpvU9BFFqdqc
X-Gm-Gg: AZFdTZfGgfi3kTNnw8h8AEwNNONK//15e6JNsomS6ck3jaVwWqZJ0ngn9njgF28Duta
 G83kss9M1BIlPqc00GjW2Zvs+GQK6uEmrC/QynJc5bg87nb0zMC9RgoM+h35wkXVH2gaJ/YcJa3
 +R5bqoYoXU+819ty/ibJPG+W7TrrjjLaE2Caycut5pFRcDR5tmbmHJcE/YtQArZ3bzk5xyDC7FW
 ELpWvr9frrRaYKbFYwZShH9dNvRBariJHWN7swoYUcDYK4pQpw9IQPgH0m/yfhyjS8UY3hX3nHK
 jicW0OGzLqw47Vgu5uiGODfoEldF2ZoFgik76q6tXRQM83luYaVZRcZjPtZFsFUDuvBxxb/BLag
 zk6/ws1Jd5+YiGAq22AIhSJHT9tTJBqqLK6Ulq9BpeOmqtanw12ZK4BTfRf3Cx4YXK1OazWBYA8
 WUNs6IT91S/YVMu3+4Mtw86zUibpccfyxGWRYu/Ju/VFp072XTXcwEeqLfkAvSxpVw+mf7j+qTE
 iLyvYtFWssPvdw1oxbckGEgLkOCIpITygr0HoAR5q0t4A+bEefASTDPALvVLXePkcap0gCG+aw7
 txKlcPlfM6JUiDwQRHq2m6+g20aYGwen7UUDBU/qAyXwp/Hma4fu5f548BAm6c+fArozywoZ5f5
 Y6cSyNmVPi9/bA6gitLmeHqLwH7O93as=
X-Received: by 2002:a17:903:2b0f:b0:2ef:e5a3:e5c2 with SMTP id
 d9443c01a7336-2f03edef68dmr317833715ad.0.1796048375571; 
 Mon, 30 Nov 2026 06:19:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:35 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/8] hw/sd: Convert SD/MMC devices to Resettable interface
Date: Mon, 30 Nov 2026 14:19:30 +0000
Message-Id: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrA1kIhb0KuIimt92imjJxFIQ7
 26sy2/x3k6KKFBqi50ivqKyLhlcFjS+/PKEkZBNzroHc2WNBhOhSMkPM0xwDbPnqbZVQ7n5REz
 y+/+6/rZuwxtjuiZ0HCfyxuHqcQAAAA==
X-Change-ID: 20261130-sd-resettable-d2911a1f5039
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x629.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert all remaining SD/MMC host controllers and card devices in hw/sd/
from the deprecated device_class_set_legacy_reset() interface to the
Resettable interface (hold phase).

Where internal paths (MMIO soft-reset, card insertion, or CMD0) trigger
a device reset, extract a helper routine so the Resettable phase
method is not called directly, per docs/devel/reset.rst.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (8):
      hw/sd/allwinner-sdhost: Convert to Resettable interface
      hw/sd/bcm2835_sdhost: Convert to Resettable interface
      hw/sd/cadence_sdhci: Convert to Resettable interface
      hw/sd/npcm7xx_sdhci: Convert to Resettable interface
      hw/sd/pl181: Convert to Resettable interface
      hw/sd/sd: Convert to Resettable interface
      hw/sd/sdhci: Convert to Resettable interface
      hw/sd/ssi-sd: Convert to Resettable interface

 hw/sd/allwinner-sdhost.c |  7 ++++---
 hw/sd/bcm2835_sdhost.c   |  7 ++++---
 hw/sd/cadence_sdhci.c    | 14 +++++++++-----
 hw/sd/npcm7xx_sdhci.c    |  7 ++++---
 hw/sd/pl181.c            |  7 ++++---
 hw/sd/sd.c               | 14 +++++++++-----
 hw/sd/sdhci.c            |  7 ++++---
 hw/sd/ssi-sd.c           |  7 ++++---
 8 files changed, 42 insertions(+), 28 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261130-sd-resettable-d2911a1f5039

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


