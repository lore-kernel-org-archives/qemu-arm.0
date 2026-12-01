Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53DB606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SkEr+yCj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPst-0002NA-PZ; Tue, 01 Dec 2026 10:35:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPsk-0001Wu-Al
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:35:03 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPsi-0005md-C6
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:35:02 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f0918f9e6cso39874365ad.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 07:35:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796139299; x=1796744099; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y5oZSEf5+rJl7wwPJoy8ajxTNfQ5zPLZsgD71NJ24mQ=;
 b=SkEr+yCj5QLlXd81soG9rhdkJ4aWleLimz8XjTBKaNEZ+Q4OcNbBxjAxcuotERlnXQ
 5Ipfs8OBlozfpVRNVavtCNoep1dofVVkBZ45+gubJ7SzLTs8AiqWiHm1xzbgFoLEdkSE
 R09ocUFdxxjY6dAAR91b7BWrhkLi0KiAXoFldc+IR1GrhShHEfLktX+ihWwV1xW+24SJ
 iKcOx8fBMt2wvGDyVl5ZdT5YlZRSI8P8qrFvQeRbh8vFr/33+SzcMt+FSVNtepa4IAQ5
 dfny15PUdlhwlSy220/2y+rkZ2n/O1FJcpm0T4594RoiYnyJzQDVnmtKUYxM+dmS7FwX
 I9Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796139299; x=1796744099;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y5oZSEf5+rJl7wwPJoy8ajxTNfQ5zPLZsgD71NJ24mQ=;
 b=h2THzbsRT4QVqgFVQsc+IBQI1yWnSyBPXuu+62VJ8JWsYbxtudxhcqX44QiXQZQ55U
 2frWKofxlv8CbSRasJrM1YZOyQTuuqWmTdveBuFZQfKJvJsiOkl8TLgFL1NefhxQPsZI
 whQxmWX/3UJjD4d/m9SnkdeJWDBwuI8X4We+IpnAwr5zwG+g7dFNf6q6ba6V9GBmRwmK
 G4k7AZev4/dkEKthcQn72m3iaoG97w5ujd0c/X89g5sKPtIOPLQjK7Tch8yq1AdElqSN
 6+4vBBdatroiYEhnznVkfBLwAH3qqkcVRo4jPfA+jH/pWqj73qstaTSjifXy3GKZVju5
 3vCA==
X-Forwarded-Encrypted: i=1;
 AL+hErF+oRRtdlWoJeGcDBU761mW1eHoRZ9e+OJc17qg/lAqATYDUW5H1LkmTf65b7hzfuPHCNcTqgSVCg==@nongnu.org
X-Gm-Message-State: APuU4Z9Z7dqwpMIwkqXGrDDW7G/dXSjnTYx+kQvMLx0Z5KlWnZY3Iu/e
 d0sJPjuZwdmACsQ57hkDrOdLLW07xiMCxFCah0XtQ5awETWJS2gS/8KkCvhfL1sa
X-Gm-Gg: AZFdTZdudjh9uBJyuWHmSgrbDKyzpSrI0C14MlfJqNrD2vmXD3ayB2otzPnotzooZrl
 Fa3jxlaZDHhc3+BlhLrqS52E/Aaw9E2JXdvMm3S//ALg/5BNj8w3o9mqhg1BwynGgajOl7eMJiS
 u4woO7pgyGO+tKEqjR4BPPg2uHJ7Ivwo5TCkH/1Tt1c6TfJ9Ccj3v0Bou8is++F5lPCpBrr5KV/
 fAY0dwVAcFY9H0ffTKLGlb/mRCGBRfjItwdejki+eb6Br044WxO5WQ923kiMOIC/pMr4JMcv+oe
 QoeglFw8lsFOfZTV81/5KMtn980Yqit5cPaDX1zgfqMMBo0a5hDkXNdMJp1QqCFQo52NSyvt9Bq
 o32YoUqJcqSEARtH/g5lHmBmTGhTnF3f/6PmCR+scVpZBtgt2ulWnSxc9lSWXB3vNTd6W8m17F5
 DexXpQi3QQf7HuniInuCuOG3mzJ56zpoxQPYztOi3h+FaWuiDhVvReP7ieJ7LCgy3PrPDDI12wT
 csXxHICG5GhMFKVfsimZqU8NKrAAjj2vGgvom/YGynC8g4kmMjc+5eydqknZh9ljYCHdtwnUW4Q
 WsK1vSbiNjRwf+FVMepbzLmqFJY9UReH4c5+UioRT1sJFnQCgansRyw0R9evd6uUCtGWArW8yY3
 B7D3bGFWTnsVvPebcI9r3GLIDMKV0b1L5
