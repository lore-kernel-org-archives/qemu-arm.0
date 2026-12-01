Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D75606A333
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 20:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EGLTUJvH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYUOk-0007xp-KS; Tue, 01 Dec 2026 15:24:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN9-0006xl-MM
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:43 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN3-0008O0-Kk
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:42 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3ae1da332bcso6026226a91.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 12:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156541; x=1796761341; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OSkObb1TL7kCrY84TL3bwYmd0ahXBRixF142bI6vLHk=;
 b=EGLTUJvH6cBTF+rB2jTDwQnYZz4v26C8TtK0un8gjvchA16+CTEO3Jtcs14FDSOyjj
 bBiYKaFUhshz+Wu68764vXXAGjfadofv0GFQATlew9Q9kABpRNhWOk/XUp77r8qgXy3o
 vQ+iL3Nw1roPo8fmaQqmhAYgFq2XRlwZBrhKEf7YO/u0TdX2Z1rwUgrhuGOP+u3JxXrs
 4a2naKWGmQYsy26u6La48YFdZTN79uhcTLhiGmjxGlfAeDvfPXbNL4Z5SytRCyX1jkoy
 UIHb3oXXuKUd4ITgbcsde5a8dQNxaoP7Bnc7RZX8BUD8Qg2lvR0estB3w4qbgZrCQAaI
 R9fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156541; x=1796761341;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OSkObb1TL7kCrY84TL3bwYmd0ahXBRixF142bI6vLHk=;
 b=MaB/J8k+AXunxeFrUn62aN7njLqUEEMUqyIy1t+c8oQT67krUkJifxW+XeWaLWC88n
 D3GkGW197BW7mlyDS6uI0jFhp+msMFe/L/4jdi0pnEMQx0ha9R4soa4sa/LYrzgdT+T8
 iZd8opaxaW6sfP7aEJ2FaY+yYYbniD6UnYt5Ws6Rk7tU6WxUWoRxDDHc15RMNCpjwADh
 I3fKxgam5jWSnBTAR6Jkw8ks+5+f2KLIzggPwZQedxLrUSfeDM6977l4E6oU1PnJ3pbY
 FVofXw8iJRSngi/EoBcESDplEKo5tc6wx3uY4VtWU/N2QI8oooOhsz3Q58tuXijtXgoS
 rxtw==
X-Forwarded-Encrypted: i=1;
 AL+hErGTKMeWreI4NS3jCTRdn5Kn8Su+HG7Y5Xnu5weCd40ttH4HR0WJSt8Pj0vIrKyvt96otL7bTwcIwQ==@nongnu.org
X-Gm-Message-State: APuU4Z/xO1EntijUheGpCq3BzipPlXOdpo01tWjU6VerGIo27Pu7D8KQ
 whBMTHXCuDYqX5eH47mMCPSFHQQuvxm7+8OGTzL7/NaCq6XVhZhVkztF
X-Gm-Gg: AZFdTZdbQtltvL5tqrbnWKRkZwQC4KVpRo7NhV0GOLMYllamfKUxCgSXfksslCAQ17n
 ZSRlme1DmKnRABm455W0nzIJTwlu6HduH7zPjvEMhVXTLbmvJ1I4f+mycXOsD7Vgxx80D2pJa2k
 cMAMMRGhZQScIJGr27+30gMXeuN3DeFAFVVQEOKSJXjRnCPyUzb2figCy9gBXgyrboqwmYtnucu
 05RP0RvQOpe2L8R3Pal7GExqjvYSRxf63A3UdbfRKpnUjy31d3zCghbINQQGx0hytuRXURraX5l
 yCEpQVGLRiUBSJHE7+vK0G3PZfqkjRlzwSY0cTLRtxv8cEhYSFcbBtU5gT8fSq4k8K3TU5vzjmN
 w6zfCFy9Pk3DE4Dv7zFdrCarnrld5QrFwXeJaKJrukHQyaf57zde6sbnwwEywu7JjN76NJYE+XI
 dI07ub5YAEYwEOFKdKUQaz7Dgxo7nXJKTVl+y5CvM2mRb9fNIVGxcJmlTmyG6bYomRUNc+RlJRW
 70b1r6oMQo5hN8YDhJkJAUSIGe/aNDMSBNQgQlEApfeA5+/zvZvOc3BXdbvBUJ+yGDT+BN3kA6O
 4nGyzMRKJSvRgxDO7NBbo3CTagXhlb5srixjUd0r3ipuJicf8AxWl9fiNH2YqE9DEvMkEuKLK3+
 BXpBU+MifeJ5ICjvolazoNGrLgPiPlf16NNudxX3vt9RxU9itKifb
X-Received: by 2002:a17:90a:d2c7:b0:3b3:fe22:273d with SMTP id
 98e67ed59e1d1-3b41c95b0cdmr35818804a91.41.1796156541467; 
 Tue, 01 Dec 2026 12:22:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:20 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:15 +0000
Subject: [PATCH 6/8] hw/pci-host/q35: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-6-df08972f92c3@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1031.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
mch_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/q35.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/pci-host/q35.c b/hw/pci-host/q35.c
index b50006a..bfed10d 100644
--- a/hw/pci-host/q35.c
+++ b/hw/pci-host/q35.c
@@ -550,9 +550,9 @@ static const VMStateDescription vmstate_mch = {
     }
 };
 
-static void mch_reset(DeviceState *qdev)
+static void mch_reset_hold(Object *obj, ResetType type)
 {
-    PCIDevice *d = PCI_DEVICE(qdev);
+    PCIDevice *d = PCI_DEVICE(obj);
     MCHPCIState *mch = MCH_PCI_DEVICE(d);
 
     pci_set_quad(d->config + MCH_HOST_BRIDGE_PCIEXBAR,
@@ -692,10 +692,11 @@ static void mch_class_init(ObjectClass *klass, const void *data)
 {
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     k->realize = mch_realize;
     k->config_write = mch_write_config;
-    device_class_set_legacy_reset(dc, mch_reset);
+    rc->phases.hold = mch_reset_hold;
     device_class_set_props(dc, mch_props);
     set_bit(DEVICE_CATEGORY_BRIDGE, dc->categories);
     dc->desc = "Host bridge";

-- 
2.53.0


