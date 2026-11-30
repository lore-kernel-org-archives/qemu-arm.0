Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D59E606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ElaosVL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7aV-0002Xl-TJ; Mon, 30 Nov 2026 15:02:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aR-0002Tz-R2
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:02:57 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY7aP-0004sG-E0
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:02:55 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f0213202fdso56184615ad.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:02:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796068972; x=1796673772; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tOShzghcqn9sTh7MTbB9fb11HngW/ZbeJDa5kpGhScc=;
 b=0ElaosVLbOCeI4eDqb6QfgEUUE5XioPDC6jrWO25NLYpWdtnrjT0/fKCWd6cCvXQeA
 C9FovVIaxBocCNpnRGOabxJVwq+qXrSokr6CSSGubimXUMCa/BBM18cqs/mTQWECAUHb
 MYn2sxLhrq3L1TuxgOxzbUn/1tukuuvDmfduXdHdntcUCx6vUyL2LW7PeKbNYeu0WQO3
 DBi9PfNwpbwKoz8TP0SKp0LY05DZZeoGe3pSNZiljkNrnbrsNiAfvmfO9+g/4dmgVZ8f
 INjTEcrUMIkdHOfdCUUmlQtwTsdESgdXYvfzNBxqPjZNZtumAFR9zyidx3cKiXLZ+XpF
 wX5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796068972; x=1796673772;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tOShzghcqn9sTh7MTbB9fb11HngW/ZbeJDa5kpGhScc=;
 b=sniJrig8gNma5lMIiHu+WoF6CQUSwK78syLQSAFzXyVh3MdDI2pP0C4W/sqkmM9zB+
 8OQBMOKhqvUZnF2M7EEFp8Mt/RiLing+J1fFuk4zMvQZfdtyjMstiDmSFkPJjQt+1dFu
 BBfd1byt0YH6ci1XaV3tca9wl/94aoSqxxEZZQivzbJ9IprlM8X1VVN3dHwIIj+7UsdZ
 fjTCs8SasKnNcR1aB5WJXP3LgVOLYbETBhvi/Y4Huo1X05kl+wSlPxeXJmzqysnGCZF2
 N8EFtJOTK456+h+ep7KrEEuAItgAfavjAAfmKMlpIPYHF0rwk4smqCpYFaFnPH6ARsPr
 Z1nA==
X-Forwarded-Encrypted: i=1;
 AL+hErG4qw16+SKjaNtGRLQg1urYZBkrPlljk2c3ohIM1+kik22adOijA/AroGIoeDC+EXpuj6KXRqV9vw==@nongnu.org
X-Gm-Message-State: APuU4Z+hMfyuatJBfmqPJAvETpkK+reeDYXPiq4dm/jMcPb520At+uKm
 rD2ix/dGhY4MlCOZPE6yKlkSMQglbh5PJUanMPswQiaDF4pNFyVvPl7b
X-Gm-Gg: AZFdTZebbIxKG7VZbgQgGd8Hps3aUEriiH457oMXRRPvzfUsVGWEef/LAr1hoUz8VDB
 CgWo1o26doyND9pVtuPWcVP2ZfGcZcWRVOEFo18xir7SIe6+hwmysAENsag9Eg/Dr2az8UZFrRO
 fqgH3HEwmaOd2shAKpQqE8oHEtPD6xnqJJvz8QZYgNsbSLu1rK86lxKvMF4Z9BHjYr293vbV0jR
 ahfT1GKBAQE0ptu/0f6mhjuNYhVjPlJPwBcPDOpIohHsLsVEh0DbLuTWhgNtU2+gXPHyJ+/FTQo
 oKFN4NtX6oj6gWAFZq+IWOZ1ADmqRcWwmtc7Qv9ZKrxg8VX7i7vJr+vxi8WA+aOF8fBfRpstJTK
 X+4qy1EoK6Ddwq0d2VfqGgC3zLOPRYBAnwmV/huZ+ne0cOfhEqFWmtaNvZESQ3n+G6XFen0tQPw
 QF40hEPE7VNAJUPtzvVHK9PC++b3oJU1DfxBfv00xet+o+obeCGvMBfwS/eXVfBUvyL6j/Ld0G7
 tjnCIBplyhB//fpqxYLBIFQP+/04+PxFrZLwy94UPAcgnlEs0/O5KBX1SMaGYLDu0BGrYXL8wUg
 nVV3leE+QhYhapfe0gr0VRIRnqTykkXbK+FESU1qA12u3kWBhRZx7aaI6lf18eup9719XbjprHo
 bMJJUFOsIlVvypx84
X-Received: by 2002:a17:902:c942:b0:2ed:4456:fb2a with SMTP id
 d9443c01a7336-2f03f1bfa64mr337525795ad.36.1796068971869; 
 Mon, 30 Nov 2026 12:02:51 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f14fc8csm167112605ad.74.2026.11.30.12.02.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:02:50 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 20:02:43 +0000
Subject: [PATCH 01/11] hw/usb/hcd-dwc3: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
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
usb_dwc3_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/usb/hcd-dwc3.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/usb/hcd-dwc3.c b/hw/usb/hcd-dwc3.c
index 785732f..29328be 100644
--- a/hw/usb/hcd-dwc3.c
+++ b/hw/usb/hcd-dwc3.c
@@ -568,9 +568,9 @@ static const RegisterAccessInfo usb_dwc3_regs_info[] = {
     }
 };
 
-static void usb_dwc3_reset(DeviceState *dev)
+static void usb_dwc3_reset_hold(Object *obj, ResetType type)
 {
-    USBDWC3 *s = USB_DWC3(dev);
+    USBDWC3 *s = USB_DWC3(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -669,8 +669,9 @@ static const Property usb_dwc3_properties[] = {
 static void usb_dwc3_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, usb_dwc3_reset);
+    rc->phases.hold = usb_dwc3_reset_hold;
     dc->realize = usb_dwc3_realize;
     dc->vmsd = &vmstate_usb_dwc3;
     device_class_set_props(dc, usb_dwc3_properties);

-- 
2.53.0


