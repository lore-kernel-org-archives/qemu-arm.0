Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92ABA606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ryIZyRs3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7aW-0002YP-DU; Mon, 30 Nov 2026 15:03:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aT-0002U5-5a
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:02:57 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aR-0004sZ-O3
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:02:56 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f020d0169eso53954045ad.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068974; x=1796673774; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CRx+Da1iwnDgvZiMQW2YUakph6khq54sCRJyAri/pgI=;
 b=ryIZyRs3voIBQgCDudlzIcVasy9S3dgRGqWjSJbulG4mpWlV4gd1t0ILs34fK32S6U
 bnTRdYv5d5wrPKKLsIQkkpouOrQA+C0UjyZNPM/5Kz/v7g+avJxcl6ulEV6XgVhM5BMY
 B5PIZlGCjrSULfWmQOsExzLDdM1Ko2AbQxf8KzFpYSeU2FgyuP7MyC3RYIOvHxtWxu5E
 2Ea5pUaxXjJVCd70jTlicCOfh25UNHGsq9mO1O7wUnmCHcXrrVGlnpFU2DEggQ7Fsx1T
 L8i3+NHvVfVeZG2W1Ng6+TFqCovF3x/tkuwgsVfLby26H11b7DZjadMWlMOjCPakKQax
 0laA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068974; x=1796673774;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CRx+Da1iwnDgvZiMQW2YUakph6khq54sCRJyAri/pgI=;
 b=ZtoXY9njbMG3/8Rhb6A+bGVhu/Ek0HkAk/tAWrCSkFDJS8AH2BushtS6QcpKbghfLz
 L/c489w0Sv9tUTu4yz4pxcsG+m7+/DPVRFtr35/2jqiDi2g5216u/1KVkz9Fw6tuMxEF
 3kOV9x9HjTj1J9h6/E1jeAaTbP4ljJbnCYKSsxAr26xdzkMyzgHrL0w3MTZITtKhCJxT
 d2qriQDod6ezZo1BNNhAxIiC5XvgdnVpNtTo0C4xSFv1yMwZxJdbAmf8yFLd4NXEKp1p
 m/7ldndhf7N9SdqjoIzLPRxmfUSFRqFvlfJIlpP4+WMkVEGuKFgjbUmOgot1wGBKsAWs
 uQxQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFiIX42KSJDGsZphW5yxAZS9ajludhCMKAttFTwBitF2gljMOnzK9QGtgHDRiNKVWiZa/n4jaBbNw==@nongnu.org
X-Gm-Message-State: APuU4Z/U5XzasCartnOHhWQIFCyTnVl8ONtnIWtWWsl9unvhUvp2x/st
 t4uX+N3e3zkQDNihCCaEoThY+J3S1TnD6xzw8K33VT+9oUBtmmHHlNtN
X-Gm-Gg: AZFdTZcbb6vHweIWrjfO+9tw97850lPMCrHOqapwQYJDvQAv1NJe8DQSfNwlCBT6JgA
 vRUq3aZNUlLPLWRacwfNuMWdiy9v0xNQl9JA1PI8hwb0+NHzcQ7j/2zybIfO0g8SH59v0OmSXmK
 PD94l5pMODGc8fAoohl4hmRmxmG/dYUftuTCFGeP0vVpYFS9DqmFvs0r6Wrbn/q3AsXnQh0iwCW
 oZPBrj5Mjd+Wa2NexvEG3A4XQBJCoeICsvf8RrzfEr5EWT+LYZFohrZU8sd8UxeVigIu/U8B0Kl
 eUI7eLURsE+i6rtq5bzPWu3o+YgZXh6ZByKhMid4t2gQXpHH8dCmZY4SseQFmbXgPLJHW4nJiTc
 DiaOzDcmPXgRDJKm1dddy7XLkeCkAJ1Y2c176vt+fj6YUNBTEJOtMUomcG76/40907ixWlBHDNd
 qIUfnk87BRmxgISdFhpYUwmSxsSuB2VwwlnXEZCbv7Zzh9XWULjQKMCIj7e/yTwBxAP50rxpi9h
 4far1cvy+a6EH0Z3gzlyVZJ2rkcoBaKP3WZkehTlxUzLF+ok8fyCKUF9QcxyKt3Z9ySDJCWwqv7
 Qj1lSTho/OmL1AM6r8lfsCUykk7I9Q9VozFZKvGB787Pu0qJ6XWTV57UaMK0tgtH68dICAu7upI
 ahvv7fl0SMxU6ynWzL1MVc/IYirwX6ro=
X-Received: by 2002:a17:902:d48e:b0:2f0:8965:58e0 with SMTP id
 d9443c01a7336-2f089655a40mr306224875ad.4.1796068974039; 
 Mon, 30 Nov 2026 12:02:54 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:52 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:44 +0000
Subject: [PATCH 02/11] hw/usb/hcd-ehci-pci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-2-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62a.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the transitional device_class_set_legacy_reset() wrapper with
the ResettableClass interface by implementing the hold phase in
usb_ehci_pci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-ehci-pci.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/usb/hcd-ehci-pci.c b/hw/usb/hcd-ehci-pci.c
index fd35d25..31bee22 100644
--- a/hw/usb/hcd-ehci-pci.c
+++ b/hw/usb/hcd-ehci-pci.c
@@ -111,10 +111,9 @@ static void usb_ehci_pci_exit(PCIDevice *dev)
     s->irq = NULL;
 }
 
-static void usb_ehci_pci_reset(DeviceState *dev)
+static void usb_ehci_pci_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *pci_dev = PCI_DEVICE(dev);
-    EHCIPCIState *i = PCI_EHCI(pci_dev);
+    EHCIPCIState *i = PCI_EHCI(obj);
     EHCIState *s = &i->ehci;
 
     ehci_reset(s);
@@ -154,6 +153,7 @@ static void ehci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = usb_ehci_pci_realize;
     k->exit = usb_ehci_pci_exit;
@@ -161,7 +161,7 @@ static void ehci_class_init(ObjectClass *klass, const void *data)
     k->config_write = usb_ehci_pci_write_config;
     dc->vmsd = &vmstate_ehci_pci;
     device_class_set_props(dc, ehci_pci_properties);
-    device_class_set_legacy_reset(dc, usb_ehci_pci_reset);
+    rc->phases.hold = usb_ehci_pci_reset_hold;
 }
 
 static const TypeInfo ehci_pci_type_info = {

-- 
2.53.0


