Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B224606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=THqck5m1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLd6-00026i-Dj; Fri, 04 Dec 2026 00:14:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd4-00024y-3t
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:42 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd2-0007L6-FS
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:41 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f02ee04378so6112965ad.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361279; x=1796966079; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3M4AIvGCl7Co8imp7eJApTKXxhoiyrirV2U0UpmzWJw=;
 b=THqck5m1AnmJjgR7aR0X2o05iHOxlGVv8ngUs4V4uubTFjLN0elo77NqrnjGDs8wOI
 B3/nQA21f1JOIlp3h1phSyoA+DK3WUsVu9dNDOU+LztLfHhH/mv9rratTcj4mAfPEl9M
 cj4qnRf9+oP9UvSBnc6thgrCKSxMcDXsVw2Te9vw+9kgCldLSWap5hoqaKN1z/AA0MEG
 I/b0VY09RJi2s+of01G8YRie5bG3ImhNmvhTEBL2NXm/gMMwcR8YoXVhOfBOTakfZWgZ
 1qA4YOd1Hyu5rLr9eNhnrCBsVUIc5EZ8/W9gcDD5VsWYzRjYljASUISaIhChnPk3lcC5
 GQYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361279; x=1796966079;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3M4AIvGCl7Co8imp7eJApTKXxhoiyrirV2U0UpmzWJw=;
 b=14bcakXDFv+6Ox04SLy9UxaOnGBeZnS7FOG5XF0OK+cKfwmZHGxjjsUrojThfFioMK
 bqjhEnnZhz855kTcAoiZFc67SZ+Wd6VKDgNln7iMsQHw+GmQNeYBAez03I7o9ihoyLfl
 aKO1Rx8uVaQb3X9EIVVg88ooj/PTYAzW4iutaQOZVTJYkJ3vwFygewFQ6HS99AJYfwbd
 RmLleoZzGGaI8g1iydZ4C6IT5x17P/AB4/vx21p1248ZK5d2YSIQqolkH3sxoALS0nm5
 splaHVyYLH3CurupKgbpAi/9rIO3MvWQMs44Wd7xN3hlXRkGc1AL2by9VGLIJIb9YqSA
 nQUw==
X-Forwarded-Encrypted: i=1;
 AL+hErF9xp77xfwubTCf7CwHHimZQt0iUBszdJZXq/2uOypDcExGCPNa6mmnjYyE3oIfaCOJEZxro1M1XA==@nongnu.org
X-Gm-Message-State: APuU4Z+us95a6kqjqDX5cnDDfM3vsdSaYk8tQl47eDuXm9d9f4IsdZgG
 zVTr2WEI3is0eU0ZT2Um+OixBuNZsivgVSvGXgBwz5lNy3ywuC9/mNCJ
X-Gm-Gg: AZFdTZdt4eIruaL4ywfb55WRIsXBI0n9pYNOpXj88vHk68ziWFfch2+JBg5n2UADgBu
 JAoQfRhc17qPy6XU7KPgBp6vIKwDookPq0NkxQFqjNoZgUlePhHUYZ2vkZ1sxnbyBwtjkf5Bf8q
 UPFZaYsuSiQYf7xNqYzZch/bgBWAOCmqIv/GXC1BV/NmIMVYfkR/+CUyiwdt8iSy697mWkuGqaM
 vjTzWxeqvVIgrlDKrWssuOm9KV/fvnXGrzkfz9YG0owDb4qh0ftw5uC2pnqOHQikAS8u1nqrvOo
 DAQvfokTTUGqx8vpdjDECq0i9pAoKtoDdAWml+qQcE86cz1XL/CfEm8D7piMdVdPXAqT+X82E+F
 xwT6dPNuT/7RZ2qfSx+kZ5/EX+7WDzgfFmXotYRyNoeM5Kd3BPeBGy80aLUKzu4ES8CND04RyeR
 HeiCgwYnA0oEgFLGnUl1JV+6Mzrff5XqbZsMi2uwRguPdYiGiHUkiP/nFJ7Yt5KUsCadpMS+7Iv
 QqaS+nLfn4fJFHBaG1BgBMpgVpCgkhuRaubTwAAHpkVdxOirhbdZ92VsZfx3dN1jcbx+qWE40lM
 eCW9llzw/vKoJM+kbBJjjHSZuD93RhQffVFG+4qJKsCwkDHs0cKFI5zAPn7SI7on7FpoFbDUoUV
 rDjzwOU5nBEsryuy9WBBpVQ3z8V+V4G4=
X-Received: by 2002:a17:90b:3808:b0:3ac:450b:164c with SMTP id
 98e67ed59e1d1-3b5e069f124mr757468a91.47.1796361279052; 
 Thu, 03 Dec 2026 21:14:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:38 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:32 +0000
Subject: [PATCH 08/11] hw/misc/imx7_src: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-8-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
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

Convert hw/misc/imx7_src.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx7_src.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx7_src.c b/hw/misc/imx7_src.c
index 4a59e347c5..3aa730e31f 100644
--- a/hw/misc/imx7_src.c
+++ b/hw/misc/imx7_src.c
@@ -90,9 +90,9 @@ static const VMStateDescription vmstate_imx7_src = {
     },
 };
 
-static void imx7_src_reset(DeviceState *dev)
+static void imx7_src_hold_reset(Object *obj, ResetType type)
 {
-    IMX7SRCState *s = IMX7_SRC(dev);
+    IMX7SRCState *s = IMX7_SRC(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
 
@@ -254,9 +254,10 @@ static void imx7_src_realize(DeviceState *dev, Error **errp)
 static void imx7_src_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx7_src_realize;
-    device_class_set_legacy_reset(dc, imx7_src_reset);
+    rc->phases.hold = imx7_src_hold_reset;
     dc->vmsd = &vmstate_imx7_src;
     dc->desc = "i.MX6 System Reset Controller";
 }

-- 
2.53.0


