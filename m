Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DAEA606A32E
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:04:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x7GAh+AX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPOX-0000iY-Uy; Tue, 01 Dec 2026 10:03:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPOL-0000eV-Sa
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:03:38 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPOK-0008Kh-7Z
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:03:37 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso7295855a91.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 07:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796137414; x=1796742214; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6zNAnbakQyhyJLVCd6Dhfl+pqEfMxan2A3kCHxd2ZkY=;
 b=x7GAh+AX33iyQyAIyP+T4trl1BcA6wD/E52z30bB4JZLeHfMLw1N6YYNFGs1vFq0C9
 n4SgXMBO9adc8m/8K1dhcu1/hYzS6ofNmBg6sZ8TkjH/vpTZxvAB2dkQ5TEHOh/d5WYV
 Y1eT6upyxA70IjjXrQyLWQTb4vxIGfs+pJP9BvjX3JAajU3N3g0IK+7fTgK6LPoTfcO3
 rSVaDxViKcE9AfaFFOoORCny6NTAs0li8h2efrTyi/qNC4oUCBno8BiKX3KkITBwvXga
 KbXyqiwqnke1imglSybpzCqmAgsbAgEIZjV7vnoP6+W/sN/Qczz0FtP8XJ9pRO/T3j7E
 nDsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796137414; x=1796742214;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6zNAnbakQyhyJLVCd6Dhfl+pqEfMxan2A3kCHxd2ZkY=;
 b=FsEuyXQjgkh+Js8yokRkNVhKtHmHziTSNzBRkMPdSNMljRqX5YUIagOSIHQZvHMKwJ
 nef4DlN/y+bVU2PLXB2lv3LufUrYEs0DEAr3kFLzgsz2I+Ep458cEqGIH1cJE1czKIGv
 IhQezfgiYnZnaNF4myolW8nYIGWjfrIfOefwSXO058ah8wTv/1r0Hthbgi07/f7fGb7H
 8o0VXo+Y5xf6ATCOQGIz3c6bq4xbSxd1x0yGl5X9xxVJ3Yz7bWVRBVIyWUdbs1+gn2Fd
 M3JGrdVxN+T71SbBtnCjGgjs8c3bCIXg2yRTlW5i8q1ya8/PHn0+SAgB9pfrD0CsHkqk
 10lg==
X-Forwarded-Encrypted: i=1;
 AL+hErH2HMIfjVFeQr3mH0t5MKHIIyU7J+VHkI2zj5rMxzMAixHZgLA/9MyNJ3T+R8IV8qqsXdWGkUYAoA==@nongnu.org
X-Gm-Message-State: APuU4Z+Ll+a6gL0ynOqEcKbSKvysm0P1WmplxNTUjt1JapA7p4fh07wP
 XMfj7VuEc5hv+3qyE0MKBNWZ77+L9xmDMhK8oRTNwe/nrHCgmzu+7/IAZyITYA==
X-Gm-Gg: AZFdTZfRDCtJN6+9MfWBewGauJyTHtBsoeRKbEWH1j0QW8pQFHfisvTuxPawPytTdwl
 OtsHMZDezS5rka2b9Jgk34mJOtUlZM+lUtyP7AdW7drbsr1pP/7wRBr15XICLTnn5kjyfg0ghkH
 hJBskoxlD0Qt3MOiWYj1pxVgPnOj1fUIXf/AlKroBWDTCaUBrXgbgP/z8uPf2hux9yVvW/RMFUD
 +8naB2PIovXySrWPBvtFpNJVkXYWsOmMNrnREL7Xn/2hC6rfKjo/1Hkyiu/E7qeRfGO0VE2N2DZ
 knf7EBOjrgVdTuEVYPD1VEge46qEFkKsGIXlVJptXS5VMkgv6k700zYfj7aGWL4ZWjFahrl7LRY
 rxufez23aziMmIdXxwUv6aJcjoabh/MZYnD8qarFHj0IZlHpkpuhpCx/B/06MJMxUzGnQyDUIuM
 Pa3T07Y2A7qniwOxHddNYYPmfMV4XXuJxXmnF9rrBbXdUTIeMBsK+D3RIQG482UXAD+IrNlth02
 qp5js0vYrsoT8XLBd0gprm80RIqvKqGnjHHlbtshRRXuLlC152wa46e442orUrt/ZGRaRb4Z6+B
 lQJegTvcbFZxxPFoiguLbNxSNjUVeXfUAatHJGIbQg/y4HdHSCsEH/MRPhXTvO7pOT3Rs2QZV1D
 WBDlmTYEY8uvbSdfBGWr6/ULLA+JJ32Q=
X-Received: by 2002:a17:90b:17cd:b0:3ab:4f1:4f76 with SMTP id
 98e67ed59e1d1-3b41c900b24mr37858048a91.24.1796137413678; 
 Tue, 01 Dec 2026 07:03:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b6fc28asm29133768a91.1.2026.12.01.07.03.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:03:33 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:03:31 +0000
Subject: [PATCH 1/4] hw/nvram/eeprom_at24c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-nvram-resettable-v1-1-eba0a38e92cf@gmail.com>
References: <20261201-nvram-resettable-v1-0-eba0a38e92cf@gmail.com>
In-Reply-To: <20261201-nvram-resettable-v1-0-eba0a38e92cf@gmail.com>
To: qemu-devel@nongnu.org
Cc: Gerd Hoffmann <kraxel@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102a.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the Resettable interface by implementing the hold phase in at24c_eeprom_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/nvram/eeprom_at24c.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/nvram/eeprom_at24c.c b/hw/nvram/eeprom_at24c.c
index 8b7f2dc..ef1a8c4 100644
--- a/hw/nvram/eeprom_at24c.c
+++ b/hw/nvram/eeprom_at24c.c
@@ -218,9 +218,9 @@ static void at24c_eeprom_realize(DeviceState *dev, Error **errp)
 }
 
 static
-void at24c_eeprom_reset(DeviceState *state)
+void at24c_eeprom_reset_hold(Object *obj, ResetType type)
 {
-    EEPROMState *ee = AT24C_EE(state);
+    EEPROMState *ee = AT24C_EE(obj);
 
     ee->changed = false;
     ee->cur = 0;
@@ -239,6 +239,7 @@ void at24c_eeprom_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = &at24c_eeprom_realize;
     k->event = &at24c_eeprom_event;
@@ -246,7 +247,7 @@ void at24c_eeprom_class_init(ObjectClass *klass, const void *data)
     k->send = &at24c_eeprom_send;
 
     device_class_set_props(dc, at24c_eeprom_props);
-    device_class_set_legacy_reset(dc, at24c_eeprom_reset);
+    rc->phases.hold = at24c_eeprom_reset_hold;
 }
 
 static

-- 
2.53.0


