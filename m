Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD34606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tWinBJuD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7aX-0002Z8-Vx; Mon, 30 Nov 2026 15:03:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aW-0002Y0-65
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:00 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aU-0004tk-J9
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:02:59 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-cdadf7e248aso4895381a12.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068977; x=1796673777; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VwTRLzF/O9CsH9zx24T084yCrSchTfTPsjVytmwYDoU=;
 b=tWinBJuDn/87dhqkfTq9xkNaHz75w8GvQU/0QHxf6G4JsVXB2jiXm318fRzM32VyIB
 Ghy6YOTvlMO2yesYUMi+tLpW+pIPgPskAUhkRYrEDER+3vEeAD5FswJtpzzbMBf6zZWc
 PxzKNu/alvm/g75OqgKdIFP7Q6ZAAZH2gaUpXZNHb7kyXcwv/DWYuetvc4TBJdiceVeC
 Q5ZUDyu2zcMoeEKdekI6LBPb5Q75AB8/9FAN12rYpjiTLejC6VZnP+LDzQutzPceDPOO
 HuvOw1V2nDmLpSk4oP3qL1bNYwI1NdMbWDs5Xtt13lH7sPv0sc3vVT2/GSdA+6jN+2IS
 nB1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068977; x=1796673777;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VwTRLzF/O9CsH9zx24T084yCrSchTfTPsjVytmwYDoU=;
 b=C+jd7FaIqqaBldy0yOIvZm8eqEpG1aXsfB2t9vF+6Aaps/eWcRc+UdIy+518xn8v8d
 S9YRNiBuwOTexW0aVS0m4nQ8qNY+CEgM2BjHBkVXuwoJpmMqXL69C/kfX/KQ1Dbet4Ti
 h6p0rrAm51mTDWIyXHe+YSBBDQ5EojRAqMr3RLByLtj0RLXn6J+r5ExF6Pt2phhOeHq6
 PO5lUCFu5Mc7d9U9xrjXbrclKfzwuedAIycbGS1mEVk1xY3uO0XhJIwx1kNzLlBBSbNm
 ZdSJX8cMfI/LYFmLR0nwwa4RXS0GDeopTMv/+ggWVxIDbsYjZiw9G4M4JN+YiKYWo5Oy
 GO6g==
X-Forwarded-Encrypted: i=1;
 AL+hErECGZviNCMJD1O0yC+o54my1EPOs4iZmKJ1zexS7yGuO5+U4AvgrK9VuGD9hagUnGCBS31EIFuaaQ==@nongnu.org
X-Gm-Message-State: APuU4Z/Ur2T/bzMwEvPvxYASG+f3l03Bv/sRSoU2oSCfMxZ1IB+8OcIN
 HZXttHzvsuqjWuCAeb8mRGGnCLGdxrbWNDvoZlAjFAu0F1Tt3NH/Ppa9
X-Gm-Gg: AZFdTZdxuljXhIE95zQ0L/uAj7+/YHwWWIQtmSWwQ4uhCr2/4gpez6w6g3PaVjX8enM
 n9Qp7PAzoX0H092ppGsy9hxsVLTzdQh1caaHFH2DtPTUDhIxL24JANnVlTyE/MpplhDLSeaqc2v
 kpv+xat62C64Xo1jgpoW3lf32GKY1nvL5QC2fJdeaHduqmrDU2S7Aaq0Uxg+zqF8tAnPTLoI0xL
 AAx8vl/QlYSUY/UpO8EtrARyY78KE+L567hwrPbpvYgJeZNhAmRVdf1qY1ZVskmUEYJVOrQpc1l
 1R/VdgKkTKazzwwz6pBW8SZbwH9dBR3STfEkqPcdoOtJrOPAIfJQRp/WXtF2FeK+jd8qtPdBz7X
 uFBi/tF2fvFVk9NII36Cz75NYKPXQRriQwHvVWOUbFfNiCLxbw+VDzjXgbcFQ0gqrcjpeSQabub
 Cd2juE8Tpmn5N1v7SZDfaI4AoWIEzRpIN2nibqR+MDCYeS7EOfYslIlhfhg6DmiYmNW7+6YoPQN
 qUiMoiDtS+de73vx2rElbM+NIH5iQ0Sy4lN7ScAxOMkxQM4aurgddLPGUEFdGqGl1NJmCnqRo35
 60nbuBggU0m8bGxC7/wDHdbDiQk1HXyPTkjgejtK/95lU0Rug6c1UvkHRKjRRVKvP+BST7cT3f/
 tgG2n51A7NbpetVJr0QpY1xczWM4vbeM=
X-Received: by 2002:a17:90b:4a90:b0:3ab:e588:c295 with SMTP id
 98e67ed59e1d1-3b41c95b542mr22234046a91.42.1796068976973; 
 Mon, 30 Nov 2026 12:02:56 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:55 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:46 +0000
Subject: [PATCH 04/11] hw/usb/hcd-ohci-pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-4-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x535.google.com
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

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
usb_ohci_reset_pci_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-ohci-pci.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/usb/hcd-ohci-pci.c b/hw/usb/hcd-ohci-pci.c
index 70c9e9a..78135aa 100644
--- a/hw/usb/hcd-ohci-pci.c
+++ b/hw/usb/hcd-ohci-pci.c
@@ -99,10 +99,9 @@ static void usb_ohci_exit(PCIDevice *dev)
     timer_free(s->eof_timer);
 }
 
-static void usb_ohci_reset_pci(DeviceState *d)
+static void usb_ohci_reset_pci_hold(Object *obj, ResetType type)
 {
-    PCIDevice *dev = PCI_DEVICE(d);
-    OHCIPCIState *ohci = PCI_OHCI(dev);
+    OHCIPCIState *ohci = PCI_OHCI(obj);
     OHCIState *s = &ohci->state;
 
     ohci_hard_reset(s);
@@ -129,6 +128,7 @@ static void ohci_pci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = usb_ohci_realize_pci;
     k->exit = usb_ohci_exit;
@@ -140,7 +140,7 @@ static void ohci_pci_class_init(ObjectClass *klass, const void *data)
     device_class_set_props(dc, ohci_pci_properties);
     dc->hotpluggable = false;
     dc->vmsd = &vmstate_ohci;
-    device_class_set_legacy_reset(dc, usb_ohci_reset_pci);
+    rc->phases.hold = usb_ohci_reset_pci_hold;
 }
 
 static const TypeInfo ohci_pci_info = {

-- 
2.53.0


