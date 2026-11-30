Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A32F606A325
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s+2t46/a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7aa-0002bG-CW; Mon, 30 Nov 2026 15:03:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aX-0002Z3-UW
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:01 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aW-0004uX-8T
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:01 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f04fab527eso81757895ad.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068979; x=1796673779; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SK1O8PMKWnutF5hY5qn6vuN6SlEJAh2k+F5YRahiKgk=;
 b=s+2t46/anNg08noC9iEguph1AL0Fi5p2tIFQCEljIije37TuVYjUDoONkA6nWp6d6p
 dygv3OQ7wpuPT4ugUOXcysmi06vBzZokajwoMcIcUgPLr86dXISrCgHJLXoZTtpvP8yV
 UC2FyVufShmVHkCWwD8zVBqa2ggKcnRj9cDdKo6uVYEYObXPiEZpHQAzrqnIIsanUWT6
 qcSu35M08uEllNrUOItxjqR1ZJ5ULKBgZIPT97QN5h0dTE4b44BP2mP6961uQZsFOmxx
 YXLbTJ6uMTb/JLp6yulrkhM8LUDRSljP1ZHokLp9uzF38iO7BW1djWbV0yTXcL+8sRGd
 EBEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068979; x=1796673779;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SK1O8PMKWnutF5hY5qn6vuN6SlEJAh2k+F5YRahiKgk=;
 b=AFGdLHOz2F4S3GqfW0IkacayYSdjS6oqipHGV5Hc/HIXxvnw9fro55qbnHDa51qK4a
 jRmBMOFGZtBp2j9MjhwacJjPhGFLphdTzdLPXxCi6cqNz2Zd2/MUKF4KEbuhYsTyizKP
 fkR+HC4zD2+dODv1nMc0+E/OP2YWVRXuLJ1/IBeENm2gpip3bv9AXvFdHbGOgbpMLccU
 W2T52kmV8yXmFdApqOXCxUQDEy4ZNtcb4jR7OI5CbFM0JPmyWLI0OaFZegmlCdvPcwS0
 EIA1V2ngR6aF/UeacLWLwT7FUSIOmqTPuvArssoUGE9KWznFkpOSrw37ebdRwTnKc5wS
 1kuA==
X-Forwarded-Encrypted: i=1;
 AL+hErH6HMdZ9bFnlYSPpfN75ETeu71I8pZ+YsJV4QRtearHzrHKBJ/K24adxUNtThQruG5qUvoU2ji6sw==@nongnu.org
X-Gm-Message-State: APuU4Z/925FJVGM8tmRzRo+p864SVaAMnmUbGTikpM3r9wtAckCg0UCw
 67BJUJ8I6nArGO2ufjMxotZ+bucF+g3gcgEYCtUUfH89bVcvVReNsXqO
X-Gm-Gg: AZFdTZfnrUVZmSa0vI5uVAVHtMtWIAgwNBPuDbDpUYFTcyD+8r75ksj+ZyTntwCMd0j
 5JaQVXTix1Fpu+3nrOejjTYrUZukLOyxVVmPoaJRxYaAYo4UifzDF8MNsrQ4/5i7eUiT4aHWHNK
 iMP7ExTC6x/ZO3TpE3v+2iG2OCU6RFSqL5+/62qZZ8KbIfeDeqiO7ojHBPHFUvjYKy5OMFtgKGv
 OodDBKB9fazVP8zQdbSCPNjsbtZrSqUVuZRRQxBbz9OZZhIl+mTP/K3FnAvSUqsbTHRCSBtN5Vd
 PtFsKFcwY7oqqbg4XNp0SbGwKtwGQjvKlDjuUQSjoCE4Bd8HaVQPNlNLGG54fwVL1eo+gN/ieXj
 ZQAFpTUFrBI6NMiI79Zs6/8DEeoKruRd9V/Ty8LRDZQVxWxtLTCa2CSGAEMswqASJA0uapVHi/m
 JyMJku5JcsUx/dyXTeejRFMB2lX6DBfTKM2EIR08i5Mhq18QDQn1JXNNjKjieEK7hydvCXqyGNr
 E+1SbutPTKjp8O7CKkRwKy8MH6HTC14syD222a30kjrjdSLRWFTbVm45SikUgL9UzPnTHEXn6DQ
 I+1y5KIdzTpcHO+Kw6T+9o3p1V8uABhs3Qg1XmNo288O7YEHbs915daMXa2Rdp9dKHMFI3xAPV9
 mgajf694hT7e7ZBnyx3MqbOCYbaHXvRI=
X-Received: by 2002:a17:903:b4f:b0:2ef:f0cc:17ce with SMTP id
 d9443c01a7336-2f03f1ceec3mr396785405ad.11.1796068978546; 
 Mon, 30 Nov 2026 12:02:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:47 +0000
Subject: [PATCH 05/11] hw/usb/hcd-ohci-sysbus: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-5-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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
ohci_sysbus_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-ohci-sysbus.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/usb/hcd-ohci-sysbus.c b/hw/usb/hcd-ohci-sysbus.c
index 4f51eeb..de3e688 100644
--- a/hw/usb/hcd-ohci-sysbus.c
+++ b/hw/usb/hcd-ohci-sysbus.c
@@ -48,9 +48,9 @@ static void ohci_sysbus_realize(DeviceState *dev, Error **errp)
     sysbus_init_mmio(sbd, &s->ohci.mem);
 }
 
-static void ohci_sysbus_reset(DeviceState *dev)
+static void ohci_sysbus_reset_hold(Object *obj, ResetType type)
 {
-    OHCISysBusState *s = SYSBUS_OHCI(dev);
+    OHCISysBusState *s = SYSBUS_OHCI(obj);
     OHCIState *ohci = &s->ohci;
 
     ohci_hard_reset(ohci);
@@ -66,12 +66,13 @@ static const Property ohci_sysbus_properties[] = {
 static void ohci_sysbus_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = ohci_sysbus_realize;
     set_bit(DEVICE_CATEGORY_USB, dc->categories);
     dc->desc = "OHCI USB Controller";
     device_class_set_props(dc, ohci_sysbus_properties);
-    device_class_set_legacy_reset(dc, ohci_sysbus_reset);
+    rc->phases.hold = ohci_sysbus_reset_hold;
 }
 
 static const TypeInfo ohci_sysbus_types[] = {

-- 
2.53.0


