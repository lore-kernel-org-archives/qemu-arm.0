Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5FCA606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:03:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LCVH7S5O
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPON-0000fa-RN; Tue, 01 Dec 2026 10:03:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPOK-0000dy-Sw
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:03:36 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPOI-0008KS-8E
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:03:36 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3b564fe29cfso1578757a91.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 07:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137413; x=1796742213; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=VSwiHqtpaTNJ7Fdmz5M8n6c5EVkg7SimhJFfPo7o+zI=;
 b=LCVH7S5O8XN5slGEg2Z8QprzNYqQse7Ry9Lv9VmgQhUvvoGH5nAsVhEOcTTl89Dyb3
 q3pLMkXnAyReaaCBrbh9uJirBcEZiEqBJ2xzcxngCFlaofygPaRGz234YotPN4QEQXdg
 wWRlTQsA4aKE56/0QkHHnz5BNi1roIjRKnrX9tnnW2G0PgXHBOePZ+JJjPwro/3tQ2P/
 aH8PbhM9bXnL7fKgx86D+SBHYid6qmI6wL/pIGB3jwtoYseH3l9lhmGuJaaxAyDucBkm
 wzTf7qKDirh9Ihr2fklPv7h0C7KNYgk6B9FzYMPQeix3NwlEUaY+BSCMKnYLGLL7Ja9N
 x9Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137413; x=1796742213;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=VSwiHqtpaTNJ7Fdmz5M8n6c5EVkg7SimhJFfPo7o+zI=;
 b=gv7NN5zR19Y7zGqfE1JOH/y36XVRiKJBiVtL+B4Y9lzwivKACcwos4FepB+LyhCSgJ
 C7bfbOqQxMQhEz110gSaapaRKybBHXyI1o45ZE5m3M7CvuKA1jDRcippB2Aw3NOyH0kW
 L1Iau6Jjq4CYch70J9GYbaKqmLxlPQJ6+O3isQ2SYk+rtzVQd4yrp4ZaAZF2DafITjYb
 DN25wSYv06ubanmJgOV3Af2Xw2SYWCCNVHPe7eUUesdQQQvvYzHBf3IoIO7LZVyPOSKz
 qwpbQZ8xp1/R4h/3ouNi+pCdRKevtxDgId6vitL64uq4LHHxhJeQiozIGk79GKJPb1v3
 uUDA==
X-Forwarded-Encrypted: i=1;
 AL+hErGy+obkYPx4SB7YWeHtCRFRfwtBd3Heua5JP47xcbIhBpOumWqV9VVbnyPlbY7+jrly0LBhYGLLfg==@nongnu.org
X-Gm-Message-State: APuU4Z+VVV/2KFUrSY8iEJMjz1/ShSYTYPjSboPQ2YaziTldpLZrdB6E
 fTA/HsdKILtvarCAytGEiqIRxWo1Ew1R9dQNwkpnVDAzJbarZAqzQ1LD0VCz7AkD
X-Gm-Gg: AZFdTZc67WDZGhN1/mVBnKWHGlF96YfQpQ/d2caNbNWkw1Vtsih9L3QtlNQc897mSx2
 VAnDXnhEdq7CciGs93ywYcDP+Hh0XtvnMUF9Sn7cHhtN3skaFyVZMvWNOkwJCgSrR/W0ftQJE5O
 LGPrM4RKsCgpJDZmE7LPLZZyWpSFiVppLozZyfIPkC9IN/wx+6ofRFmrgsQfNyGa3K0qtApjGOP
 svGVbXPY4YP/iuZ/rljp44mwo/gT9oBSLdBzgO4zQYQDL9ShFcuQFt0Mjn/DEbGSj+RVezS6Qel
 bI9Q2a5x02zoCiDPY8YQoI2Njjtm45ubT34UMIgQX4pjRg4LvLwv2+cqHl72toD0YCYYr3zHV0r
 E+fMCuTT8rYGMkCtDxKoTMP5ZXXTQyrf+GiX2mM5Foefiz00SUmy2G8xw/Ml+rj5yxCuwdweVEt
 y/ex3VGuq6ghlGPZRS7HGf4Y9gMF88H1Y2mE2KSfQblLheAua1Qxs3vebStww5UuhwwFoMhl+FP
 J+u4VSybpNcpVFPcdg43UDRfJG4uGzCr7TsOouXFOmJ2wMyKiiWSg9B5EYBt7duTOJEwQsDKEQK
 lS9f390uk5zzSDFAt6NaChqL5k2ZJGdI0mXIWE2lObP830oZJTY4K24u5ZBw3Fizc5YlNqRdGqb
 eCUnaRRjjmhHuRM8FIWvgaKTDpH5dG8WD3w6tqP48pBpWI4jrwC+J
X-Received: by 2002:a17:90b:1dc2:b0:3b5:32db:117 with SMTP id
 98e67ed59e1d1-3b532db0508mr17078747a91.53.1796137412621; 
 Tue, 01 Dec 2026 07:03:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b6fc28asm29133768a91.1.2026.12.01.07.03.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:03:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH 0/4] hw/nvram: Convert NVRAM devices to Resettable
 interface
Date: Tue, 01 Dec 2026 15:03:30 +0000
Message-Id: <20261201-nvram-resettable-v1-0-eba0a38e92cf@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWRtIgkbwKsVF2vytI5qWmViE0
 rub2uW3eG8lhTCUbs1KgoWVp1zhTg31j5hHGE7V5K0Pzltn8iLxbQSKUmL3ghlCugabEs6XSDW
 bBQN//8v2flg/3RN92T+0bT+mrjjcdAAAAA==
X-Change-ID: 20261201-nvram-resettable-f6d760dde45a
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102b.google.com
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

Convert the remaining NVRAM devices in hw/nvram/ away from the
deprecated device_class_set_legacy_reset() wrapper to the
ResettableClass interface (hold phase), and drop the empty no-op reset
handler in mac_nvram.c.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Oscar Alejandro Sánchez Lucero (4):
      hw/nvram/eeprom_at24c: Convert to Resettable interface
      hw/nvram/fw_cfg: Convert to Resettable interface
      hw/nvram/mac_nvram: Drop empty legacy reset handler
      hw/nvram/nrf51_nvm: Convert to Resettable interface

 hw/nvram/eeprom_at24c.c | 7 ++++---
 hw/nvram/fw_cfg.c       | 7 ++++---
 hw/nvram/mac_nvram.c    | 5 -----
 hw/nvram/nrf51_nvm.c    | 7 ++++---
 4 files changed, 12 insertions(+), 14 deletions(-)
---
base-commit: 9751c62358073580cbf330a4df22077a7c6a407c
change-id: 20261201-nvram-resettable-f6d760dde45a

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>


