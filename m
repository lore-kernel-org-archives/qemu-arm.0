Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3096B606A329
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 15:15:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bGMgbrMf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY35i-0004D7-Sh; Mon, 30 Nov 2026 10:14:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35U-000428-Tg
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:42 -0500
Received: from mail-pj1-x102f.google.com ([2607:f8b0:4864:20::102f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35R-0004BK-Ry
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:40 -0500
Received: by mail-pj1-x102f.google.com with SMTP id
 98e67ed59e1d1-3b0e0e65adbso4722663a91.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 07:14:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051676; x=1796656476; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N7HX5Rz1VsvfAckdM0fS7aXhqt0YAWCP+2X1jIVkoKI=;
 b=bGMgbrMfL6i7J9aeG3B0jvFsJzSwtKOnKqjALlw2jsoMQfEEX5RA7VRmtdFfE0j+KD
 cgVVO2dRg9qB2xDZbVcfrmqtirL0bFtT7ZZn1WEIy1t/ixjyI92OzUJE8pSjwMokVewK
 04514sp5Xu5v7Bvu2FvTZExq3tGogY2r1uDUtrbXwqGlvChfOytmp7JCdavnFfLAfi/k
 WJHiEr7Lt+JTpgkznHBUqQiOd0sfJ/dNzIlHO0K4Apyn0hrZPWuOSYhXUft0GO9C9xFL
 UQTAKmb//939yN/VOHaFjTqbhP3KwlGIiSSviHC5QGM0jXZTTQVwASULFFERpnutByjQ
 JtsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051676; x=1796656476;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=N7HX5Rz1VsvfAckdM0fS7aXhqt0YAWCP+2X1jIVkoKI=;
 b=RBWUlaOMpiL5KYh/65zgu0Bbg7CTms/E+RPwY0OG2l8jBYkCZO4QHXarTXWzanxn8C
 yPIL95MBrWGVEq0Q9yKq2lcvLwkG/sFSFTCHd47fn88XPsKKKC6qjNEmxDguZUa1TeFI
 pQoK/dTf3PNkPLXU6sdbTmR0Ht+AgnWhPO6mJx2iDtpWxy9BMMptnQW8QUe/tqD0JhHu
 TdUFCBheuKoFUYfxQnT6jYf/6iyOcFK+OPDlJyLRCQDx/2RKWLMVubwrzsIZ3/lS2nSV
 2BSgXe96FRQmAc0Icj8mu/TrilxG4rssNEuexalaJB5WpQLpHOYs/OrEP83pXRAkYx2R
 pycQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFIi60NCkVAkR5SSzsulNWs2m5pO38UGzDU2zvwDmRHB4Hat0Lpzt5Rh5QB73G9W4Tyjpheqxvo5g==@nongnu.org
X-Gm-Message-State: APuU4Z+Nh5lG0znzlCNdbLLNkdMeF0G55VnnC5zAHKoYb4gCCpVgviRV
 Z3Kz+wQxz8NLZiMQDzzB5OzYoU4XdwuZoJLYJm4Gf7kYN9EZrdDGs9/j
X-Gm-Gg: AZFdTZf+KikCa2ASFExzcnmZ4EtpCENAvxMXlRuc4LEP8tAwDHSPmJ4VbCNftQ15RSY
 EiJwE1jymrkbzjvA3Up84H9XSQ2N9tfCoyVI0gxJ+M/tuAChXHsHM6cD27BQRnsss4evxqtnG+f
 7Yv0KES3P8KUQYGGYWksLMTDE5lnqqFmzL8UOFc52xM3Oa78YExEmhhIFRBXfXkE2m1M57GO3jE
 d9raAzhAKi9ShRWk9jEna8hoH/jK2PDQZYJFjKrwoXrbMxyEeOQxot63aHsPd7j/TMEfhgROQaX
 hRXtcoZjaLmNx8WXTkv5rlxthoOcQQNDFLYd0fpv2TxKPRFvFPjFMWG5npHgOVvmpwPUigmTf6v
 SMVJZhUvSBF+2eHzsKBe3HnzdDZjh2ysHwBuOwyfDVdrDVGpdrEKKB3BCDraJvm0BAnV5WKQQxt
 4KYGPDXPxkQ2qH+Va8Xmd6xY7zWmrSCZ2zkSK4vW7GGsWoktogC4G1/i4e3hZ2f5U9JV2hawIwP
 DBWUhbTuSaw4dzuSd6jQIo1GQzIHfquNHYswJ9vgz27NlnLWu4CH/ldgWMr1wSZFPhtD2x5uTh9
 QzC1QPhDHMP6TqwsFxc+zqm3ODrO3g4hliiQkdycXbKFdE82Z4o46OzI+GixZtKRl/CBNCQgS0r
 Pb7/yVoLlqU/ZUeIN9uuVZrmH+M6OzAQk+m1Icm08pEcmiwIFOJYw
X-Received: by 2002:a17:90b:57c3:b0:3b5:4162:368e with SMTP id
 98e67ed59e1d1-3b5416239c5mr11752029a91.25.1796051676316; 
 Mon, 30 Nov 2026 07:14:36 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:35 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 15:14:04 +0000
Subject: [PATCH v2 3/8] hw/sd/cadence_sdhci: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v2-3-865a72f1ec6f@gmail.com>
References: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
In-Reply-To: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102f.google.com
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
cadence_sdhci_reset_hold().

Extract the reset logic into cadence_sdhci_do_reset() so the MMIO
software reset path does not invoke the Resettable phase handler
directly.

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/cadence_sdhci.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/hw/sd/cadence_sdhci.c b/hw/sd/cadence_sdhci.c
index 8476baf..e89ea10 100644
--- a/hw/sd/cadence_sdhci.c
+++ b/hw/sd/cadence_sdhci.c
@@ -56,16 +56,19 @@ static void cadence_sdhci_instance_init(Object *obj)
                             &s->sdhci, TYPE_SYSBUS_SDHCI);
 }
 
