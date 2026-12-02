Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 254F1606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTeWpEZX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr5h-00014b-0T; Wed, 02 Dec 2026 15:38:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4v-0000fK-E0
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:26 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4n-0003fK-BX
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:23 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8a070781f63so6491772b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243835; x=1796848635; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ckfDbm3T04HlYOUSGtx5mP0wT46o06ntgmguIx18L7Y=;
 b=vTeWpEZXv2aiScLH2ZyRbNimtD04/hLHxEjAkrwgokcdiC2Sc94wdSaTbVlf4qDYTc
 cM6hPugCxywFnLZy86b9PKIe7WuiYHSI2yfMh+PrAUlN6hteCTg+dDGe55N/0sEOgVbh
 dYEOzYZJsGcH9pjv1hN9KbUzmMZc6112HdDRK7NW4krHlH7WpdzABnpMN01uIpYPf/tY
 gbzTAxBxn6uYVlwUV0AeQqYDOpiBOSBDIexb2brqCPmCYBdjeW8BkDcaSXY/iOtRjKJy
 AWX/LWk0BN87zOugFx9eDLqTMjA5LzcnLnP8CCSoO3xzDxdJtDa2vhYnWqKpdNHmkVFg
 frvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243835; x=1796848635;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ckfDbm3T04HlYOUSGtx5mP0wT46o06ntgmguIx18L7Y=;
 b=19OQGTZSrBZfcF/bdGRipp0+hXAG3E9UhNIM6O1G9DRPnvawa2Agr+AnFj/xHdcC9Q
 HZcrwGfbLh/KLpjS5gWRMmvRf3U44FWg7yWrT5MvZWQDlGNzjAyuxoO2WalhP9ulrTxe
 vGb+zIVBTTuCf3R9TFVsqHqCkhwOQ25yt3QYdqJ83IDqZw4so6u3Ix525LRW9TJmT7e2
 fdnK73EoWGt+TSvQEKG9C4C2Kqlu2Fju8pnviLhjRyMrybkN5S3CifmYe1W7jJzzFGZP
 6WTi6my0t3f1k5upOTdaUEVnuTKUQ21R0CXA7eb+IYxRGRaeLxsXS0gg2np/lBQXJlwp
 K1xg==
X-Forwarded-Encrypted: i=1;
 AL+hErFcxCuCa9l/hvzeIkPkZwilwFmOaU/alIUrdK9Mux5pd4A1CxysMx2FrOWcdpE1hoY/StRIM8qKrQ==@nongnu.org
X-Gm-Message-State: APuU4Z+61v2BCUZ3IM8tjr4xoY9f/0pLnLMnnaiH0alfxpR+sWeRmBvR
 G350xCd1tn1HYoahWBnMJ3K48mcoet4uRAboD8/TSfnpXTfDRxZGdU8qB8zOb1iM
X-Gm-Gg: AZFdTZd+YuA7w92MXZX/KpPN80aHfyf/0eaBZxkLy+xFYT/2TuzDkUUYKATJ1GAUv+G
 WDmEZ4LMbTHYgjA+0H6dFGhiiVb4/ZL3YypdZ15lxbkoGNAl5yFvo8kbkQ+fuwOTCUIiNKKnb2K
 7a6Kuive4RLh2VWv1D2sKBjJYcUvSBsNjrV7K7eTGWsGm1CgPTu67lR9BIMC/6B6eaelrXIoc1x
 o9lsoQ/1YzziJr5Dyw8mpZncoedldKYcS10kXXVRvZB/r3DT95jsbSt4mKNzFy8G799CvMhbeMM
 c0mliMx2OmSdUIqaYwXqvTPka9t0tzOQwE2ELtMdHH0epDYKuhYsenUkGDMhxYJ/MGfBDNtn9Ot
 gW7/0TOwh7qPY3s7dYjP/Z72uGLD9NNMa0hTHs5tulD65jv+egsXZiG53wRAbJPqqkAg3SnG/2I
 Yfrinoukawefpr2QJcdFrEBR3vE2V4waO4CV6fP++JzL5vRdDvfIRrFK/vcinMxxjtvqh6eKiQw
 NGfjEO3uSRGBbyNChSV/+IVSQYnb1FTwG979S0hY3qZ+qhEHOovhMWAheJeRH3bw6C4ZxOZMGQz
 QlFL3x8VyO7ickARQQHkJI5kUsZw+YkXGbJLhDjDPDWo+oZw659YnWa0kz8B2Xe/LG1F7g9r9yC
 0+OC5jXmxlGOz4+dKN7hhI4ICyyp12oo=
X-Received: by 2002:a05:6a00:c311:20b0:8c8:e7ae:5ab2 with SMTP id
 d2e1a72fcca58-8c8e7ae5b89mr31927318b3a.53.1796243835225; 
 Wed, 02 Dec 2026 12:37:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:09 +0000
Subject: [PATCH 04/15] hw/display/g364fb: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-4-5a38ea0f926c@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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
g364fb_sysbus_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/g364fb.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/g364fb.c b/hw/display/g364fb.c
index af54f1f900..eb818b791b 100644
--- a/hw/display/g364fb.c
+++ b/hw/display/g364fb.c
@@ -508,9 +508,9 @@ static void g364fb_sysbus_realize(DeviceState *dev, Error **errp)
     sysbus_init_mmio(sbd, &s->mem_vram);
 }
 
-static void g364fb_sysbus_reset(DeviceState *d)
+static void g364fb_sysbus_reset_hold(Object *obj, ResetType type)
 {
-    G364SysBusState *s = G364(d);
+    G364SysBusState *s = G364(obj);
 
     g364fb_reset(&s->g364);
 }
@@ -532,11 +532,12 @@ static const VMStateDescription vmstate_g364fb_sysbus = {
 static void g364fb_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = g364fb_sysbus_realize;
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);
     dc->desc = "G364 framebuffer";
-    device_class_set_legacy_reset(dc, g364fb_sysbus_reset);
+    rc->phases.hold = g364fb_sysbus_reset_hold;
     dc->vmsd = &vmstate_g364fb_sysbus;
     device_class_set_props(dc, g364fb_sysbus_properties);
 }

-- 
2.53.0


