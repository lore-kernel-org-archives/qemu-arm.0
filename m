Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21680606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wqz4F1GX
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7ae-0002eW-OM; Mon, 30 Nov 2026 15:03:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7ab-0002bm-BD
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:05 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aZ-0004vH-Qa
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:05 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cded3aee68bso1662806a12.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:03:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068982; x=1796673782; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ZeXWTQ3zPG5wutkVLs1Raa4B2JuMDlJw5DWicPV1WRM=;
 b=Wqz4F1GXUyzeT1yevXc9hei0XO93+tkX0HyQILusvHRc4QndcxDXImFikLLiJWg7U/
 JOOYXChQ1UBR+xKma8eky8kvtIy6Z1jVaJ3L08qjgEomiMBlYO6uUYK6Zsphl10vCb1D
 XiqF3xrXmuJmTF60bHaxs1shklGL8fE4f5lgN6uCArFo8YadwOBZQjdO7InA5uR5A9t8
 Fs8/Ck3BSUQMzzigksoOmBmCyuVEL6XQqvwETH0LNRdL3OQshxFKXp03wpyX1n3DFWQJ
 5yOYMSsHYA8HVWODxmTclVO4qcV8gEISEBOlZjdCw0f0PLj4KTD/zjFmIJhfLt+aWWnN
 /Cmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068982; x=1796673782;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZeXWTQ3zPG5wutkVLs1Raa4B2JuMDlJw5DWicPV1WRM=;
 b=WzrpE+q/r0xZtzS9UXaUT30L0vELiRyC8o2A3yNti/wV1eDvM9OYjJ+CfGyqv65dK+
 fSgY+GlWwdpWET2DxCGeEAiT5rp3lzuRDSZKx/1deZT7rJi3dA0YHzDtDmthR23NukA8
 78jgSJZBMujWgZUqSMVL32CqELtIzbdULIc1DoE0v69onOWlpqlT2V2+4fiKq4rMlHBq
 7dqAMbH4qxn//KW43NwQ3LfKPi0FEcs8c6PpI+qOvIozjqG3oBS/R3CA89s5sMtXR/oT
 pZexJY95ZLGppw4oPYn9YOWLLJfOB+nOUHhSf0TKX32dL/W4hZFaKHxRggzk128b1YHl
 1Jsg==
X-Forwarded-Encrypted: i=1;
 AL+hErFhaF+Uis7cKx+sZ53IYE2B7LXzbpF01i/bWydQ/DtszlBT6EGBDILNb+Asy0dlHJQKzvBakr60Qg==@nongnu.org
X-Gm-Message-State: APuU4Z8MnSTDXe05mkzAJnwhB1NmkhFh2dKo7ep4hQflhDewLxKRWoNo
 YZc8RVsFxTuEroYQo1Gjk1RYjTBAU+1Lo28K6z7nu/n04V2NYvC8ddjeRTJ01TYQ
X-Gm-Gg: AZFdTZe5GcawiY4pa+GDfn6ErW0PnYfZ1zj5vcmW9jzJHnuMd9sU9Zu1rKWn2Y+ZXHq
 LbI25og/Ppk6VtS9tvHIEykCFprCVpXPDh5IVtkMhl4ylFKNu8w4GsOuCaZ2zACkzm9p+PJbvL1
 2tgy3OVQTia0rCDE1dtoaTfzOan3YknkjumwMdYPUxvjxotNYMrAu58g6Y3BCFElvNlrWLqw6P0
 YV0cYC+wG6WLvZKpESi+Z+u/c2BC7ceuFeqaowE1rOLJ4m4Z4XH+VhOpL2tT5CgRdikUgrIJ50H
 cp/n7mlMqi28H89QgXYGa6WeAuBJ0wvD2AAVft4oteo+RSq2GJwlU8msqq88bKisuxeCjlHcwKV
 or3q+DPvtYmO+w71fblIDiO5vsGbIpTYerDglwFPrW60bwu2m0kcodMTUeDWqOOsE0wqBvVH4S0
 5SGHKMmeRdZ66z3nMJHm89YUyDYnt5TX9WQb8NZZN7BDuP5wZmV5Q1OtWnVwUznCno7ZnfSATpd
 ltw8J/Bgd8iks2O7Lug9mWpAdxDl46RD0XhyP35JnkwOGWltX/mjtYNS6DohaBmV8btG7YszFBX
 UME8XZfmrbdoKvny+my2wwKTDpVBx5XQl2UhrqOdBa3bRm51fdb/MtW8tj7cQdlcxu9qhKrdcID
 4kP2lcFU9SAuszomMJkcHtGkLLx9y6A48
X-Received: by 2002:a17:903:1a43:b0:2ed:3032:ec21 with SMTP id
 d9443c01a7336-2f03f1b9c14mr258108715ad.21.1796068982198; 
 Mon, 30 Nov 2026 12:03:02 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.03.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:03:01 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:49 +0000
Subject: [PATCH 07/11] hw/usb/hcd-xhci-pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-7-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52b.google.com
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
xhci_pci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-xhci-pci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/usb/hcd-xhci-pci.c b/hw/usb/hcd-xhci-pci.c
index a3615b2..0a642d2 100644
--- a/hw/usb/hcd-xhci-pci.c
+++ b/hw/usb/hcd-xhci-pci.c
@@ -97,9 +97,9 @@ static bool xhci_pci_intr_mapping_conditional(XHCIState *xhci)
     return msix_enabled(pci_dev) || msi_enabled(pci_dev);
 }
 
-static void xhci_pci_reset(DeviceState *dev)
+static void xhci_pci_reset_hold(Object *obj, ResetType type)
 {
-    XHCIPciState *s = XHCI_PCI(dev);
+    XHCIPciState *s = XHCI_PCI(obj);
 
     device_cold_reset(DEVICE(&s->xhci));
 }
@@ -245,8 +245,9 @@ static void xhci_class_init(ObjectClass *klass, const void *data)
 {
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xhci_pci_reset);
+    rc->phases.hold = xhci_pci_reset_hold;
     dc->vmsd    = &vmstate_xhci_pci;
     set_bit(DEVICE_CATEGORY_USB, dc->categories);
     k->realize      = usb_xhci_pci_realize;

-- 
2.53.0


