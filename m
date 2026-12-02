Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B56606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xnLn0Edg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYh3i-0005pe-K1; Wed, 02 Dec 2026 04:55:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3g-0005le-Hc
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:28 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3d-0005cL-UC
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:28 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8b3577deeb0so5768336b3a.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205324; x=1796810124; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=c5pnsNDLyLvBiwlh9Cj32QBIIoxSZd6way9Vtf2hs/0=;
 b=xnLn0EdgrPSmp49ZFO4hdsi4xLMmZlDOPbJhnseKP0Fsi8GwEySgsypqz5O24/A3Kc
 LBGRA75t9nZO7H8tv1WhiscZj6qqG3Pr9LrW+cmC0OkQ+shElZt+Gj47/nF5PeZrnFQ+
 aJNNVEL9CJfVGeeCp3fI4YyrJ3SLpuAvY6RxPQr+l4w3PkM0RhADKv7kLPGmKpPvW2NK
 ku/rFqoAGeh0n8hpJEFEUh3LuhAPPovignfqNnGZx+ya4+AyVgUV0nuz83Y/xm3e+fo1
 lI6N/CZew75AJYlXt5RICSiqKn+9aN63UW2QPR1A8y9cyGwIk06aiiNKhyHYwbfNwIET
 lDTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205324; x=1796810124;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=c5pnsNDLyLvBiwlh9Cj32QBIIoxSZd6way9Vtf2hs/0=;
 b=t/5zt/rmed3ciKcACUPk3NtVetNjHdAJ+UfyRofJc5niIPHQ6O/7TIQ3kMlUXp4fgq
 Uq6/OokTqd788N1TtjZ/2CnfMPzlIxk1vFPREJqFHo/7YdI6W9T+3Uc27fwTtuGhsqdo
 Bekmu2GZ3oeNWFpcFUG/UFByyhZDUky39hofoEAyMhNCbD1/udBcIGJ+uTlRxXM2Ikbw
 qL7WvN5yTIcEwHoGNXm/QEjtQMft+rM4Znuk7n+63iaift/v+CUg9ajK8BCM8b6kPbAW
 YNGVZ8uwQQCMMOZJQ0g/9Gjle7k6wGQ6icli1dN+MmhZu6xeAwgEYr0Y5jlOvaisn/6t
 +OPg==
X-Forwarded-Encrypted: i=1;
 AL+hErE5R4d35KZyX6LdXr/z7LaHtwjyaAoMveIFamXE5AwdoLq39odDZ6kudTdkjd21XQZ6icT0LX8cmg==@nongnu.org
X-Gm-Message-State: APuU4Z+bhdWikOf2v8azNf4hfKyph0tYWuo0JFebHLRvN8NzNkSzYr7k
 yPUkGRVfnc6b4gHT/GJqx68qBgAv9id0v5QlHtIVA8qN+xKPFCDUZqM0
X-Gm-Gg: AZFdTZdQHlc2Du6O60s2WfS7WSb1lkwOvwR7BTxUlmJC71LdroLuxxeBtbjQk9dmY+F
 XxrWzfU6LRxwg7FW2gm/spI/RPmmSeigh0kO+VCIzEiiGPMCTMsywo302gj6a9WMoKRbXrArJMY
 5mupFC9uZCPoeecnLvaC7kNJphClwJFDyHw0rRmxtKYM0OukPfUwW3dR08SO3u2NsAlVXkfxZJb
 4fQgc+ICfV1F1C0Szhoupk3rXM+OuxnhNRxu7/ZHLahwysUZZoEDUkqW57si3HBLt+CXkiC/YNu
 c8MVcJetpRX6+uCCcoymfXFGhSYwQnUnSiN0Hg+SmSX2mABCUuD3jwu2altAi/G/SBFK5c7PZ0w
 qRSdMsSeN2M1+a0fl32ibursa2Os8UQBl2cr/aQwlU5cVvcydleyzFUHyBj+brrYvbccUPFzbP8
 gSkX/sRRF1kGsmjQ9bhIuqF+zlADOdGBPwIj0+DPa7UU5CGGAZmU9lmnySAG0wXM6VYumGuPz7i
 7epEHUBijAVB1/107hOrhrh5qBC6h0PAU9O/qpv/5R1EBSD6PK1ksAMkmrGn3ehSd41cMyCncN4
 dAlQezZqvHzN49gzffm9XlmAsDxCzJLoHSjgoc9K4QU+hBcnkxK6yq9TvaoBrPajQp9F4Vx+uuB
 WiA8tHR5N6zDxQxki0o83F67Jdcgq/Mt2o2oe8Kbn1IxG9oYqJjBt
X-Received: by 2002:a05:6a20:e614:b0:3de:5ca1:dfd9 with SMTP id
 adf61e73a8af0-4014a27ef35mr37268097637.13.1796205324203; 
 Wed, 02 Dec 2026 01:55:24 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:19 +0000
Subject: [PATCH 07/10] hw/char/sh_serial: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-7-5e5744748015@gmail.com>
References: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
In-Reply-To: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x429.google.com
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
sh_serial_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/sh_serial.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/sh_serial.c b/hw/char/sh_serial.c
index 8933af2..9e53204 100644
--- a/hw/char/sh_serial.c
+++ b/hw/char/sh_serial.c
@@ -384,9 +384,9 @@ static const MemoryRegionOps sh_serial_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void sh_serial_reset(DeviceState *dev)
+static void sh_serial_reset_hold(Object *obj, ResetType type)
 {
-    SHSerialState *s = SH_SERIAL(dev);
+    SHSerialState *s = SH_SERIAL(obj);
 
     s->flags = SH_SERIAL_FLAG_TEND | SH_SERIAL_FLAG_TDE;
     s->rtrg = 1;
@@ -445,11 +445,12 @@ static const Property sh_serial_properties[] = {
 static void sh_serial_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     device_class_set_props(dc, sh_serial_properties);
     dc->realize = sh_serial_realize;
     dc->unrealize = sh_serial_unrealize;
-    device_class_set_legacy_reset(dc, sh_serial_reset);
+    rc->phases.hold = sh_serial_reset_hold;
     /* Reason: part of SuperH CPU/SoC, needs to be wired up */
     dc->user_creatable = false;
 }

-- 
2.53.0


