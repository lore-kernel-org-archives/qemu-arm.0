Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FA4606A33C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:03:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT0Sj2kL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1yC-0005VL-8W; Mon, 30 Nov 2026 09:03:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vy-0004BX-I8
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:48 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vu-0006Sv-Vd
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:46 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so4118244b3a.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047241; x=1796652041; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LgjNdDQ64dsvxMtSxr+Dub++57rk3abtwe1gXJtCY4Q=;
 b=jT0Sj2kLM/t+VVKVaMjhkzWV8RxEAvivLHsXZcd5htFP/xjj20feRLXRXdCsku49x3
 6uGH1LkfKZSD61jzjjK1mdyTSLJ5RYMAAlVJmthZcPWfqZWei5/XcTKuM24CmHJ3dWKY
 fXy2BKPnP5AD6RYO65r03b1BEsZLfWv7BxzDqx88BpG9Ytvr/ewu6XKnWqtgGCtL0BN6
 JQUR9Fn1Sl3C/VKN1505BaYiIrkVJMf8kCAlR8uEZ5DbKsoo5WML6JUDDxjUR6h8z0O5
 iBYzLTncMzsKMLe96wKpXC4aeLri8DsNdQ60XTp5JJ2LPmmHLi4KiHedo2FDcrtSVMHI
 IOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047241; x=1796652041;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LgjNdDQ64dsvxMtSxr+Dub++57rk3abtwe1gXJtCY4Q=;
 b=jYlPNFXiPnrBljwYonEbqV+cUuIpL+bAz+XP9d1mEhwnYL9tURL7tF3OaSmSgNufw0
 quwQQwRVCk4GwE7fpDUZdE7qrcI04g407G6ym44PrjKFidIsD/HEBl/h3WaC3uC/qNsh
 dLk0evrMmidvlJHs5PjWW0P3slfAXL/zCqWtS3r/6dFQeXZNVg1Lp7GrJ+PJG7tqAM1I
 sBQ2majBdpZPkCS/GHGyspyQF2e9sTYLuyJ1K5z5a9xR6ai6NHqHQ/695UW0EvTlEn2g
 Q6lWgWfx9MI6xXRQJmfDBgqkdWIRZuihKQPp7HmqZC4ThWI4zY/ZajZa1q+DXWAOzV+G
 YioA==
X-Forwarded-Encrypted: i=1;
 AL+hErEbjgWvSyWFMxzHNf7BDcY2CPtLAnTXFOoS2Gzo+sEhHPFh0haaBbgUxjLS4uKlp9kSHGsFcQOhyA==@nongnu.org
X-Gm-Message-State: APuU4Z/0kmZyz1WM8uLRTTmHFmWcc2DtnSQn2pCwxXKT3E5+XaPOo7t3
 ohptCsSHBBXkkO4+y1N24K09/fooTSuQC/cw6feApz8hxwKfDIVGrShZQvt06xfe
X-Gm-Gg: AZFdTZf0mClPaYT525JSwfxMZlKnlwr3EHmKwQ1hwtFox/HF1BfaKEGOQCGHFI7uAj0
 xY6K925BO4jPcRX35F3Ly44eDiAN70TldORbmn1LK7y/s8xxg4amzYsistnnrx0erVC5tToRO2N
 YRY42d753vjXGz06hkomsdBxPUQTuIJrGiyzOwwqiLsPAnyzatQkrWEI3gAkzaCsXvcD9Ww6n4B
 W3Vg+77RpqF9ZxIIQAVHaJ78HcMU6KUa6156dR0/1SYyaDMjTtda3C2IveTeod176Zb67ea3liX
 FixBMjZXyhq/ChemAiSjLZ3TKVMrzWF97XaM47w39EV4P0i9WknttEfYCgbVL4CoNCxHGPLWarm
 FVNp/HsuAQsIV2c9H+26u4BHieGdOl2Z1J2pnXF508fVmfszaccXCPE1Ql9pNvD4nJvNeTC73ff
 Jqd+eVKIppGQHdJ3j/bpyIEs/PEUPBudy2rlArwzizvxaZbQ1WTgrYKVIFRBKiyw00/N7Uq+m08
 zQmy91KX+bbtv+aTQv/sqGRQKRDdiMvWgk73XCy9y8umRfkRb36l+Wl8vQsiNyATnGZE1oIGGVi
 hZO8IM4h54kdCeR7YOrKWVAfoqNtyJ/pUFLRlO88LH7ItA6LdCA7qX2D7JlZZcpHHUzdd4vIFHG
 GJpL+s2bVmZ/ebPCBlcODcIpxPE08EQQ=
X-Received: by 2002:a05:6a00:44c5:b0:88d:3f61:20f3 with SMTP id
 d2e1a72fcca58-8c87d519a1dmr28988124b3a.54.1796047241517; 
 Mon, 30 Nov 2026 06:00:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:00:38 +0000
Subject: [PATCH 4/7] hw/i2c/microbit_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-i2c-resettable-v1-4-20fd09c9c35f@gmail.com>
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
microbit_i2c_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/microbit_i2c.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i2c/microbit_i2c.c b/hw/i2c/microbit_i2c.c
index d9689b6..c700d2c 100644
--- a/hw/i2c/microbit_i2c.c
+++ b/hw/i2c/microbit_i2c.c
@@ -92,9 +92,9 @@ static const VMStateDescription microbit_i2c_vmstate = {
     },
 };
 
-static void microbit_i2c_reset(DeviceState *dev)
+static void microbit_i2c_reset_hold(Object *obj, ResetType type)
 {
-    MicrobitI2CState *s = MICROBIT_I2C(dev);
+    MicrobitI2CState *s = MICROBIT_I2C(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
     s->read_idx = 0;
@@ -113,9 +113,10 @@ static void microbit_i2c_realize(DeviceState *dev, Error **errp)
 static void microbit_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &microbit_i2c_vmstate;
-    device_class_set_legacy_reset(dc, microbit_i2c_reset);
+    rc->phases.hold = microbit_i2c_reset_hold;
     dc->realize = microbit_i2c_realize;
     dc->desc = "Microbit I2C controller";
 }

-- 
2.53.0


