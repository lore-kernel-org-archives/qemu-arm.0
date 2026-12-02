Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5638606A32C
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IIHBDqDl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYrDH-0000Rq-9Y; Wed, 02 Dec 2026 15:46:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrDF-0000QD-T1
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:46:01 -0500
Received: from mail-pj1-x1032.google.com ([2607:f8b0:4864:20::1032])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYrD9-0006b6-VY
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:46:01 -0500
Received: by mail-pj1-x1032.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so2403016a91.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:45:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796244354; x=1796849154; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OCUOnmxIeaFVNwF39FxaE3TO2oioVaNkEH1ZP6mgM98=;
 b=IIHBDqDlwyyaMJ8oNaCCCqadstLcYB3m7h2Va6BWRYalmQX3hmsweBu9PhPlA7+di3
 SO7/a5vYWpZUyozFR8KCgsyDyKGjhqbnLKO26s1BRMN2OgC3UchzE+4/j+p3mhIcunHI
 PvnczjBsd7KGJi1CmgmDRxy/jQB7rAz9rzn8pE6kcnOaIYyBpbXdlvthnMhRoxJ6FG2F
 69473c9vgfrf79JEB4+nGvtgwbBLeQh7+xpDsXV7HhXEvlhicw8FaqRl3Ahs+XKr6rEC
 tuI+QTmKbbF5yt6qU3xCwJfZwNYtQFqm8Ixczr3WUlQ6wFRhYrQ0cAvuobKTyrcq+Kdd
 md5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244354; x=1796849154;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OCUOnmxIeaFVNwF39FxaE3TO2oioVaNkEH1ZP6mgM98=;
 b=hDBVaZhTy59dHiAEna7QH+KkASRMQaaxMgDlEW4L4M8GyVAuQ9+TD2FRb8QDvWwevH
 CF7kJc90FBD2wVqwew6DGqJ8GOeOLol06AmeOzDDxsDrNvBHmd+jit6wpW4XbH+YlnXL
 eayP+RjogF7+FPJJ1LdxeXiti9TnhBS4hoImj6q2rxiGJLh+Qhh5aE/5JFUwI4h+xpnX
 R1yE825+2stpY2SI22kbYQgrJbLqIfQPsSE1EFmuosJhsI2y/A5u83PFwgkyGykbGEpe
 ltrOKQQkquqaZWaeSwNk1K105lFhRq0Z9OYd0ggaRoNUw5VZnezBYunFPPd7RvluBI/N
 DPeg==
X-Forwarded-Encrypted: i=1;
 AL+hErHTRXSWhHXy1RTOEoM8AbTPHnhhKrBCvMmI0bbzN1CT2VOGsA5jwwXTSnt6M6uPbsueUhojj2IxkA==@nongnu.org
X-Gm-Message-State: APuU4Z+a9Dw6FQ5ogsH8M9jUxHtipJDucaxdLvAq/Bow8/RZQpgkac2t
 geyHRTuLBUdpenvaX9qrVqw3Od2PQ+7JzAHJFmZ8HBpLUi4X6+TqS+El
X-Gm-Gg: AZFdTZeM06AkWPskfvIuqP4Qm6nb4ek4DORBYOBv7217ImoeIl3af8nMMcmo0At8Cd+
 +iUXKhv80HsXYRxzM44THyTiiXBsVzd/34VPS4hronU4BeuZUG1P3gQ4Rz5hEeTt7n6pngeMQyR
 RVZfj9u8F7YHdoeDLa5WhqcDggr2rqWAh+/m4+qzWTgxYPSQecK96f3p21qTMmyWQRwPj63gKQN
 WvguQL2yOEUcSWOeqlUqQOB4xQbjzDoMDnZc8fP3tSJXYXw0N93ONiRzJobtOdS8n2WGt1j8hLf
 8q0tFwt5GOqTJN39gxrLmkrF7HvZaJGL7Mq9Pu52dFTulb8e3zIox/uoctZLLB90YIJLEr97KGF
 AIxptmDSlmeU5FuB8vl146orwp4a32vSz27b1I4rkzKiBfy0E3wxzo17hvndBFEwpB385VOk3n6
 gzl95KESt5LWrl0UA30LHjdMZNlL5gnox0EjBFsKxMiEabJYx2meLubFgtR5FGC5hZLPggLp4uW
 xx2MUY0knCW/BcaDS3LI/qNsr+5VPgb2qbcKmwQEyDgwS4wDa53Jj84A0f2thEbhab2F4fdtobM
 qIs9kfLr8ICXo9LMTdW77JXKclpAtyX94lVsnzXzNL+BljePhMa8NVBkPJeLXZKbJRiVEg8qRe8
 wcOsMv5O5EZya68LEH06uHCN/0zsc5XwsS/UsICIwBC72bBwNlXgj
X-Received: by 2002:a17:90b:3a4d:b0:3b0:91ce:6726 with SMTP id
 98e67ed59e1d1-3b41c8db487mr42084478a91.21.1796244354450; 
 Wed, 02 Dec 2026 12:45:54 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c7d65000sm729970a91.11.2026.12.02.12.45.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:45:53 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:45:49 +0000
Subject: [PATCH 2/5] hw/display/bcm2835_fb: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-2-v1-2-6c67fb4edefc@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1032;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1032.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
bcm2835_fb_reset_hold(), and use device_cold_reset() in realize.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/bcm2835_fb.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/display/bcm2835_fb.c b/hw/display/bcm2835_fb.c
index c5731521b5..decff8c9ec 100644
--- a/hw/display/bcm2835_fb.c
+++ b/hw/display/bcm2835_fb.c
@@ -401,9 +401,9 @@ static void bcm2835_fb_init(Object *obj)
     sysbus_init_irq(SYS_BUS_DEVICE(s), &s->mbox_irq);
 }
 
-static void bcm2835_fb_reset(DeviceState *dev)
+static void bcm2835_fb_reset_hold(Object *obj, ResetType type)
 {
-    BCM2835FBState *s = BCM2835_FB(dev);
+    BCM2835FBState *s = BCM2835_FB(obj);
 
     s->pending = false;
 
@@ -435,7 +435,7 @@ static void bcm2835_fb_realize(DeviceState *dev, Error **errp)
     s->dma_mr = MEMORY_REGION(obj);
     address_space_init(&s->dma_as, s->dma_mr, TYPE_BCM2835_FB "-memory");
 
-    bcm2835_fb_reset(dev);
+    device_cold_reset(dev);
 
     s->con = qemu_graphic_console_create(dev, 0, &vgafb_ops, s);
     qemu_console_resize(s->con, s->config.xres, s->config.yres);
@@ -457,10 +457,11 @@ static const Property bcm2835_fb_props[] = {
 static void bcm2835_fb_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, bcm2835_fb_props);
     dc->realize = bcm2835_fb_realize;
-    device_class_set_legacy_reset(dc, bcm2835_fb_reset);
+    rc->phases.hold = bcm2835_fb_reset_hold;
     dc->vmsd = &vmstate_bcm2835_fb;
 }
 

-- 
2.53.0


