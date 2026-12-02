Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D04606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ji8QIFGJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr4y-0000jb-OB; Wed, 02 Dec 2026 15:37:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4r-0000eO-AK
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:23 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4l-0003ee-98
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:18 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so9829802b3a.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243832; x=1796848632; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AFjTGCCrV/WssNrVQQKlR0xb1ZtJVgk0o6Y9oFvOiW4=;
 b=Ji8QIFGJNgaajyoIbJUWZgVQgLdp27PZ4i90qhff+tPDlPlJvi+Gx8xH9gN+YvqPTV
 Xi8Jo6El6Zw/DAYFTg9vCrHfV0EoAWJeuJxn6+qXlBFp4kEhXLnMMI/PBA3p1VYM46l+
 vAg78vMiLvw58Vy2QToPBe3yTpw9a9qKiWf80+uTqExVPbx8ZhrJP+7i3mCe9rhsZyqQ
 WyTySKvAQhhn7zcr+Bs/dRUBlB16U1WXnskHI5ODFa1dmc21lIQWcCjmLRCbxRvRNceQ
 TmmRsViExdfJeyRkNO+eegk5X/M8hupbBDW+zrBSNY2gGK8IEBRWiEZ4lkLy2EBrs4O0
 hIcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243832; x=1796848632;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AFjTGCCrV/WssNrVQQKlR0xb1ZtJVgk0o6Y9oFvOiW4=;
 b=E5uyBemj4BjKKiVo+9H/JoOTVwnxVYTaL5ULRIbraHbWIr/7h1hxpKYtM1NDmWuAg3
 kBYUch9FEaLuphazuclKiQYdc2pFnMfAVf9rxvryMWzctTYnntuDlLkJuOByVLgE9Kua
 bXwPSKGvBS9PVFsADH/EZZUdB2+aRCiYhpmu/zrtuBM0SZI0+bimUz9T9jwKBpoCyUnO
 4tUNaUij/GmxNMtLS8tZhT7S8JtIQ1wpDh8idcGD0Xb5bwz+jT8zcn9fG0mEeZdIQ5aX
 khDwe52WTAuV0KC3SXMYPUj22jX7CvysjIkUOXsMwFmht/7KqCHDb5wc7kgs1SzAlPQE
 AjRA==
X-Forwarded-Encrypted: i=1;
 AL+hErEn79Nkj1ihG0wl2WmXnxcpgQZ26F09D0fqasl5v2AHKzYqkSTJCxZnmXszOIIn0VMf4Vms58KH8w==@nongnu.org
X-Gm-Message-State: APuU4Z+66LfEHHow509Lp6rsJtJFe/BQAtC0BeEXShZo2VVc4OQKMSNp
 cHkH27DDXLzCWokZW2GhZIqfhESfi01jVjcnx1nBz+aCtCQIg1eBSuKiPd7E1ZeF
X-Gm-Gg: AZFdTZcXU28AI3/ToXJZqZzm/FblWaWySi1/5gT0IbH3oK3biNqvASKKj9NXAEb0zDE
 g5YRpP8l7DrCCqwJugY7gopqyLZHskGXIfGaEMWczjSYPKdnYl4EjJ71toX6/UlA+1cPDI4iKBg
 aiJAtAaJevzVDaFjsCXV/A5IGiq23SX+zivtqYCO+zelAe42hljNb75eHK3KmK1hOEoMuIK1l6D
 CkcuORRBWwEf0j1t4wSCIszVHnOUgr9u4nsgfoe2vU5LCUQR/97sEX5UeMt8Uo7PttJyuZkW9+7
 oJZHIVOBzY3ormcG/aAUuRWj0KnlL8EeiJ58c5lpJZihGQgb1ql1ogqRLIHJnB8EOB4A3BEbcm6
 SuOrPQ/yYeq8slkfLrZN8EOKcWKlYUfdDwatOw1WcfeVkP2JWVh8IbmzDrYJpyKlVVI7vZc2QRv
 +z+clUejro945Q0ED9GlFOJZiX74p4sC3WLqovMNAh8j8HGCr5SSWpMI9FapfarKoAU4mxxJfH9
 o7NUJSZ7w69GTh6AEosWtR+aORuvHnQKK7hKUEcLpHr0bLoO26/aHQhHgx6UaU/n7d2pEpMI5Ne
 xaO2eaYXbv6fePpxvsmAjyqYx/dR5av0T237R1hGykQZL4xMCfAt3IBO7FXstvo2ZR7ZYaxmXet
 PL/nmGoq2TZmRWpr08g+oecrA4p8jet4=
X-Received: by 2002:a05:6a00:2d06:b0:878:34d7:697c with SMTP id
 d2e1a72fcca58-8c87c8602cemr41356287b3a.42.1796243832399; 
 Wed, 02 Dec 2026 12:37:12 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:11 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:06 +0000
Subject: [PATCH 01/15] hw/display/ati: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-1-5a38ea0f926c@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
ati_vga_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/ati.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/ati.c b/hw/display/ati.c
index db7e08a462..a365d0280d 100644
--- a/hw/display/ati.c
+++ b/hw/display/ati.c
@@ -1147,9 +1147,9 @@ static void ati_vga_realize(PCIDevice *dev, Error **errp)
     timer_init_ns(&s->vblank_timer, QEMU_CLOCK_VIRTUAL, ati_vga_vblank_irq, s);
 }
 
-static void ati_vga_reset(DeviceState *dev)
+static void ati_vga_reset_hold(Object *obj, ResetType type)
 {
-    ATIVGAState *s = ATI_VGA(dev);
+    ATIVGAState *s = ATI_VGA(obj);
 
     timer_del(&s->vblank_timer);
     ati_vga_update_irq(s);
@@ -1187,9 +1187,10 @@ static const Property ati_vga_properties[] = {
 static void ati_vga_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, ati_vga_reset);
+    rc->phases.hold = ati_vga_reset_hold;
     device_class_set_props(dc, ati_vga_properties);
     dc->hotpluggable = false;
     set_bit(DEVICE_CATEGORY_DISPLAY, dc->categories);

-- 
2.53.0


