Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E030606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gwk1WOy1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2EL-0004OW-Ia; Mon, 30 Nov 2026 09:19:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EJ-0004LQ-JS
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:43 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EF-0002MK-Gx
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:43 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f0621eec70so75861245ad.2
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048378; x=1796653178; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OuoU1SZdbXoEyLxQT6gyqRHuE8x21PcF8pRw+PP3Qfo=;
 b=gwk1WOy11HJuXGmDK88s+8u4m32Wt98AK9MwQIb+oOzQRffsdPenqWfAVPY4aszfTF
 mxncABiyEmRWjb1gFjnUtyFyFOhEnZ4wmZ13KfrGK9/Ol+Z6JL+LCSti/mYjO7jYPBUJ
 uoQEzAzzLY7ROwGr/goVTuz1ratWpetScOeaTO/RdIIfGWoPaKAXgGErybHRBVdXkOF1
 WvIJdrYpx1bXicFBirPLsp8dturUxJWkI4a0BYdQ22Pfe/sUoFQBNjw7arYA+WO4iER8
 WJeYMP5jNYrlZXV4x02zcPPQic6+GIwf5U0PVM+IamOu3Uuv5YG9BjLT5nrMeZtTNL7v
 ZVHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048378; x=1796653178;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OuoU1SZdbXoEyLxQT6gyqRHuE8x21PcF8pRw+PP3Qfo=;
 b=fu7EpfBR6lFfLG96pPkBtfsraKpSV71z9ifeRqH1L461gmnDsCmQ58NQg+BnYdy/M7
 cLTYGFTgSjyzWLWlGlO0RD/5uCXnmpoXNsZDuTwcIuqnKeWYrdhBM7SaRJMerVJKPnPK
 y85gctQGW2Dlep1Jia9bjgmk7ReO2Z+Ekk/Pw2c0HUyhSCx7BGuRsQdMdcAYHCqrpJ+C
 gZ8nGe37EMustgEMldAqUOEQn/fiwufkjLY9omBq7YXOVoo0ut2osywNUpdHkKD/c8SF
 TcFict0s9RCgLIb41mkr3qiN26xCezp9sCvwUjFshyK3ANoSbHQO4ecu55fnL2ZUa5lv
 bhUg==
X-Forwarded-Encrypted: i=1;
 AL+hErEQQT3sL48QCZKfhu31x6BbV2kT+e3z4Is537mE6yI1Ftn/Q3hhG1/Vdd91O8599tGwre7cF25lvQ==@nongnu.org
X-Gm-Message-State: APuU4Z+JxDxRTL8xuHcX+O1fer/CWKuOtwmymcbnd0hI+m/0Bss0uceN
 jLvIuo58N5WxUtnwQMn8r0ET2hgB43T8IYuXhqCvQ/+NsS3dO1fJ+sJm
X-Gm-Gg: AZFdTZcTW7REcGPedkLtd73eQJZOcKdq1nkY9OLsiWrO3le51lxGBIhbVZFGkrTzBWO
 cTUeWjL3llumXJ3He7aP/dO0fMiH+IwaFyRc6OZZobhMzwP/zt7PLRrkj1HpwMr7wIGW4vtzNRn
 UgeoonjLzWLoY4n2zQCOCIQRSNGw/0dLKjVGAEQmWAn8Hr/6C/J4UAr18F3zp0x/RK6hr+SdfIl
 y5hMIneGUs7TkLuNsCenxXJ6wyI2g/281TEbQ0XTSyK22bNi8OwxsnLzXQ4L2ROJVcxxRQXxB+6
 DYYIaTOMLXkpMtor6j3vilZ0Bxf6N331V+4gqGIbbpyGewmgeb3yb6Si+t+RtLdjmztgKhcNftY
 eQlep229naGsCdTZcsfJ/VYGadcybqSlxc0gr12hc79C2wwUH0FrI3sVBuObIYhEcwpB18PGz5D
 nE/AjgFaE0mD9EnkA/npxS1SbEXt8AQxR+FaVAjn8Wx8EOPD4j+KL+KyjPX6dt8HeWMo0eJATsA
 ZZLg2Mv8jG2qyulPp7Xj/fRdwQiB0Hi2RTfjnFzOdz6Wmyzm6Qm/zu3rKm0vQv20UWKAL+D6Pxr
 evmi1j4M+g81hk9bARBhDUKvFCM7clbcSidkTHLaMc5X330lU/YOuBQqT4ApkpfA+4dewzm6YTL
 Fvi6v/6CAZN/lwo8NDGJl6luGOZYAmpA=
X-Received: by 2002:a17:902:ea08:b0:2f0:4667:7e36 with SMTP id
 d9443c01a7336-2f046677fc9mr350082585ad.23.1796048377977; 
 Mon, 30 Nov 2026 06:19:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:37 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:19:32 +0000
Subject: [PATCH 2/8] hw/sd/bcm2835_sdhost: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v1-2-363b45b4769d@gmail.com>
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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
bcm2835_sdhost_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/bcm2835_sdhost.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/bcm2835_sdhost.c b/hw/sd/bcm2835_sdhost.c
index 2736aa1..e549b57 100644
--- a/hw/sd/bcm2835_sdhost.c
+++ b/hw/sd/bcm2835_sdhost.c
@@ -409,9 +409,9 @@ static void bcm2835_sdhost_init(Object *obj)
     sysbus_init_irq(SYS_BUS_DEVICE(s), &s->irq);
 }
 
-static void bcm2835_sdhost_reset(DeviceState *dev)
+static void bcm2835_sdhost_reset_hold(Object *obj, ResetType type)
 {
-    BCM2835SDHostState *s = BCM2835_SDHOST(dev);
+    BCM2835SDHostState *s = BCM2835_SDHOST(obj);
 
     s->cmd = 0;
     s->cmdarg = 0;
@@ -428,8 +428,9 @@ static void bcm2835_sdhost_reset(DeviceState *dev)
 static void bcm2835_sdhost_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, bcm2835_sdhost_reset);
+    rc->phases.hold = bcm2835_sdhost_reset_hold;
     dc->vmsd = &vmstate_bcm2835_sdhost;
 }
 

-- 
2.53.0


