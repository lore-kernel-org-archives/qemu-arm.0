Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B286606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KuDHnzDL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7aW-0002Yt-Qt; Mon, 30 Nov 2026 15:03:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aU-0002WN-Jx
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:02:58 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aT-0004tD-4u
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:02:58 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so95227115ad.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068976; x=1796673776; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9dBUleMJNWDJ9mv5A7Scm8kdivepdeEm+kjbETaTIAI=;
 b=KuDHnzDLhDDTjeRvGYWjmL2He6e/jXTSCgwKPU2QK6FlvCAvytK29DXBou46bg/ZhP
 jCGfxAO13uwVR08WIZzneXF6b8v06B5zmLSZnAdB7muMf/FhFWpoZOZIUz9dgERNyVVt
 t1m1FRiLfKzJYI2YBpNRoC8CcCd/kaNvBIHC41yWI1H0mbCoWis3sM63px2rRLJKrgW6
 G/SfOlKcf29CXI1q59NP3u5zVJgPdqrTPeqx5Nxs51toFpcYIrsQ+slRIv+oJDy3BAsj
 iXM/LsxrWaXuYYEXygkhqDOQOIRys00wQp3rtwQXJDk+hrI1VF5mvIPkJuUPy+CiTbky
 mpxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068976; x=1796673776;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9dBUleMJNWDJ9mv5A7Scm8kdivepdeEm+kjbETaTIAI=;
 b=bKCaOG1Ybw61sZa88QS2G15ui1MfnFiIVNP7/xstL3TDyktc3LCLVzHWbfh+S1RtEz
 Oc3uPe3DfpfvhW83VNF47qNaDrS/WGFrDymVNOWf2rjwy2esfY/KkPdwWLS0+mc6weA8
 ybLZmlQAUedYksEOK6j8fiTe5n+L1jyfM9dV1B+TNMEkxvMn6nT4F+ERPjGiAiN8DSCX
 xj0mqo938PhyEfskCROmNL7OlOKMKkFCju5g5SU6wGX5f/j1mvtiy5GWt1mJURTvHWum
 ykFfIsaEXxvurD1NYcdpYRTSErJjphtenh2ZHaS0i8YD/fpKYM+tVSYbc0+yVWf1nnH4
 POUg==
X-Forwarded-Encrypted: i=1;
 AL+hErHyaDxQAcm99kHU8juQvX697nwdaKwfHqSWm+Eiqr3tO40Y+YtSOtn1qW/AqnXwAKyiv503OG7BGQ==@nongnu.org
X-Gm-Message-State: APuU4Z/4rAAzitO8R27xp1SpMoqmirrGYoDkzAlrKULWD8CROZmRahYr
 El4gvev4XlYNEHXWbTSiV7Y8CWubc/hUeu3NSmr2ddrAgZAw/O8KucsjQEFR6ktz
X-Gm-Gg: AZFdTZcwjWktUTFF1lwe/PewH8v6w1CJQUayDX/0r1boYCzrnTzV1pHnbHjNOxzj2XX
 PyUIBkyNHn55hJdiWeBT5RPhQPzLQxK0NuP6sIH35Zlhcv8htBL7cppu5FNm8QAQuazZHojCnAd
 yOa1kUtmVugu7vxEmnfcUVlfKVsDPXaFvzQoFkTjtr9R0mUpS7lIQBC8k0jatSDnVjgpwRh6vX0
 1a7ZQzborZlXrdtZuwg0hNS12K6uKI3B4zRmZfjOwYunlAWVRsHej0B8UCTH8LuMOOZl34OhL8z
 ZjiVcQS+qxW+yo9vSBAfqkW1ASzM+wceloKFlM+OC83wIuVncZxBIZDbpZZVuZEa1WnLutQL7La
 DHZBnqhjyCqDEjn6CCoR9t/sz2dQ6jHUs77NkoSq1PqE12SqdBCB9bWOjRE4InzvPADVM7jdQGZ
 lMzHsUghYj/xjbVv2Qiy5dqjGIlock3LSMsBHvj5ZDFZWGBDKxljzppdnt4OW4/hbkkL8ORPq1G
 Cq45nFzazNQ1Qz18YwF3G3UbSfzWukYpBUud+voC64KQBHCtrKhWJabC3xHo0y8TxAGNwx2wsXn
 UY8XTDban0thF/ElyjKXFlXDyVeYCVv7gA20Yi66JUSzR0NPbIX4bvW0443XhnBt2TE+2w6yFSL
 23DBrn3KkrvqKlJx9053UCpONuKluSUMaKx6TahWDNENJjrObNjOu
X-Received: by 2002:a17:903:32cc:b0:2e9:4175:3079 with SMTP id
 d9443c01a7336-2f03f1cf4b6mr393636915ad.21.1796068975575; 
 Mon, 30 Nov 2026 12:02:55 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:54 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:45 +0000
Subject: [PATCH 03/11] hw/usb/hcd-ehci-sysbus: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-3-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62b.google.com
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
usb_ehci_sysbus_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-ehci-sysbus.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/usb/hcd-ehci-sysbus.c b/hw/usb/hcd-ehci-sysbus.c
index 7f7c7f8..1288bbd 100644
--- a/hw/usb/hcd-ehci-sysbus.c
+++ b/hw/usb/hcd-ehci-sysbus.c
@@ -46,10 +46,9 @@ static void usb_ehci_sysbus_realize(DeviceState *dev, Error **errp)
     sysbus_init_irq(d, &s->irq);
 }
 
-static void usb_ehci_sysbus_reset(DeviceState *dev)
+static void usb_ehci_sysbus_reset_hold(Object *obj, ResetType type)
 {
-    SysBusDevice *d = SYS_BUS_DEVICE(dev);
-    EHCISysBusState *i = SYS_BUS_EHCI(d);
+    EHCISysBusState *i = SYS_BUS_EHCI(obj);
     EHCIState *s = &i->ehci;
 
     ehci_reset(s);
@@ -84,6 +83,7 @@ static void ehci_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     SysBusEHCIClass *sec = SYS_BUS_EHCI_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     sec->portscbase = 0x44;
     sec->portnr = EHCI_PORTS;
@@ -91,7 +91,7 @@ static void ehci_sysbus_class_init(ObjectClass *klass, const void *data)
     dc->realize = usb_ehci_sysbus_realize;
     dc->vmsd = &vmstate_ehci_sysbus;
     device_class_set_props(dc, ehci_sysbus_properties);
-    device_class_set_legacy_reset(dc, usb_ehci_sysbus_reset);
+    rc->phases.hold = usb_ehci_sysbus_reset_hold;
     set_bit(DEVICE_CATEGORY_USB, dc->categories);
 }
 

-- 
2.53.0


