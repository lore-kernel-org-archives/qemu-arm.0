Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAD9606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 05:25:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WYH/kpYN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYzJi-00062Z-Md; Thu, 03 Dec 2026 00:25:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJK-0005v9-F3
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:24:51 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJI-0000EJ-Ka
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:24:49 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8ca6a12efd9so5537115b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 21:24:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275487; x=1796880287; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f5Gqn78bPSB5m4dwNBNgiXyiMLAZcwJLuzK+BEjrq4k=;
 b=WYH/kpYNjDt1dsPDasMAquFV93VagfY1JJYxVMMDb6mJ6n8cmZfgsFSkKl1KdRf5SD
 iQwBWMRIzN1INvChdlqNIrECSZRr1+XjVGbcfbDVtxhzAW+AJYkXFM7WMXCi1O1PHTM1
 e/L+RjQpwQF+iGfcwcvXZFizZXP8scoCO5i81tg8ITljcsIHxj4/39QwgJ7bzzLXdLth
 iWC/Fm6MXIebzzEjg9i9KbhzGMp0FNtamd7B8azfA4qa28KE1mfHUdEwlSpR4aO6kVyF
 Pb2kP8U6BlzWIirVMy5HcCc1H7HTQMf5G+FuReUYA394OZ4YwdIRuMiNgcEvopqX+edR
 iXIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275487; x=1796880287;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=f5Gqn78bPSB5m4dwNBNgiXyiMLAZcwJLuzK+BEjrq4k=;
 b=dMhpSa6o+54mY9w8zEdZA3eMeh+yYoy8pxWX+suP5C1CWb+rmML+psXLpNS4vRODy6
 kjaAuIATEwh2+GXevHzUDRfhy2CPlXGNYQcu4RjgYLo57gam01qRS3lzP5yUI0X/GRaP
 C0gtbRbI44iu/uIJn6tWT/X719K/fAoSoRTKJxBIe2oLbfFqAbzxZDqsqVACFWfhNuVl
 CJH6kO9u5am7q2Yzh0eMFbfUci/7lFavIxXxeHmUeqgxYObowtkChLzezmWGY5fnWEp3
 T3jeHu5WndedRzwQxSM+KyOQIBuqiDZ6NTo8awCEniWpla5U+xoCl07supRmEkxyu00x
 zm8g==
X-Forwarded-Encrypted: i=1;
 AL+hErHofE4zAfMHmk37vOCI+Jlf0vivrBy9JX2iHPQaYg2M4W0YGnUAZcu6s2etgtasJIj+Ve3EnhvrEA==@nongnu.org
X-Gm-Message-State: APuU4Z91YOFcqppFWHD/r8bOSxmvqGc0+nUMrhj+HreQcR457v9/ufvg
 cUrOhcM4a7Vuyr3rnI0dsisr7j9u4LvXmVd/haZkCtE8yIlspVXv7vBb
X-Gm-Gg: AZFdTZemHJBAUXwogKPICawOzTesiQm2O8f0oSv83tyNPY9+p5sbjHgWS0kb+4ovVdz
 oWUnAkjuJjsjNg0QKpBTCEWwmhUfpIxr4yA18F952/TlGgQuIHGgr66tHrKOv3W/7zCdoFS3Nxv
 2FeFyYhLrhGxEhCkM6SuNE+aiX3GTnozPrkIH9iUsOXSL1ORNWnKD3Pau+9FmFWZlhDH5lRMVyK
 QEhSG5z2/C8fdelNICjBduf/uqF7Ht/NeNFDkMMx0/RicGYJLK0K2zA4wiGqHg0w234tSc9vwjw
 OQUZaTNsJ1xTU4QSN4Ck+VJNzXpM2aMVkIUCfVV16r1FgpgqJfeXcKqWgNvIdJ+WsHTbHkFs6KC
 +Of4Auzb1uADX4ru/0MQAmusDDWGiTA8XE0Mvzm7ouJdAnd7vUfGYQc19kCX02kxO4eRrl29V9D
 pPqKD5g+NNN2HBzzw4dRsGta0QkiJkkIcFMmuAo/2sfgx0f2f1iiSqJbAPploM0cjWmWu08RLWK
 PIC3jPyuUa+qGobPXTmAtZL8GRuRshVoxulMlOgv7fXsqkW2xcG36ylUse7eHDZvwLa1pZp6RVs
 qZJ02n669EISKR3O0jvV3Wz7VYXEG6OPJ4DV1GQzUqWKkLn+DyYXkFU5ggiNytJ05hCbfh/V38A
 rsgEtejz4hr+CXuKEkfSjoHhb088xPcE=
X-Received: by 2002:a05:6372:a70f:b0:3fa:8368:63a6 with SMTP id
 adf61e73a8af0-4014dd5fca6mr39172393637.68.1796275487291; 
 Wed, 02 Dec 2026 21:24:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm23170992a12.30.2026.12.02.21.24.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:24:46 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:24:42 +0000
Subject: [PATCH 3/7] hw/intc/bcm2836_control: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-soc-v1-3-3c31f8b48554@gmail.com>
References: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42f.google.com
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

Convert bcm2836_control from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/bcm2836_control.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/bcm2836_control.c b/hw/intc/bcm2836_control.c
index d6c6057cd2..bcb9766142 100644
--- a/hw/intc/bcm2836_control.c
+++ b/hw/intc/bcm2836_control.c
@@ -321,9 +321,9 @@ static const MemoryRegionOps bcm2836_control_ops = {
     .valid.max_access_size = 4,
 };
 
-static void bcm2836_control_reset(DeviceState *d)
+static void bcm2836_control_hold_reset(Object *obj, ResetType type)
 {
-    BCM2836ControlState *s = BCM2836_CONTROL(d);
+    BCM2836ControlState *s = BCM2836_CONTROL(obj);
     int i;
 
     s->route_gpu_irq = s->route_gpu_fiq = 0;
@@ -396,8 +396,9 @@ static const VMStateDescription vmstate_bcm2836_control = {
 static void bcm2836_control_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, bcm2836_control_reset);
+    rc->phases.hold = bcm2836_control_hold_reset;
     dc->vmsd = &vmstate_bcm2836_control;
 }
 

-- 
2.53.0


