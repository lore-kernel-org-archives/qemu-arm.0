Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44D15606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 20:25:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeuxV/CY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYUOp-0008EG-KM; Tue, 01 Dec 2026 15:24:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN1-0006vk-Sm
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:37 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUMm-0008B6-MX
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:26 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so2042618a91.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 12:22:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156538; x=1796761338; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1n7ejoNakD0Y74aYrDYTmOFnPCFu3PachD4RANglGjc=;
 b=GeuxV/CYkLfGbnJ2Ljaz3KLxQ/ACnZUTR5++WOVN+n1++D4D0YC2AGmFP5JDsY8Gul
 ywM/Q08su4ZvFe/AXdOsfqj1UoSwXb0aTM4w6pnVwAaSwfJp7xqC21l1w7QW2U9r4PDB
 onD51MozpAVw2tz+QvKX7sHDkMF/KR/Rk16NZs0hqpm9saKOhKtc7Pkeyc6i2dKKDkj2
 pT5oQ3DDHJ7EuIrfMGGHMfyy1k1JiCqOzfb4NMCezX9Czz2vn6w6Xd8JOMnBgFX/cQ6S
 hwVSc8Oh208bc0qMp6kn/tY7zIeV8DNyHR+j7XI10mBEpPZwwfCTH9Y95Yn5UHBZ7rHq
 V+4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156538; x=1796761338;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1n7ejoNakD0Y74aYrDYTmOFnPCFu3PachD4RANglGjc=;
 b=W1Zk9GFq1EiWnqB6PxxigimqjMT1JJkDeLAc38b/Z7fA/jYDhmrHymEuKJp3QPoBuS
 u9c2y/pWvUbV7gRA8T4Po44R48ELh+WFTvSXWMsT1NoYMgGzbNNovOG2HKFaCU0PiQPQ
 MVAjjLeMaJu0/ePsqipI5J3NF8qs+4Py/D4OMIGNhREHTgsXp3/pksGWWjuJD3NmJT9A
 Ec2wSl++SG8SaF12xKTk7uxOJiTiXzdXrRatRu3xrmtjbE3wVDjJ1TGW1aeVstUxecZS
 YkWrMSAjXZd1sqnqoqldnrYZ47bJrNgn+7m2J4FuDcMLOiDmoXJ06ST5PTL4blF7XoI+
 avOA==
X-Forwarded-Encrypted: i=1;
 AL+hErEQfvzAXHeJZH8mIDq891PoBrHaq+Dw6r08UPp6SBJU0KZKis6HpxtWD/gNC+VQrVdp/UwakUqYbQ==@nongnu.org
X-Gm-Message-State: APuU4Z/hKx9QmH8A0icI0itXpL87Lp9rc8vAlGOQHNjPwDo+KeqGcDQw
 xFIyCI5Q0G+/kdmSTNMXhgabzVAhfreN1iKABWiGpTq/ZkLpEzybkRVC
X-Gm-Gg: AZFdTZcTjHm27slrA+RDhwJ8Qh46o9elaMxfbTt4pKuIx6gLlsuDF/0Nz2nxke00hdQ
 sZR9MUhd4v2WuleD/Ani754AuOHcDHg5X/N1OgAvIpxx+N4cO0lyZa1xsDZ1MrILL3rUIpbRvvy
 uNYQC/rN7ZUZHm3Geb6eauXG43tAnB8a4uESAX6Yu9mz3T7z4K8oXVit3wZbnhunHzA1PMIUVKU
 TWP/zqrcnipaYlUQInN5tJmRknGwexPT6agavYcWxyH5wnZak3IEqLKkSkEkjQciQh1GPGbCQnO
 Wpj1xtR3cH0iNrnKcGcAmiYfa6Wo8AgTJ4O8qYfTYUu+hnXmdUoPEtbYi6HB9P6/oiVn7mzPkI0
 Abb4jz6bH4ojmMaTVoWldjhPtJvlYlQGY8QI0VnjqJJTHcn2GG20IipyGy8KCrKgSGZ3JT3bLqH
 HK08qTFZKR1A2THIfHdAHktSY1R4sHB4Ed6mkl4ZqGt5G3flxA/ZnmwZm/92F+GbXlImHPpClBq
 VpE70MOlx25zViw2rxo2Rz14rqL0RxMgfjqCRajqEItxGG2W0yS1Vh5HWR4dEHxO4CKgSgnxu0p
 e3pblvQbYkxFxplUofxqux7FufP3BDBYxuRjZharu03WjxDWEqvjZKC9FTGBNyzKw6gjozrAs/8
 v8jA0RQbkHHsI+buPB5xOdeDFbNdT2O+/
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b71e:b2f3 with SMTP id
 98e67ed59e1d1-3b41c95967emr39362184a91.45.1796156537650; 
 Tue, 01 Dec 2026 12:22:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:13 +0000
Subject: [PATCH 4/8] hw/pci-host/astro: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-4-df08972f92c3@gmail.com>
References: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
In-Reply-To: <20261201-pci-host-resettable-v1-0-df08972f92c3@gmail.com>
To: qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Aurelien Jarno <aurelien@aurel32.net>, BALATON Zoltan <balaton@eik.bme.hu>, 
 qemu-ppc@nongnu.org, "Michael S. Tsirkin" <mst@redhat.com>, 
 Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102d.google.com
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
elroy_reset_hold() and astro_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/astro.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/hw/pci-host/astro.c b/hw/pci-host/astro.c
index c688418..a7b6b17 100644
--- a/hw/pci-host/astro.c
+++ b/hw/pci-host/astro.c
@@ -434,9 +434,9 @@ static int elroy_pci_map_irq(PCIDevice *d, int irq_num)
     return slot & (ELROY_IRQS - 1);
 }
 
-static void elroy_reset(DeviceState *dev)
+static void elroy_reset_hold(Object *obj, ResetType type)
 {
-    ElroyState *s = ELROY_PCI_HOST_BRIDGE(dev);
+    ElroyState *s = ELROY_PCI_HOST_BRIDGE(obj);
     int irq;
 
     /*
@@ -517,8 +517,9 @@ static const VMStateDescription vmstate_elroy = {
 static void elroy_pcihost_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, elroy_reset);
+    rc->phases.hold = elroy_reset_hold;
     dc->realize = elroy_pcihost_realize;
     dc->vmsd = &vmstate_elroy;
     dc->user_creatable = false;
@@ -968,9 +969,9 @@ static const VMStateDescription vmstate_astro = {
     }
 };
 
-static void astro_reset(DeviceState *dev)
+static void astro_reset_hold(Object *obj, ResetType type)
 {
-    AstroState *s = ASTRO_CHIP(dev);
+    AstroState *s = ASTRO_CHIP(obj);
     int i;
 
     s->ioc_ctrl = 0x29cf;
@@ -1001,7 +1002,7 @@ static void astro_reset(DeviceState *dev)
     s->tlb_pdir_base = 0;
 
     for (i = 0; i < ELROY_NUM; i++) {
-        elroy_reset(DEVICE(s->elroy[i]));
+        device_cold_reset(DEVICE(s->elroy[i]));
     }
 }
 
@@ -1093,8 +1094,9 @@ static const Property astro_props[] = {
 static void astro_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, astro_reset);
+    rc->phases.hold = astro_reset_hold;
     dc->vmsd = &vmstate_astro;
     dc->realize = astro_realize;
     /*

-- 
2.53.0


