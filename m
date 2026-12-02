Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C086606A32D
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0nympIYq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYrDI-0000SR-IY; Wed, 02 Dec 2026 15:46:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrDG-0000Qi-Pm
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:46:02 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrDE-0006vZ-1N
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:46:02 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso178333a91.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796244357; x=1796849157; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rcoVB6hksiGckGeQxgOVqm5FWiTTH8YVsdqJsCLPGSE=;
 b=0nympIYq9zg6ZcsITbCnl1BIoFUsW+lnLfqxNRdT59Pg/cEgrQiQkYKCfK8mDivu0y
 nzeQDD7aw56epgAfG3fP/kobdoWZ7dL6T5j/8QI4nd+LLK+J7wa+IpqsLpaADULbRyw8
 7MrGNzj6qkElO0t02AEvpU2WbGPsz9wo1W3eb4w3Z74Dm0tuVpWwtGCdyktHYwyL4W27
 xkVnkh5KqQSBbUVZIay+AUbMD6g1e6khs3b1jwMRZfNaEivcOumfxrU7gaVBPnHE7uhQ
 BSIO5u3o0zsSekreYedAD1UOdtIpCBgvx1ql2oALDI7de/ZEdfuLg1kD9ZaHXjotEkhk
 mZcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244357; x=1796849157;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rcoVB6hksiGckGeQxgOVqm5FWiTTH8YVsdqJsCLPGSE=;
 b=ZIZGYJ6lF9GrgPiFTOcOTDBA3aim9lmsYlXDR32mdo9L4aqo/sKmHxZDcpgejH/1g7
 yTKVwVuVv4yQSuIwak4qOHrXf++KE7TwqO46GO9d2Tz2mzMBdELDrr+/expcoALiehpr
 2pVyasJHQmpie5zbk+c8vzi0vjMasV1aIg3BxCHjt/2Bm7qMePMnU80/tALQRt5l5ujs
 0KULH25UDTAYD6JTvYdVljJA6rCUdTzJ6UX25QV36cIsBHdidV8CYc9KuCTiRZPC7U14
 vHj6ajJxMdsorircFkk/bnMn1vOsuVmLGT1i/7ViIxnmoQ9UQpeCsZa1iS3YGvxeTZUQ
 5Vpw==
X-Forwarded-Encrypted: i=1;
 AL+hErER6GBHCL79VIxZEJ39lFa2NAPDZn5LXnCo1Do3MgYv58wLvSDtDP+CmqH81pR8pm93m1mDNoU1zw==@nongnu.org
X-Gm-Message-State: APuU4Z/YpbkiyBAo1PTh/wz/vGFinMAAp4NsJt4JqCoV1cwCbgfH8xFc
 t1qh/0NyyolJHCQXgvD4mxHomYzJiQTA5svoQwaq5CCt9ZTmkCS7J4Se
X-Gm-Gg: AZFdTZdmhYnNYFm4Jvm/CGGSbfKsa/XIpPGDgEKYPwrgUJMFPNY4U1ImrKshxrtRyQa
 Ywv5rkT7oJ9dxEtrDe8aO8+C67sWzf3wkLfg9UYt7cR7oOSkybJro6LuZ00f2QR8aq4y69HVlDT
 dXeA2aPFnH0hPG/GOPOUMCoSTEdIokgjKitERLguYIDokVq15iibYLYQ6nUlbv6WjLvfXlRUXPM
 OV4JJLYw/WrRXq7adfE/8gUSI13g+5GT8xkT5uKz6L6SIxjWnXqWnY7vgUV64vTHjEWc/OLOzHD
 rXaL1ZY6ueRMrMgwWnwbMjPxO0BtpJIUeugZSzNLjF3o496ha075bLwqdWiEhL5QrPxSzQqC11h
 yK2kKo1Dkofq4jTjdHzqz50TkPHmLsa8g2JdOEo2eeKsPjaWRvWYZFEP1U3muh4mt4nO4A/di0z
 jOqtoZ6M7fpAPD4InpT9qXQ3uz8MJ+9kR8PD+AbMUYfZ3BYzCl3EdazvFRrnQiSERhMlgZuVIXJ
 e35Xv79APZYVD32R0bUpjGIMWAYjiK1gnbyT5kpV2uZICKoPnj7BRe/sRmf9o2Mztn6jRKeGiI+
 HGT++0zMv7wSDcnfcIGh+Eh1wKd+RKKfrm3vkgy9UT3X+Fa96NPyDo4Zafc4NkwYMgMNkpZKE0Z
 +DsYaAgxJZ0HVd6rABEw8m3Y5Tfl2EF4=
X-Received: by 2002:a17:90b:554e:b0:3ac:860e:1af9 with SMTP id
 98e67ed59e1d1-3b41c981a67mr29328241a91.41.1796244357405; 
 Wed, 02 Dec 2026 12:45:57 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm729970a91.11.2026.12.02.12.45.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:45:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:45:51 +0000
Subject: [PATCH 4/5] hw/display/macfb: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-2-v1-4-6c67fb4edefc@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102d.google.com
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
macfb_sysbus_reset_hold() and macfb_nubus_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/macfb.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/hw/display/macfb.c b/hw/display/macfb.c
index f40a7ed9f5..94cf3e26fe 100644
--- a/hw/display/macfb.c
+++ b/hw/display/macfb.c
@@ -751,15 +751,15 @@ static void macfb_nubus_unrealize(DeviceState *dev)
     qemu_free_irq(ms->irq);
 }
 
-static void macfb_sysbus_reset(DeviceState *d)
+static void macfb_sysbus_reset_hold(Object *obj, ResetType type)
 {
-    MacfbSysBusState *s = MACFB(d);
+    MacfbSysBusState *s = MACFB(obj);
     macfb_reset(&s->macfb);
 }
 
-static void macfb_nubus_reset(DeviceState *d)
+static void macfb_nubus_reset_hold(Object *obj, ResetType type)
 {
-    MacfbNubusState *s = NUBUS_MACFB(d);
+    MacfbNubusState *s = NUBUS_MACFB(obj);
     macfb_reset(&s->macfb);
 }
 
@@ -802,10 +802,11 @@ static const VMStateDescription vmstate_macfb_nubus = {
 static void macfb_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = macfb_sysbus_realize;
     dc->desc = "SysBus Macintosh framebuffer";
-    device_class_set_legacy_reset(dc, macfb_sysbus_reset);
+    rc->phases.hold = macfb_sysbus_reset_hold;
     dc->vmsd = &vmstate_macfb_sysbus;
     device_class_set_props(dc, macfb_sysbus_properties);
 }
@@ -813,6 +814,7 @@ static void macfb_sysbus_class_init(ObjectClass *klass, const void *data)
 static void macfb_nubus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     MacfbNubusDeviceClass *ndc = NUBUS_MACFB_CLASS(klass);
 
     device_class_set_parent_realize(dc, macfb_nubus_realize,
@@ -820,7 +822,7 @@ static void macfb_nubus_class_init(ObjectClass *klass, const void *data)
     device_class_set_parent_unrealize(dc, macfb_nubus_unrealize,
                                       &ndc->parent_unrealize);
     dc->desc = "Nubus Macintosh framebuffer";
-    device_class_set_legacy_reset(dc, macfb_nubus_reset);
+    rc->phases.hold = macfb_nubus_reset_hold;
     dc->vmsd = &vmstate_macfb_nubus;
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);
     device_class_set_props(dc, macfb_nubus_properties);

-- 
2.53.0


