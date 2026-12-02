Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49159606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABzcIcbC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr65-000237-9e; Wed, 02 Dec 2026 15:38:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr5A-0000op-U4
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:42 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4z-0003io-1d
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:34 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so5176058b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243845; x=1796848645; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=y4xDhyJaAYCBL9rKBHton1OD2bz2jk14BhtIbMlX7is=;
 b=ABzcIcbCemkRW8i9P02pwgYveN+CqoUmuABRIG9cZ0cmNbfQJDxrKQBr3i1K2QS7Zn
 qcEp+xeqWx0yyCRlf7PJ5EddA1G4MH+nTGjkPdTodSbDkUQna3SpCkihSOc76VL1VTUn
 5Op72APDyv8Sar0KfdEhuvkj3rf6HgSzWm9CrsHHqWCUKX6Y8YWJYO8C1fWIy47Ic96g
 WtQXNXWEvgmJ75zOvE8R/sV2GcYL/85A37TzsURp+BJ04LbJsOJKBaJDHm3cXRX3FkPD
 k1EBl3ulKA4cmzQZ7tZvBeIIj5tHUollP4rsYoXor5kVhxrKoJs/FBSz6hl336RwJJvO
 IHyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243845; x=1796848645;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=y4xDhyJaAYCBL9rKBHton1OD2bz2jk14BhtIbMlX7is=;
 b=D7CW5cWPQLKJHQdsV8JwZ/3n4XRXVmKRjcNl7OWD97tzVX4wYaYBr4sBgkNme7bhXd
 sdRPAB6NzC6E59K3nLNIHlPNVDWxgct5dw2yLOeRZfUBnqoHvw1IPQRxqXmn0s6K21BD
 BqabW+q9GUINrPSF5DdTqSt5XRUywjMWHObWww3Cs1XKe1m3njaTF6+OP093MWyY9u6i
 vO+7aSvW+Ynv+5bx4rFNKo6mF2/GG1PKUAPsv5mwRpledMtuQpfjMa1pKTdtQISL1Id9
 ViQboeJZwEdqDOJ8Pg7MgU6UU/P7nlt5IizrLfwOwxQ86u59upj76/u301tUASKab4zg
 hECw==
X-Forwarded-Encrypted: i=1;
 AL+hErEbF3C6p1QtocDaPOQAOmkS55hZCODjuI8iBJR5jHnz5o58fox76P1QgY4DWHsfIxf/VcCDg5bHEg==@nongnu.org
X-Gm-Message-State: APuU4Z8/+K+eTPgFyJB4Fr37O5/OJpCzLguDVPe2FXcNJfoJL8cAju7c
 z9x85DFX4qU75NcoO28LpgIKp+hvWGeFWv2Suo9SI8B/L94zfHHY3eLGAKsikZXX
X-Gm-Gg: AZFdTZcWne/FNTaINUSGyF2hva/WBrOjlHUrbFtAeXT9Q5SIhGhWEYbo+86W9gDcjRa
 vwSoP1EC6OAc/WQq7BaIhEbf40WeKJbTvSnNixXryUd0iSIRA6GYcndzq6RLglRitMIgNPttpIe
 AjOiegB/nVoutbBstJJRPXhqD9EPjzOfbEL8XApuoIsSzqkyAMKyy46//TFKDoX8T03v//rjRo3
 oMEEfQ8ppC5tuW6IGhr4sP3WPcQc9PKeXwfhA+TjKCbNcIoieV2samg7BRX0VWRkEwou44YEHwm
 sqPpA9JZVGDcf8K9UGmgB8cePH2qVQ++O4XSmI9aMnXRIxaptBnvu8BI5JuA43zsH2bHuFi6TC0
 3S2mWex/MIMyPQRQ8SqQDCypwA6vZfLkIoLm1EgKgFN1Z2e8jIP3XjO8RPestQWUjBhxVTa+MJM
 ifXH0rhdxbhrq2iYkXA/ch3iokCTKn+iuwIvUEyK1R1DOcSTOifYsUq8lAr50jkYl7eg9LH3K0q
 Reg20goTQ8FnOeqBWYRNwavDD5TJp04SsV2xtixHwh3ji5S6goUXynrZIWgGiOdCcbk6It/2mFs
 PvdFgsQ/IuuT32gUG9dnjMuLQVsFmdB3/zb5yoMJP3thTsq7Njn+I1tFCMsue7aBqM3+T0zRrBX
 AyzyijkotfOlMHDyDZIdeOzykWg0LAHY=
X-Received: by 2002:a05:6a00:14c7:b0:857:7317:cff5 with SMTP id
 d2e1a72fcca58-8c87c196a3dmr41133780b3a.22.1796243844999; 
 Wed, 02 Dec 2026 12:37:24 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:17 +0000
Subject: [PATCH 12/15] hw/display/vga-mmio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-12-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
vga_mmio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/vga-mmio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/vga-mmio.c b/hw/display/vga-mmio.c
index 3cd64951c0..fc5b65cec5 100644
--- a/hw/display/vga-mmio.c
+++ b/hw/display/vga-mmio.c
@@ -78,9 +78,9 @@ static const MemoryRegionOps vga_mm_ctrl_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void vga_mmio_reset(DeviceState *dev)
+static void vga_mmio_reset_hold(Object *obj, ResetType type)
 {
-    VGAMmioState *s = VGA_MMIO(dev);
+    VGAMmioState *s = VGA_MMIO(obj);
 
     vga_common_reset(&s->vga);
 }
@@ -119,9 +119,10 @@ static const Property vga_mmio_properties[] = {
 static void vga_mmio_class_initfn(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = vga_mmio_realizefn;
-    device_class_set_legacy_reset(dc, vga_mmio_reset);
+    rc->phases.hold = vga_mmio_reset_hold;
     dc->vmsd = &vmstate_vga_common;
     device_class_set_props(dc, vga_mmio_properties);
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);

-- 
2.53.0


