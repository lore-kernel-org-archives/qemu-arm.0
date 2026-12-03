Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9733606A338
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZJGcDGT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyrQ-0006Oo-J7; Wed, 02 Dec 2026 23:56:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrE-0006KK-QE
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006tt-0J
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:48 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8c700d6cc0bso270264b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273734; x=1796878534; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IlyuWhpyzmcUhQjv8n7oR3yt83BZ8telkxbPQiQUIBo=;
 b=kZJGcDGTTPqz+q6L3HcsINYr8gMLqDrL1ceRwrxoI9NYebETEN1qCplArwT2G8JsrE
 S9pSqYdf/E+wK4Nclf6fzzIqtW0CLdmj34iysD3d/S3Nd2neXZkezQjm49ZQz/97OOSg
 GxXYBCMzmLZ8MqlBnpji1ciKaWB7HgvRbFw/IAcnl2XTsXJ/ccYfkN8oYIlgIE+JYrEM
 v7OXP0JZK9GJiDl6d028NqFJiA69EshTMtU4FOf9vl8GJbS0op2lbRp0vRb7OEQpfQkI
 FDuMhptq8psCoG4LtgSSpxPBXO8kLWLpaXJGeIIeV98UOR8759db/2tkBgGuJA7Trjr/
 ei0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273734; x=1796878534;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IlyuWhpyzmcUhQjv8n7oR3yt83BZ8telkxbPQiQUIBo=;
 b=X8Q9P/flmeJu+5HvloQDz2tOC8+JJZboJPgHSqKC5wPjrKXzIsoCyzU2DknHcF9ld9
 mp8QdHwdBF4xgTRoxO8fqrHbSZYytgt6EnDlUSITNpubvlOXAiEzptqB4c5JzUETiLwO
 bLjuhscFzuG4mhxfFwHpPace6v0BWG3Efj5w0n6LQ0+aDCydslgpMeD3eiVoAV+REuBr
 XLecxupkKhN46cXgRjUv97F5b2Ptr6M0klu0DiMlmGwVbHNyV3PXCJpKw+OkXqWkbkhK
 f8wYhxcp2AcmKSeYIDtNpJpXznCyVLA1LQnpTZDNKQwQnfiyv858Za66DqVh7BleCnws
 gAtg==
X-Forwarded-Encrypted: i=1;
 AL+hErGxx2LWxPH6EZdVCLW2f/YEweB1JIkDw95HYq02SkRy+jWIUmZwsrlmLvHYiz4LEvuEX5By3EftrA==@nongnu.org
X-Gm-Message-State: APuU4Z9E6C9Nb/XaHnnpRBS2NyDXAXqkEumyCkG1HWSaTVDmmUMHUMNe
 yog74LCYS5jURbBRJMnQmwgnw5fheN1tCFtOWpBnyANWd4ycsayn5mijMIX8bAHR
X-Gm-Gg: AZFdTZdyPSQW3ZJPMuDyjbsaA4+pJoa+tmY6EjEibXOLFTSLBTDGerJQyk/M3vCC/Mc
 DFDM95nlEsWiFtmjb3SLpB3Gp0OU+Q17QBmtljzDREiYCkyGwCADQgrANSl6AvDL3Ajw2oCVapt
 xZhOYTur0OE0rjxnS8Khfc1piq/jIO1lqdIYHRUW64CdaYgp7kGxWeOLC0Mg4M+LOamdhNZrrmr
 KgjdR34d9+P1d+pbzwt8g5m7JVHo1E1qEmVAy4CLUX/OnfqlEEVtI+Xjf6cKeLNyJIMj4VJl8fj
 Esff8Hnzic/N0PRrhpMkvZX20vsVWJCVKh15HR7KkXrcPMznxMxBMxv/JIWHqUEkRVJxEln0rir
 1Y04oGUfXE7byWD3T5A1qt60tOZh7mHRvg/1aZ0wkFqI0dEFexElWMXgleVU/AKO1X/tnTyL36k
 YoduJZTwM2Q8JvWe2NtdR/4ACJz33fmu2TW7tMICkN6KQwlgwMYXcH+iCR/G4RKxTr/Llv5htQo
 A/TXOXy9pUwMKcUgXDj2AMqjmoAV/YE/GV93Enbb1FbhkWrJdsLiQFwL4pXGSnoUe4cfuhdtUcw
 uJUSHPSpQ3NjVHYzvikJ30vhettypYD3x7YRi7BU7uyZGVXgl04RUdemCgelcQvaY+LD5XQwjcI
 EX/bbGNlgsaUUsCRevgWT0QXGR1LEep6XKq/hAvtnqRh1FA8SQJTb
X-Received: by 2002:a05:6a21:3315:b0:3e2:3392:53f4 with SMTP id
 adf61e73a8af0-413f71758e0mr695036637.18.1796273733928; 
 Wed, 02 Dec 2026 20:55:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:30 +0000
Subject: [PATCH 09/13] hw/timer/bcm2835_systmr: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-9-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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

Convert bcm2835_systmr from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/bcm2835_systmr.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/bcm2835_systmr.c b/hw/timer/bcm2835_systmr.c
index 06a919b1f8..e3217367bf 100644
--- a/hw/timer/bcm2835_systmr.c
+++ b/hw/timer/bcm2835_systmr.c
@@ -118,9 +118,9 @@ static const MemoryRegionOps bcm2835_systmr_ops = {
     },
 };
 
-static void bcm2835_systmr_reset(DeviceState *dev)
+static void bcm2835_systmr_hold_reset(Object *obj, ResetType type)
 {
-    BCM2835SystemTimerState *s = BCM2835_SYSTIMER(dev);
+    BCM2835SystemTimerState *s = BCM2835_SYSTIMER(obj);
 
     memset(&s->reg, 0, sizeof(s->reg));
 }
@@ -157,9 +157,10 @@ static const VMStateDescription bcm2835_systmr_vmstate = {
 static void bcm2835_systmr_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = bcm2835_systmr_realize;
-    device_class_set_legacy_reset(dc, bcm2835_systmr_reset);
+    rc->phases.hold = bcm2835_systmr_hold_reset;
     dc->vmsd = &bcm2835_systmr_vmstate;
 }
 

-- 
2.53.0


