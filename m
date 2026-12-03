Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFE9606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:38:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u0CLvO56
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyZd-0006nu-Lr; Wed, 02 Dec 2026 23:37:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyZY-0006mC-CC
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:37:32 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyZW-0003Ym-5G
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:37:32 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f04e3bf46dso104322305ad.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:37:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796272648; x=1796877448; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2JGSs7GGqrYQ1SSQu+t9aVkgf3ruYuJNbvhjbPxvfEY=;
 b=u0CLvO56TkekgA478T8vQ7x1EDfTubGkKBohRKYuMJIIEUm55yRpf/SiH+KFrXrehH
 PpPfbVA48ePsdBraEd9vctqZZwTNmqFb4SX9BdRD6vVe/v/PJxV57DKpniNVpbVndBHk
 J+0O4C5N3k1L/qkmGbGnZ5YT/zW32vRAzSDYW1bJZZHg5kwmnvxtWR9WwsvXUlXYcC1a
 6errqwPbaX314eIGOTDZDPAfBROpf9kh5ULJmBCdTxs2u88UF9oLKdCJNQ3ON08uinYs
 WXUEH7NljUylxo75RNRE0FyqCtt49xRCIi5Rvfcti3tE7x3Uj+3DZBTDNcHzFm2qKIaa
 Shcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796272648; x=1796877448;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=2JGSs7GGqrYQ1SSQu+t9aVkgf3ruYuJNbvhjbPxvfEY=;
 b=A2NfnjFT8lNE9h+vTLdYZQjMJHfK9y9JTKX3jXtMy8/lA8/mqhDibiXkfHma8eI85y
 XXBnisoYzIVSFXLlygmhVH8aV4KShTmlBrKiC4P0w6tXlOlDRftTgfXNaAQ97aoVer1V
 5zVRjhGBOUF79wFlwaiJJKjUW0dCJVxTDMLeW8Wmv16kjlFiq/dtNvg3uSIwTO3tYCA5
 XvTTnlvDQ6AfpfvZnoogrixGvPC6C7QgwHAAVH9CEw+O4lQXb2h1eawrFmXTxnHykBmk
 EO8Fl6yz171m4jEbEHNByxPqKEcgrGaf386OvXMnX0j7WyFanh5l5x+vnlkH74pdmWxL
 T+XA==
X-Forwarded-Encrypted: i=1;
 AL+hErHNC+Qxs7bgsxXhgvW0QzbB3JpmkRzHCLN0mkQMATJF4fYmE6NrkcqlcN+8+c2gb6wQBkFuGKmA6Q==@nongnu.org
X-Gm-Message-State: APuU4Z+tRyZO3/oKHK1cJS+dfcj4oo68u6W0j+Ymgn0hi+QU6ZSdzM8O
 pcCX3m9/TOle5VNB4XZNPixgs0bewUKMgJSrLh/jJi6h1kDKcIEGTYL0
X-Gm-Gg: AZFdTZeIWJKqUDYcVSnQsgpt86USo9PG0A9iFfqqTQDUZVNtOTLOcj+EvKg6ROGGM9w
 vw84TXkHJVsettw5sAyadTnaOw4brZBEIHLp7CirGYqtgNbvGDwqaJBzxQOp4t2XdzjArCClBB2
 qROULGplbObh0lSpYr2BjcsvM2Q4JJNpywZN3JW5WuwYI9phUZOn53yzL6Hp+DvFZDalRjOO8Mu
 mUuCId+UoeK+VQz4X0fi2CM3cq53JVX1e2GtvfOjJZtI2FKXaEP/CCtZ4os9uEPXsA0hJCJHBer
 qhXKh4u65tZnORKHB3qu4TIIiihMn0VpInthqPt8YDpGM9SK4giSd/Xf1tgOkngp7lK8Mm7nLIh
 wfXHQsV37Xt6GFT0HVu4wsPTs6dJyWVlfz1Gliv3NZ+sfY/qPW/UN22RN7VHOUZoF0gklmS6l0b
 B+Xd8y+6yzpUjeClwfnQgVkPmcToRm3zBpMFYfCfvcumnW2iI19IAx1C29m6Bn9LYMMxRBPN8ag
 WoSv9N+lY2AAXpReu9n/ZC8r+EVEAnxaK6Ozg3HSOmeilzO//G7usenNa0yDgBu6WmHQFQrnCcm
 ysHjkeWkAKkQUVTw+w2sL5muw8l3cq2hsC/y01kH5AB5HsR9FVUeV5LiLVGH9txZlgPAR/rAFr6
 in4prCzbe4+Ip/E43GLaBnJGONUoLLoc=
X-Received: by 2002:a17:903:4b03:b0:2ed:ebc:460f with SMTP id
 d9443c01a7336-2f03f2118f0mr451104395ad.33.1796272648434; 
 Wed, 02 Dec 2026 20:37:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03f1276c5sm221629735ad.67.2026.12.02.20.37.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:37:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:37:26 +0000
Subject: [PATCH 1/2] hw/timer/imx_epit: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-imx-v1-1-c786c111f364@gmail.com>
References: <20261203-reset-timer-imx-v1-0-c786c111f364@gmail.com>
In-Reply-To: <20261203-reset-timer-imx-v1-0-c786c111f364@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62b.google.com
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

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/imx_epit.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/imx_epit.c b/hw/timer/imx_epit.c
index e1050b51d8..ee7a012172 100644
--- a/hw/timer/imx_epit.c
+++ b/hw/timer/imx_epit.c
@@ -414,9 +414,9 @@ static void imx_epit_realize(DeviceState *dev, Error **errp)
     s->timer_cmp = ptimer_init(imx_epit_cmp, s, PTIMER_POLICY_LEGACY);
 }
 
-static void imx_epit_dev_reset(DeviceState *dev)
+static void imx_epit_hold_reset(Object *obj, ResetType type)
 {
-    IMXEPITState *s = IMX_EPIT(dev);
+    IMXEPITState *s = IMX_EPIT(obj);
     imx_epit_reset(s, true);
 }
 
@@ -428,9 +428,10 @@ static const Property imx_timer_epit_properties[] = {
 static void imx_epit_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc  = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_epit_realize;
-    device_class_set_legacy_reset(dc, imx_epit_dev_reset);
+    rc->phases.hold = imx_epit_hold_reset;
     device_class_set_props(dc, imx_timer_epit_properties);
     dc->vmsd = &vmstate_imx_timer_epit;
     dc->desc = "i.MX periodic timer";

-- 
2.53.0


