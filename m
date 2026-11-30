Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A098606A32C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:03:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hL0GY50L
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1yL-00064g-D0; Mon, 30 Nov 2026 09:03:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1w4-0004Dj-9W
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:54 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1w2-0006hm-T5
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:52 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b3577deeb0so4680229b3a.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047249; x=1796652049; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zVc1LneN7GGpJDISUv5IpRBTNUKSzcmhH+Wkutcq8xA=;
 b=hL0GY50L5eU9cEoSgp/3DIizYyo0ZIeW+rOq4rizUKHmvgmi5mAHZXmh2LvMK9OK+2
 b2zeB/LOIyo9qwQO/y85f14VBpxbpQuqzO5x1yIVnEohx9VDBw7Q4qftwMHvIg40INlG
 4PpVPJSY5pO6mmSM+WP3nE76tA4fjKUY1WrCcgH9Xzq0E764DcVQliSv3LxVGzf7bew1
 hl/ul9pweyvSYf25EbfaxTHC0ySvrUJXfG9UIHvN+fzPvvipXpvGIFJk9ZIoabGPlrvS
 X8RkuTeAXU03unMDwUqlEAvywgNJEqApbbB6hvsICVPukpoWMv6Se8HiQnYsL7O+suTZ
 1HKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047249; x=1796652049;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zVc1LneN7GGpJDISUv5IpRBTNUKSzcmhH+Wkutcq8xA=;
 b=ppnwUd7g4NWf+aTtZwS7XK5K4VTn4mLfTZxIiAYJ3+DJfKblQUhnx4dmbPtNu59SgQ
 5sYLCDWfq0DEl7HjjKsG7mPJa1FLWaKwg9XWisNMcQxsgr/Q7URTRBS1VI8rg/tbp1CY
 ieXmuT9UL2dXMfuGVh6+sMwhf3+H9Aq9GAECunCaZhDQPuHCrb8R+7JN4dmAP0kOH5+E
 n9Ln3W4xNooqyDzAgPhqS4Qn7KlZ+82bDrOa79izTuPhuzAyixaRPVRBw7iijguqUVIM
 O3fKUOfhtMczG1rAZxZ0KYueqUhpi5Ghem2qaVVTGwScVsLzplRC84BpQEjKOCNuhkKu
 xEZA==
X-Forwarded-Encrypted: i=1;
 AL+hErHZU4aJX5lMx9MxBeAmAEo/h57jF+ECr/jylcQzzWq2kX9w/uuTR/vhpyyjCcPg4ULyyZMXIMINZQ==@nongnu.org
X-Gm-Message-State: APuU4Z95tgGWoJMqh9xWemZQIsyHd2o1roZ4i/PvL4nNBhXSIw7BWnxT
 Y/UNmO9I1XYGF54xvu3kWqE8JniRSyAHJUxj18EUTx/e52hAEGvZ4QYa
X-Gm-Gg: AZFdTZdr2y3eIsOZxFxoJsSmjY0c49dek4Xsb+PKQ+q9tv9b6f/twJwuVMVpLpwBgB2
 BqcCHsTeTuYXEPybIoZJ1OMhdoq/tAu9asS1j19ErEiW9ww5pDqmP7viIMnayuagoKf2x2EjtBL
 UEPQIbX5lfd23TaIyaadFvItfcJQQOeLuJUyqJHZHfgDjrHznSADl5gCKJV90XlqrABA8KIMAcv
 KfXbU+qy9lmVhz++xEl79vHqtjKgYHwfmBPERKZdd6SXtB41Dj0H28oi6GQU+Vbz7NkZsFyjbM8
 gxXy3GsLxS+YpE/gGlBsrKQ5/qRz6YeeAKN6VV9Vd4TlNhvTkcxwF3R9zIui9KI8oTj8y6Cnqqu
 Qh0U57PCgdoq14PVTeFNpyU3CfN8RbkWaMMjBlLq28kRD1Ot7KB2F7DZEHtFsTmqhVnKmoRXgC2
 HsVoOPa4b1tTMixlJ2Duk0T7NrZMbsjJiWVkX6kXNnBqk+a0/QxCGY/Bm8WBLATd+Gu8VHWDpde
 ctW0Gz8QZ+pdFy6JkoipUaDmnnUBQ23FkExbsTXFzwHT4JlGHsXo9QLt39B19RXAz47HDjIHKtT
 yZ9ZJ73OveD9GbjW6bm10shTt6XXaWZhhoxGrMhxJLc1GdOACOqPutAXMglCOyLDYL4IeZwI9wX
 22aEvQKYVGVPZZIWFRSe7FfLT4iXOdwk=
X-Received: by 2002:a05:6a00:b90:b0:888:4f06:903f with SMTP id
 d2e1a72fcca58-8c87cb4bb44mr30857183b3a.38.1796047249287; 
 Mon, 30 Nov 2026 06:00:49 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:00:40 +0000
Subject: [PATCH 6/7] hw/i2c/omap_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-i2c-resettable-v1-6-20fd09c9c35f@gmail.com>
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x436.google.com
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
omap_i2c_reset_hold().

Move the reset logic into omap_i2c_do_reset() so MMIO soft-reset writes
do not call the Resettable phase handler directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/omap_i2c.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/hw/i2c/omap_i2c.c b/hw/i2c/omap_i2c.c
index d6e28a1..2b143b4 100644
--- a/hw/i2c/omap_i2c.c
+++ b/hw/i2c/omap_i2c.c
@@ -135,10 +135,8 @@ static void omap_i2c_fifo_run(OMAPI2CState *s)
         s->control &= ~(1 << 1);                /* STP */
 }
 
-static void omap_i2c_reset(DeviceState *dev)
+static void omap_i2c_do_reset(OMAPI2CState *s)
 {
-    OMAPI2CState *s = OMAP_I2C(dev);
-
     s->mask = 0;
     s->stat = 0;
     s->dma = 0;
@@ -156,6 +154,11 @@ static void omap_i2c_reset(DeviceState *dev)
     s->test = 0;
 }
 
+static void omap_i2c_reset_hold(Object *obj, ResetType type)
+{
+    omap_i2c_do_reset(OMAP_I2C(obj));
+}
+
 static uint32_t omap_i2c_read(void *opaque, hwaddr addr)
 {
     OMAPI2CState *s = opaque;
@@ -328,7 +331,7 @@ static void omap_i2c_write(void *opaque, hwaddr addr,
         }
 
         if (value & 2) {
-            omap_i2c_reset(DEVICE(s));
+            omap_i2c_do_reset(s);
         }
         break;
 
@@ -336,7 +339,7 @@ static void omap_i2c_write(void *opaque, hwaddr addr,
         s->control = value & 0xcf87;
         if (~value & (1 << 15)) {               /* I2C_EN */
             if (s->revision < OMAP2_INTR_REV) {
-                omap_i2c_reset(DEVICE(s));
+                omap_i2c_do_reset(s);
             }
             break;
         }
@@ -521,9 +524,10 @@ static const Property omap_i2c_properties[] = {
 static void omap_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, omap_i2c_properties);
-    device_class_set_legacy_reset(dc, omap_i2c_reset);
+    rc->phases.hold = omap_i2c_reset_hold;
     /* Reason: pointer properties "iclk", "fclk" */
     dc->user_creatable = false;
     dc->realize = omap_i2c_realize;

-- 
2.53.0


