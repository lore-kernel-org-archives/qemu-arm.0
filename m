Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B477606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JbJyQ06p
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYgVv-0002uk-3u; Wed, 02 Dec 2026 04:20:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVT-00025P-5i
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:10 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVM-0007bW-Tt
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:04 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b487f44ee0so6016383a91.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:19:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203199; x=1796807999; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EMJkUbNYv35xFFyzjzT5i7uKyH/vauJ2BhFFnuB77W8=;
 b=JbJyQ06p3nTwnXqE9WgmgXLf6avI9/SNT23Xlx7v52Y9nx+kUyad5vtvLuxmxhpZOF
 EUxLaw1TZA84Uh1noLFZS9SOzD7nPhAx4DFIvlfcTLdb5iML+G0FO09p6zDbgGOURTBC
 7uY3nk2MhcZ6Ve2fNzjt+kwwPk5pk74J//4AgUlALk3+eTfN0RWOVRdkR5iTAA9lx2L9
 malNV0vMwu6xaVGlf4+BdaOTxs8j8WM6zdMDbG07l493p+0e+AvwwEzEI0tOPjomi2ey
 Yj6xQ423ZVvEY121dBig9gsa9EzAAtoXnRR8kGiYxNsz8DC3KsgC146217k8HbbVeVv4
 76oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203199; x=1796807999;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EMJkUbNYv35xFFyzjzT5i7uKyH/vauJ2BhFFnuB77W8=;
 b=Sk3F/k7T5JpzrtGO4RtFoT1fiiqCYf8qWnUOqY7jcLOjSA5bO81DZAxBFwgAqYaaD0
 8GXih1AwScijih+O0dK8e85p3kQ7ABuM6Jbl80NaZJ+TvlJVwQK3NTBww+r0mpdgMOyy
 uaIpLM4JpkR+ULeebwMwulMFc5uHKiA8ok/G6SfMq26HcAUA9co8vfNtC0T1T1CQhY3A
 BfgAvlmuBSqfyPOyONb2/irMrSe0UY18H/pHSJiJGJb/1TJD5LUTrC2BpASsHJ531qU/
 hS+VN/8OKptMLtpeNgs3qVbckSv/iJ4/aCemExDdh4jKdekllx3DploKM3RVA70qHqBY
 kkew==
X-Forwarded-Encrypted: i=1;
 AL+hErEj+o4g4YSqJ2IYniU5wMd8gD/mh+iHNeIe1ZZfBoj5u98cKWhvMu+yaTBV6gmLQgPBZ22GnyMm9w==@nongnu.org
X-Gm-Message-State: APuU4Z8zFinbHvmV5SQt37jTjkYiL0ObPtN1QXZFX7cVkcVHUrcc2ILN
 LBMeqb02fDlvgEWUbtnxzizajYGG3hP2TtSOkvpLBFJBFJhbfmBix/VB
X-Gm-Gg: AZFdTZdR8MIq5PpzSyxP+cG6ymTS6XDo+4gU2v1xJjX2lA7+uZzicilxdOkqm6KiD8S
 md0OxjoeMX0KAxVFp4wJk0RrUV/Yq9O73P+g71XoPEX8CUDnwOvAao6Gef68cvzqzrlCB0TPbAF
 1OgmUOdHaiXajXADMyxAakhR9/jgb+bf4CkyLjAf2bC3Lf/H1q3cR3ykz3K7GJFAQWaPa+Au3wO
 qsGlQFeR0YNiWMUrVHlQHk+1sjdlcBKWEqpfn4o/7IkdR1JXKVKDCbR9VUi5jKrHJMmgUdl5iVj
 AvjGM6zU/VZl5AKJVixrDUgLzzRWqNyfKNKyq3xtlfYMVERLKmyUqzbUJpoLDIowfJbOyrhG3gW
 Kf9ehcvk4qJ25ZWYv97Jnbrgd3sozBjdZXG8PRWTb51nPpp5nZzTBtYoLA8odJ42JhhaeMmzggD
 JcWIfklEkaIwHpD8Tt8tKuHbFrzZdq1Qs79KMgH2CKaAAKTmFN1q3wfqX3KNSZCXAyWdx60p5qy
 ovMTW7PGC3G8AFiUMrPPe2kkpIIMOiaXrM5zbLqQbQG/Xyhj6yPRibQBOM0OWaEhwSiZvdA0iYo
 sylKWBEVo0Ib6HhMwgOy01GnWqspQRm/wn3k9occfPnGno1TgjXprbvriLYwSkjaBMVWTNgg3JR
 H6Nz/THxPjRjPEOLdbfiHbgHyi1tVygc=
X-Received: by 2002:a17:90b:4ec4:b0:3b0:9a0d:b825 with SMTP id
 98e67ed59e1d1-3b41cafdb88mr38862413a91.45.1796203198716; 
 Wed, 02 Dec 2026 01:19:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.19.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:19:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:54 +0000
Subject: [PATCH 03/11] hw/ssi/imx_spi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-3-87fe635d023e@gmail.com>
References: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
In-Reply-To: <20261202-ssi-resettable-v1-0-87fe635d023e@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Alistair Francis <alistair@alistair23.me>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Nicholas Piggin <npiggin@gmail.com>, Aditya Gupta <adityag@linux.ibm.com>, 
 Glenn Miles <milesg@linux.ibm.com>, 
 Harsh Prateek Bora <harshpb@linux.ibm.com>, qemu-ppc@nongnu.org, 
 Palmer Dabbelt <palmer@dabbelt.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Francisco Iglesias <francisco.iglesias@amd.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1030.google.com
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
imx_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/imx_spi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/imx_spi.c b/hw/ssi/imx_spi.c
index 8e014b7..6d2dd84 100644
--- a/hw/ssi/imx_spi.c
+++ b/hw/ssi/imx_spi.c
@@ -269,9 +269,9 @@ static void imx_spi_soft_reset(IMXSPIState *s)
     }
 }
 
-static void imx_spi_reset(DeviceState *dev)
+static void imx_spi_reset_hold(Object *obj, ResetType type)
 {
-    IMXSPIState *s = IMX_SPI(dev);
+    IMXSPIState *s = IMX_SPI(obj);
 
     imx_spi_common_reset(s);
     s->regs[ECSPI_CONREG] = 0;
@@ -478,10 +478,11 @@ static void imx_spi_realize(DeviceState *dev, Error **errp)
 static void imx_spi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_spi_realize;
     dc->vmsd = &vmstate_imx_spi;
-    device_class_set_legacy_reset(dc, imx_spi_reset);
+    rc->phases.hold = imx_spi_reset_hold;
     dc->desc = "i.MX SPI Controller";
 }
 

-- 
2.53.0


