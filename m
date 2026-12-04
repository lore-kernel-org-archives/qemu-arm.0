Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DA4606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lNX7mLr9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLd1-00022M-0z; Fri, 04 Dec 2026 00:14:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLcz-00020m-8r
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:37 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLcw-0007IS-Tp
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:36 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8a07078200fso330452b3a.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361273; x=1796966073; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iZS/2n7So/BZ2woXKJlw2aSy6k+1s/n2agbkC7ZusOc=;
 b=lNX7mLr9RN/axIv+ya+ZSfR27Tr3pNDHhKWkHkZLnWg7bWLZpadodB03jq/ZDwkBLn
 seipbcbHq/XUrUGVfsS2ndbf5870VwHOpjqkFz7TbJd1gnx9K5hCUXBPfEdjpDx63xnF
 D53OxQsqrUdg49aOhvlHZByh7YiL+nM/KDjtHspnXpy4EFEVl9pS9+Rp6G+74MZiPT+D
 8RTXxdmZQyvgzxWd0xXQ7JM9VbHgsuro1K7yOp15sWy9e+5wz8lEtk/axaw7PkFLBSId
 AGDTxUiOHx4N9eAeO9H12G4brHIiYb+UIw1VFH73XrbEVMPX51MNEVo27TQgHwm27gyC
 VAxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361273; x=1796966073;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=iZS/2n7So/BZ2woXKJlw2aSy6k+1s/n2agbkC7ZusOc=;
 b=bGnoLwZKcMrAYFJb4nILntBDvUhhUyUEnuP+ixQTlsoJgmw48fl3t0uYbe+FjMgCv1
 Iu4BkxUgedHhJuN+gIdrmNxovashjQJj7gMU4O0ZIHhqjxRVqYPQZ/jSLvByKeTNVTlH
 3lzLaZq8qFMvuv2SpL4PjeMJ/7D+h1uJ3lyAUTsHQ987KHDLGEh6B7lwsY2X4cOVIFXx
 ZROdHvcF0FtyMB4PuVl3JkPaoXQfNeZ+Hgv8PX/5w+p29E9K6nz+L4ki17Uea8+hJ8rb
 VRt7qrM317N+iq4UJJ4LdbRWkBOPDbMvDPhvHNtV2OZE6QCRB6pKaMxF3nGVrdvvly4t
 ql1w==
X-Forwarded-Encrypted: i=1;
 AL+hErF9ahS4cub1YgFdnIqXFnRXP0FXPYLmG2EdtHxJ7kSw80DtdD+yHTZZ758FKagkG7PbLAhgDKrfVw==@nongnu.org
X-Gm-Message-State: APuU4Z+Xv6IM+rkj67iJ0CCpcMJRRubXm/6FsTtYEaRQPXvpwINZSqVZ
 IS9BgHL5gtmpLG0dwfzip1I8g6zvIKAtDcHFIVZ0Wif/MrGW79DOu7NI
X-Gm-Gg: AZFdTZfx4+SZ7Zl9WtmvPJPUIK4DR1LRP1sYFrp7gypIg8zTJ1x3WJx2DqfshjBsGR6
 W0QhwacKULgu1vN8QqpUoKyGX2d0Lo9xNBr1nkzbj5QWXcEtkNxuMAevhoYX0f2+uvvs+XVeV8b
 5UB07C8ttyvRo3E8HMZfAn/b8niAd6L/toUXoljWaSojIPOf2fbYiM5rljbCdn06f7vvAeocaeU
 Rl94sE3btmzthGXUOvXTgBh/dDSDHCZ+njggw22UZTdqweHfMZnY84976tEQctSkG9MaRMFTRpN
 PelSswWNScHXXeZDEjOv85atPSEb5qbcmUVZNOKJCfHbge63B8DfNP4+orZaWmcxP/M7bfAJVL4
 oEl0QbeRNvJ6C+lFTfcLEl4WMYVLqgFYqhY/afETvL3AIO+IoTGbRmYeYxvLMGKUJEPDldE0hHw
 EO1alBnXD4/urnogs4UMfcCix4O6/4ZhhJKesZjj35HPVKmesgoHGqOmj265TtCmfKPYnvRZjFr
 cPwgrckwTEzpmGTXwRNG0n5Pnl1UTzpE3DNmC4cPYsMnFpziT+753t7BunZOsjJXAtsrRXzuwUV
 7TtGXFku8YYv28GFwzUUy3XgPsQGpj2KZsQTjYQoh+7CPXbLS6JXcJbLE4FVezBdwkYtqqCisGT
 pKrXenARV9xxQjOG/RlOYIpuecbyfaUrUMKxLrOIVM2JWYIz9VKEk
X-Received: by 2002:a17:90b:274d:b0:3ac:7116:434a with SMTP id
 98e67ed59e1d1-3b5e06579bdmr785655a91.15.1796361273341; 
 Thu, 03 Dec 2026 21:14:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:25 +0000
Subject: [PATCH 01/11] hw/misc/imx25_ccm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-1-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x432.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/imx25_ccm.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx25_ccm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx25_ccm.c b/hw/misc/imx25_ccm.c
index 8fd2a329dd..3598fcfdb7 100644
--- a/hw/misc/imx25_ccm.c
+++ b/hw/misc/imx25_ccm.c
@@ -181,9 +181,9 @@ static uint32_t imx25_ccm_get_clock_frequency(IMXCCMState *dev, IMXClk clock)
     return freq;
 }
 
-static void imx25_ccm_reset(DeviceState *dev)
+static void imx25_ccm_hold_reset(Object *obj, ResetType type)
 {
-    IMX25CCMState *s = IMX25_CCM(dev);
+    IMX25CCMState *s = IMX25_CCM(obj);
 
     memset(s->reg, 0, IMX25_CCM_MAX_REG * sizeof(uint32_t));
     s->reg[IMX25_CCM_MPCTL_REG] = 0x800b2c01;
@@ -281,9 +281,10 @@ static void imx25_ccm_init(Object *obj)
 static void imx25_ccm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     IMXCCMClass *ccm = IMX_CCM_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx25_ccm_reset);
+    rc->phases.hold = imx25_ccm_hold_reset;
     dc->vmsd = &vmstate_imx25_ccm;
     dc->desc = "i.MX25 Clock Control Module";
 

-- 
2.53.0


