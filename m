Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BAB606A325
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 08:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D1mVkujz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYflx-0002nj-Ul; Wed, 02 Dec 2026 03:33:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflJ-0002Za-Mm
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:28 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflG-0001eZ-TT
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:25 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cd69954c755so9220814a12.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 00:32:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200340; x=1796805140; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ErDPLCVkdnBKBSmaNyFOwRlwMUCvKoIs+tRBqPjRNp4=;
 b=D1mVkujz30YQhY4zR0XX3QZUPaMLFisejotZq+tRmRt1n/WOfh8zWgehChuyMPOY+V
 0fZJp9T4p6DMX+X2To3QY0orf75p8IGV88Y+Q2tlt5lRB/7S9uNuewxE+6ABvvkjJ3tt
 qarGVojyaMYkdfKwndO9jHoJ3DXFMYupAjJ3WMkIRon2mHmn4y8MV+IwT1JgKkeDiXtP
 21tgtSyk8Z+D433d+td18Xiybmhv03BePbf2bSJ61Lj+5zfGolIi0VqzaGoQoq8IFgaF
 u0AU0w7h5SNULsVrVGHGmkjlTFFeD0OYh178u6ADLhK0TMb/2GOfwD4Y0vEtWZzhOHia
 DIQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200340; x=1796805140;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ErDPLCVkdnBKBSmaNyFOwRlwMUCvKoIs+tRBqPjRNp4=;
 b=SQvk273uhxBGGArXiIKm/voXvfsHvxu/EOUZDSNyM9ilGgab2QNBrGflxaJfeDwWPp
 1afBf5Lk/Ksl4ibqgvro5cLHDJHI+OpXdhW/l9wT4O7l6ZR9eGe9GcU9tjFJkXGRMOa3
 4fnrgB0QXQxug+a3XdK7VsYY/CM751Xg7BdLqqpqkNZ+34zLAGR+nM/Cxwt4EaY6DYBB
 mQrvSbmOA7HZIVghADsHpwF5KAWLcnnOK3WwhhEQRbcOH72+FbrnxKc0pDMUN9haoYRB
 AmZSVPzMJTmZ4vX4GAs6iFiwP7RGHJZADZGApnfGeJ3k7fEGaSPD1NIGEKIuk23ovmXY
 u7wg==
X-Forwarded-Encrypted: i=1;
 AL+hErEQtj+0geqE1gPhV2uC6dMugNQKbIV4ydH0QFctC1quhqgHXRCEEbcf4OPRcUFQLM2kKwl/bEJDbA==@nongnu.org
X-Gm-Message-State: APuU4Z8fJGopLogauN+zbOgYtz/NHIsdpoq2Q6ibOsM/4d2PTRvS3LTS
 F5FyDIuPN0djKV5WfUP0W4Q28jjiRXhK3xn8z8mrkxf4F/So4WNSMJw4
X-Gm-Gg: AZFdTZfjvqYxuQqwaepowh51hoQdsT1TBWyHhAOyzH6idXNZ6Q1MpE9HPlfapYrM1m1
 lpp6Rfd97QuxeNXiomJYYFaXYZVZRdmI7sPkfnjTR4LCWLtb+s06jRBKmnuEDw8qRuL0LWpTzL6
 qItEg9gr/DEK0A7zuY/96NSDnH8yUksoQ7XXxYA6ekMYF72gucPGifQRHh9beR+rjGRCOgsbvmI
 8RyyZs15qvzO5eoBwa4/AU9WEq7hiaM7ju7eCQfeuNH0mkXFKkFXqFC7iXnZI1FPspsn+bIOLcA
 oAROJZUl6w22Rp0r7fYfgxcge2zRWQ86CdI2BC5NupbdMT0W+qVpN71fC4ghntTVL3lIaGH9CrD
 D+W7wkDH5Ko8p/BdMbgCI/3cMHQmBfzt610P0+wQ6/SlLjEylX156zPe60p/MHFS+5bymSn+7tr
 ZK/Io8dy7eaf8hHERSppx0AH00HdyumKQkYbEf4NFCWtB3yojUYoqcXh3MmXHCnduj70puaM56w
 aCue3AsNR02ka5ntT7X3fuMdhbSfE3xBgr8HljQhszYR5X5wT9FofqUN/7TmHzsxf4sLSWyWQ+8
 zH2gmpER2bT3ExD++Oq1ZEMvKgemMcOXMR1bRehLcLtmgxbUHIgii+w++RplzpA55pQSK0M+aDe
 6Y348uF+HlBNO88W7fP6F9Thre6xHKr3vkwOtjuazTTEHc/LaThGk
X-Received: by 2002:a17:90b:5287:b0:3b4:1ada:3c89 with SMTP id
 98e67ed59e1d1-3b41cafd797mr40275030a91.43.1796200340585; 
 Wed, 02 Dec 2026 00:32:20 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:20 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:13 +0000
Subject: [PATCH 05/12] hw/gpio/gpio_key: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-5-9dfff1d55b1f@gmail.com>
References: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
In-Reply-To: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Glenn Miles <milesg@linux.ibm.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52b.google.com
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
gpio_key_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/gpio_key.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/gpio_key.c b/hw/gpio/gpio_key.c
index 14e0fb9..f7f1c31 100644
--- a/hw/gpio/gpio_key.c
+++ b/hw/gpio/gpio_key.c
@@ -51,9 +51,9 @@ static const VMStateDescription vmstate_gpio_key = {
     }
 };
 
-static void gpio_key_reset(DeviceState *dev)
+static void gpio_key_reset_hold(Object *obj, ResetType type)
 {
-    GPIOKEYState *s = GPIOKEY(dev);
+    GPIOKEYState *s = GPIOKEY(obj);
 
     timer_del(s->timer);
 }
@@ -88,10 +88,11 @@ static void gpio_key_realize(DeviceState *dev, Error **errp)
 static void gpio_key_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = gpio_key_realize;
     dc->vmsd = &vmstate_gpio_key;
-    device_class_set_legacy_reset(dc, gpio_key_reset);
+    rc->phases.hold = gpio_key_reset_hold;
 }
 
 static const TypeInfo gpio_key_info = {

-- 
2.53.0


