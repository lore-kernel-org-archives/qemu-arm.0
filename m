Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC33E606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzO6bI3Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPkE-0003im-OV; Tue, 01 Dec 2026 10:26:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk6-0003bG-T1
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:26:07 -0500
Received: from mail-pf1-x435.google.com ([2607:f8b0:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk3-00007I-Qc
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:26:05 -0500
Received: by mail-pf1-x435.google.com with SMTP id
 d2e1a72fcca58-8b67f25e6e1so5942629b3a.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 07:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138762; x=1796743562; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=REbeWIz/9H8tNv47hFL5WnUz35VkrSXtpXPoxmvx9kM=;
 b=gzO6bI3Yr/yj5npAzNFGIhApR/fH0un3XgRx9FF3Gwu2Zh7XxrWJN1s1jwedkO8tXN
 J+CRcg8gAc6aztj7LI783zcpku242hUWfFq+t5SinUumG1c5/gZEzqPU19GqLhOTzuEx
 ZJYBNNAzLzjmCsphHMmbH9iVi14O8dMX/wblOMETFRSluLTNlJ8cg6EKMC2Azps0jWOd
 suWYt1YHBaqpEU425vc6moru/HlK7qFAstGflTTgTVIZumndLZQHeK8R14Dj6rW61Uvx
 zU7BWD4xv3bKYRT+dfWAEqPtKsLUogBsZwrvuYE3QfLJhinEhe+oPGnkyiY0cJgB/17y
 bYRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138762; x=1796743562;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=REbeWIz/9H8tNv47hFL5WnUz35VkrSXtpXPoxmvx9kM=;
 b=Mqgor9tcIH9m1Sw+n5EP2aKyCaDP1+lsQ/bycinUrAFlExY0cLy752H9AhiJZg2/3H
 4EoQTWLPVBOvv48r8Gv97Olm5LLZMzGaKWYczvypXWwxHNZxzTl39u21WQR5Wczck8BT
 Fm0zslEjFovppDcYA+CtXWInmbS8xyz2IBrIDVHp6wBx6v7A123CJ13z9YM36tn2RnQ8
 7l0PjEpPEMyxzDumYS7zSWwVhi4XUGmcFqh+4PPtPSI0ZYhfRwo3sFNcbgw8KN7vU4YZ
 MCJ0MR0cWzfa+VwuJFyPm5ATtAuU12nYzGuT9XKHrWeIXUKGWLLj7lnJD22Afls4dQxe
 HV0w==
X-Forwarded-Encrypted: i=1;
 AL+hErFLE355JpTFlEaGBCFm63qPPskd96vLfvotOwvfoPuAsj/kry+AIIBCpoZs4zS6ZvoybnWueOskOg==@nongnu.org
X-Gm-Message-State: APuU4Z8PHnzNGpkNYx4wZk0N7wRVucrDZ1f6WrCMbLhH7+LFOs3vYgT7
 70ybquC6xOpJJ77xpaH4d4a3c6fZi50jwZdpGLaOrlfvvugOpqTP+T9Q
X-Gm-Gg: AZFdTZcKHRmmaYL6fS2z7RgS3BUlM7t+n39rouOsaD8IhEVVD9YmPE1431uCSyn8CjK
 284DERPa2v1Yu5f1Fl/ahbZH6TfV4okEtlNqXg5fzHYWDc0MMCalluDf8s3bZE0s7WKKcV4UMN1
 rNw+KePGjxRbr7NEmqw2XNnNSGHn4jcsMRzGiJxAd2DCvYqEv0pXPYkCff12gsoNt/pwyadJNlC
 9WAV3zuyNwU8upt5AXgPkWh5BICUT2zIsDXfG7jx9onr9ebTBEmNawpEEji8sPMrnLsoozGhDVV
 5Lqn9hDbghyaGWDKMj4oct/sirwnyZXbLEATeDJDKE+SIHBb6BN0h2f6WGL8f0FcsrAaMvY8nqr
 vV/1sf36DSSmX5dzQuA3+X215cwnFaH8VWTqSEE9b3zOcW+5SPiVRreeRc1VzPrOqPFzFmZ4BYk
 v6Oy/nrW6RbhtuSi0vXFWeE4fE7iBG+WG51/QcYH/OICmQZrevBBPiE+mLZ2Zx3FCdw0igoONIq
 eFYqogmdrYiT38G15M0euC9ljAWXhSvaUNAJKgkG2Qs7AHGimv8CPC2OtPQVO8dIvWA1oStS2vP
 lQnkZNeHnsK47iHbc1RQ8ZIxX777KMhRlohNdZ1CFsgY/oKGnGUb58OqJv1TlmmmJc3yY14/1pY
 frZZTm1HsP2iSYcclbmLYsAI+6ZH7Zg0=
X-Received: by 2002:a05:6a00:acd:b0:8a0:2580:c43f with SMTP id
 d2e1a72fcca58-8c87baca404mr36018066b3a.20.1796138762400; 
 Tue, 01 Dec 2026 07:26:02 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e485f5sm20349983b3a.22.2026.12.01.07.26.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:26:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:25:57 +0000
Subject: [PATCH 1/2] hw/adc/stm32f2xx_adc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-adc-resettable-v1-1-e15a10928486@gmail.com>
References: <20261201-adc-resettable-v1-0-e15a10928486@gmail.com>
In-Reply-To: <20261201-adc-resettable-v1-0-e15a10928486@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::435;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x435.google.com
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
stm32f2xx_adc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/adc/stm32f2xx_adc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/adc/stm32f2xx_adc.c b/hw/adc/stm32f2xx_adc.c
index c8e05de..3151b74 100644
--- a/hw/adc/stm32f2xx_adc.c
+++ b/hw/adc/stm32f2xx_adc.c
@@ -41,9 +41,9 @@
 
 #define DB_PRINT(fmt, args...) DB_PRINT_L(1, fmt, ## args)
 
-static void stm32f2xx_adc_reset(DeviceState *dev)
+static void stm32f2xx_adc_reset_hold(Object *obj, ResetType type)
 {
-    STM32F2XXADCState *s = STM32F2XX_ADC(dev);
+    STM32F2XXADCState *s = STM32F2XX_ADC(obj);
 
     s->adc_sr = 0x00000000;
     s->adc_cr1 = 0x00000000;
@@ -295,8 +295,9 @@ static void stm32f2xx_adc_init(Object *obj)
 static void stm32f2xx_adc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f2xx_adc_reset);
+    rc->phases.hold = stm32f2xx_adc_reset_hold;
     dc->vmsd = &vmstate_stm32f2xx_adc;
 }
 

-- 
2.53.0


