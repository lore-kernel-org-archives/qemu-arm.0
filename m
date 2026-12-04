Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9576606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z6rTF2eR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLu4-00064r-HS; Fri, 04 Dec 2026 00:32:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtj-0005wX-7L
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:56 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLte-0002pA-8Q
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:54 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8c20d68c83fso1024365b3a.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362308; x=1796967108; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e5UYo/kPHEDzq3HuJplxtCXLNtigB170tlJYIUx9By0=;
 b=z6rTF2eRG7SblFb5WXfqjxrMxWtZ/NFC7oQEYnMTQMEZnwe70UImDovuYZHQxehpKh
 E/t4S99jCG0Wu+mfaDZQ8ArXQAmX/UX2oDYuaDDd27Han5yiH69v9Usa5lPHOvxRyYZC
 b8wzA+GokTuSzlLAh49dFq8d3pdwce2BQt/xtabJQYId/ehh8WwCd3SYStX0XGPgfRjH
 s/CZ/UDm1T1rAdZnGnezqeqFqQYJ5uwOLlCH7Eni5gF+pW7Miyzkbbkrcidjqw8m7pxn
 5ABvi8a1q79UJ0j0OUpmTII1Scw23gLHjdatEL0DWB1iubKBBmxHmYfNezOqOFPFGeF/
 E7SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362308; x=1796967108;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e5UYo/kPHEDzq3HuJplxtCXLNtigB170tlJYIUx9By0=;
 b=pM1Z5ghTatAe3sQgNKojFObmZkMno6+PNenxBdCiTddk7+RLeyds1n+sm2U8brr9OC
 OillNNxXJLh+ZiPpF4YHF8W5EbcL4Te1U61Of8pL+4NRAIJBSDEP8ecxMtlvPHLJhLcw
 /TeXYmdtoixOhFScWP48dse6XkAVp0KHap8xYpdG/38tJr4ASc9mpQarhXIGr9w+GcKI
 CFz0eep9dIqz7I3X0hbGAgnlJdv83JCtjir3KNkpUR64kxG/d/vYBsqJE1eEijbzgnxD
 pyBsr6V9Kf2dWwm7wouokO+SJCM2PJDDsD98cOqI9Cy5Kd0OaLfUZeQGaxUEiuzdfApG
 I7mQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFf6HtKH/sAsaXNZeoByLvFjp+IzRSTdoZp1E2kJCOtPR1PnHd72qgzIs07X5wEXuohQ/dZ3R8d9A==@nongnu.org
X-Gm-Message-State: APuU4Z9PjtmssSmmuMmsmlSzEQ+iygb0It+ONVyKKy7WNljq1RjgSgle
 t1MTc1H2UfQ8vkw5HYb+GbGnsYqT38ILD62kQHq0269KbnGjCcvD8zJ0
X-Gm-Gg: AZFdTZfvaA20d+QNJWueVFLEdiZWXkZuFvfguSLQQGAcn/oQ6GWSlBPKPNprARydl64
 1Y2SkoCAn2LeWUvd4oZqg/gpQREYnGk4G1fkRcA5fDqo8jzww41NiwPaRtwjJAawCJ3UeNrnxIE
 lfZ9ZeILMw6QdNdKTlKHqr13/HmEcHEMgMgmML6IMp3DbG0js0/veyQmblJDSWMgRXBX4yNZgzW
 EL1u/6S2uje5jgY7UP8maGjAEbqMo9mnUlRqDwaDH++mRg35f6zJvp8GKuq3Uqoc067+/4X1op3
 tzfvBV87QSFc+L24+o2gFZBoTBW3lg9LIfK9yxMx2HaQZPiXxzosKtNJhvpC2ZFQUvOnDjGHaM+
 SU0uI5XeOMCm5fCP4AGCEaFwkm/S42orU2u6Z5iCwXXVtpeivC3T2xtaenHzpNhYb+5H7mApR/e
 I2XV4YR9OqxRNmSPQgQRD9MjIw/NHncuF1QpXup5ADylfZ6/1O3f3GkXMgoe4aqEgT7k4oMOP+i
 2h7f9K/0Vl4d1Qdh5ew+YQqkotajauwmXVBgmIHzr6eo8RvAkJWgTwtZ2Ob60wr3gaX1BJH/a74
 eMqv33C7SE7eZ8jZ5agz62WGM3w5mitp0oO6oZRjE8VOfU4+D1dU8LBIDNOwa6NRUdiUk3PHR6I
 eWm8gqYl6oo8Fm9Wps4NEy2Hy7AC1itGwtUaQRkwHrUqb9yrqOwNV
X-Received: by 2002:a17:90b:1c12:b0:3b4:a6ab:b846 with SMTP id
 98e67ed59e1d1-3b5e06309a1mr525041a91.17.1796362308087; 
 Thu, 03 Dec 2026 21:31:48 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:31:46 +0000
Subject: [PATCH 7/7] hw/misc/exynos4210_rng: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-7-adf22a6aea13@gmail.com>
References: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
In-Reply-To: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x434.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/exynos4210_rng.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/exynos4210_rng.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/exynos4210_rng.c b/hw/misc/exynos4210_rng.c
index 3f743b4750..0f10d29325 100644
--- a/hw/misc/exynos4210_rng.c
+++ b/hw/misc/exynos4210_rng.c
@@ -221,9 +221,9 @@ static const MemoryRegionOps exynos4210_rng_ops = {
     .valid.max_access_size = 4,
 };
 
-static void exynos4210_rng_reset(DeviceState *dev)
+static void exynos4210_rng_hold_reset(Object *obj, ResetType type)
 {
-    Exynos4210RngState *s = EXYNOS4210_RNG(dev);
+    Exynos4210RngState *s = EXYNOS4210_RNG(obj);
 
     s->reg_control = 0;
     s->reg_status = EXYNOS4210_RNG_STATUS_BUFFER_READY;
@@ -258,8 +258,9 @@ static const VMStateDescription exynos4210_rng_vmstate = {
 static void exynos4210_rng_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, exynos4210_rng_reset);
+    rc->phases.hold = exynos4210_rng_hold_reset;
     dc->vmsd = &exynos4210_rng_vmstate;
 }
 

-- 
2.53.0


