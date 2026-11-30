Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C3B0606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XFNGw4va
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7ai-0002hz-AD; Mon, 30 Nov 2026 15:03:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7af-0002fZ-W1
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:10 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7ae-0004wP-AG
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:09 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so95229215ad.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068987; x=1796673787; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Klgd/1i1cPCLQ0k6uenFG2vE9Lmmljkk5nZiQiPO9zg=;
 b=XFNGw4vaLjF3mmSDAN5dTbCEOjgGG9kBEXJ/QyG2OfQZBFiyMLmoKYlS1osx7iCY/S
 kw+4aE/Ck4oL+2V39ozdefW6GZWzHkXxyWvD3zV+85o/39pgtbTjYXy08CaDIfgZYNxY
 U5ErWmtRKp3qn7taOUoElw6UrrI2lx2CIWAtuOv1NG6cDCLmyn6lSX2EF4UDMxsfbqo4
 +g3zJdcwZdRP1LAblH/I2QFnjle6MRI7k+2qg9EVzqt8A/Bt51RNwapGh03I/T36R8Ps
 +SzG3s/m+hec5h+zBhqD5hR2FtcR9MHkRBUyOaAgNvHAFmmWnaDlinsVc6RcVEnHX1ES
 woIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068987; x=1796673787;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Klgd/1i1cPCLQ0k6uenFG2vE9Lmmljkk5nZiQiPO9zg=;
 b=xW653lVQxtIrX3E/VQZl516RD4OCvWjtQVxBioC1wfvll7ewcPqdH4iIzehDa58bYS
 VvrbGLa5DZBzioouIB9NQTuRwYMuB7GujR+Awpz2m5o7MO2Cjj2R15BBiberBBO2S0wq
 QjBG5GKHNvUJOyATJ4909papULd8O5ty2O5wxKPdX7PDFIDKOW50hLXOpuMpobHSfkPw
 D17wXxtXdzJAsCOo9yIZM7ZPVN25rBUT8Fdp7AOCXJ+8ExcjqljAL3BdGElXmyGntR1k
 6FtkTVp72pLXSwfjaL/vpXsm9EHtrJd9MeLrH9gbpR0fSTOu/RHizgKw6U/7Rsdd/iqG
 /K7w==
X-Forwarded-Encrypted: i=1;
 AL+hErFf5RiWzP1CdNwHSy77x0tYdDAYuzIcxvL8yUzxZPLNwZUDud02N1u/vFystDaSnYa06hJViDzZfg==@nongnu.org
X-Gm-Message-State: APuU4Z8cUCCk18XUUxY0p8R7HUKNCxq8B71wSR/Imhs0jdrIzkXlTdEp
 xd8xh/1jYDAwOXtkFIL3dIELD7Z0estZzthtFwTytGC1UPuR806jn1LC
X-Gm-Gg: AZFdTZczHDYXxi8WEaOenoFJHlPqB/zhqzhg8N9rQKMYXowaOPeoiMWCuBGNSdLwL1x
 vs3w+hRpoerZ7onrnu/QWTmkMqsbFHVgt4t9oOUpC/cczSoCDunM488y2vs2da7PD3IszEYJkUn
 sj4zbjRcXNfFXmmX5k7Ru1EiMS1Q5MI260CExu8LANkEzsa3Ng15FoMs/WsfRPiclsj4twh9e1i
 8a1hSoOY3dHNnuUU00NWLSERY4yuW5o1qwObdG+xrBOHfM5FQSuDIqRuQQidFWsK4eTehyVdK5u
 6CAYv0yfO9FN5ugjyJUAfVTE9sQ+Ajw3VZUH7WI2LvnMIgoYECG//xu5xHR237h2ff0KOtjFGV5
 HDd7id6YJS7npF21nSrax4alNuMtlVpfX80dPa4HXfYlngsYVUq8BU51X83chaULykMAWC4lCv/
 jTUpZZs8mVO0SovVmIKy08b9ubHmXC/1KJgA3iWhEO+7l0Nzhfxi6mTcAfA7TLrCoi/QBN8BH4E
 YK5jKVk7uIKxQOgfj7Lz/CpL4UAI7b27GNZTDvbvaB20F47I9FXxjXDxU9TJ82QOndrhVf6ju+N
 wiS4Tjl8vIArVN/Ko+RPbjv6E/3lHToXgiSL4WY8u1YGjTiQE9d62XPD1X24nm9Ywbpquauw2k3
 KLJrLTPVoEY50vnq/TqL6bx1PajbU9VE=
X-Received: by 2002:a17:902:e788:b0:2f0:6a92:721d with SMTP id
 d9443c01a7336-2f06a9273d7mr311015365ad.36.1796068986638; 
 Mon, 30 Nov 2026 12:03:06 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.03.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:03:05 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:52 +0000
Subject: [PATCH 10/11] hw/usb/imx-usb-phy: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-10-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x635.google.com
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
imx_usbphy_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/imx-usb-phy.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/usb/imx-usb-phy.c b/hw/usb/imx-usb-phy.c
index 2b2913c..5b28f14 100644
--- a/hw/usb/imx-usb-phy.c
+++ b/hw/usb/imx-usb-phy.c
@@ -34,9 +34,9 @@ static void imx_usbphy_softreset(IMXUSBPHYState *s)
     s->usbphy[USBPHY_CTRL] = 0xc0200000;
 }
 
-static void imx_usbphy_reset(DeviceState *dev)
+static void imx_usbphy_reset_hold(Object *obj, ResetType type)
 {
-    IMXUSBPHYState *s = IMX_USBPHY(dev);
+    IMXUSBPHYState *s = IMX_USBPHY(obj);
 
     s->usbphy[USBPHY_STATUS] = 0x00000000;
     s->usbphy[USBPHY_DEBUG] = 0x7f180000;
@@ -217,8 +217,9 @@ static void imx_usbphy_realize(DeviceState *dev, Error **errp)
 static void imx_usbphy_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx_usbphy_reset);
+    rc->phases.hold = imx_usbphy_reset_hold;
     dc->vmsd = &vmstate_imx_usbphy;
     dc->desc = "i.MX USB PHY Module";
     dc->realize = imx_usbphy_realize;

-- 
2.53.0


