Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA4A606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QJcV/Ue4
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLX3-0004rw-Tt; Fri, 04 Dec 2026 00:08:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWV-0004hn-7i
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:55 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWO-0002HA-NZ
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:51 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cdba1bbde0bso252662a12.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360863; x=1796965663; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XbBvtM42XLYdjQRANRjM0/Vxo4i5zF7m4FBI79I21uI=;
 b=QJcV/Ue4uf6VzuovMhcePAlJeCo8Wbf1i0ZaNomGp3sVRKYAJ0bwGdd1BMA5P5YYLZ
 igGQYvV+X8OEV+MbJ2DR58duWwMo9v8VkdwMzFEC5euNmdVh88D2qpcGr9+a4kSvoPFn
 Wh7XR/4lDv/r0c4gPWGFCyq28qAIgRfYcjq0gABTP2OGgPaidN5UxAyNMd2EGShbNBGH
 cmlEfawNbSJFtCWZM2Pb20Lw9b8dYKpUQmDXVgQY5dAxMGxAdvsk9VGloVUSIQ00pm2U
 Psbuzs3pH0IRe9mdpwS73u1jWT7biQvYl/i/dMj1OppOeXV0eVNw2bCEoTriMIR9c9qg
 Ishw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360863; x=1796965663;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XbBvtM42XLYdjQRANRjM0/Vxo4i5zF7m4FBI79I21uI=;
 b=oAkOKQCMi8liWYdAgq3+K6WqVATYjr8NbuWGb+qPYrx/UCADngRYeIBmaOxKTXka3d
 y5y8Ogb3K9IuUzLtz9I5i5B7EnaYrGa6nR1esK5ZLqssmXSeps9aUihB7HUqetgFpGHr
 lLCVeYWkzGP6XHHKaz8Y4WQruvRcX8nv4TVN737zJfb3/Y08lz02KW4OdXK9spWPn4gO
 GbLdE3QOyI1i161A9Riz7OYmkqw9BOk4yWXufyDaCTd3+L8BKbKD+iJIleXjQ6umZXAM
 dJNeOljT6qWVYU5aMlTgrzIgxCrKhuyRuRPLjNh44CU/vEKI8PoC3Jyz0jlA535CPAdm
 H4ng==
X-Forwarded-Encrypted: i=1;
 AL+hErHebwsSQtmEYYXCBG8Ng0ke3l/T44iq7te/QzmxJTouXDui0I1AWbFMbhnHTrDseRzXaE2TgBHwRQ==@nongnu.org
X-Gm-Message-State: APuU4Z+qphYM0/0i39MDie4v1tL27Iy+WOZ+VafjSVJreWzyfPSZgPfY
 +f+xvZhRFzkkbSFWsQdFIKiOCWJ3oH2RzmAdOWe9SZGatLKnDkHreeQ3
X-Gm-Gg: AZFdTZffX4GVHUWYWZyg8FXLXqOuedCeKsL75LQWpVtniAGRAXfvtQpPdA0yZ+NFxTJ
 hHZIrVAi0fRtXzPWkpuI40uBEwV6ugtXFL8gJhx5nwRKKbyB4zlooxy7/EDj6oEOKYTr0U8GDfe
 hS84otOKcHjTPKIwYjIfzY0lnBeRK567FMbTBYtSwy51oTASKtRQ5MSt6LfbSc97tQJVpMcOz2Q
 ghNPK9Z9WzYSjO0yz+6BibxwB/+TbxlBX9+6hw0oxqbSHHEiYMDx4fN+Yf5Mmsi3AVDWO/tNpj1
 BlkQrj37reKmMLwaOmfuJKhKZj1Rjh2VpN9nNhplzy1cFA7tdue+d+6NQJmZsij5cTIJ1kcyJgI
 0PkzjHSf5v6/FJ45DGydweKusv0ZKl1tmWqtc89MEiZRhH0jGKE30Dz8t1at2SX31W0/wwS1WJv
 y8WCTbis9CLiTsdDX6d7YOUdzxu/4EMUvCCfno9Ysf9MOhfAASrRwFaRmpeDgkopOMDE8ek59h1
 EM4MC3FqY+durBMBUVck+i+bF2T2FYIN6GmlTANMd4MBXjPHyrMHx9eSYfI4LoNEoFTl7f9zI3k
 VGRY2nxgPvEaIcVwmG6DzM9MbJLbdTFWvZ3EJdDAFUDctNRshDEc0jxm8KYtN35fHxAZZMlA8IQ
 cSvYq+kc1XPISOxA4O05jnu5dLauNTAM=
X-Received: by 2002:a17:90b:3807:b0:3b5:32db:11b with SMTP id
 98e67ed59e1d1-3b5e0658b61mr800145a91.22.1796360863156; 
 Thu, 03 Dec 2026 21:07:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:38 +0000
Subject: [PATCH 13/13] hw/misc/tz-ppc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-13-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x529.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/tz-ppc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/tz-ppc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/tz-ppc.c b/hw/misc/tz-ppc.c
index 6f820430ee..6f40677160 100644
--- a/hw/misc/tz-ppc.c
+++ b/hw/misc/tz-ppc.c
@@ -214,9 +214,9 @@ static const MemoryRegionOps tz_ppc_dummy_ops = {
     .valid.accepts = tz_ppc_dummy_accepts,
 };
 
-static void tz_ppc_reset(DeviceState *dev)
+static void tz_ppc_hold_reset(Object *obj, ResetType type)
 {
-    TZPPC *s = TZ_PPC(dev);
+    TZPPC *s = TZ_PPC(obj);
 
     trace_tz_ppc_reset();
     s->cfg_sec_resp = false;
@@ -328,10 +328,11 @@ static const Property tz_ppc_properties[] = {
 static void tz_ppc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = tz_ppc_realize;
     dc->vmsd = &tz_ppc_vmstate;
-    device_class_set_legacy_reset(dc, tz_ppc_reset);
+    rc->phases.hold = tz_ppc_hold_reset;
     device_class_set_props(dc, tz_ppc_properties);
 }
 

-- 
2.53.0


