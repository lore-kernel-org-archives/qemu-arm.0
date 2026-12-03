Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09C9606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 00:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ns65l2K5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYukl-0001Vi-Fe; Wed, 02 Dec 2026 19:32:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukQ-0001QX-1T
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukO-0004DZ-C1
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:29 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so80784055ad.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 16:32:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257947; x=1796862747; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8UMldD3CX7lebymeMXQgIVWLwHZ5LADmYiNLsFLlCrU=;
 b=ns65l2K5b6D2KgcXLkVx7vXL6/1Rcp6/207zwMaMASgkTQGpaWxoaaSCQNah2hLaJO
 obe8lNEcT4HtrhJkX89pzMhq2FqlyeQfpB/h6vsgKSpP9blrlShr3zf5v7gaZZK/nERs
 baeuHI+DBg/I/NG88rv7wczaHYPA7GZ6YAyvDrjuDoz+xu7xYuS/VKvD5YbwEDt7oQTs
 bR39S1KdcebjFwTbvT7onCblN3GD62b7C9wroAtot9SVR6qIv+NEiQvKxWey9wuPTXNx
 20YalCvPrgJrHuszECRb69BW9CsSSuGxvHZN4WmG4jucuVcBi18nblT+rCkVOA6VBlnd
 gYWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257947; x=1796862747;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8UMldD3CX7lebymeMXQgIVWLwHZ5LADmYiNLsFLlCrU=;
 b=NGgVYXkvZNVvsI8DM5RrI+4SmF+4wJ+M0hbkW8F2QgCbGWrQuMbHedQAcKH1DUCLjn
 ra34rm9H/iL7maV4lili/cAu9KGBcDkwufD5t+3xoydjUzExlA7ngqBsKSkFfK6IcPhA
 B0QqsIQSesMmkOFkvUA20HplYxH6+46S9RwpMS7XIx7hKIS/byyGTNip7vRI2jUokjxP
 ddE4j9+J4m+s1AqN2wD0/Hba7uUw3Qyh1nyoFPeYh0Vl5T4F2YljTpQ8lf9ma8W+KOrS
 CIC3gKpYXDGezT89/CctWUG5qdz70XfYno9kJ6tSe0Gm0+dKox3G2LCGK2Ri5AOXUWN2
 kLnQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFGa9FNFl/r3CS0okADd7OGt7I+rvWEWZYg7F6Q95ydk5wcBnah3XMvWkJOjAD6t2gaKa7YAdFa/A==@nongnu.org
X-Gm-Message-State: APuU4Z9x2hDdYeSExGqpZV5/mCdIrKM3zAn7WCcbaItow/mRmzMdvFfC
 GmVTwWPAlgLX4MObdgREGULq8jkA/KlwLoqWWfAOQe8Zkv0hxjWkJ4l/
X-Gm-Gg: AZFdTZd8rpTBXHfoz+EGQbXLXK76MAuI2RWXYfdZYakTB+ogmRPwk+wCkgH/iwM4jWQ
 iDPkW40Z95bxbjnzLVJcboWE5Gwj2oKHUpuXE5Qt0mrSxL+zMpbMLvt0f0+nh686vEN3NLY+9Cn
 Ujs8ZCRcCReh8kYI8MkAeT2l2/5kEfbFLvwdFTWRHTAwDDkcLY28Nb8hX5UtnJ2CYGm+RrwRVpt
 SgVpGSfFT5Q/0LwOIEsuMsL1mnNBDfIg1iAs5tJFnDNss4x+Dk/P1NYrZZZzaTEWoW+3h9AxEX6
 5QGeGUvf2nuBF65dL0flWK2+rKsMFA84ImRxwjsQKZlxxY8gZRa1eveyJSXajsQYe1Oq02DxUpz
 ANef62jYwaK9FHFRQKfrgzmWtL6N4jZQtl3hj4hWT0Obh6mG39i5tO0Ps0qj+1+qYU1+ipKSyBs
 is/o9Uy6/uc83ip7wYl2oTl27kEZlavBTKfHg+CIo/Y81x95mXyG4DcSFVNHGJkjKODWVDxGmD3
 4vWG6F9NK6Vq36vFAG2kwrrUESL16ToRef8hEunsPHWaPllTBa8XzJ5Opl80HlJy/1g2Ssu3Brq
 ymjQQ7JXbxVC5HoSv/TcXdzQ6T7utKGh0+KDWj44wifEgq/cgc2fBJxfBFih0swp7G8yZBYd6PY
 KZCBe0992r95vrO4jcrTWaQil5ruqBEA=
X-Received: by 2002:a17:90b:2f8f:b0:3b3:ba43:54c3 with SMTP id
 98e67ed59e1d1-3b41c942998mr37871010a91.33.1796257946979; 
 Wed, 02 Dec 2026 16:32:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:10 +0000
Subject: [PATCH 6/8] hw/net/rocker/rocker: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-6-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
rocker_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/rocker/rocker.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/hw/net/rocker/rocker.c b/hw/net/rocker/rocker.c
index 910dce901b..49f8d8b4c2 100644
--- a/hw/net/rocker/rocker.c
+++ b/hw/net/rocker/rocker.c
@@ -727,12 +727,10 @@ err_out:
     g_free(buf);
 }
 
-static void rocker_reset(DeviceState *dev);
-
 static void rocker_control(Rocker *r, uint32_t val)
 {
     if (val & ROCKER_CONTROL_RESET) {
-        rocker_reset(DEVICE(r));
+        device_cold_reset(DEVICE(r));
     }
 }
 
@@ -1431,9 +1429,9 @@ static void pci_rocker_uninit(PCIDevice *dev)
     }
 }
 
-static void rocker_reset(DeviceState *dev)
+static void rocker_reset_hold(Object *obj, ResetType type)
 {
-    Rocker *r = ROCKER(dev);
+    Rocker *r = ROCKER(obj);
     int i;
 
     for (i = 0; i < ROCKER_WORLD_TYPE_MAX; i++) {
@@ -1477,6 +1475,7 @@ static const VMStateDescription rocker_vmsd = {
 static void rocker_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = pci_rocker_realize;
@@ -1487,7 +1486,7 @@ static void rocker_class_init(ObjectClass *klass, const void *data)
     k->class_id = PCI_CLASS_NETWORK_OTHER;
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);
     dc->desc = "Rocker Switch";
-    device_class_set_legacy_reset(dc, rocker_reset);
+    rc->phases.hold = rocker_reset_hold;
     device_class_set_props(dc, rocker_properties);
     dc->vmsd = &rocker_vmsd;
 }

-- 
2.53.0


