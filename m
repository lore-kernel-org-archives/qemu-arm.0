Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE59A606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2pmOAge
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7ai-0002i8-GE; Mon, 30 Nov 2026 15:03:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7ah-0002gx-0n
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:11 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7af-0004wl-Cv
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:10 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so45882335ad.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068988; x=1796673788; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lql5wwmYSWj4pYmfB/UzR0nIHq8d6otDXeEAQ/I4lZA=;
 b=Q2pmOAgerTR8/Vf7ImOnzMzQZm3A95pYsL0T5yCg8YWXTy4sKlvuqk5R33AN9vn3Vm
 1LCCsgOg7h6FFrhhvgZt3tlvhFEJlnEB8+e20C8DstZKXdLF+7WMCD6iBB6I2kg6AQFP
 DTJTjjzROqtAPsaMH5vM+lMF5FXIobck4OhwbFMbriWQYnCdlSZppP49abisL2ei7rTp
 Q2SZhs2+LLxfLXBDFuDOCiSbfLxuy5lC3l81DplmcdooqHotaj6P2cV25rcLaR+ceiE/
 VJBtRWOsttoMu6cueDgGvsCEJ9hWUDb1aIXbCc4DzZkWRpe6FcOIKfuzDUjtMTi5Il69
 IiCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068988; x=1796673788;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lql5wwmYSWj4pYmfB/UzR0nIHq8d6otDXeEAQ/I4lZA=;
 b=j5QzGZOQesfrWItePZF49N3NJpXAJ43Wg/LIaJNaPuu1oPit3r/uhUtq/nOk7Zf6Hf
 kv87nCc0QYesbxnsBLLSkMZ9OsavSp10jdJwgu3PgnzCDbGRAYbSdgJYCNO17zhVVYeY
 e2ovy9sZPg5TGyzUw/ti/K0JQfVYAYF894DEo4jdGCE0hCEGzHufWItdCkcci51gNz83
 iRSOnjZfEjAiaVg0liEevqrHjICBqkD4zVV8m+SxsIt3ltWkr65Togvn6DV0nI0ednud
 +XMugtpLBhnVGTBhLVB6SVToTcHBhezC4ze31CLldEDsadUNfmZr3CefKzvX2pEwDAc6
 EIdA==
X-Forwarded-Encrypted: i=1;
 AL+hErGi0zKY2QE0pIYmYfZDFwjOheqF/vonwWDkSBiNqbE9PeSL8gw/8b/NBjqWIT8YuZMP0Nga4v6UCQ==@nongnu.org
X-Gm-Message-State: APuU4Z+bLcXT3g/JKCMb+r4T/Uh4yCN/JpkKcVlReupPJ9Iou611CEN6
 Xutak0KvWvxVXsXs8TNrsHPY5KinmyXcDXokVIGWyDNWwDH6/lWDrRVc
X-Gm-Gg: AZFdTZf1+y6H6jQ1NgloiF71/6o+AcIXxEp5IyurRabAKhNJv5eN8AlIOBnRnRQqlwj
 qtY9AAwiS7/VZg2IY6Yb6tsUmtLVodLSCRUbAEULMfGDCc+bf6ppUdvz/etPmgLZ/JHB9uqIlZq
 codwngVyIJYy1G6I/R777fLYNwqFrOYONSuE4Y2jt0FsLGh9D3A73A0wljBeApUJOxUPtq1ErMv
 q+y2fESpRokQBcYw76fBDf+B4I28BYIm9BuCGU02sNYTbWYd6Xgp0llrZo97fIqCRZEfVnhgAhr
 5MM0LzWs4PmycXeO9ICP0ix0cG0LMXOeiEKouBVrPDiEq8AbCu/F335I0uEUqI5Hd7tESoTwoAy
 Ved1SYMU9MhlEq3ICon2mMSydFasV6Uo8NlFk3L8o2fmliD4xPoXqNaPYT0a38ECncFZu3Ajkm7
 wkwmXwuQR9+mVQqbBjUSZQv3eFkx2pq8PYs7SE0WmxPucEw1euZ24JTRoLlRgzyJPQKlEA7IVfI
 t0+hssT98Zd6EjOb4cZub9eaVRrz+fsYHUIUmKXJsL/yww3mrs8M614JMeYfvs8m1k3BdrKLVQp
 Oqu74wGvY3qb5oPGZCdRlHqVNPIKfMD7rUEvWhlANZSRVld6bKGc+aV73DPxR3NSRJc7TmMt7+c
 RS5QqBxmSl8uHwiDH
X-Received: by 2002:a17:902:db08:b0:2e9:5ed2:c394 with SMTP id
 d9443c01a7336-2f03f1ba92amr381427025ad.44.1796068987959; 
 Mon, 30 Nov 2026 12:03:07 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.03.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:03:07 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:53 +0000
Subject: [PATCH 11/11] hw/usb/pc87560-ohci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-11-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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
usb_ohci_reset_pci_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/pc87560-ohci.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/usb/pc87560-ohci.c b/hw/usb/pc87560-ohci.c
index cc00f6e..5c18206 100644
--- a/hw/usb/pc87560-ohci.c
+++ b/hw/usb/pc87560-ohci.c
@@ -280,10 +280,9 @@ static void usb_ohci_exit(PCIDevice *dev)
     timer_free(s->eof_timer);
 }
 
-static void usb_ohci_reset_pci(DeviceState *d)
+static void usb_ohci_reset_pci_hold(Object *obj, ResetType type)
 {
-    PCIDevice *dev = PCI_DEVICE(d);
-    OHCIPCIState *ohci = NSC_PCI_OHCI(dev);
+    OHCIPCIState *ohci = NSC_PCI_OHCI(obj);
     OHCIState *s = &ohci->state;
 
     ohci_hard_reset(s);
@@ -315,6 +314,7 @@ static void ohci_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize       = usb_ohci_realize_pci;
     k->exit          = usb_ohci_exit;
@@ -333,7 +333,7 @@ static void ohci_pci_class_init(ObjectClass *klass, const void *data)
     dc->hotpluggable = false;
     dc->user_creatable = false;
     dc->vmsd         = &vmstate_ohci;
-    device_class_set_legacy_reset(dc, usb_ohci_reset_pci);
+    rc->phases.hold = usb_ohci_reset_pci_hold;
 }
 
 static const TypeInfo ohci_pci_info = {

-- 
2.53.0


