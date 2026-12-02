Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A64606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:21:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOYMfr4Y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYgW9-0003cw-4I; Wed, 02 Dec 2026 04:20:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVa-0002HO-W0
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:18 -0500
Received: from mail-pl1-x634.google.com ([2607:f8b0:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYgVW-00085C-Bd
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:20:12 -0500
Received: by mail-pl1-x634.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso62574995ad.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:20:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796203204; x=1796808004; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DVwpXXUBPNn5h7jbc5VQDHrdocrLgfErZnxvokYDeZQ=;
 b=SOYMfr4YcR02WHkSjvm9aXhBE0axZIO90sp1yTUtiHE3+d7KrMVc3kFodgDP+RMD3F
 Wj2FWR3zZdXE0qOsh5rTDRda3ODy7YNgnWhvqM98UhL4NZo6sOCl9rhU3iz0rRQgbDlb
 SogP8V3NPfjwxffuTP6DojKUIcZt7ndNiuFdUVBoUrRgX0/QEjd5Z2Wu8hBO/jYGfcwY
 5h5Tvc9BnZ0+qg9K6jxEiuZaaVdUMAWj32W4q6Ujy9jp08CSnun2BV51m6oGG8oGoW6D
 MECT9g/9zmzZ+JA5vA9t/YN+6Dik8fIsW+72kLh/nK3jfuTPtC/485gLatr9O7YabfIO
 m3cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796203204; x=1796808004;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DVwpXXUBPNn5h7jbc5VQDHrdocrLgfErZnxvokYDeZQ=;
 b=Rq5fDqv2ICipQiLAzUFNG3JaEaZnX6/aXS0BZloY4/QehdhDJhup2YeePCoWsR1Wyf
 4nL8AOSscrIlleiZBIjgXsN4tM3mBe9NmVMOHvW6dtHUtispZ6S8v1g3Kfy9hX1mYWEG
 29KDlO3aC9sIju8QBLcZl29qvgBItLMjr31AzjMV6HsLEhqOLV53lHOH/01EZr86nDWT
 QaWB1sD1URpQi881YZdAaIdyDMFACjp8gWHNDkCe7Yq4nJe4wkeO7lux16e4B+ypvMbs
 UG8qxXzviovcx8HnviQz3C4Li0xKUSX1C0KvGDbhyRS3/ZFGk/YU5fk5G0k9iQc8BZpq
 NgCw==
X-Forwarded-Encrypted: i=1;
 AL+hErH95aqx3TeIGFoo8YCWwTL6/kmhFuNn7a2+3uZYaYN5Xeb4c+tc1rn8JccbcFeW4zcMVlsD3WnLig==@nongnu.org
X-Gm-Message-State: APuU4Z84OnF1936QYZ/hwrM0Lka4GVU/iIjcQK/lHU2JLoGxX0UZBsi+
 hP/dtta+DBcqWWpnjNmiRE+QQouUYCeoEYi7tkOwebZ91xxPmjpMAbLW
X-Gm-Gg: AZFdTZddRBLQ/jrRF+c797sjWaYUcQtMZLkBc2lQci77x0c9v+zrZQX9rfo37zU2bTP
 BOrLYVgAWOY5DXuaWloLjKNXLrIOEWCCgYIXwoI4ecUkwo7nfp+JK3qeuCifz63S7hJ5CNeYloq
 uzARcLIhWXAXFRpf1oysvJX6lEn4ey3aIz5k3xNK9SAG1dOXJI9KudEO9RBwmhO1+rGQBJ/8jdE
 dL/bkpA8Fzh7+GnG1oInpKgm9FBmarNYaUZg9ZcPAelKuHP16nxaM5tOgq+R1iCprBg0bminwcm
 +6hH+MSqBmnPHxXPErb/aoOaNcAIuC0HUAcHRy7wkZHtpBIKeIDgpkM9VaVximVcXL64FeobaJU
 VjAgRpit0kEoK0OdA4F7gHNeIIV9rdjrBJUsNfZobZBWTfW/BtmePOkpMMTd20GnU3g4meIjdfh
 RMhxrFQ6ZKJIvUhzVKl7DwoMRHnmWcHtWhvvcb0WvWCvFw8PvI+o1A+I2ybRh/QlLFgi+K/u13o
 FljrSW5PVztuqdXJZFuC/qL2w8bEluGJ9hRa0+MZNOXfHhwMVT86CbgTU6ClzHfh+klWv1Z6PMX
 rdIYfYIxmjRNNZoJCNt1mw1AGmBKHqqjNVaygMmK6oD/rqZgC7nakjVsOyZYaXNC2BSKfKNNQeO
 MjHC1L5DbJhSrYRZ+hBV7kny30ElOAxA=
X-Received: by 2002:a17:90b:4b05:b0:3a0:516d:9f88 with SMTP id
 98e67ed59e1d1-3b41c911c9emr37015941a91.26.1796203203809; 
 Wed, 02 Dec 2026 01:20:03 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5b59f520bsm2560807a91.15.2026.12.02.01.20.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:20:03 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:19:58 +0000
Subject: [PATCH 07/11] hw/ssi/sifive_spi: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-ssi-resettable-v1-7-87fe635d023e@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::634;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x634.google.com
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
sifive_spi_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/ssi/sifive_spi.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/ssi/sifive_spi.c b/hw/ssi/sifive_spi.c
index 2ece780..fc2d8ef 100644
--- a/hw/ssi/sifive_spi.c
+++ b/hw/ssi/sifive_spi.c
@@ -106,9 +106,9 @@ static void sifive_spi_update_irq(SiFiveSPIState *s)
     qemu_set_irq(s->irq, level);
 }
 
-static void sifive_spi_reset(DeviceState *d)
+static void sifive_spi_reset_hold(Object *obj, ResetType type)
 {
-    SiFiveSPIState *s = SIFIVE_SPI(d);
+    SiFiveSPIState *s = SIFIVE_SPI(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
 
@@ -335,9 +335,10 @@ static const Property sifive_spi_properties[] = {
 static void sifive_spi_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, sifive_spi_properties);
-    device_class_set_legacy_reset(dc, sifive_spi_reset);
+    rc->phases.hold = sifive_spi_reset_hold;
     dc->realize = sifive_spi_realize;
 }
 

-- 
2.53.0


