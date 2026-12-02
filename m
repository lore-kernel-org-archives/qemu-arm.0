Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E16DB606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nvk0LqkZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr5q-0001R8-LG; Wed, 02 Dec 2026 15:38:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr5B-0000ot-1H
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:42 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr54-0003gp-LM
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:36 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so7110046b3a.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243840; x=1796848640; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tG7xST+pyAngyqn8j8o2rOzKzWCt1211InrU7mYI1sE=;
 b=Nvk0LqkZzmuSPHCLynPRrp86EmRCkc0t1ghnDk9F39t6o2TebFen0i3HtbA2uKkj/K
 JTj0I/PhjuUU6N1F3W7Bl3rgXc2byk951fS14mun1CTusIvLORaQPkqx/A95w/y2pa9p
 Nd2q7ARPgTSEeDudm1KMSYr6KBLU8e18dE11L6Pam38lvoI6SHVtfoSUnKKvdBPZulc2
 HiCfXL2edDJkeLdv1JViO5jkXl7xEEXHSTe4B1zpcvo2nnXScSC98X/riGIsCMa6tq/6
 t9dR+Vb4w7y2hnYDId/iV6nNsM+OAZN5Sc0FNZhaGXr3Uf/Gtii6y7gylrtvC2eH3Gr/
 5DYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243840; x=1796848640;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tG7xST+pyAngyqn8j8o2rOzKzWCt1211InrU7mYI1sE=;
 b=TjAN8xY7piR0nfZidQsdLaow5dNwkk2uP3V2MGn0cTXBMgIRQynaGYY78zaVcx8f4R
 Ye+T4eE0Huhc2dRV+3ycD6OkAJh99kOnJbVOr47PBpx8Fj69wcwCARQJoeZ+Xai3OIXP
 zNX2CkJ011DMjatg1M8PO1bmZ1hxRcOCy2FGAUX3/7NnD51KYc6MP1gcoCovbTacyCoW
 TA2yma9jJyjXrCtcIRx+t37LdqEW6HQpX9LIZrUY4hvbmQhI1TFTUnLj3Z9G1k3xgA0O
 FJEZ1OH56UGERQzD9K6hmoSjWN+uyN9aIJ1GNszmK2lowZRo9hh5OtZ12KtB7ouWCCA6
 zmWA==
X-Forwarded-Encrypted: i=1;
 AL+hErHgr0IkYRoFWU83hdlI53iQ2avLhFR/rb0XJFoLCfBdfB6Nrr6fiQxRV7dSANt/brpPXFCPEfd0FA==@nongnu.org
X-Gm-Message-State: APuU4Z+NYWUqn/spVay+LFqmxrjlfH4LCAy4+vIv15T7yH6CS9AY2Ecd
 ntr6gMTDdvbJEIQMqdYs7B4OB+ccBVD+d+LtTsKkRGg+i5ABHwsTHiJl6vGi4DNf
X-Gm-Gg: AZFdTZd5PwnfQE11oc+WBFF/s+IzvTQjBn8tqw1aBtEnkGlz5AaOm7zmvvaeGqeA3gH
 yeGcEUHmCnDmkoTDNpBq+WuHoy91SNUOCTwqhFbr0S95Gnm/pyCz88Wp4g2NgQxwHBmh5U8Ec9v
 7GttnmuJ4503xAClvg6xBpEQOSR8yOgNtLTj+hiIBZnJqJ2gI/w3ATzYKraK/KctBr9JcomQknG
 H4Un0drzWnV0T5X//br2xQMpWHBinKNfKi2QR5Eu9jRvpyLcWrlQDu7l1icKCYNux6OKslXg/FI
 xb+T3Bm3xu0Fr3lrUpXoOv6OwWRZoGdDmTGFoJPJiTGUwbNaX7aAhJGjBOaeTrM5YKLVyg7xFak
 5ow1tBI43vpbVPfx32kjViiezSzzduE5DjfNCLkZteZ9sdvxfWDttBl8J9c6H1u1KV5rWWtdkKW
 aiFzGU7k0uNFhLwkPyT83dcL9OzLXElrnE6aEwPn5toXqA6pbEl+uxNGNTL13luChxYtDiBe261
 poKnE+OSUA+ti9cb/mBCWIhgHCG9XGJBlG2hTfnbRQkSDC/kss5fO5CnnJicqapNnwZz0pM35cL
 XngarMKhSjbrh+wdgA1SFR/tpUGGY7hlnfk4GJOCk1T6gRzL/xF4LvK2dYDemKrXEwx4eJjZQWo
 YHen12FKqN6RZ+TwK1ycul+04KlG68CU=
X-Received: by 2002:a05:6a00:94fb:b0:8b6:4eec:f50d with SMTP id
 d2e1a72fcca58-8c87b8da3f2mr38842689b3a.12.1796243840163; 
 Wed, 02 Dec 2026 12:37:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:19 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:13 +0000
Subject: [PATCH 08/15] hw/display/qxl: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-8-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
qxl_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/qxl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/qxl.c b/hw/display/qxl.c
index d5f9771f5a..21eecfcbe9 100644
--- a/hw/display/qxl.c
+++ b/hw/display/qxl.c
@@ -1258,9 +1258,9 @@ static void qxl_hard_reset(PCIQXLDevice *d, int loadvm)
     }
 }
 
-static void qxl_reset_handler(DeviceState *dev)
+static void qxl_reset_hold(Object *obj, ResetType type)
 {
-    PCIQXLDevice *d = PCI_QXL(PCI_DEVICE(dev));
+    PCIQXLDevice *d = PCI_QXL(obj);
 
     qxl_hard_reset(d, 0);
 }
@@ -2612,13 +2612,14 @@ static void qxl_exit(PCIDevice *dev)
 static void qxl_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->vendor_id = REDHAT_PCI_VENDOR_ID;
     k->device_id = QXL_DEVICE_ID_STABLE;
     k->exit = qxl_exit;
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);
-    device_class_set_legacy_reset(dc, qxl_reset_handler);
+    rc->phases.hold = qxl_reset_hold;
     dc->vmsd = &qxl_vmstate;
     device_class_set_props(dc, qxl_properties);
 }

-- 
2.53.0


