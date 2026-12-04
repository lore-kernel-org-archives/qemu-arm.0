Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CC1606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTIaGqyE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLWs-0004mt-6x; Fri, 04 Dec 2026 00:08:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWV-0004hm-5r
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:55 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWJ-0002Fp-Fm
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:47 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f02f04a426so2782235ad.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360859; x=1796965659; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sjSXB5Sa8W4565VxNOdRrgVuAP8xyGf00Ere0Hx/USs=;
 b=MTIaGqyEFtE2ax9/Rch0x1PiaGZUw1kpEbprl3Qa7ksSEg75hTlHVlDoE/g4PFQmwU
 GYjo+gsLCPQAYsqDxVJ/vssEtxHsm6v/9zmBeDTyjppYcXSugN0wpL0NZKcuvcZ4Byms
 jd2PyP1v0tM0IR1Ykf/+Xh8lz45VGAEEj5mtrLfJn410GV1v5Lc89RIfGmK8EnhNC4ts
 5JdrI8YsaKLs18FM6MJf/eq3lHcgTpVkOFMV3G8AkZR0uuCkuAFZRk/UglbmPUf0HxsH
 z5Fw93QHhzZcDd667iilJvSXnATIRDxbQooE2vh5LoItZfYeFe1DMasc2mQV0I2cm5ZM
 6U6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360859; x=1796965659;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sjSXB5Sa8W4565VxNOdRrgVuAP8xyGf00Ere0Hx/USs=;
 b=vFHzjMYZae6BLDItAoMfns7cPXUhQsqbmdXYi2f3iMTppeI6kjagE1amccz3eORnaE
 sqmZkt5qmvQ4Uz1ECfJCZ7WoucCCSNcF786BElFuP4yZDRLu2MGeEjf+luA+goD8epHI
 Rda9IGi+5VlS4cDwWZ5MDT2/CNSSppCDYFdxl9uRoEnFXL/6JNkJi2bDWZLXc+0pjdKE
 rWH/J3yG7PzZqYuI9HewsXY/IuhGRcs4ApjXZzbmG/6Zq7mcFqyNibgmbIrNzSZ9I5PW
 9eVhT8yeIO6vBMaoRrNzJiA2pJskdzmOaegsDBgZllmJO4KCCmwVlDiH0qlrpRXDKjiN
 sRjg==
X-Forwarded-Encrypted: i=1;
 AL+hErGl8WrsITC0p5iQibJdgwG1BDr6UUJyKqviV+64Xwdl5uVuDtMpYnjfl5SDAMDxLnsui7pIBTuw3g==@nongnu.org
X-Gm-Message-State: APuU4Z8csMvrXIdV9MS7qs7U3uMeexD7B84PhZ+EKH4JIX2Gy/GD3NtB
 F83qj+4pp+7HnqtCJRU4hiD9HwO7LEfFZZ5v1xpuvk0K7qPH2i3b1duD
X-Gm-Gg: AZFdTZe5Cz2gxDW/D4PPvtfxEQdjWW8+ns16j1vdaZvZnUgd58RKsP61TR9soB7OdaU
 Me5ECghM1kUbHT9xTjJNDBGbKm9BOwurKEMj0VBtUSDapns7+4MS7uHuWp+EA35yhdjd5dlUWal
 s5oKp1WGSSdn4yzfhIdNFUhQwPszLS//3+3HYcWiaw+zWqBOuvwI7e6YHSKKMwctwrgHNtB8PLe
 pqlWS+XohTy5hMQYuIXHzQ0M0AbYoYjKNTrHZd940fqZVsFGrJ1i2zwAiWqa87VjM+836ZGbSMF
 /Yg1lNPop5W4fuJziRAIpcwu2sbyv6IXjUyOfRVd8pWCwlwex0lrn0MjB6n3uEYat71wtLzdqb4
 DGdFMHkIYkUGfh9/K9IONnhjdOv/efEI8sIlJLIbZpd+j/YE9vZiq5rQD/DqVuHLLATE7Z/4SAw
 EaY85oE6a+rgumOoO0rruQ20q+TWdcBeaBeWqtQK4t52yTiAhBRsLlf28f310X/rV3Gg3rlbsCq
 YZP0/Ae8EFXJJk0gqCvE2MXFH45smZQTD+nZ8S3e6gYSp7piKYhkeQdtH/hK95RJ3rqxesHCIne
 7/8Xyi2KMDrxrmLfbZojEM4Qr97kYhb7vNgbJbQsYsZGlKNcXuslDW0JrckAMD9UPQ8H+J7yzvq
 Hvwx3fuHbX8U2yGi9hLA4uu34iUdTjS2eM31WAGZzb5J6GIipLOnQ
X-Received: by 2002:a17:90b:2682:b0:3a4:b0f3:6597 with SMTP id
 98e67ed59e1d1-3b5e047a456mr791506a91.0.1796360859576; 
 Thu, 03 Dec 2026 21:07:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:35 +0000
Subject: [PATCH 10/13] hw/misc/nrf51_rng: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-10-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/nrf51_rng.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/nrf51_rng.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/nrf51_rng.c b/hw/misc/nrf51_rng.c
index 37c832d976..36c44ebb70 100644
--- a/hw/misc/nrf51_rng.c
+++ b/hw/misc/nrf51_rng.c
@@ -204,9 +204,9 @@ static void nrf51_rng_init(Object *obj)
     qdev_init_gpio_out_named(DEVICE(s), &s->eep_valrdy, "eep_valrdy", 1);
 }
 
-static void nrf51_rng_reset(DeviceState *dev)
+static void nrf51_rng_hold_reset(Object *obj, ResetType type)
 {
-    NRF51RNGState *s = NRF51_RNG(dev);
+    NRF51RNGState *s = NRF51_RNG(obj);
 
     s->value = 0;
     s->active = 0;
@@ -243,10 +243,11 @@ static const VMStateDescription vmstate_rng = {
 static void nrf51_rng_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, nrf51_rng_properties);
     dc->vmsd = &vmstate_rng;
-    device_class_set_legacy_reset(dc, nrf51_rng_reset);
+    rc->phases.hold = nrf51_rng_hold_reset;
 }
 
 static const TypeInfo nrf51_rng_info = {

-- 
2.53.0


