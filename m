Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B935606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=noQ6Z4HU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1wB-0004Gb-IE; Mon, 30 Nov 2026 09:00:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vw-0004AJ-4b
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:44 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vu-0006Pb-FP
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:43 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8a06e79e152so5026657b3a.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047241; x=1796652041; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oHQuArUpkeQkoxXn3CjBjSCyCt+Gv7/4LD1qCJ3uCSA=;
 b=noQ6Z4HUW7K/gbQCSIaCXqxL37sew1sJ1B7U63MIpLb7e8l/Eq63mG9JIin9a6x06w
 e+bThE8X+DWnACr8W0GSeMHV3N+i9WoEovmkLpUPZ6bXll05GysPYJF33D/4DennpfWC
 FoQ55YZHe2g+Yg7gGPEzQh9468A2fbRfOkKPS2cQx713VlQV6hk8prEnzCUAYT3p/8ld
 +HEfWfzk3Nlr9x3NUE4RigpSkbSWLiq9ON58omJ1RufHdA/xbRCLypBr4x0HJTIjXBP6
 fwuFrjYwck0twDn2EdkVOSph+nrzhyO9dVtnKmAmv52TKHTnnwoXs9mg3drq9A/haB1N
 ORcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047241; x=1796652041;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=oHQuArUpkeQkoxXn3CjBjSCyCt+Gv7/4LD1qCJ3uCSA=;
 b=tNieVRNc/2Swv0z7ytYoLZPHVGbQU9NzOq/LPA71lYAS3SuKhSrXfd1woBdpbg1HJG
 8Vo1W+8y3YTMy+ihZessEnKUDzueuKZfCtquZlV3m4wqGCdtmwmFIfBPX89ncvZy7BGh
 djdiNVIA+s2Mf6WskE5fJitdG4ncGh2Y+PwmlqbrGOOuLB3Ql3JGO28kpYlAzlgOORot
 3PoMlQHppA2TY21YQaoXt8f5Ly7BDExgPtJlUTMKoN7VmUKkcBiks6LFkWjCOl5X2+d9
 D7a1OwSPYzvoRzCrc0a75AI1EevCH8CYKTIw7K1UWLHxwwMIRHZsPWM3FQqot6E0hKp2
 qimA==
X-Forwarded-Encrypted: i=1;
 AL+hErEGgJ7tyB3mj257FT9dImzT5ixZFevOL4uJuAVQM44vyfVkUHbLbll1mURljHk/AZJd7H+nwlxZEw==@nongnu.org
X-Gm-Message-State: APuU4Z/PbcKoTe0glBY7FKAerqylweyT5VqTuTIyTczvnR1caZ7lPr7i
 lDPoHnj6sMaVWY6OdDD7XUpCFJld0LP2ozoCOnajbID0+QVgp+4NX+vO
X-Gm-Gg: AZFdTZceH+S7zOY/w5LqRtgrmZozFghQH9Lvn3G7WnbNFW9FNB1u9Emc+xcgAxHpekV
 QTz/g5m4shZ0UIlAq/Dtm44dz4C90Xpu70oO3ILzB7xMuITFCj5igrliO2S8UkET2dtnnK707sV
 9McWpRPB6EVmUH3P4X++nCwufjDLVuvRXUD4YFWApx3FEa1E1GZregeUHvSjQH5sWsxhrB0pGS5
 3aFR/ZUJnVTpuk6QI5JGZpuAALga3p6znYTyo04rMx1yYwHn5ZnrFMj9SAsNWGtAyy23zf5BFBm
 dq0u6cGya0oeRPVhrZQwKR2qqAiDiHn27b35GCkBFCo4Cug3v+Yf3hHddfqBNkzjS7qXF1UbVoj
 LlCl3R3pJjdsH2Dmur7ISEJCUu2CJctWKnZ0MajYqF24/RYif0mDrac97OUJEEfDpATwxyGv9mT
 N9OtEaT3Ji9Tog6KDjmN2XuG5pCK5uKGCKtYodTUUDXyimjNF56zny3S6NYEmxFaAG95fRiEzaK
 m0jzSigLQP1utKidbz1dm+JuhSER11p5gMr0KxBfZguaFWnq3qAzQowGSh7HK93IERJ6atHn7LH
 sneXBvwgkvthwMBdQJW9TPUj/g4Cw3XRIzpmQaPY7r/IpH3VXACKOrw5j6wOR//RjhEoIj1cG9g
 ID5jA9lm/zcwtu1/SaejKgnrC6KwUErY=
X-Received: by 2002:a05:6a00:4b10:b0:8a0:6860:cb16 with SMTP id
 d2e1a72fcca58-8c8792a4a84mr27872107b3a.8.1796047240512; 
 Mon, 30 Nov 2026 06:00:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:00:37 +0000
Subject: [PATCH 3/7] hw/i2c/imx_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-i2c-resettable-v1-3-20fd09c9c35f@gmail.com>
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x431.google.com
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
imx_i2c_reset_hold().

Move the reset logic into imx_i2c_do_reset() so the soft-reset register
path does not call the Resettable phase handler directly.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/imx_i2c.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/hw/i2c/imx_i2c.c b/hw/i2c/imx_i2c.c
index 9b2d100..a8f4c23 100644
--- a/hw/i2c/imx_i2c.c
+++ b/hw/i2c/imx_i2c.c
@@ -60,10 +60,8 @@ static inline bool imx_i2c_is_master(IMXI2CState *s)
     return s->i2cr & I2CR_MSTA;
 }
 
-static void imx_i2c_reset(DeviceState *dev)
+static void imx_i2c_do_reset(IMXI2CState *s)
 {
-    IMXI2CState *s = IMX_I2C(dev);
-
     if (s->address != ADDR_RESET) {
         i2c_end_transfer(s->bus);
     }
@@ -77,6 +75,11 @@ static void imx_i2c_reset(DeviceState *dev)
     s->i2dr_write = I2DR_RESET;
 }
 
+static void imx_i2c_reset_hold(Object *obj, ResetType type)
+{
+    imx_i2c_do_reset(IMX_I2C(obj));
+}
+
 static inline void imx_i2c_raise_interrupt(IMXI2CState *s)
 {
     if (imx_i2c_is_enabled(s)) {
@@ -168,7 +171,7 @@ static void imx_i2c_write(void *opaque, hwaddr offset,
         if (imx_i2c_is_enabled(s) && ((value & I2CR_IEN) == 0)) {
             /* This is a soft reset. IADR is preserved during soft resets */
             uint16_t iadr = s->iadr;
-            imx_i2c_reset(DEVICE(s));
+            imx_i2c_do_reset(s);
             s->iadr = iadr;
         } else { /* normal write */
             s->i2cr = value & I2CR_MASK;
@@ -299,9 +302,10 @@ static void imx_i2c_realize(DeviceState *dev, Error **errp)
 static void imx_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &imx_i2c_vmstate;
-    device_class_set_legacy_reset(dc, imx_i2c_reset);
+    rc->phases.hold = imx_i2c_reset_hold;
     dc->realize = imx_i2c_realize;
     dc->desc = "i.MX I2C Controller";
 }

-- 
2.53.0


