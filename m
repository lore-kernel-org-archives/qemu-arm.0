Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 531A1606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 00:32:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n9ho5zfD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYukU-0001Sm-Ma; Wed, 02 Dec 2026 19:32:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukO-0001QQ-Aj
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukL-0004CZ-Sv
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:28 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso8335274a91.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 16:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257944; x=1796862744; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bEXyfbJyLs4tLX2rOtJgJA2WHhFT/2rSTv5BCGVYhBE=;
 b=n9ho5zfDsMVCpdFhoFmFCgN71SB36pcqSUkdqYsk3+3/DmxBC8NEHFqiV5EZEQD1Mt
 vAHoNbrQem986nxoSXT2fDMl06kesy3uGQlb8er3XvipOOyUeNDHPVNbBJafMjEzi/xR
 fbo/rd32mWAq2luC6QWv/sLGIAEWsbY1Vw6DMyPxlq7M5MoIEhdXKwB1qA70UMyN7Yid
 w3gG/cMVyYgap3+F7V0TPI2srcvwRrnUWvGTwIZull/2kyNXr7w8WTJp48TzCQliBbJ4
 pSYFlIP3hKAYtI0497Zd/jJMU2PyMd9VtWqRQuquAHzfr+LuB0RU74+YJOkQr81QJ+tk
 iyag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257944; x=1796862744;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bEXyfbJyLs4tLX2rOtJgJA2WHhFT/2rSTv5BCGVYhBE=;
 b=QL3pdlTZO+EiaY6CfHiokVFjoL3SbBG6QvTYXBpkyQO/p5UdM+E/fvspk8RUIc5T8T
 jLh//wRWymHOkGmDvAE58qlqbZJWYUhESOifRXHFPP/AgYKwjSXeWaF3OwZf/4Mpk2Qw
 sI9idzsMF1DZ8nNOBT66TQ60Wqn8rqMMoKa+GWUNt+37G1madND7CG0l0J8/MHF90o+W
 ZNKmUu4ZzSmBtoAQrk8pTRuyVCXJxzQ/NKCmMBWVAXP6KeIs0F5nEyw/UK0UP4HIaXXA
 70WtZ/cerUjmO/L/3EI7tfaIH7j1POFgg3itWihu+0DcXqphwlooRwTmVDGjQVfW1v1W
 tnWg==
X-Forwarded-Encrypted: i=1;
 AL+hErFUS0/tFnUJY69Tb1QXysi7+FMsCdfBbg5j5k2/F0wDVfL7/P7UbRXWb9Nz0QMff7xW9YpqMJYylA==@nongnu.org
X-Gm-Message-State: APuU4Z+Spu1Fb5Fk9s4iTu4nVcEGNlFKV3Z9FDcFHIonw7bgFTSMtteY
 JLEOoQNzC6u4Y5A4x2FqLENivsFKDO6EFdWx+aFJQtBNBL5dX9CMYwek
X-Gm-Gg: AZFdTZeqBrhojpxuDb3WZk+KebYyZxWU/mnA5v6NFUpRi7LCF8yQejuhg6pJL7GF/lC
 dCDfw4CZi2iHH4soKq8AdkFLB1xFYDun5i+ScNlBduWek/LBZLhAAGPUjFu6QtptYcgMqUH3SMm
 2XKEUtoiFAaZye3faVCI/S28SKnLuPdcgyWxRs7r/eOngdHdWerF4cQyPRcyrtnhvE58v0yZ43g
 H8kK6kQjs6QhRLxmojetmtR8k9I6V1UdRqbjHNsIB3zuJL5p5LztdJigpeXwh6Vg4fYtrN99JuI
 sG/7JJpj60KUBJfZEh06UyK5bzajUoTkkpA0zffs5zjvmOvLtwlhInmUDf23oCBg9xZJqgGyLKQ
 iHzXOo427VAtTvN2HNe97Hh5QXLcg0QD4AlPoy5qvg9alKGebAztZ/oCXqJRu1mXtDn9tvkZgy+
 MB9r1Su/ZPHNBVVeGOg2gaqQKqve93kPyWysLFUymaQpbCfbDSKVC2UVfCv7OrJS7oMjiJetuoK
 ri1y14znh6JRpemI5ZgNEpnWSyFIaNTWFlhjV5atwy4++le1BLmPmNTqd6C5NAZWNd0dmAzqzKF
 HApl0PXaAlXb7EaWWpmtuFAq+dop2F2nS6Vd9ZclVxL3z6YypUtB1WF4W3vpkCvPZ5rqnzXCD60
 GrzaQ0LMYizPJxA2qzL6zYYxGQAiEZmu7eq91s/e49HTxcG0Fv6dgKw==
X-Received: by 2002:a17:90b:2701:b0:3aa:fdad:7d6e with SMTP id
 98e67ed59e1d1-3b41c8d9224mr40994147a91.10.1796257944358; 
 Wed, 02 Dec 2026 16:32:24 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:08 +0000
Subject: [PATCH 4/8] hw/net/lan9118: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-4-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1030.google.com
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
lan9118_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/lan9118.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/net/lan9118.c b/hw/net/lan9118.c
index 072a741d81..d713054fe0 100644
--- a/hw/net/lan9118.c
+++ b/hw/net/lan9118.c
@@ -389,9 +389,9 @@ static void lan9118_set_link(NetClientState *nc)
                             nc->link_down);
 }
 
-static void lan9118_reset(DeviceState *d)
+static void lan9118_reset_hold(Object *obj, ResetType type)
 {
-    lan9118_state *s = LAN9118(d);
+    lan9118_state *s = LAN9118(obj);
 
     s->irq_cfg &= (IRQ_TYPE | IRQ_POL);
     s->int_sts = 0;
@@ -1003,7 +1003,7 @@ static void lan9118_writel(void *opaque, hwaddr offset,
     case CSR_HW_CFG:
         if (val & 1) {
             /* SRST */
-            lan9118_reset(DEVICE(s));
+            device_cold_reset(DEVICE(s));
         } else {
             s->hw_cfg = (val & 0x003f300) | (s->hw_cfg & 0x4);
         }
@@ -1313,8 +1313,9 @@ static const Property lan9118_properties[] = {
 static void lan9118_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, lan9118_reset);
+    rc->phases.hold = lan9118_reset_hold;
     device_class_set_props(dc, lan9118_properties);
     dc->vmsd = &vmstate_lan9118;
     dc->realize = lan9118_realize;

-- 
2.53.0


