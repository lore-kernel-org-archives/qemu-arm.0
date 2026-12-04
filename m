Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AAA8606A32C
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:44:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAbtmVfL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZM54-0007hc-3t; Fri, 04 Dec 2026 00:43:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM52-0007fk-Cu
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:43:36 -0500
Received: from mail-pg1-x532.google.com ([2607:f8b0:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM50-0001vz-Ig
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:43:35 -0500
Received: by mail-pg1-x532.google.com with SMTP id
 41be03b00d2f7-cdadf7e248aso295082a12.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:43:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796363013; x=1796967813; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=G0xAvsKmoD2et5yl7s4etLBI6SLPpFCfXUUbi2+Gp5I=;
 b=kAbtmVfLhpKt8JIOUZWvBVd3pLb8emVFiQ64JO9h0ynxFnSrAyBK1GPedvpNNSa3k8
 2sLdw44WnGIqKuX/WC/I29a8q+um7f/sknfV29ZS9EZsPz0VQeJS6ug4Q7p/7X8wSfzl
 M1du8w9Qm1Hlz/VzuhxHMDc3R2kIXXqAnyOj2ealji+Ozzzq4zySUVghwHdqfOHiZUU0
 Mfi752cieQSCSQJE/csqc49ElCkyzMI4UBpgr69SqSYi4T9IumVzQ9BgaL5tT2ZTHP/F
 7QoBxWOlsqjv/SE24P4aCNiN8yuw6mbFIuL+yIuLPSgLU3AmnLNuDojWlw95f8mE3iya
 l10A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796363013; x=1796967813;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=G0xAvsKmoD2et5yl7s4etLBI6SLPpFCfXUUbi2+Gp5I=;
 b=jJdQIhaGhj9XqJAmGIcj4QSuQldpOLzTDkxGTIHNwtvnvvD1n+pQw+kPOBfpFGLIgz
 ar9eGL9/oTaBY14knIRXRLKhpVgTmH4Yg0yaZ+eX9Y+9z6Q9rZYp4TsbMPS/LTqiFx9H
 +pBCKgRKytGvXqp7hi5dWeD6WRUXxIibbkZz9U5AQNTCxogW69al3cX30KC+7UhkpfsS
 tOyQ/EXzJ2ILlWkOqA1c9rqiTcod/RMjS+3Nb17DhD50iwo+AWqpIfD2YqBJbDgfk5q0
 QQnXgShmMb24b8wNRWODa3YVN2WN6ycw1HCS8+GO6b+CDdaWtfpkWQMJOpF1d1D7bp32
 zKAA==
X-Forwarded-Encrypted: i=1;
 AL+hErFuoecjpMcikdKIla/JzF0X9jk/brth7/xhdPLXXHVP4Pc1mZkEHCmQsIcg0vGMXdiPvfFQlhuiiw==@nongnu.org
X-Gm-Message-State: APuU4Z/LiiA7AZuf264NcxzCf+ETS9RPUWSENY1sGTg9BEM2JmpWH/aA
 QcSwDvCg4SK1XgXBZumyCL/meGy4Pdp7sU0Hk1S3jjaP2IYqTjRiLUNM
X-Gm-Gg: AZFdTZfK6iiBteOJvQ54mMP44RSVewKKIjeCqCsfnrrNQynuKf2PiBnVjWM8VUhNMWp
 211XDCrVBjskvspitOgzflyiyaFdGy/KE+5ced63nCzmLBzgNN5fd6eAb5od1ngX5fB9ImXuBWr
 M/Efkzycs8MRhuSCBEDcDCCuSWKzc4sczD9Rd2zj+FwEK+Vuh1PkIBw99Om7hdXIpgObtgBIDI3
 rdzMLSey7IhICJWYiw29WeIedTc0ANd5WonTAxNQ9JZvUbBZ9srQAeYn6ml3dak8OauGnCkhcch
 3WzaKw9yl1o/uxFyYEIyBhYU/UnZlQ2MsZFPDv8Pi23agzVS1M97RxPZIpdpFAVWxOhQJQSwtK4
 dFQmYXBdHJJKRZ2zceoCZvdbT6pvRTRkMfDHSivcoq/5YuwiXFlRUt0XB89b2blRzw6c7O2K6Jx
 yh8Tq2fiZ/Lt+ckTCQ+9tFSSSqFZFqVei4ar+NgiBO7sxjIMhMlTmUJ7NoG4NdP3GcrNXsScbcS
 BLefvHTTsy6sAM+PXyGvCLrT6+6LreYA+nR4nqdV9pjWOIs1bH8e44IamEaTVeTZcEwOJ7OptYu
 lZPXFD2wvEV6qFpbonuP9ZkJIvztak9JTxfYhzmKJOXIiH0qEzYOyZxnAMEwga1E17Xc1zAbhJY
 5vQxk1h9xPIJlWRXBc9RtFBr2C2A9yTY=
X-Received: by 2002:a05:6a21:7e07:b0:3e2:701d:7e8a with SMTP id
 adf61e73a8af0-41561235d98mr956801637.29.1796363013208; 
 Thu, 03 Dec 2026 21:43:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237e1730sm613639a12.23.2026.12.03.21.43.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:43:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:43:28 +0000
Subject: [PATCH 5/6] hw/misc/led: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-xilinx-pci-v1-5-570848db8663@gmail.com>
References: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
In-Reply-To: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
To: qemu-devel@nongnu.org
Cc: Francisco Iglesias <francisco.iglesias@amd.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::532;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x532.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/led.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/led.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/led.c b/hw/misc/led.c
index 8b758c1b76..b94d4ac89b 100644
--- a/hw/misc/led.c
+++ b/hw/misc/led.c
@@ -66,9 +66,9 @@ static void led_set_state_gpio_handler(void *opaque, int line, int new_state)
     led_set_state(s, !!new_state == s->gpio_active_high);
 }
 
-static void led_reset(DeviceState *dev)
+static void led_hold_reset(Object *obj, ResetType type)
 {
-    LEDState *s = LED(dev);
+    LEDState *s = LED(obj);
 
     led_set_state(s, s->gpio_active_high);
 }
@@ -110,10 +110,11 @@ static const Property led_properties[] = {
 static void led_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->desc = "LED";
     dc->vmsd = &vmstate_led;
-    device_class_set_legacy_reset(dc, led_reset);
+    rc->phases.hold = led_hold_reset;
     dc->realize = led_realize;
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);
     device_class_set_props(dc, led_properties);

-- 
2.53.0


