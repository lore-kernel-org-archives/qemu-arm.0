Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5927B606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R0OMFt5f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7ag-0002ga-Ev; Mon, 30 Nov 2026 15:03:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7ae-0002eV-P7
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:08 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7ad-0004w2-3A
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:03:08 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso73882895ad.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:03:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068986; x=1796673786; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1JK18Wqj2hU1re+ehMrlgu49LWQ9/ytRGWf9dKuaBEo=;
 b=R0OMFt5fk2Bg4hPt5zO0TPB88y07JVdXZ6fnQXGPRtrurDtXTeRiLp33J2Zm1IPtWJ
 zQFmBCQjsnODoagncJfHhyGqbSX/4WUTpXCMiJQrS0itWbdlReZsFaRIoTjY6o+ZdTi4
 LUstqAwzEgGDxtpIZYK8BMTgEFlKMuBpsDxGiaKiXEeomGsG3d2LzB8qg3LKsjQvsT6m
 s8FNtDDaHfTxfQaZYAGW2LxNqCAxrErNP+HQ++4N0UqHi7xiGWWRYk0j3RiTb/YlKTUP
 MRd/BVH0TlUtODZMRPJiJumq7/1rpsWEOFk7sfZN/2q+a3bkWGvwrVhNPxTFMWUJDof6
 VWNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068986; x=1796673786;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1JK18Wqj2hU1re+ehMrlgu49LWQ9/ytRGWf9dKuaBEo=;
 b=X94JpONa0SD0Yu2nI4Q803YygVGVyWvxLlVTSRcZPto6U0isdGRMTSHyOXTI86/4hf
 u/VG3Hn2jgpYqwJjeSoNBpImXi9fidswqvQJ1g5GMi62C2f8DAvLNtn++fR0rCT8U9QN
 EWtYFNQSMe/qlMBfLzrCtkNQsG0bTp+8536ry++4Lp+sPaCAR93QMpWnSIKIWbc2rZvL
 F4BWX6eBuBEMIEKt4rxqJWosYgoQ9q7pE0acUjizqLBDKxxKQzzL4Ddh3IAli0zPek30
 FN/d85qveZ6atS1loflJorz1VFgA/xIyR4WraOIBKCscSRc42VKLHHl/WEpnYmy4cVxC
 zRgw==
X-Forwarded-Encrypted: i=1;
 AL+hErGJY0agLQvvLZU9P+lslOXoWZIbEETxeAH0vwOCi8Yuwp+hq9LGiL2oBFgBz3sDGUFraPnWf8uIrQ==@nongnu.org
X-Gm-Message-State: APuU4Z/f8v4+PopV7D6pTF1nVyKUdOGtU9Y3yqvm4UXd4UDJObMnwVOg
 2OVfiIDVC2VxKXJhWyI00X6AhN6EopTvDhAZvZV2Mt9BGxdwD0J2Nc3Z
X-Gm-Gg: AZFdTZc6dgmicrLt/WkhnUkkI98Tp7Bq6ILbzopj0MqOXqBcT9G3nDKQUXLoiFzDP/r
 wdwTKb6rZhtSFzNDMb30xvrZE8U9ecAZYFWqZlDtsul8o60sT+7j8FfFkF+JDnMM0v4eIsbkQFb
 bqUA34lB7kSvpgM9OUqVDvdtWLbrSM22HtQaah6zUbUVc3mgT2Y2k/gYF5JeP47PjqdN8y1qvRg
 DsMW47b7pXOIdG/UJjNePr9mzT1MMkCY6uxI9o7Duh5nZTNuM8Iu+P8cMv+DMTWTjvXk9Ix9DBG
 xIQYLqj65mCgmAVnoMrlydED7CTdKiST0d5afFnJM5xQi/1vcFC4LAUEWBcRSJRqMnCaMJaQKqi
 IqdiZnnC37nfpKEQToY8wzvjWQe0kRHm5FbtvBX++VlT6jc6GYDeUjoT/YOifK9ehKd22QT2FjK
 n5NKX1x2V7Nr9eq7NZ4C65j4/vKK3fNkOo8toz+2dGcXa2MTAQSYxtUpI46pxO92dOdQmVOYGZH
 DZ/Mezjh9bo16KesQzhO/A8XjSU83wRsFgPEr87EqSQoF0ShySIM4bXwclQggncyU9/kcR/spUF
 EpF7BhdPt4O9kUaywztI6HLqCumEshdXad/USjGMkk+d+qrIAQ2QKQJiivNgPxiVbTy6xmdF8OK
 z/Gz0QXdvNeSfjttpUav6nJ5DyhJs2Qs=
X-Received: by 2002:a17:902:dad0:b0:2ea:1e40:624 with SMTP id
 d9443c01a7336-2f03f1b80f8mr281053285ad.17.1796068985470; 
 Mon, 30 Nov 2026 12:03:05 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.03.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:03:04 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:51 +0000
Subject: [PATCH 09/11] hw/usb/hcd-xhci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-9-2ee503f50c8a@gmail.com>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Helge Deller <deller@gmx.de>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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

Extract the core reset logic into an xhci_reset() helper for internal
USBCMD_HCRST resets, and replace the transitional
device_class_set_legacy_reset() wrapper with the ResettableClass
interface by implementing the hold phase in xhci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-xhci.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/hw/usb/hcd-xhci.c b/hw/usb/hcd-xhci.c
index aac7f67..3d70f42 100644
--- a/hw/usb/hcd-xhci.c
+++ b/hw/usb/hcd-xhci.c
@@ -2716,9 +2716,8 @@ static void xhci_port_reset(XHCIPort *port, bool warm_reset)
     xhci_port_notify(port, PORTSC_PRC);
 }
 
-static void xhci_reset(DeviceState *dev)
+static void xhci_reset(XHCIState *xhci)
 {
-    XHCIState *xhci = XHCI(dev);
     int i;
 
     trace_usb_xhci_reset();
@@ -3005,7 +3004,7 @@ static void xhci_oper_write(void *ptr, hwaddr reg,
         xhci->usbcmd = val & 0xc0f;
         xhci_mfwrap_update(xhci);
         if (val & USBCMD_HCRST) {
-            xhci_reset(DEVICE(xhci));
+            xhci_reset(xhci);
         }
         xhci_intr_update(xhci, 0);
         break;
@@ -3702,13 +3701,19 @@ static const Property xhci_properties[] = {
                      DeviceState *),
 };
 
+static void xhci_reset_hold(Object *obj, ResetType type)
+{
+    xhci_reset(XHCI(obj));
+}
+
 static void xhci_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = usb_xhci_realize;
     dc->unrealize = usb_xhci_unrealize;
-    device_class_set_legacy_reset(dc, xhci_reset);
+    rc->phases.hold = xhci_reset_hold;
     device_class_set_props(dc, xhci_properties);
     dc->user_creatable = false;
 }

-- 
2.53.0


