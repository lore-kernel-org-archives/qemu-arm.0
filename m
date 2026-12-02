Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B25606A685
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 08:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSXotkVk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYfmd-0003Bm-Q8; Wed, 02 Dec 2026 03:33:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflO-0002bJ-Rr
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:33 -0500
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflK-0001tl-7U
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:30 -0500
Received: by mail-pg1-x535.google.com with SMTP id
 41be03b00d2f7-ccca948203aso8821609a12.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 00:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200345; x=1796805145; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5cxTVHCz3ftIPFJKLYbihk3xSL4+cJSaop06jcNaDYQ=;
 b=iSXotkVkJ3EqHTWuZSRlmMK2Icla5lwU2naD6ns6+mQS6smokppYMXpDL8Ftc2V4kl
 JQi9S/2St9zL+ZYxV3qwfiuQCdHhvFhhfsbQUjl8GvcB/hRcI1ADWuQ8XDK5zqC2PvnX
 yQWZai/xjR79Cggj1qK7XwSzCllmq/OwKsz7mVlyWkeZb1MtINGQyODJ3i4n+joqbVqM
 fh0WQL+c084RXcoxgpUExmUyqyGcu2tHazVt6oLMS4Tz1K91ecW1hND3mfJ/USpYKWNh
 cx1z8GRsLOmVOE6XZH8/G9XUPgb5a+oqbMPDD1n6HyeTSKkgZRogf3HLMLbTCYdBgwgY
 dz2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200345; x=1796805145;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5cxTVHCz3ftIPFJKLYbihk3xSL4+cJSaop06jcNaDYQ=;
 b=RQIW30mSRDp1Y+B35dLqGfkrOPLL1opoe4cCGEVpaBYM5oRZajbD73Dkzgfs/RTLWp
 MYz1sAlRZE45Ys7SnRoGru6YQm7VA6+xv0mc50PLZ6tkUtgBTaW1gb+MfDoqrDWAY//t
 HntCcYatbm5Ixoagr6yJ6deuktg2dLVtBa84f+v2JtTXRgw9xEXiVWw/HtXqUHVzK35d
 VfPaM2Q2oC506cI6KLDSBuheKw2/2Rc5trtNtjvO5As3URogdw+CZ1Z1w7/Qzhkenu0f
 yjIxUf5Cv3Xa2qS8WbJOZe7EhXnVdH/VrRiFbKCKIb0WcHiw0PGPuUMmunYW5JwIa+my
 WFqg==
X-Forwarded-Encrypted: i=1;
 AL+hErE4r10cYJzo46KE063Sgfr+H+nflsdJexO8b/4/pKdADnM/nn2pLD16xLlLxDFHYpw8XXuhU842gA==@nongnu.org
X-Gm-Message-State: APuU4Z8bL2zs/9BuygS5abOCT9acvUIR44iy9Hjroms3jgjH/s4eySX6
 9sAr2OaUDXT1hQ2tzlSHplPvNz+bymhEQpreAJBSNSmrD4k9dZi5gWTY
X-Gm-Gg: AZFdTZe5bL4h9C0CJBthktWj5kfqer83797KO+hKqv8SoKCQShMekLNNNKCA8cPDI0Z
 eoa+LnScHP6xlIaBL4mdPcd6p9q7RcJHXM0z3Hw0qxOjd+k4dW7qnH1RP3k8LNZFfK3bru11bvA
 MrxO7lfV0dIIGsWnJH8+za/CcUE8vmdqo7VIiZd9XTGwjtgITwIPg5LwCFYxJ5prI/SAZQyUrtP
 3Mo88W7+P2g3DL2BZ8YyhJyuD45VU5r9IDZTai/SbhHkIFLj5WOeCVle6TXQ5BT/ROyl3gXCmWY
 IVAFfln2YwSgrk3RF9FSnbRf6dRmL90HNbkCQgzhBZvxijFFjM8UcZ3t30kH/2MiSo3Mds8etdD
 gGNHhaIvsc+0rsjTT0tTkezsBBEM0KV/pnG734noMF8XfhQl6Dl3/Euuy9e8HivVjHRKa6KvW9P
 Mws97mJJTwldJTh73aKzZ+K2PvAOkt1DUoqxeMsmvPHRP93U3gPSW2ohN4sjZt64h5hvtB07iNn
 SeACkY772VgZD3kAB5akN0/rwbwY9uqWPFCzPSnFmYmO5vYM/J9t84NcHwMoc9BdKaVU4/wnmqp
 LGxFvrRXPkzrywIhAnuvBaOwdniJTfuqTL55JDrp7QIvSsRnqq+Qwq0YnMFlhQeushmen6WNdY8
 iUbWqpeITS4WDE7RMBobAscsgynltANM=
X-Received: by 2002:a17:90b:1c08:b0:3b3:b632:7f2b with SMTP id
 98e67ed59e1d1-3b41c98a3fdmr35698784a91.51.1796200344617; 
 Wed, 02 Dec 2026 00:32:24 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:17 +0000
Subject: [PATCH 09/12] hw/gpio/omap_gpio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-9-9dfff1d55b1f@gmail.com>
References: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
In-Reply-To: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Glenn Miles <milesg@linux.ibm.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::535;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x535.google.com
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
omap_gpif_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/omap_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/omap_gpio.c b/hw/gpio/omap_gpio.c
index 16da9a8..3ab357f 100644
--- a/hw/gpio/omap_gpio.c
+++ b/hw/gpio/omap_gpio.c
@@ -192,9 +192,9 @@ static void omap_gpio_reset(struct omap_gpio_s *s)
     s->pins = ~0;
 }
 
-static void omap_gpif_reset(DeviceState *dev)
+static void omap_gpif_reset_hold(Object *obj, ResetType type)
 {
-    Omap1GpioState *s = OMAP1_GPIO(dev);
+    Omap1GpioState *s = OMAP1_GPIO(obj);
 
     omap_gpio_reset(&s->omap1);
 }
@@ -230,9 +230,10 @@ void omap_gpio_set_clk(Omap1GpioState *gpio, omap_clk clk)
 static void omap_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = omap_gpio_realize;
-    device_class_set_legacy_reset(dc, omap_gpif_reset);
+    rc->phases.hold = omap_gpif_reset_hold;
     /* Reason: pointer property "clk" */
     dc->user_creatable = false;
 }

-- 
2.53.0


