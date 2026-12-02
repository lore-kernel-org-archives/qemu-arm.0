Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B57B606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cO6azx9I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr5h-00014q-4I; Wed, 02 Dec 2026 15:38:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4v-0000fM-FP
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:27 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4r-0003fg-3D
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:24 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8b32bc605d9so6537373b3a.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243836; x=1796848636; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jaoOZoM86QaVYqRckZgGUYxvo6ANeq/vx9LstzKIPX8=;
 b=cO6azx9I6pgKS6L87r6vHgFAVTHz1cuw5pz1Du1qDxpxk5ANobaVUe0T/QbN+mHs5q
 tT4n0RzMmAbr41i6uyQL1kXgyo6Zv2oMyMwbBbYi+zw38aI6QyuG69K9+PdOyYosLr7d
 t/MNCAw+AHHAlqPC86pEFHvJ5QFUl+bpiT9H32oYFWz9IjGf6C8lG43yj1lSK3XCZpCC
 40Jet5QtYk6MGEjvTA6kbB2V9RwVwyshrrU09HkAgl5f3s6gbEajVsfpstv4RkNTC3S8
 ocVmsgEu/R885HwiARKiIPEoGzH/alojH1uKGDNyLYDphDFlyXcQGAjTbdXNahvcKMVG
 LZQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243836; x=1796848636;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jaoOZoM86QaVYqRckZgGUYxvo6ANeq/vx9LstzKIPX8=;
 b=jYzfvSPjqCT3ksy7bqfv/yZbVJqnyx3+dWoIrDVzwOThwfuVflPLUGWYeMg70FuUbv
 zQp+RFtSnru79keMtuL8JMYw+fEYIHx9+hwhxA6S4MwtfqA+86Wc7G0LpbfqCy2FXe4/
 +trp66ViP8veAK6/Zl2cobVI7x1wJS+KiFeuOXBSSboCuwyNXsMhv4i6MjCs2JTKA75m
 NtFgsi/zwYXCd/G0XBuFtpPbOBGtW+RNkU0paOto0W7GBcbfLcfVUF5gopq8JtcdFVNR
 u8/ZQk/jF4CINpX7/SbPENN6HwSLj+SFZlVdhXWHqPhiGmOVyYYiAho0g1BaA/2Nayq3
 PEfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHz/Phj3U2EQk8YdSoNjh4Sst7JxCRxXdzQK44bO9GVYY+YPi4cExI0+jSvdZ0XVpWB5OmH0b9jmw==@nongnu.org
X-Gm-Message-State: APuU4Z8imggFRmHvNMxVmXTDwLHe6txj/ve3WuWJdq8XsNe9UVlPrzl1
 vfTqh//1lRhhSvlpWfbNms4xMqHR4+vbvL2LyPYDCwL4UNk2NY/L3nm3h2LZJCRb
X-Gm-Gg: AZFdTZdo9CseAMYRBQHvE/gSiAiT75uO/o4Cly8LYGtguZhJvHNj0t66dnVXsPcB8L+
 hzWDXJBi4R1DcMrMdIdiOMwSr1EOLaj3xpiCcpeNKfzW2KkKXjMFUHQYbtp2bLmAikenEJfeTgh
 nYT1i1OrNe4MlP7gY5yOxGbcZ31VucyBzTCJzt/NhTqcPByfoS53ozrIp9kSWkvVQjr5dDSwy4p
 EEtVIF+tYLFtByzuK/sc56aSzcBlGJ0rahtUltDgrhse2l/mm+YzCV24LTuWoOwIoSsGGNBPC8K
 bosCJKQ2hcclPVdjKlaHWozM+cSF8Ms6XvGlNx94y36vxfMs0zStTFqFoE/zsrcfIu6remkBORs
 HGfWCHrZNm9xYodudnFdCS+nt8khFlouPHSXwuXXyx1ex28IlmHJ0Hac82Y/yN+Dbzm7LLDeK16
 GIwo3zEB5jmK0gWI2DLkXUM4GZ4jJk0XTcstdO2gF3t3e4Wug9VbDjuFR7VGTNQQzid8V34V3xT
 IHCno/5DhQ96dBtp1yTpXks87KKXzRctz7/Z8ADRGR+8LT2NI92bcsydf6eaa6hCvvgnxbHuvfM
 nn/vp1eLiJ12pGzcAmhY1AonaXfXYvANlmlIQ94kA4hZ30uPG54WKLzN9b8fvs4HZ0/ik9cBatg
 5ctoBB1MlH9J7q9wNbTtvftpZbAIYnzdGIvH8ELkLPD+P6WmCwwMM
X-Received: by 2002:a05:6a00:3ccf:b0:899:53a9:1ddb with SMTP id
 d2e1a72fcca58-8c87c95b9eamr40386736b3a.34.1796243836122; 
 Wed, 02 Dec 2026 12:37:16 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:10 +0000
Subject: [PATCH 05/15] hw/display/i2c-ddc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-5-5a38ea0f926c@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
i2c_ddc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/i2c-ddc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/i2c-ddc.c b/hw/display/i2c-ddc.c
index 1fddc5807a..63523cd41a 100644
--- a/hw/display/i2c-ddc.c
+++ b/hw/display/i2c-ddc.c
@@ -34,9 +34,9 @@
     }                                                                          \
 } while (0)
 
-static void i2c_ddc_reset(DeviceState *ds)
+static void i2c_ddc_reset_hold(Object *obj, ResetType type)
 {
-    I2CDDCState *s = I2CDDC(ds);
+    I2CDDCState *s = I2CDDC(obj);
 
     s->firstbyte = false;
     s->reg = 0;
@@ -102,9 +102,10 @@ static const Property i2c_ddc_properties[] = {
 static void i2c_ddc_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
     I2CSlaveClass *isc = I2C_SLAVE_CLASS(oc);
 
-    device_class_set_legacy_reset(dc, i2c_ddc_reset);
+    rc->phases.hold = i2c_ddc_reset_hold;
     dc->vmsd = &vmstate_i2c_ddc;
     device_class_set_props(dc, i2c_ddc_properties);
     isc->event = i2c_ddc_event;

-- 
2.53.0


