Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A1B606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZR3Zp04I
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYul1-0001be-53; Wed, 02 Dec 2026 19:33:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukR-0001Rw-6s
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:32 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukP-0004E3-Bp
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-ce104b9bc90so1082011a12.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 16:32:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257948; x=1796862748; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=aXPxoj6eerVY5Q6hjM+9t7BsvGxu3U0fHFFPfurCJFU=;
 b=ZR3Zp04IGuG0+Oq/nmipu/tMHaDTRpXciwvYbou+XI2A2+RTC3JoJlTXeFN05dKoHa
 u+mMKFNYq5N1qobduFApvPiCSHswbBZ/k3xiwSKptSqAAhZ/Kz34KhoXNnrkZEKtCcmJ
 c26+ycNGXWBFq5Mp0v+Pbc0fFnWwXzHikjJJ1ezmcnxugaLqZw9E8vdhSDnYLamiajhV
 5QyE52nx6w/w13V75/C2XkmUq3cF+kmC+EHn7B3YY0t15RYdGuCCQKJlSVpudHOuxdtw
 QWFDoYybXFt0/MythOGy/b0Iu9QKUvSRJpRH6Djq7XYDW4JpGIw92ULZjXt43P+I9kYY
 Pong==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257948; x=1796862748;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=aXPxoj6eerVY5Q6hjM+9t7BsvGxu3U0fHFFPfurCJFU=;
 b=HPysuXNOKAo+r54YtMnYtJwfCtQgvtp/Dn8FmHOdPTuXCBvUdgBDY44BK6xrThoS9k
 UQk5tA+WIhPt3Ou1TGRKw7zgwxsnq5roJh9cwmqaDj/fBlM0dN3UVrrfDZ4meTqTKbr2
 GTpCLxlCltJ1VDMXmyJb2LJ9jT3oOnQd1ZEOmS7n6j1hJxsdMF/vrswXXMPt5m6iusdh
 DK7jtw1tUSS68O6HCelEWmWoppdqOTVDWaXZuAb3jPSv29IRFpIiH6yJC6FWTtUnwX7J
 osWOl9fisPqpp4ZnEgAMmE0YlKiZFyiFg+tdiN1afFFnFppjGQI8uA1FZJM/jbyABLtj
 /nAA==
X-Forwarded-Encrypted: i=1;
 AL+hErF5fUab46wWpImRd8zoI8FGKxeXkb8R3z7mtCdkkk5TazBWv5Jbwz95yRgcd4+T2I4E9omSYOLFyg==@nongnu.org
X-Gm-Message-State: APuU4Z965kNZmkpmd9617Tdf/26Ob8zORJOqAYncQVdeYITf0MOp+wXe
 Sikc3BvIxowcfUFaVEhEqaHXHk4bQ25WCsSb88JuZFqRR4G++6N+UTpL
X-Gm-Gg: AZFdTZeZV/TdbItxGj7J56HnHE9SIFmETSoGXqPEJdW5HjSCP/aqgay1dWuZtJkhqHo
 AgPIMsT/Wz2DJ6ODH5s3y4U5KnFv8am3JWM8SrM8XPGzm6vuiC34Pyisrj32elB0y/30Pgk/H9X
 XEa0eJb+7uz+SF0mZ0DkEHf8S5E7aPjX5MopZPZ2XcPExp4X2maTqB4u6m4IxE0fUdB6cDN0ugp
 BFOv/6aCnkgfVAgDqfzl6ouU4Xup/+ffY8owPMqAg1mFtfJQOsMKq5L+yI6DMfHHULQi3zgBrCd
 4wkzT3Td3tHgUx85jv014wk7Ua2K2ESBT4s3llAY8Hcd1QVn4EZAqyrm4PGQGne/l1dWdrm/yke
 HrutH8SwguLjouL+UwHj/YenWq//cBdhHSS4ne3fFD2iURXZ8l2AS8KYgfbKny6xbY4yyTNIkRs
 XoIYQ9E/ff6ArvEmP2xgLy013gXCtfCIAPf8UojeEZRVgaemb02fRoNJ9NVlMXBHt5CzLuWhQ/0
 i7nffqHgugRi2f7XmwDrBidPW6IFd5R/ZVQuQI5J8UgrvtxRfyb+oBGWLU6+Lu2d88zZwGnCtVi
 URdRv3qbkC97hKBC6OpNuAioP5AtLpBuXZ3Am+vKU4yREZo66v2xSR0De2+SgUmJ10FioPfXpBN
 clk9JfnkVnLN+qiW6/FeFv1vwcCsWCOM=
X-Received: by 2002:a17:90b:380e:b0:3a6:e99b:bbdb with SMTP id
 98e67ed59e1d1-3b41c9493ccmr42534204a91.50.1796257947865; 
 Wed, 02 Dec 2026 16:32:27 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:11 +0000
Subject: [PATCH 7/8] hw/net/rtl8139: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-7-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x530.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
rtl8139_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/rtl8139.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/hw/net/rtl8139.c b/hw/net/rtl8139.c
index f3d1718921..7463d59f10 100644
--- a/hw/net/rtl8139.c
+++ b/hw/net/rtl8139.c
@@ -1217,9 +1217,9 @@ static void rtl8139_reset_phy(RTL8139State *s)
     s->CSCR = CSCR_F_LINK_100 | CSCR_HEART_BIT | CSCR_LD;
 }
 
-static void rtl8139_reset(DeviceState *d)
+static void rtl8139_reset_hold(Object *obj, ResetType type)
 {
-    RTL8139State *s = RTL8139(d);
+    RTL8139State *s = RTL8139(obj);
     int i;
 
     /* restore MAC address */
@@ -1363,7 +1363,7 @@ static void rtl8139_ChipCmd_write(RTL8139State *s, uint32_t val)
     if (val & CmdReset)
     {
         DPRINTF("ChipCmd reset\n");
-        rtl8139_reset(d);
+        device_cold_reset(d);
     }
     if (val & CmdRxEnb)
     {
@@ -1543,7 +1543,7 @@ static void rtl8139_Cfg9346_write(RTL8139State *s, uint32_t val)
     } else if (opmode == 0x40) {
         /* Reset.  */
         val = 0;
-        rtl8139_reset(d);
+        device_cold_reset(d);
     }
 
     s->Cfg9346 = val;
@@ -3451,6 +3451,7 @@ static const Property rtl8139_properties[] = {
 static void rtl8139_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     PCIDeviceClass *k = PCI_DEVICE_CLASS(klass);
 
     k->realize = pci_rtl8139_realize;
@@ -3460,7 +3461,7 @@ static void rtl8139_class_init(ObjectClass *klass, const void *data)
     k->device_id = PCI_DEVICE_ID_REALTEK_8139;
     k->revision = RTL8139_PCI_REVID; /* >=0x20 is for 8139C+ */
     k->class_id = PCI_CLASS_NETWORK_ETHERNET;
-    device_class_set_legacy_reset(dc, rtl8139_reset);
+    rc->phases.hold = rtl8139_reset_hold;
     dc->vmsd = &vmstate_rtl8139;
     device_class_set_props(dc, rtl8139_properties);
     set_bit(DEVICE_CATEGORY_NETWORK, dc->categories);

-- 
2.53.0