X-Received: by 2002:a17:903:1cd:b0:2ef:e36f:c51b with SMTP id
 d9443c01a7336-2f09ca846c9mr299297285ad.48.1796139299025; 
 Tue, 01 Dec 2026 07:34:59 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08164dacbsm154804915ad.68.2026.12.01.07.34.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:34:58 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:34:53 +0000
Subject: [PATCH 2/2] hw/arm/strongarm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-arm-resettable-v1-2-9e01ca9e7a72@gmail.com>
References: <20261201-arm-resettable-v1-0-9e01ca9e7a72@gmail.com>
In-Reply-To: <20261201-arm-resettable-v1-0-9e01ca9e7a72@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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
Resettable interface by implementing the hold phase for the StrongARM
UART and SSP devices.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/arm/strongarm.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/hw/arm/strongarm.c b/hw/arm/strongarm.c
index 5a32421..60985fb 100644
--- a/hw/arm/strongarm.c
+++ b/hw/arm/strongarm.c
@@ -1274,9 +1274,9 @@ static void strongarm_uart_realize(DeviceState *dev, Error **errp)
                              NULL, s, NULL, true);
 }
 
-static void strongarm_uart_reset(DeviceState *dev)
+static void strongarm_uart_reset_hold(Object *obj, ResetType type)
 {
-    StrongARMUARTState *s = STRONGARM_UART(dev);
+    StrongARMUARTState *s = STRONGARM_UART(obj);
 
     s->utcr0 = UTCR0_DSS; /* 8 data, no parity */
     s->brd = 23;    /* 9600 */
@@ -1340,9 +1340,10 @@ static const Property strongarm_uart_properties[] = {
 static void strongarm_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->desc = "StrongARM UART controller";
-    device_class_set_legacy_reset(dc, strongarm_uart_reset);
+    rc->phases.hold = strongarm_uart_reset_hold;
     dc->vmsd = &vmstate_strongarm_uart_regs;
     device_class_set_props(dc, strongarm_uart_properties);
     dc->realize = strongarm_uart_realize;
@@ -1566,9 +1567,9 @@ static void strongarm_ssp_init(Object *obj)
     s->bus = ssi_create_bus(dev, "ssi");
 }
 
-static void strongarm_ssp_reset(DeviceState *dev)
+static void strongarm_ssp_reset_hold(Object *obj, ResetType type)
 {
-    StrongARMSSPState *s = STRONGARM_SSP(dev);
+    StrongARMSSPState *s = STRONGARM_SSP(obj);
 
     s->sssr = 0x03; /* 3 bit data, SPI, disabled */
     s->rx_start = 0;
@@ -1593,9 +1594,10 @@ static const VMStateDescription vmstate_strongarm_ssp_regs = {
 static void strongarm_ssp_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->desc = "StrongARM SSP controller";
-    device_class_set_legacy_reset(dc, strongarm_ssp_reset);
+    rc->phases.hold = strongarm_ssp_reset_hold;
     dc->vmsd = &vmstate_strongarm_ssp_regs;
 }
 

-- 
2.53.0


