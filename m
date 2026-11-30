Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45284606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ckkX3NhY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY35X-000449-Lu; Mon, 30 Nov 2026 10:14:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35S-00040V-DS
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:38 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35P-0004AV-64
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:38 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso7478678a91.2
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 07:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051673; x=1796656473; darn=nongnu.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=jB298QpVEtpc0YonoV5nwPc8fTW0rT5GKShpqe12UUs=;
 b=ckkX3NhYrQvvQ1s++ZHt61b2u6FAOe5gbqM9knUmeRoohLf64PNGdgqcTVA0SCb7z+
 K1CxL5XnVrB3aT4Y8IKLz9mpfUxCQllxsIA5JvUC8jCYFPkvUVB7XRSRH+n6ASUTY2LZ
 gLGSe75BfHiN6fQDZDGC1I/mhMHvz1BbSNeLm7il0lMVHLe9BOOHdXhWKBIPHPTaF1IM
 a0J1vfQcs0tXfdCrekWU63SejkwszMQOm4HS+dxEAc0kqz+0G7Ym+0k7Q/NwVoeFwFnv
 VeX2kymrOrsb78/e9DdA08kB6I9QkxCsJs4d7BFM+49KT4VgsBGf6JrMqktX4smF+WLy
 kA2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051673; x=1796656473;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=jB298QpVEtpc0YonoV5nwPc8fTW0rT5GKShpqe12UUs=;
 b=M+eFqZ4dKHP8pmS3VXsEM16kdfVSFp/F1sPl8PAIC3KOWOojaPuwGjjsYhMLvMwZge
 zW6xvrLMHuhC8kRDnJ7dTo793CL5KACiWGEzAQDS6HEj+vN2qxqvfzt/L6ihs64jBG9/
 XNBOGvuSBHKOGprcoiKE5J649Nc0AgONlbo8HQOUQrluaNmQshbSMR2eyl8p9/pWYj2/
 y0CHjVa9uIX9hV8Ruz0FnTyvk7DPH/d+ygrRsRVhrt/xW65Ka/09VnZbZy5GQkP4zkIu
 GHLTDEkFVtG41KmpB1vv0dcw6ZWFP0bUk4m9Al3mC0J6W149Fx8OflUh2dEon9JtEivD
 74Rw==
X-Forwarded-Encrypted: i=1;
 AL+hErE2eb3VLqJSiAA3Gc3B5QBqv5OSqO/0TrhPHslo0K1v4m90tKA0gnve988jpWdWVhMUz79Knytk6A==@nongnu.org
X-Gm-Message-State: APuU4Z81OyVBto0pI/RDKuDCY37YavITm0+0yuBrOS9Jx8Ht1b7pvsrc
 KpRxbgwGMKeF7Y5lhXAnKyCIWLW54Bq/hBpTCnzhywi3KRF9MftdVqM5
X-Gm-Gg: AZFdTZe2eJMe5dR0v4lzcuZLP2x+oc7WQXYJk33Q2Fw6X6KQOlNxO/wVDlB3fxrbNde
 nXrxl9do1mJ7LWWymkyofRcvUSplSGJ2y1GclxZQSgJ+WapDEvzo3zfkKgzSAay3NojkphfXjPp
 rIb2Y83+aDfz8DixTEgnguXE2XfGYHwkahQNIoc7FtQvKTCQaCmVBrVx/0dLao0CnZYEHPW4bfR
 x70sMA9wuD8KHb3BCf4vGu6jIZM0RAbMrVN6Q2EVuGN02Ok3Y+g/NEVO6hIneRuy3ADC8aTVT+6
 S9dDxPqYhTDv57XqUWvUW3rtGDCm4M1GwI7+mzwRJ2ykzNzmsWuBKIgepD3HXkudyHGxFpilRj3
 ZWZMZKtalXhmgm0IhIy81HAIvRTxBKvby0sXTgLxtgk+W7szKnqUx6+/kmExbnuy1GChJuy1O7R
 QZdqG2SXk78rkccPZ77G96VrjgjKSwsyO7iLEM4otdssDLFxZc2vtVu1o4oml2tfPY8RW5N/lnn
 SSM68idDYzjh68lXwVbO7+Gs0mofB+2M0YV2HmbB3bdKDDjrDk/4fHZxaHbmp+WqeLykZOSAaB/
 4eUW+79lxUbiGFHvncgIMtU8ydX430s7GWg46ZsD8mAZhuZYqPcDePioKL7BWh6MgRRiAstG5T/
 4Rt1Sv8vPpBTA1yxrEK3AmAJoffKIiGw=
X-Received: by 2002:a17:90b:4ec5:b0:3b3:adea:4b04 with SMTP id
 98e67ed59e1d1-3b41c948521mr30999434a91.36.1796051673276; 
 Mon, 30 Nov 2026 07:14:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH v2 0/8] hw/sd: Convert SD/MMC devices to Resettable interface
Date: Mon, 30 Nov 2026 15:14:01 +0000
Message-Id: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBBFf4XM2po+AIMr/8OwaOkAY3iYTiUaw
 r9bcO3yJOeeuwJjIGS4ZisEXIhpnhLoUwZNb6cOBfnEoKUulTJSsBcBGWO0bkDhdaWUVW0hTQV
 p8wzY0vvo3esf88s9sIl7ZDd64jiHz3G4qN37116UkMKUxuWFyy9l5W/daGk4N/MI9bZtXznc+
 fC8AAAA
X-Change-ID: 20261130-sd-resettable-d2911a1f5039
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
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

Convert all remaining SD/MMC host controllers and card devices in hw/sd/
from the deprecated device_class_set_legacy_reset() interface to the
Resettable interface (hold phase).

Where internal paths (MMIO soft-reset, card insertion, or CMD0) trigger
a device reset, extract a helper routine so the Resettable phase
method is not called directly, per docs/devel/reset.rst

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Changes in v2:
- Use direct (SDHCIState *)obj cast in sdhci_poweron_reset_hold() so
  sdhci-pci does not fail QOM type checking (Bin Meng).
- Pick up Reviewed-by tags from Bin Meng on patches 1-6 and 8.
- Link to v1: https://lore.kernel.org/qemu-devel/20261130-sd-resettable-v1-0-363b45b4769d@gmail.com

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


