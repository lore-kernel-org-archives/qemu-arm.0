Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92982606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VmC6UEYi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLd4-00025i-JP; Fri, 04 Dec 2026 00:14:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd2-00023e-CA
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:40 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd0-0007Jh-EI
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:40 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b09a83d12aso395687a91.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361277; x=1796966077; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DbbwFJEkOp7P4N6F9JWvIA0eYJsbiKfz4FZteoIF83Q=;
 b=VmC6UEYiAkdWPSgYeyB+Z4TH3UEkra4TShNCMY6uP/i59YSme5j57WzoWkN5QK2ril
 XwRgVipSaWfYQZxxE2LIy6wgbAsZJjMJ7KfwiDNWzSoAQK2Ep6An4z7SvJzP2Y8QRqUi
 GCNMoVQSfP5XZsSRog64T6UdIa2iUEeqY0d3/FxQQO/rs7a/JZzsxPD+kHGDu/pP2Jjs
 mjliJu7FkCwbISCpa7b365RYW0mQJRDvsyhPKG99OaGGVEGsidjCjnXiNUtKQS8Kr+E/
 OohzXLdHt4kpkWTW11t23IxYLIKiVLMQOjrXLbvkzYYS0gxrlOrCIF1Fkvn3o8itQOY9
 eweA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361277; x=1796966077;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DbbwFJEkOp7P4N6F9JWvIA0eYJsbiKfz4FZteoIF83Q=;
 b=SMUd2PX3NKDp7Foq+rxoN2OnoTFioHLRGIRslFM0/LWEwu4RlgNAGRtha2t5ZWKIq5
 uQnUAlze/pP7RoF5zRW2OhS7SFwgSTNAoNEAM+bpiWDOwgAcN57VmkKDV7Ik5OEu8jCV
 SnSdAakoyEzSrBa5yA4E0zDxb+buA8uE4qnFjqk0GlOiyO4b8njdECFrSEfYoOrgfJJN
 z5zVqgmIceN3Zene1b+xiJOwYsYE6PQsW4xiG0/MPo78wCqWYvTGC7DGoANxR7iwd2wL
 stok1TnnPrFVfukJ6dANF4ucth2AINczLtWrYQn8FGIS2rHX2fqOiQmeN8lAKRfDRPXs
 hxtw==
X-Forwarded-Encrypted: i=1;
 AL+hErEg8DAt468U4OMVYnG/uHfyei3qRMb5rVD9TFy/OcBhu+JU5D7/kBlGXtFou2DXGMGqziXi50SJJw==@nongnu.org
X-Gm-Message-State: APuU4Z98f/m1RWYbdAqogyIu7/Dv7PPYMV0GT9itTJ3pJByCNjFNK4ge
 jOKgCx3HezLBaenCqLh6dtFHfkAa8gAD7NazjbL8YyA1VZLjiqIAlP3v
X-Gm-Gg: AZFdTZf3OvU/fMRXwaWsq642ZIPKbFo2VDEISsEZKqqhFVicUsZap1pv8J8K8Sjmhl3
 v43OW4Bt/8IQjWQgTsipf819IsnWtm1a1yDQDxfwnQ66Ce820HBmvC/BLR0Xmn1Yrp85Qqe+26j
 +3CCLTGIZEumDxKrozGEWOiR4ncbgrPoMvJz0t9foFYx+iNDdNmGBSmktPHTmCBCSQE5PAtVF9o
 R+eLxUcnhH29Hvw7VfYLqmViG7aYqZNi7iB5KhCL1JrTPNzWl7VcZisCY3kn3z5kt/tv7HdOBPI
 5DJA/sNIOVpSk42ht1vbl4BUFbdu1d7LKNOKuv16CqzxgU6u0t8uxmbdtrpI9/k8EPP5l3pXMTH
 eYlP/B+qmKAJ2UFwhWXKrZ+BEIRIQ+k2egandVwVXvODjBrz3MKp0ywCOs/xEawkkphuNvB6aoJ
 gUm8CB/BEOMEStDT+QdDghYS7JE72Urm+d3KM2m+o+rjtSNz4lp8UVkoG6/S3b9u7IwHqaFcPcS
 a5zHzj+mBiVDirBvuhU63jMd9BpA+ng9wr3uqosSlKjnIjFCP3rX3NYmQ3uZEvSq8mGdNnDpngf
 tcmn6um+jcLvtn6laDHPzMmHqnnw4TLh38KLsfEeOn7f/RWqsEzMDqYSVDO89XUKERlXL0BgPoh
 drAbvBHuG03Od+aKhCDSuLwBNX0RcAHI=
X-Received: by 2002:a17:90b:4f42:b0:3b5:dd3e:91d4 with SMTP id
 98e67ed59e1d1-3b5e0656d0amr697450a91.30.1796361276681; 
 Thu, 03 Dec 2026 21:14:36 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:29 +0000
Subject: [PATCH 05/11] hw/misc/imx6ul_ccm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-5-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/imx6ul_ccm.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx6ul_ccm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx6ul_ccm.c b/hw/misc/imx6ul_ccm.c
index f12ba6ebe2..99c424860c 100644
--- a/hw/misc/imx6ul_ccm.c
+++ b/hw/misc/imx6ul_ccm.c
@@ -533,9 +533,9 @@ static uint32_t imx6ul_ccm_get_clock_frequency(IMXCCMState *dev, IMXClk clock)
     return freq;
 }
 
-static void imx6ul_ccm_reset(DeviceState *dev)
+static void imx6ul_ccm_hold_reset(Object *obj, ResetType type)
 {
-    IMX6ULCCMState *s = IMX6UL_CCM(dev);
+    IMX6ULCCMState *s = IMX6UL_CCM(obj);
 
     trace_ccm_entry();
 
@@ -907,9 +907,10 @@ static void imx6ul_ccm_init(Object *obj)
 static void imx6ul_ccm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     IMXCCMClass *ccm = IMX_CCM_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx6ul_ccm_reset);
+    rc->phases.hold = imx6ul_ccm_hold_reset;
     dc->vmsd = &vmstate_imx6ul_ccm;
     dc->desc = "i.MX6UL Clock Control Module";
 

-- 
2.53.0


