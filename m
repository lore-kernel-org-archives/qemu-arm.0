Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C7D606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:37:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZFNKAi3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr53-0000m3-TS; Wed, 02 Dec 2026 15:37:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4v-0000fJ-DC
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:26 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4n-0003f6-Ad
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:22 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b612fd74e1so4821500b3a.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243834; x=1796848634; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=40JW8FbEb1CDB7kntSu8OefvnANwqYy4arMWD9iRQ/o=;
 b=zZFNKAi3k4ty8WZQhRMO0UPiuFNZCKFnbTX8shkaZ0xQMn59A9D5ykeWRl81MueLO3
 TwJuMWL0irC4lmARK/Y0I12LLEJ88uw4N12LPQSWXb7q4rtHqYliMNOFN6HukkroehYG
 z6V9qrWzgLyNFvHLrFbTcgppUKYVGFWQMxNx2+lxb48KmRFG2aksANDqvoOUHnc56dwx
 dniDbfQbjlglH43VHDycmhKObB9sIWStTs2pyoDkzR81LvBXVa63mpLdrhjE2hzdrUig
 JdGRJnDYTRo/0vFgDPxnGmT1QRuHbhs1xW3ttf82xfIYCfxzcLHHlY0ETuit4LPj80PL
 8Qcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243834; x=1796848634;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=40JW8FbEb1CDB7kntSu8OefvnANwqYy4arMWD9iRQ/o=;
 b=StPHD4Syr6KG3M4jd/5wTXq/5wBAp8b883YtK9a4iUS5VlBBaZ+X+7vTHmmCnxVOgf
 QmPCpcohJ2Kc6n/KhrgFkP5ddbbF6H4HXGQygKjXm53rFQp04Vm55viVmBRFGgeW3KJI
 WbwrDh0lQdLrAlHymGJ65HxT3O8kk1njPj0WETCWJYcS4cGLOEK6k32QPCnbUheex4Le
 9pWQQIPKizyqj/t+jTOptgjtYl988Ndq9ICuMpNlNTFRLi8ajZLFz0dQjs0HR3hXPN7N
 z33ikgov3EMXGAhqT1Q5R6N4pygtm52qYj92Z6PwFtZi/Mz+4uZa9zzc92ysvnBQvkOo
 MxZA==
X-Forwarded-Encrypted: i=1;
 AL+hErEXdMewb2cD2H4bgt+eGqwjPWZMiE9iduK8fAgRQ7+uuZ5MtwFbvxYsd0u9aNnFhl63hvqdQjYTtg==@nongnu.org
X-Gm-Message-State: APuU4Z/kWeMKcD50mMaHHbG5MOa48PGMV1JVos+/Yv12myELEk08iNIm
 u1swcwOhK1DXMIlNmQ0cC9AKn46ZDWriZxoplIZzBL9Pm40XTuZO4552te+qN3ud
X-Gm-Gg: AZFdTZcCsDVJgr/R4CYs28+P0gBetmImCgrvjvbBjhQCRMI++ftf/T2E2cIqxVIniXj
 BlPLa23Kej+6SL+/6rjL4uE0TdZ4lTTzKRj8rcupySpwnF3F62fLrYiyGEOqGV27rVlLVRBMLPR
 nE51ARI/XLtx/SmXly1UxdzI81uJLHfoPDPp+y4QWYf4HpwTbWyT4oYcTUhP+K3svM6vyojQjlY
 wRB1s1GTsH5xcZjfxMKxkm+APKqWELRSpWoufEk94DxT9a5oRSQMb8kgRaDhzk6dDYxdIhSNQWF
 Q8Guk3JdfgEyHWM86VWhFHEi+iBNK+OcXjbwkzJy4omqCFnDNiWdh+9l57W7GOjnbf6LhlzU1af
 /nh0EZlEC+DeTnPit/qZlK/p/Z5ECo1fT4S4aq6E9BVUQOUJD35Op1Nb4TTUnqXMg1YsO/ois57
 LDbM3dTdPTvRUZF26Z8vRUFF/Kit4EdStQNkbLKYGNt3Z9MHtXOofXJpYKgiAm+k+/MNocAiVyQ
 5x5UeJqADDoVrjQjzElaN7ggWP2z1gUi7dzn7zNO+bwYHRmASfvuZUcRZNKrWm9T99mgRlOWZyg
 N7gxp+1zVMz7P/PamtTxGPpE9lbHpVfw3mdKQ+PFTuIW0fkUP2j1GMftl41uiYI3UyowOIX0iyb
 s/xoNNcPancAssvQ02gsaMi1u4+R/EhM=
X-Received: by 2002:a05:6a00:14d6:b0:89e:71df:d6d5 with SMTP id
 d2e1a72fcca58-8c87bcbdc8emr39276398b3a.10.1796243834244; 
 Wed, 02 Dec 2026 12:37:14 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:13 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:08 +0000
Subject: [PATCH 03/15] hw/display/exynos4210_fimd: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-3-5a38ea0f926c@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x436.google.com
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
exynos4210_fimd_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/exynos4210_fimd.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/exynos4210_fimd.c b/hw/display/exynos4210_fimd.c
index 6c062a28c0..3e0abbbfd1 100644
--- a/hw/display/exynos4210_fimd.c
+++ b/hw/display/exynos4210_fimd.c
@@ -1322,9 +1322,9 @@ static bool exynos4210_fimd_update(void *opaque)
     return true;
 }
 
-static void exynos4210_fimd_reset(DeviceState *d)
+static void exynos4210_fimd_reset_hold(Object *obj, ResetType type)
 {
-    Exynos4210fimdState *s = EXYNOS4210_FIMD(d);
+    Exynos4210fimdState *s = EXYNOS4210_FIMD(obj);
     unsigned w;
 
     DPRINT_TRACE("Display controller reset\n");
@@ -1940,9 +1940,10 @@ static void exynos4210_fimd_realize(DeviceState *dev, Error **errp)
 static void exynos4210_fimd_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &exynos4210_fimd_vmstate;
-    device_class_set_legacy_reset(dc, exynos4210_fimd_reset);
+    rc->phases.hold = exynos4210_fimd_reset_hold;
     dc->realize = exynos4210_fimd_realize;
     device_class_set_props(dc, exynos4210_fimd_properties);
 }

-- 
2.53.0


