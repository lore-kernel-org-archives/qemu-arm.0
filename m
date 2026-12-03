Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A93F8606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 05:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QOysEepO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYzJi-00062D-Dt; Thu, 03 Dec 2026 00:25:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJJ-0005uv-Im
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:24:51 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJH-00005r-82
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:24:49 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8c20d68c83fso327275b3a.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 21:24:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275485; x=1796880285; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3F784gY6HixoeKaetYDkos7Q3CIKlD7KeIfPg3XFBx8=;
 b=QOysEepO4MyRFCReFJU63yXLzlX2815uVB6eZ6DGcKLtpauX8/oqtDaBpb5gsH961q
 0rxLDa8CKqEvF/PweB9NSOJ8xVYrpgtdYyASwTJQcvggvkUTX2yHiFoZ0nPge9MPRt4x
 hFFF2cI6WUPqRykT4TZpQjCki/3vDFbibR+G/pOZdNG83POjPgNW9OvKc2dGarcIVAwT
 a1DE3LPCTkcVCLQSgQPtQwSzfBrNmHu1gNGTdcnI8VfvYBqrAaNUqNGumOlQmA8h64Vu
 NvulotuxjOOIfrxmE/E215gjFlQH5LqhiKkz4MUkn2nnWJc6ogO4mruL692qIZ6TEqvk
 J4bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275485; x=1796880285;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3F784gY6HixoeKaetYDkos7Q3CIKlD7KeIfPg3XFBx8=;
 b=RNU8+310gCxuERFz4EKJ/spSky5eEurKHaXoDwscOPSbPvR6RIPdnLE/7Nmw6GzxdF
 r8gePy90HVRlUqxSaPMTEiKWXzzpiiFq9ZTR1qMnXTd8PjWg2TFbrPK7qQwgpHw2fsvN
 kpiSVX51XuZtSyBoQz1f9La997oIywM13ZfJ9vreahDdRYVILHYn0qWB20Jh18A6Zgmh
 uQbEdVX7b6I/8JcjEmZpvk7EBNTxfWjH5ORC5aRpUac3Zj/664Uy2dXzhHd71L8hvVjn
 E9eh9qCbljOS9Nj+CtjcRG2PlYD0uGekqkfKErbZXzcqbsa/gss82mZvd99qu50Rh1te
 XBGw==
X-Forwarded-Encrypted: i=1;
 AL+hErEhAl+gi5QPzQbjAdwRQIgOw9xlxn0jo+9WG5yQZ/wQOy73qJhdmviorf+haL4xDMshMUP2+SnXYA==@nongnu.org
X-Gm-Message-State: APuU4Z9F8XRZL3Lof4QpmXUHgGx4uh4jLSG5pyg7ZayriROCmhW0lF8x
 KpvGlowJHTIrz0cTfA/izy2x2dKE95DGotrj+jQU/sS2F/QRJ4k00SZg
X-Gm-Gg: AZFdTZeWG6CarBmfihQZkAje9bHI3nJUj4tGQXgFxg/OHeD2DIRNrYR4D3s37NaQhHx
 nU2uvFyo4E6IFg3WgmI+xr9mqSLI0PdsdvfJbEBueLzljTY6DPLZuBNOOsRku6WyXl2dcRd2pFh
 5Ht9r7vmHUAphD1dY01MLrb6p2aGTp9mCb2umuFWJEAxBvI9Ly15NVb5tjkJh04+It4jhbetoAy
 oKtXZj7CiWd6WBkl8U/Fyoq1ABYqQgaPwq4NgBAOpytjEoumFcRlGS7GcKObqjAYs19NbyaVZqZ
 QkDMQ5v/iBDV1XSo3pq4xRq+WqTWBBZ3TOH7HqGSwICMff/ne21yDZu2ATv8SizqQENrefJ4W9H
 rL8pVW4+pVlafhO4PjHEGPdizZ4cx6wtAB+8cCpqADQhYPx6zrPfjivJb/G/IZ/4YkYRdSI25jG
 pixylQCGrGwAkc5TrJ6cwUoEexJdRj1sEugFxDtGOTzk8lEfKg2z816oSWIeIjQb1Pf5qmsWIzN
 h9L8dm7wW2+XSfv6L08JIrgdxTkzup5raKn519a6O0iMBB8QSf5Rd+aFD9OPAVooEk8bxFWS2Ti
 Esb779ph1ExSSG6FJ/LEkjZBIEp0vW3oMkiLRlQixlr8jUVtCf33E//g6/Qj8zP9LweNpL1Ys7J
 kWYGtjqrwrbeTlOOaN4A9DlNz7yC3Zz3f
X-Received: by 2002:a05:6372:45b0:b0:3e2:3de2:5947 with SMTP id
 adf61e73a8af0-413f92b0525mr838018637.16.1796275485615; 
 Wed, 02 Dec 2026 21:24:45 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm23170992a12.30.2026.12.02.21.24.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:24:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:24:40 +0000
Subject: [PATCH 1/7] hw/intc/allwinner-a10-pic: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-soc-v1-1-3c31f8b48554@gmail.com>
References: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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

Convert allwinner-a10-pic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/allwinner-a10-pic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/allwinner-a10-pic.c b/hw/intc/allwinner-a10-pic.c
index 8e17a77c80..0a72e09863 100644
--- a/hw/intc/allwinner-a10-pic.c
+++ b/hw/intc/allwinner-a10-pic.c
@@ -169,9 +169,9 @@ static void aw_a10_pic_init(Object *obj)
      sysbus_init_mmio(dev, &s->iomem);
 }
 
-static void aw_a10_pic_reset(DeviceState *d)
+static void aw_a10_pic_hold_reset(Object *obj, ResetType type)
 {
-    AwA10PICState *s = AW_A10_PIC(d);
+    AwA10PICState *s = AW_A10_PIC(obj);
     uint8_t i;
 
     s->base_addr = 0;
@@ -190,8 +190,9 @@ static void aw_a10_pic_reset(DeviceState *d)
 static void aw_a10_pic_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, aw_a10_pic_reset);
+    rc->phases.hold = aw_a10_pic_hold_reset;
     dc->desc = "allwinner a10 pic";
     dc->vmsd = &vmstate_aw_a10_pic;
  }

-- 
2.53.0


