Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9218D606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gU5YV1gc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLd3-00024K-GS; Fri, 04 Dec 2026 00:14:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd1-00022Z-6G
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:39 -0500
Received: from mail-pg1-x536.google.com ([2607:f8b0:4864:20::536])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLcz-0007JA-Do
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:38 -0500
Received: by mail-pg1-x536.google.com with SMTP id
 41be03b00d2f7-ccca948203aso352936a12.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361276; x=1796966076; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ki4EfKbjAPA8o1TQZ2/96lQS9lYkNSWHYGN8Fpa85Ws=;
 b=gU5YV1gcD5DMttYVz6DEGUVyGHF+jLCDnpxQhAYNbX5firxGHdkfkvp6kBZYA1H7qc
 xB/fokcYzRp7DhWv5gyA4WWtHvhx/D5WptpbxG6HXANeDCh+GQLDUW7vfqMv1uExoqA+
 fCWihI73OM4xICf9vqRCsOUmbmadOOcH34zfX7eVOddBHZAFIgnrRqAE0olsqBBfwZcI
 37YFc2hnO3ntIGMYUU3FUFlARkvd9nACq+h9hEyES+0/UalJZSXhoSz2nxnWrby1WFCX
 ul4DHB8asEqLUQNR6OihnRzpYB4ukI7Y94whqYoc9+vPtuC9ZcmUA/99ROtNtVko80nJ
 +2jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361276; x=1796966076;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ki4EfKbjAPA8o1TQZ2/96lQS9lYkNSWHYGN8Fpa85Ws=;
 b=ndy7CG0ekb2yOocH39/ErRdEvxPM55vn1gbeozhKFnL5whwqpcXjHIGaf5zW54CgLd
 KMFaiz94JSh/FNaoH63S7HNxYZhCxydMRPwUoTAY0KociSSV0WcS0tXRqDW7jDN9obgv
 yYn431sCthBCwiHx5VUZOMfdOf6BrLSk1sYWXJc7dy8tQODaXoY1iz25jWac1UNSpqFy
 Siv8qc8QCVjxEh7tB+of0JEoarfwzJZnQPGBC7LCKliI/TprE8HRdwE8sFa0E8STb9uP
 76UDSZLtVNk5kJ56/4TrAk9cU1npot0PdG4k4dqSjFu08YcwLnWGd4jFWwm+XOZzcGTu
 zogw==
X-Forwarded-Encrypted: i=1;
 AL+hErFvIYtr+zt6rhwj/HjhN1FNn2PZ+jaVTu/aSatJa0wCRg0pk4djN4aRZVrWFXFWL6/tDMQJlP09UA==@nongnu.org
X-Gm-Message-State: APuU4Z+If3lSzd6rh/5u1IOjSNZAzjIH0X+Rvkl4iz2NzBROkjT9aM+s
 /4ukeFE16CPU4dALv+V4mQ/MhZm/Ql+NYGvyNHla98jG2lwe0kFxd8cV
X-Gm-Gg: AZFdTZcN5CKn4bPtqz4F2N2FQMoAqP9P3VMoPXIAXGcIwHJAbVdd8NpcB60ABEWs5UK
 A5hRFz/rF6XYyZNZqNCqoICLTqEaP47SE62Zfj26VOgQ+And8D0EQO3owyBdlS7mk24HmAxV0pH
 0gk/42HIJEtEexD6bk70oYjiSlBOQwmfyVjAmk660k4RZSJ7laTwWiYx8qy751pEZ6tx+3oC6qx
 vMSdh5bKcJ1PPR1OGut794TLSDA9FdDRWLoe5Jg80fUoVWie8IU2jV9gpHGYwmGGouvYEaK4r4F
 +yWK6tEo5rqarF/3aNl0iocAnfVdbiF1Uz1W8CbjoU+MrubO2qli8tauK5Mg1iE071tgYS0e6ot
 5kQ+qEUkRd1zKo9SoOpgwyBSfBNdssz1BCYROks2qmaP/bmJGGx46K5g/U4mGJf5PMVRnBzCmwa
 Wl9CfqGxiwbhG6NIQ2pTGFwVulllCZkRyvF3S6qkE/dd7E8wZQbKLh3HLZasP2Ls6G9rvhG300K
 4Ec0y9W3OTrpBBHmYssTfrBZSBHhp/M7Ue9rnQt5f3mn3qnCsXWVrFUmoj7P8A/LL35pxfTaRbr
 BWzwrpWurEDvbOzSixnNKDiwefr2LQWVRGvH56mzUDAedK0klVD0l1C/44cprd0nPrwh+Qxewc6
 o1DL4WBwaSvaYbxk/FieKD/Mlh5cn/PA=
X-Received: by 2002:a17:90b:134f:b0:3b4:2eb:d9cf with SMTP id
 98e67ed59e1d1-3b5e063da1emr742520a91.19.1796361275859; 
 Thu, 03 Dec 2026 21:14:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:35 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:28 +0000
Subject: [PATCH 04/11] hw/misc/imx6_src: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-4-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::536;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x536.google.com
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

Convert hw/misc/imx6_src.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx6_src.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx6_src.c b/hw/misc/imx6_src.c
index 5bc1318f9d..f2665d4c02 100644
--- a/hw/misc/imx6_src.c
+++ b/hw/misc/imx6_src.c
@@ -72,9 +72,9 @@ static const VMStateDescription vmstate_imx6_src = {
     },
 };
 
-static void imx6_src_reset(DeviceState *dev)
+static void imx6_src_hold_reset(Object *obj, ResetType type)
 {
-    IMX6SRCState *s = IMX6_SRC(dev);
+    IMX6SRCState *s = IMX6_SRC(obj);
 
     trace_imx6_src_reset();
 
@@ -276,9 +276,10 @@ static void imx6_src_realize(DeviceState *dev, Error **errp)
 static void imx6_src_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx6_src_realize;
-    device_class_set_legacy_reset(dc, imx6_src_reset);
+    rc->phases.hold = imx6_src_hold_reset;
     dc->vmsd = &vmstate_imx6_src;
     dc->desc = "i.MX6 System Reset Controller";
 }

-- 
2.53.0


