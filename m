Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4EA606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 20:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CV6jiJgo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYUOs-0008S5-6j; Tue, 01 Dec 2026 15:24:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUNC-000700-Dx
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:48 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYUN7-0000Gm-ES
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 15:22:44 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-cdba1bbde0bso4813758a12.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 12:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796156545; x=1796761345; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aIXhwvGm8dBSh2jKXEZr7ySHJUruc4bE14NfoB76AxQ=;
 b=CV6jiJgoYoURernRhZjEcpWD9ll+ceP1YckpI0IoUMKY7UaU540LGkJbA0wm0WWXYI
 pPp1f/1qBK4nVWKewIu5MJgwos6qnQ3qvBWpuzVQ/eEgv0Ca2f287ub9Yg1dw7c1oFN0
 e4XVrtwNHFgtapwEyD5VGIMntSDWoFfGfUle7ElR1krcTVmEJYf8qN5y+sLZ82WHvfym
 QQcMb+1b0L0zDwxAcMjBPPGfAvO7/Ehafgg6QMxR7I2vwHFIDEZoe9WepT+fvSVQr5WR
 42UD+w4kAzOgofA8Q1Iq5Iapfgg4Ru/6rVfEL64gKxSb7iw3mstUCYfJdoh12Yw04kJm
 4h5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796156545; x=1796761345;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aIXhwvGm8dBSh2jKXEZr7ySHJUruc4bE14NfoB76AxQ=;
 b=LZmoq9ZTtmo8f06lW2j/zgPJuSjESTW4ANP7HHD2698nhScc6Q9OGIIEuQXPa1umzj
 sBJxJff4Mc2xGbJOq8PluSWBZ+amSFowQhcpRXBIHTyQrHsgwBEDPTcBRews5XN/mw+u
 LGmN6SnnqVzQUv3Dt4h/IiViV5I9n/sSuuhHjNw6Dyu8vYA73DWGO/XSWaGLBKZTmWFc
 OVGtnoP3gN2uRcHUA/HqgvsviqZ145iXEzBHjGy9XAXzdtw2XDcoyVubo4IcvoQk1Yjv
 HHRzJBxJ+pYBIqOMrZqfZDnzcDfauDKBg1NUSJSguwODGhRerXseySIQndOXqrU35Keg
 zEYw==
X-Forwarded-Encrypted: i=1;
 AL+hErG3BGRs/R3av+1ba4jJkbKVv9q4QWyRqfQ4OEVjDveY+NjsC2JAAT1u5GJ3QdGEVOROpD7WaKZRvw==@nongnu.org
X-Gm-Message-State: APuU4Z980DUd5nhTLAxUQqaAgOD+34U1WHkA9XD5/Q+OesuTz9GZl4/i
 dqT+l2N37BnOeMBIwtLz9zTKCIvwetalbjtP+ZkrQ1N/iVFRW/MJ8E/6
X-Gm-Gg: AZFdTZdJQXxpEsNhBUxycWm2h3ZOAoBchlC31FZ7zVSsuTCXjC2my4kcIiZGTOjvX/g
 uKdjWdqxtq5IZwFlF6Wn7itN9xCau7zV62fY+OxH56+KtUwJi0s0pv41CM9vYuIS/q5LWh25z00
 qOwaCbEBYwWmMYb4y3SoWkYx960kT9s4+PIsKeOF04j7338kt+DOgAGdOxRY5Kr9IeXABR11+AM
 spqHFbND6ADSd+VB2O+P+iF3fg2zd8bUji0Ly2If2zuKhf8XlI8vn1Wty42efhNFA2Hlgf/tvf1
 Z2JLq/mHCmZbB44rkTnI2mhBsuLCYxQ/GUtHBXIIyXi3nSkkvhg3+JzGWy6yN72RlLmJrG9oZ5x
 f//ewIW2tCbxh+Dnr/2aH5aHPCiYhEA2ox8SQZaGGAmf9dB6LbPJtBIXyeux/3jTiUMfbseJuhq
 x/oBBtiXPx6zUjN/jLaWlwNdaeYEvT5Wtr3SN9ybQzoX4nJRwHfQJgDKm1r98ZxACXAN/VSzjZ0
 5Y4CXe5Y6ONVJM+TulMpSWxWnAK6rwsEk6qUGx+BeLs7K5gnwX1z/Ua/eKDQ4Vgkn2weXCjElKZ
 jxsXB0lHobpyjvZlXmo/1YfqV/3TDozBOBSzAT3l+F6aJxBGoDunNnoQDZDk+oh3xhYFAkCD1oe
 f5iTbCcEFr+wWOwdiFvF8Z+sHQh8WZjxA6/7BauEYxWq/Cmu8BqWR
X-Received: by 2002:a17:90b:3148:b0:3b3:cab4:5060 with SMTP id
 98e67ed59e1d1-3b41c8ffa9fmr40150669a91.17.1796156545317; 
 Tue, 01 Dec 2026 12:22:25 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b41abb1b66sm61016138a91.1.2026.12.01.12.22.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 12:22:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 20:22:17 +0000
Subject: [PATCH 8/8] hw/pci-host/versatile: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-pci-host-resettable-v1-8-df08972f92c3@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x533.google.com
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
pci_vpb_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/pci-host/versatile.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/pci-host/versatile.c b/hw/pci-host/versatile.c
index b27531f..f0bb9b9 100644
--- a/hw/pci-host/versatile.c
+++ b/hw/pci-host/versatile.c
@@ -367,9 +367,9 @@ static void pci_vpb_set_irq(void *opaque, int irq_num, int level)
     qemu_set_irq(pic[irq_num], level);
 }
 
-static void pci_vpb_reset(DeviceState *d)
+static void pci_vpb_reset_hold(Object *obj, ResetType type)
 {
-    PCIVPBState *s = PCI_VPB(d);
+    PCIVPBState *s = PCI_VPB(obj);
 
     s->imap[0] = 0;
     s->imap[1] = 0;
@@ -506,9 +506,10 @@ static const Property pci_vpb_properties[] = {
 static void pci_vpb_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = pci_vpb_realize;
-    device_class_set_legacy_reset(dc, pci_vpb_reset);
+    rc->phases.hold = pci_vpb_reset_hold;
     dc->vmsd = &pci_vpb_vmstate;
     device_class_set_props(dc, pci_vpb_properties);
 }

-- 
2.53.0


