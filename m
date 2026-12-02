Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0130606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UThwa9zv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYrDJ-0000So-8q; Wed, 02 Dec 2026 15:46:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrDG-0000Qs-Vs
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:46:03 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrDE-000715-T7
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:46:02 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8d1aec63541so2824272b3a.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796244359; x=1796849159; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EGwOKoO30RE5NHhZmYP9cikqAOX+4bN1d14ZMeyu1lc=;
 b=UThwa9zvWiLTmirbrbuWXmZWN2r3W+sYK9wL9N0jagmCvq7dKuCqBXDefZosN2Gz1V
 qhQzByxS+DcFxS/N16gvlSiOrmNRcaZUUbxazwegve6KaqT7WsIi7Xk8RvIb7gxnx3U/
 3+aOqiQSWTcOTbtvt+rrqt+Ohf036P9xoPe6iX8qqXTdqMyzZoElG/y7VV39F9HJLZ0R
 xdbg4rqOwY9VSARybrIFD/I+c5a6zxJBcrCZweHuvP6BjOZUIxW5dtTl+K9a3p2XWsD+
 BstL2uyH4LBYBoXLgi4Ubd+Yfb9Yri6tBmNtBkYccO/ZUMFWA/tRbYB/+0rr7b3AbJA2
 kgYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244359; x=1796849159;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EGwOKoO30RE5NHhZmYP9cikqAOX+4bN1d14ZMeyu1lc=;
 b=NYamY0yN4RtRzx+sJfhliGgvaMLFY8pQkFhxZHMQ1aEQmdzujKD5J2LXtPzr8uQsgq
 5WTgQ9qeGfGIKsVg9JfmskpmWuGck6VbjMQxHCA0ZJ4j3IAs3tdfmS2nZUiYISPRCa8b
 3CzCKtKy11YRqlc8s2wTTEgYal7UZQ6Kj7BMZYBs83V6FUEa475TFTFbL/viWi6w0HKQ
 Tj5eWFikogy+Hrzro443+KYKfMxlRfhD8hsxXPpbWcv1sAyorBv6QgBIAZ8tDVmUdYan
 oPBZhmP6lJUH/RXDCNap1feJ69uf+pCDMoKxaRG9WM3JPC7f3eT+RB59Mh0Kw3FP3Dl+
 aG7w==
X-Forwarded-Encrypted: i=1;
 AL+hErEvP+9ukrB+oSmmJLImaM4dQ/6E3y7erraa2OcSP6Nesj9rKhfYimwylR2aKs2Xr4FjfhyXQdgUwA==@nongnu.org
X-Gm-Message-State: APuU4Z/ulJ03QLKA5ShdljMJN+hZElQyhZG7qOIKmwDTAxAR8fa9fYPB
 cuhgp2CXstREHYPb6bz2kr5XxT6bnS8nkPoLw9D7zjQ3ttwKJTkPX3+U
X-Gm-Gg: AZFdTZcv/MCC8k1ZzGl81kPXL5VHQX4BXMoDDDTN/RTeB5+J11IWE/orzcwrSzC89Bz
 GDean5yIPR27OS4T9BcXGzbS/KU/EEw2qCHcvaDSBMhtnPYvew7YXBl6EM8zXhs6EybC8ljKSRs
 K+ZZ+3CaN9mUw1CBGj6qfauxpqFP88JB7CySSLtGhKFr6t9sYHVIzRY99StkRNT+gOuXCOU+rRZ
 bdwjmTK6S1EC727aU2CKPwYT+AXzQpSdE6vD9vGLhq9zcfGBgiiVFQzIyhUDNCEGVl3sVRN70b+
 wtHtN6BSzZ4HbHuNygFLtaKoI62qu1KPzNW4yCMnySS796S6KNSvQ8gjIDspJnRvIqeNjFJ8Nmn
 uB7qrLmNZihocETTlkOx0OKEitQv3XmHOWDTiSwCjw4LvQ7BAg/UZQhbBfQQMPhhCNS7Ddbohp7
 bVPTp+upFDKOp8iWi8IyE3FBMBIQ725BsbWrhQiKnXmwDnueHt9VYZrjIQ7LG4jbhgdMnMvbM/F
 KZoswgB133G+QrJZi9rCy1NKA6Ug01hkUSEV+e4Krj7ZsgTBpkW+FfNlA6ujhk9Mb7o5AHIOM//
 oZocWyEU9uorMCG04S2HOFMbMbRrCb6zFjKi4kAC4rWZcLF0x3iR7Z/eJzWKFzqJ7CnnEPyyDyx
 nJI1ZRFXwl4z4++6N0lX0rDv1CFKM8yrqoivJlevYBFoIcDyiW9hk
