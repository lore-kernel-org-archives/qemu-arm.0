Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B73606A32D
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPF1ercj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyZc-0006nb-Kh; Wed, 02 Dec 2026 23:37:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyZY-0006mH-RM
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:37:33 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyZX-0003gU-8P
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:37:32 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f02b9c1f6fso3946895ad.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:37:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272650; x=1796877450; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7+sb4Q4nn7yPiFvOoR0r6pTZSzizQSCA4p5ATDV4BKA=;
 b=MPF1ercjcg22ZfXcZ6YtHuorJXZz8rQsA/iGVR+fAms6MQyr/u1BdGnXd7yMzMs8Tz
 jB+aNnrn0THlhoCtY48ZxFP2OAciwyyULAjWGy7proEnYRsUUmFoLWUrlJ/19dNqCfyX
 TTzzPna7zPV30H2FIQoXBvwpFAD9nchCFNTMXFMmW5r5Ohq4GXo87vKElRXTCscfhg+v
 EzpM4skS1M+7DKbMij9eSxKFYRVF3CZcGFivrkfjOSTimIWigyK2/lTud/VJzwrJ1uNA
 gDpI+QCXzpfgDharkFg8lPQCAai8tOao89nMZ4WU3sjBR9Y36FLzEUFdqDZ3jr0UbzE8
 lzSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272650; x=1796877450;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7+sb4Q4nn7yPiFvOoR0r6pTZSzizQSCA4p5ATDV4BKA=;
 b=xVnJV2IoI50TYu6ZKQ42nKsR5GviQS7QwL3X9I7Lng/ekS6qiQoQiCEf2WDrnNF/v5
 qML6I5VFpOI3H0ocvhVUsvlZPkLwblHZ1IqR2O6nq6E2CEnmsKIZMKRUyO9nIRi1Dd4f
 0IdbWkNHd9WPxbGRS68bqM7yMjGpf1dFOCBTLSQZ7tkueqx51spGsL28hnJ86Zr8YqA/
 2hKCJo0m5ZxuGoIYdSMkp747um1SOPau6r2ws71p4FIFsZ7Wm95U/oPBpC9ikWlc30Q5
 FOTV51PkZOCUORixgt7PLx0hbTQ0j1h3DkheXUpKH3PIwIwkr2Aw91u5fC2DX3LrURGJ
 HuXw==
X-Forwarded-Encrypted: i=1;
 AL+hErH/s+sXonuWK7aFN71QcXpNsYAoeKV9ktoLefVGCXCE7nkvmwpQw39a9qJjOfOKrvKHqZvBbRFgQw==@nongnu.org
X-Gm-Message-State: APuU4Z+sbHmIlC4KFej4uWSxHHS8Dg2ZjDaJbSKeS8XWRyx/sjXGfVzB
 wu/2ls8SX5fdV6DE933lDW8FZX6PF1DXtx1lI3SUo9SVz3QM5m1Lgv93
X-Gm-Gg: AZFdTZdx8+3bc2HIn/G6ZN2Bpats8Colu0fqOrsLQO9j9MZWwZDnyto/iBBNphIkmLo
 ynCMTklnN4RR/l/d7dFIxISOpKOeIQWrnGQ5Dlv792JJd9K5/IF3Ky1+sCiSkg/7YpZoXCEOqt5
 btoOgIcFgH7rTyDy2M1ypXsXGx80PvGMkQ/gtPG4ECHLXS2KFKqZHGl0QNSFlWTlFX/0zhBCVho
 wFjl5U7A+vU3VGa9whKyFeLCyRpR5dk7s91obUjAzYYfa6qsuYAts31n9rX47d8BInaTsjIeuXK
 aBBhTTDP1rdGom0+xSx2+uvBIM5ByGltY48hdrZ7b+Llb1+7KXMSa6XNbJaByTZOFqTFjVUvpaa
 e+qJw3EA2S/MwbjuJZ5e+O2TxdJn1mWLHgpZfzUpCTS8UJeQ1u7HsUVfz/ZImf7xmOYUDROAQaE
 WWICuQOHXE48AFnXutWjcX+sHa1RatHLM0t6TcqIQTHlGDHHERmD9KsLYDOqUUoSWxXVvrg5rSN
 ZrhGRTK5MeOwtnHPDQAa7+C26yKfC7+7o4EBoMF+h2WzlWsmnXawX/PKKLiOVt+Jm4/X7lLL96d
 jTErzQcSZh3D0C9/xI+JudqBLB56oJwaHdpkhp6s1WNyL+MbDun/oxOLlowbS3XsIse5F1kmfej
 0Txu/mWplv993vXZoyZUWyRF6lwzv8Zjtimc+dWbmpor0Sr22g0+H
X-Received: by 2002:a17:903:144b:b0:2dd:c100:2521 with SMTP id
 d9443c01a7336-2f197114086mr6269315ad.42.1796272649829; 
 Wed, 02 Dec 2026 20:37:29 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f1276c5sm221629735ad.67.2026.12.02.20.37.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:37:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:37:27 +0000
Subject: [PATCH 2/2] hw/timer/imx_gpt: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-imx-v1-2-c786c111f364@gmail.com>
References: <20261203-reset-timer-imx-v1-0-c786c111f364@gmail.com>
In-Reply-To: <20261203-reset-timer-imx-v1-0-c786c111f364@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62a.google.com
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

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/imx_gpt.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/imx_gpt.c b/hw/timer/imx_gpt.c
index 22fc8203bf..99763b20a2 100644
--- a/hw/timer/imx_gpt.c
+++ b/hw/timer/imx_gpt.c
@@ -386,9 +386,9 @@ static void imx_gpt_soft_reset(DeviceState *dev)
     imx_gpt_reset_common(s, true);
 }
 
-static void imx_gpt_reset(DeviceState *dev)
+static void imx_gpt_hold_reset(Object *obj, ResetType type)
 {
-    IMXGPTState *s = IMX_GPT(dev);
+    IMXGPTState *s = IMX_GPT(obj);
     imx_gpt_reset_common(s, false);
 }
 
@@ -546,9 +546,10 @@ static const Property imx_timer_gpt_properties[] = {
 static void imx_gpt_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_gpt_realize;
-    device_class_set_legacy_reset(dc, imx_gpt_reset);
+    rc->phases.hold = imx_gpt_hold_reset;
     device_class_set_props(dc, imx_timer_gpt_properties);
     dc->vmsd = &vmstate_imx_timer_gpt;
     dc->desc = "i.MX general timer";

-- 
2.53.0


