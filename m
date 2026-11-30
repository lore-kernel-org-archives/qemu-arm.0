Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD0C606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:05:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/iengMG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7ab-0002bj-6U; Mon, 30 Nov 2026 15:03:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aZ-0002at-TL
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:03 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aY-0004uy-7t
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:03 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so66427085ad.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068981; x=1796673781; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TG7MERtezoSSBWUbAdH4bt1QlkPYezKllIp7HEYSm+Q=;
 b=y/iengMGySt4N+OCAKcC5aWmiG0bNIsc1olOy4/8AOFa85pukTlcpV+icSLnNuZRHo
 AX9ejDzBZdF8fMlZgQw3hUK9JEyUkWTQC3xh5+Otygmw+5PT/dZhLu3erhxrIGKa3Rov
 AD9r8L4SWgxfry0DCBz5qaXXK2aHRDx3YJZ56cMOG6Gkm+MKFuLchcLn/Nw0RmRKU9/8
 s3lrs4Dzk6rfNAfSVTXqPY7Ty9cUONujCLXQTMsHjJfW1PHVeccFIar1Xc+Zr9AeJTmq
 +JAQgZ2YPXiDBpF1oN05sfsoVzQIH3eBiNG6osRW6+GDe47DMsT4Dpg39BwxWihYTIQn
 CiwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068981; x=1796673781;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TG7MERtezoSSBWUbAdH4bt1QlkPYezKllIp7HEYSm+Q=;
 b=bKdZM6T9BjIXsuuLzfkUhqW44RajycVU8AlBJ3aXeaajKl9aSyIVFpwX2SIjUYJ02Z
 rUvOOgAyL9d9I/pwgJakPQiP0XNCBdldSWmdktd6s2XLn+CcUl0jl1CR8frUBMC6TdSC
 /zrS10Pda4jGU8R1K5jqVtdg9ln01xU7/7ZnMdCysKkPSBTiLdyDA9NS85BdlwxFx84m
 9lPla+j7Cir8/dKOo2A9zS5ds+sg1SB9HpvmrrU+9ic/aY4xzdmedQbi2Jmyf8WDUyl8
 DZ8SUFJ/PwJter/pTbKjujPeI/6fkOfARt5ln+ZCY8Ti6r9vGl0C/c0L/s147+qcZGNJ
 5a1A==
X-Forwarded-Encrypted: i=1;
 AL+hErGgYoDNahTizGSpJcV+E6k/jZWRA4u2bhuvmS7OQvLi8Q98+z77pK2jvLd3rkvx8qbK/RrXHCUs+Q==@nongnu.org
X-Gm-Message-State: APuU4Z9J7PbpX1rH7UBycjpFt5Gs0RRmx79r8o8vJIcLJOlde8ssDGIu
 cQDXghzqf9qa/hRuadrijq9Z8PXRzLOBiEZsE6UihVDEQU2eHpns1DqI
X-Gm-Gg: AZFdTZdbsZk5qwP5crRfcSCe2kFRERJ7J5LA1x22f+PcxlJ62KbgfJ8Isz5rbzBlSqW
 zS9qIoaURGUDVfKFL2ekvXhFAB2F2mq2hWTLiVMIPNt4gwqaGdlgunwxIMATa1/8Qim5P4k9WvR
 lmPNQ9yfWYZrsDpS2tEC8J4SFBhAQadA+ZBvDVysnR1cYuIYQD8NVoDrD+0dYpnGqQh606o8Z/v
 Z/VTdsrWv3L1ffpmbhzLuJMt53R+sC9hp31Rvugv46CJrqIkbvFpeCRJfn5tPxMwe+OJJEGIhoZ
 9XQiRITHAcrdW1EE7xcKmk2t2rE1LoCtI1VuvDoi9DA7ceak835pKNB5SSR66OZk8Gz6/Lw+lNF
 PU8eVJzOex00MkSWm/sVV4gVHEIps3gcGtZ6otuhwl3JEOeAsCdxjhZrXHsmemeF1GZ7vm7y5C2
 K+yyRgkuk6fclqyVdlZxOCEZ3R0F4ijQ7cgC7iBUF95hMmR5pAehpB3uF3S1qz4Qm4/nOnPFMpT
 uHSSMM/U/F1b0PdzoEMuduiOIfoFo+87t/qruhaMRyFeIx3PkzQjnUZ48f7EeD3EQWVi7Q68Nbf
 fVMC4KgiDQ03mTVpUY0zLAZFksx759oDRw0cxpqUU2rnAbPAsD7/yQvLmWz+5KtulUCqwrpJeph
 y8Mpp7VzHHqAd8XQJ6x+ZemSvv5MUpTE=
X-Received: by 2002:a17:903:2406:b0:2f0:ea76:1a19 with SMTP id
 d9443c01a7336-2f0ea761b46mr168421165ad.54.1796068980727; 
 Mon, 30 Nov 2026 12:03:00 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:59 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:48 +0000
Subject: [PATCH 06/11] hw/usb/hcd-uhci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-6-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62f.google.com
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

Extract the core reset logic into a uhci_reset() helper for internal
register-triggered resets, and replace the transitional
device_class_set_legacy_reset() wrapper with the ResettableClass
interface by implementing the hold phase in uhci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-uhci.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/hw/usb/hcd-uhci.c b/hw/usb/hcd-uhci.c
index a7b9fe1..cfeeee8 100644
--- a/hw/usb/hcd-uhci.c
+++ b/hw/usb/hcd-uhci.c
@@ -302,10 +302,8 @@ static void uhci_update_irq(UHCIState *s)
     qemu_set_irq(s->irq, level);
 }
 
-static void uhci_reset(DeviceState *dev)
+static void uhci_reset(UHCIState *s)
 {
-    PCIDevice *d = PCI_DEVICE(dev);
-    UHCIState *s = UHCI(d);
     uint8_t *pci_conf;
     int i;
     UHCIPort *port;
@@ -409,11 +407,11 @@ static void uhci_port_write(void *opaque, hwaddr addr,
                 port = &s->ports[i];
                 usb_device_reset(port->port.dev);
             }
-            uhci_reset(DEVICE(s));
+            uhci_reset(s);
             return;
         }
         if (val & UHCI_CMD_HCRESET) {
-            uhci_reset(DEVICE(s));
+            uhci_reset(s);
             return;
         }
         s->cmd = val;
@@ -1266,14 +1264,20 @@ static const Property uhci_properties_standalone[] = {
     DEFINE_PROP_UINT32("maxframes", UHCIState, maxframes, 128),
 };
 
+static void uhci_reset_hold(Object *obj, ResetType type)
+{
+    uhci_reset(UHCI(obj));
+}
+
 static void uhci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->class_id  = PCI_CLASS_SERIAL_USB;
     dc->vmsd = &vmstate_uhci;
-    device_class_set_legacy_reset(dc, uhci_reset);
+    rc->phases.hold = uhci_reset_hold;
     set_bit(DEVICE_CATEGORY_USB, dc->categories);
 }
 

-- 
2.53.0