-static void cadence_sdhci_reset(DeviceState *dev)
+static void cadence_sdhci_do_reset(CadenceSDHCIState *s)
 {
-    CadenceSDHCIState *s = CADENCE_SDHCI(dev);
-
     memset(s->regs, 0, CADENCE_SDHCI_REG_SIZE);
     s->regs[TO_REG(CADENCE_SDHCI_HRS00)] = CADENCE_SDHCI_HRS00_POR_VAL;
 
     device_cold_reset(DEVICE(&s->sdhci));
 }
 
+static void cadence_sdhci_reset_hold(Object *obj, ResetType type)
+{
+    cadence_sdhci_do_reset(CADENCE_SDHCI(obj));
+}
+
 static uint64_t cadence_sdhci_read(void *opaque, hwaddr addr, unsigned int size)
 {
     CadenceSDHCIState *s = opaque;
@@ -89,7 +92,7 @@ static void cadence_sdhci_write(void *opaque, hwaddr addr, uint64_t val,
          * clears to zero, so essentially this register remains unchanged.
          */
         if (val32 & CADENCE_SDHCI_HRS00_SWR) {
-            cadence_sdhci_reset(DEVICE(s));
+            cadence_sdhci_do_reset(s);
         }
 
         break;
@@ -168,10 +171,11 @@ static const VMStateDescription vmstate_cadence_sdhci = {
 static void cadence_sdhci_class_init(ObjectClass *classp, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(classp);
+    ResettableClass *rc = RESETTABLE_CLASS(classp);
 
     dc->desc = "Cadence SD/SDIO/eMMC Host Controller (SD4HC)";
     dc->realize = cadence_sdhci_realize;
-    device_class_set_legacy_reset(dc, cadence_sdhci_reset);
+    rc->phases.hold = cadence_sdhci_reset_hold;
     dc->vmsd = &vmstate_cadence_sdhci;
 }
 

-- 
2.53.0


