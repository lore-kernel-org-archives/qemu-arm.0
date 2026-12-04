Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16193606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZI7aExle
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLu5-00065m-Lb; Fri, 04 Dec 2026 00:32:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtj-0005wY-Ca
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:56 -0500
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtg-0002aa-CM
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:55 -0500
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-3b3fb193c03so363150a91.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:31:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362305; x=1796967105; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EerHbFtUZ+h7BL5mYYzEJlYjyUFvgQxjdUlNk1qoOHQ=;
 b=ZI7aExleOY7RfsoSQMq3rhBBnjVOi6v8PweSGT2cQLe4uVpXeivhZ8ngT4nr9sV8yG
 3u65jxnmb/Rx3yPFQDGV37YPkD5uOJ6GBOmddzfp04w1ionx5jkpPmejopwfpWBFECBW
 e+b6ySM0dz0KuDLUitHO/VNVMJcc09pL2pTI9Jwip4NqJfAr7yWCysz3ErFik9ZrZDGO
 WmgJ0dxYO9qN9hpwiJqAzk9iE+qKYRg53+B4XWJT+i2BAdPqN6GLqo5NddnkVFAd23Jx
 rpxyYkZDdU1LrjdcY7TjN8ExJTH/kKpfkiUSlSY+acEie9W33QGBEcON3mdf7NlBBK7X
 0JUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362305; x=1796967105;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EerHbFtUZ+h7BL5mYYzEJlYjyUFvgQxjdUlNk1qoOHQ=;
 b=rS9igiYAUnIHRJhGn6B4oBbaYk8wuqiJx2D/9Nrurt1npOd1v1NUwvx0parJLgGDI9
 ov3EDsygLawSEhaxzChPQ80AJ73B92pit/yrZzwT0xaGMcaETDCF+0EwX6v3ruaii6wQ
 gwMFcg00sCpmKmW2V2LPy0z2IINfDsu9jHeViZQeIbHzshiJsHBV0Wjz+pRHfNY2kGLm
 eqMsGmr/uCrJjgObjdN624NAbN2I9uBqfJ/tePI7Q7VlrBA1t7I39ofgM51HhDAQSP3U
 PMFdVw5TacxyEQwTY5cg3nfLEDzimuPYNbzApbbqeMzxyEmfiUTcWCcv0V/jWVqMs9k6
 I9bQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGesR4f+wO+9peH4atxeCctWP57M3JEzA0FyV6VtlukenCWsHYQPOZuD4Ef++hfyfixvFZnjhiFzQ==@nongnu.org
X-Gm-Message-State: APuU4Z+cb53dne251RpzT7v7BNZTYG5gxuFDMljaBSIKRv15VrCkz+a/
 2wQWLaEAoyyXMGJXBf2vPhAZ6juNU53te2g+9PizuthrGMVKxcjXGkx8t9aYGH9Gfj0=
X-Gm-Gg: AZFdTZcJag9frsTZg8x/y3lCNkc6V2VpSxbwL6BZ3mXxujUIkU4uE6WHa8ymWaeeb1q
 fPNZgX4l7yPK6ltTI3AxTTM6SL9apIbiGZtBiFMq5yZV7/Ie1v2vnl7GVWjsfDFQLR1RkFdGF+O
 enPSnMAiZbquYJUgPvEFP4apxyAIigUrjF+Rz8/QX7caxAnTxeWykc+gyQQUrdFRK5dGIswqC73
 g43Gx94BlY/VATM+lTcIK3vMjjuMbccp+uW1faGcP8R3PYTESd/+4zXW4fgPPYKgZu7wCVwhbEj
 jms8gsxhK+gAC7jf023dJzTnO8jPbIW6lsimbgSHyfjQyBkPif45+gwrDbRZ4+GBgI5l5Wg1CEz
 7Ou4VHPtDCL4HwsnsmZV2glqgui3rVDfQhEk0IcaCOD1LnHv5zW3WO8VKM+mjgTmlUZVDrgZVDS
 LnLwinIWE+52rqhkIz6WD+mSIxhytt023eGhKuXKTiOrapw/a6IW1eUQQf+c8VPt5OhwHu6ucl8
 wNB7zWII25gFFj5wiyErvpb1A0OrLqf9aVq5oykXRUT8qCOcNhEs5YnHisI5T+lD8Znrbg7btcR
 eAGstw+zs+GExs//IKp/0MXPjamkhTXbGITUVd/Vptlx0mRnry89ydvk+rl4JmabkwWs69R0Wbg
 4W9qJ7TW9REYyMZv2dtGhwtETBqZk11qA
X-Received: by 2002:a17:90b:5607:b0:3b5:728d:2d20 with SMTP id
 98e67ed59e1d1-3b5e064d6c6mr659201a91.50.1796362305522; 
 Thu, 03 Dec 2026 21:31:45 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:31:43 +0000
Subject: [PATCH 4/7] hw/misc/stm32f4xx_syscfg: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-4-adf22a6aea13@gmail.com>
References: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
In-Reply-To: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1033.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/stm32f4xx_syscfg.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/stm32f4xx_syscfg.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/stm32f4xx_syscfg.c b/hw/misc/stm32f4xx_syscfg.c
index 57e89a13aa..abe3ac7be3 100644
--- a/hw/misc/stm32f4xx_syscfg.c
+++ b/hw/misc/stm32f4xx_syscfg.c
@@ -29,9 +29,9 @@
 #include "migration/vmstate.h"
 #include "hw/misc/stm32f4xx_syscfg.h"
 
-static void stm32f4xx_syscfg_reset(DeviceState *dev)
+static void stm32f4xx_syscfg_hold_reset(Object *obj, ResetType type)
 {
-    STM32F4xxSyscfgState *s = STM32F4XX_SYSCFG(dev);
+    STM32F4xxSyscfgState *s = STM32F4XX_SYSCFG(obj);
 
     s->syscfg_memrmp = 0x00000000;
     s->syscfg_pmc = 0x00000000;
@@ -150,8 +150,9 @@ static const VMStateDescription vmstate_stm32f4xx_syscfg = {
 static void stm32f4xx_syscfg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f4xx_syscfg_reset);
+    rc->phases.hold = stm32f4xx_syscfg_hold_reset;
     dc->vmsd = &vmstate_stm32f4xx_syscfg;
 }
 

-- 
2.53.0