X-Received: by 2002:a17:90b:35c3:b0:3b3:cb22:72cc with SMTP id
 98e67ed59e1d1-3b41c8ff73fmr40666172a91.32.1796244359382; 
 Wed, 02 Dec 2026 12:45:59 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm729970a91.11.2026.12.02.12.45.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:45:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:45:52 +0000
Subject: [PATCH 5/5] hw/display/sm501: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-2-v1-5-6c67fb4edefc@gmail.com>
References: <20261202-display-resettable-2-v1-0-6c67fb4edefc@gmail.com>
In-Reply-To: <20261202-display-resettable-2-v1-0-6c67fb4edefc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Laurent Vivier <laurent@vivier.eu>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x431.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
sm501_reset_sysbus_hold() and sm501_reset_pci_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/sm501.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/hw/display/sm501.c b/hw/display/sm501.c
index cacb6c87ec..4cd474f1c8 100644
--- a/hw/display/sm501.c
+++ b/hw/display/sm501.c
@@ -2109,9 +2109,9 @@ static const Property sm501_sysbus_properties[] = {
     DEFINE_PROP_UINT8("x-pixman", SM501SysBusState, state.use_pixman, DEFAULT_X_PIXMAN),
 };
 
-static void sm501_reset_sysbus(DeviceState *dev)
+static void sm501_reset_sysbus_hold(Object *obj, ResetType type)
 {
-    SM501SysBusState *s = SYSBUS_SM501(dev);
+    SM501SysBusState *s = SYSBUS_SM501(obj);
     sm501_reset(&s->state);
 }
 
@@ -2129,12 +2129,13 @@ static const VMStateDescription vmstate_sm501_sysbus = {
 static void sm501_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = sm501_realize_sysbus;
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);
     dc->desc = "SM501 Multimedia Companion";
     device_class_set_props(dc, sm501_sysbus_properties);
-    device_class_set_legacy_reset(dc, sm501_reset_sysbus);
+    rc->phases.hold = sm501_reset_sysbus_hold;
     dc->vmsd = &vmstate_sm501_sysbus;
 }
 
@@ -2196,9 +2197,9 @@ static const Property sm501_pci_properties[] = {
     DEFINE_PROP_UINT8("x-pixman", SM501PCIState, state.use_pixman, DEFAULT_X_PIXMAN),
 };
 
-static void sm501_reset_pci(DeviceState *dev)
+static void sm501_reset_pci_hold(Object *obj, ResetType type)
 {
-    SM501PCIState *s = PCI_SM501(dev);
+    SM501PCIState *s = PCI_SM501(obj);
     sm501_reset(&s->state);
     /* Bits 2:0 of misc_control register is 001 for PCI */
     s->state.misc_control |= 1;
@@ -2219,6 +2220,7 @@ static const VMStateDescription vmstate_sm501_pci = {
 static void sm501_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = sm501_realize_pci;
@@ -2228,7 +2230,7 @@ static void sm501_pci_class_init(ObjectClass *klass, const void *data)
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);
     dc->desc = "SM501 Display Controller";
     device_class_set_props(dc, sm501_pci_properties);
-    device_class_set_legacy_reset(dc, sm501_reset_pci);
+    rc->phases.hold = sm501_reset_pci_hold;
     dc->hotpluggable = false;
     dc->vmsd = &vmstate_sm501_pci;
 }

-- 
2.53.0


