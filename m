Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4E6606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ut3rWl61
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLWZ-0004jW-4w; Fri, 04 Dec 2026 00:07:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWQ-0004fD-Np
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:53 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWH-0002F4-8C
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:44 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cdac6d19ddaso262999a12.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360857; x=1796965657; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/7oSdWMoCTG8gGzCcEVHMmmD2bPDM4/XaJjsru1o418=;
 b=ut3rWl61xcn4FwWxKK39ErlD6fRJ5tgXZamnQYcTKs3fU4S+gLf3brOe6EgK/ENuhb
 hBOniYAyWzZ32e5Vj92zmhDbiz30o3I1/7f5vaNmQKGfBLmfODnppoM+Wls2bh7vWUhm
 lf6B0uWBuM+/OGnfiPFDqdeXr0fslwGIn/Xq2SnGoqwdufPhc6mgQmG2pZWqgiHGQ5kR
 WEKH8wGHdCEwrCSm9V9/83LSjJ/AvEfD+8HH3WPP97tpEOgBjovKjuyAYv1KSfKUs7fy
 XPNZWx8LKk3w/aRA1/QVZk9WVyh0i5/Q5gPqlKJk7V5AP1xM2lG7o5KjYojmEEB9+n6c
 S5UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360857; x=1796965657;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/7oSdWMoCTG8gGzCcEVHMmmD2bPDM4/XaJjsru1o418=;
 b=BMTGUWfT8sMj+rda9EboEyBPPH84BcoTnPBvqi+40CmN3c3cvowBGbHUhlmzW0I3y7
 FaeSx7hmthiTIiv7dmJm3bwpY6QpfHnLltdPgXLwFZhuRRce2oo1PCMVCy2rLIZad9bh
 x3itEB4v9qM4cg0ukGErnHgk4eEdp6+a3cOeHKA48LQMC2Cg6lB3B2avE74fRxxq6obS
 nYAVQcNa4tb5q4wVer+FaLziyURpkUPEPamlYfnh5r5498gMEKmPUGi9Qqyvk+XzQ5A4
 696WIB3H/+bPL6XFU4JOCgIwihmCSeCDH9W0Cqu1eIAXXCSlX8p1CKBtGl5ckkhmdrmV
 db5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFEujwEYsP28yuA1X+gxn+Tmatpp0yLnOrPnG6MeGNA9ZCIX3si65bgq0ul4qMK1kaffJmSkMO0sQ==@nongnu.org
X-Gm-Message-State: APuU4Z+Srm8ysMbnaqTJA642myh6RDBucvAcWEwjjNKlbVLI6cNDcEUB
 bP08Eu8qv/EBvTMpdQhqV3KJBqyFAMeK6EkrgOSjBIxH2nJ+Qm1hEHFk
X-Gm-Gg: AZFdTZczgx844oAO81QJo88iOa9vFh1XtyTl49xbQHU6jvfiRTyGD2sdQsrALujORKm
 UM7qvW0YfTQyabJ6SdPa3fy+eNDQu0X/nI63KE1OAy4MIImFiS+KomoXcgtNRnhzdasNSXbhpkr
 Q9+5krUrXPasbMwlHMQP2lRWQ8o8p9OlKOfA382pBuzUr9s5+fKNDZ/efqYWf5QWpWCFQqAZsjj
 iY7yhRx2OufGN+Omvo0NbypF+fu5JNpvqFdubksqrOABGTOdHSvUXObMMgIW/ejhiNtVv7z10Vd
 u6GE+3E9oEGpTiHFLyHORinXs1yspvM0ih3YmFes06y7XnFvLjioqqP5/UOknbrB720c2UduFif
 oYMHouZCsVp+VgZGz4OWYoQAjghOC8Flgz5iQRywIx03sMTMWFJgXSGIp5uVAMBY4GcTs9e6AFE
 tT7Muhx9BJr4ek8WerrEjiEmE5KmRHA2iIeYLAcrDivjIGwvDS5JYIiF2XWL0XQm8D81g1/W39V
 AXz+eCOMEactQx3Dy0qDZqzdesVs0Knm5A1xXgpUQzuYXNsPjg6Uc5tfGuudbmk6BFcDJ+PNSxX
 5nlSEv7QKtMGgV7CIF7SVrCovQBqdoHhIIY4bzx63WMiQMKfLXkl44nRmFIa1o3MXwXk4bSqkPx
 cajycdPYJyZfaek4yLaiyTY3hkdylQ8g=
X-Received: by 2002:a17:90b:3886:b0:3ac:b2e6:3181 with SMTP id
 98e67ed59e1d1-3b5e0622a50mr792010a91.37.1796360856767; 
 Thu, 03 Dec 2026 21:07:36 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:32 +0000
Subject: [PATCH 07/13] hw/misc/iotkit-sysctl: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-7-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x529.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/iotkit-sysctl.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/iotkit-sysctl.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/iotkit-sysctl.c b/hw/misc/iotkit-sysctl.c
index 90dde4d4dc..041687d130 100644
--- a/hw/misc/iotkit-sysctl.c
+++ b/hw/misc/iotkit-sysctl.c
@@ -786,9 +786,9 @@ static const MemoryRegionOps iotkit_sysctl_ops = {
     .valid.max_access_size = 4,
 };
 
-static void iotkit_sysctl_reset(DeviceState *dev)
+static void iotkit_sysctl_hold_reset(Object *obj, ResetType type)
 {
-    IoTKitSysCtl *s = IOTKIT_SYSCTL(dev);
+    IoTKitSysCtl *s = IOTKIT_SYSCTL(obj);
 
     trace_iotkit_sysctl_reset();
     s->secure_debug = 0;
@@ -919,9 +919,10 @@ static const Property iotkit_sysctl_props[] = {
 static void iotkit_sysctl_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &iotkit_sysctl_vmstate;
-    device_class_set_legacy_reset(dc, iotkit_sysctl_reset);
+    rc->phases.hold = iotkit_sysctl_hold_reset;
     device_class_set_props(dc, iotkit_sysctl_props);
     dc->realize = iotkit_sysctl_realize;
 }

-- 
2.53.0


