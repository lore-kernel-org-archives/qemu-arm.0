Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7824B606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeB1b6FN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLiD-0006rp-5W; Fri, 04 Dec 2026 00:20:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLi9-0006nb-1o
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:19:57 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLhu-0006lc-UE
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:19:55 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f052ae3c86so4000675ad.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361580; x=1796966380; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=O2vnQVK7DVcE09djvttsu/3PiriFqCTskmRr1ztBeJo=;
 b=AeB1b6FNRLBIJ86Uqu09+garleNt1IymCtnOsabQP/UnpCNqBZ+BiY4NLj6OwMtTyk
 XzRGybzwmmNWwTTXzl9WkbcGEYTxaQjcnDIqjCQHBnlXi3t6gEtACDQX6LTB4a+N/BFc
 LcJO0NsXFoEp5wwDjXVSGzKJ0/Vlnvy5vuPuUTKPsZ6x3Ke6HeM2vwXqo+kx4UPa2cRv
 kIj4M1Iw5EDbQuHEKNYv4bQUhh8N4eI7Qh7e9px3XLzJCTviTR2bvGdPLJbWBwFdS48M
 05oVsHpD//A9ovlZfQ3kabUzK2lo3PQ9Zau0i2Hax/UJhiteAktifwHrtOkkQ4PwEKIp
 C8+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361580; x=1796966380;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=O2vnQVK7DVcE09djvttsu/3PiriFqCTskmRr1ztBeJo=;
 b=lDNV1x0VgX+adP3nYOmL5ojKxFvqxkzoW0CRYGL86xWcy6ntkSszMXZRY5YOYA/m99
 rwd+5zDIJwEI5EmTIOHE4J70ZC4Cdis0xfIEp1IKwENtNWsQ8hAGzJK1C+bn0NLfkEPp
 Ihc/OvECnwK1G1Bu/JZYZiFM5Zh0k7OJUV1shQR4GeqUmd2yFYCJ9MhfcdAqkanf6e8N
 j/+D3ja8lqtQBnBVknxrbBO7oCxRWI2FjBU0zG9gBNYWWB2oRCVwEm3vda+8teYKWoZu
 5N1g5p6dC+MvXVgog/wPKDGsC/8d6kj/ZOVxqvRBijkGT6+YasvIbhwy7A/I5XaarO1K
 5OVA==
X-Forwarded-Encrypted: i=1;
 AL+hErEiDbY861BrNwgVeJMr67IhO/0AsGzyAT7mjYlhiegmUAvDK0LMj+s8hRGx5h9Nozg3SumHmjK4fg==@nongnu.org
X-Gm-Message-State: APuU4Z/QwevtuYpKebphuOavuFBN6DBNTAy+TcuLBvn1rFl5L1DMdf7a
 uDJkSuDpXD7MSSqz0vtbsVSok7YOo3UbM1PgvENFDS8wDwCqgWxR23Bg
X-Gm-Gg: AZFdTZeTnECQvuMA+zVd6sGeHxBlp8Ph9/ZvlsqhM5C7qia0rYd6w95EDRzMNNLF6LZ
 shr0v6jP7TtmkHMRIswuJIRBtNdSeSX08+/+K/7L2Ez7/7kTUoIXZZmSmg72uo9yFAY8Kh4yvgI
 fslyAKIDbar9Dd8gwcoF7RWKCoC+cWO1LloWDRYf4jwZnN4rwx1lUYJK6LbthEc1lFuXkg+jQBb
 rblUSGbIE02HG95i7MgMZXoIg2EhES1H96cS7sTgx5MgN0JoZq7RtW0OfF3TSd4qxf5io6Lvz3p
 4YKMm0i8aoAeQ+SGmhrWsRuQAGfeHUJNJ7kbLIBNkY68puMnlQunI66MYQGz2rv2mvSQu2NslXt
 H5sY9/ai2mpfciGCY+R88+d0l+Uv2BQskZ+4di4SqiIhF7gDWiZ6wjPez+cEtOqolT+CUodNenj
 U5gZ1ee6xfanvux2INhxXKY7uWw6M6OOX/c88wR8Z0pz+K2ExnyJRHLYkizHiY8n5MsMN1KPjt7
 5sCIffLl412ExnBzm3xIQJJrHebxVpY+KWasBWAChziwYgTcZFiWhEDqr6wg6fgcMm1tS/G6GIA
 QKb2tROSHWy7HzAQcBJ2ByBqoOJdJxc+qyy7fDkqPE600cq6OTsuVx4vVZ0ESyHJ12qvlqm3gtR
 2N8/F8XpjjD0szRBbstinMxrF+W75NI2P
X-Received: by 2002:a17:902:e802:b0:2e2:c8a1:ab63 with SMTP id
 d9443c01a7336-2f1ba1434ebmr8926295ad.17.1796361579733; 
 Thu, 03 Dec 2026 21:19:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f1b784e04esm4816015ad.9.2026.12.03.21.19.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:19:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:19:36 +0000
Subject: [PATCH 3/8] hw/misc/allwinner-h3-dramc: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-allwinner-v1-3-1810f5380311@gmail.com>
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
In-Reply-To: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Niek Linnenbank <nieklinnenbank@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x636.google.com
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

Convert hw/misc/allwinner-h3-dramc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/allwinner-h3-dramc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/allwinner-h3-dramc.c b/hw/misc/allwinner-h3-dramc.c
index 2a4b33aa18..015128e0ab 100644
--- a/hw/misc/allwinner-h3-dramc.c
+++ b/hw/misc/allwinner-h3-dramc.c
@@ -249,9 +249,9 @@ static const MemoryRegionOps allwinner_h3_dramphy_ops = {
     .impl.min_access_size = 4,
 };
 
-static void allwinner_h3_dramc_reset(DeviceState *dev)
+static void allwinner_h3_dramc_hold_reset(Object *obj, ResetType type)
 {
-    AwH3DramCtlState *s = AW_H3_DRAMC(dev);
+    AwH3DramCtlState *s = AW_H3_DRAMC(obj);
 
     /* Set default values for registers */
     memset(&s->dramcom, 0, sizeof(s->dramcom));
@@ -334,8 +334,9 @@ static const VMStateDescription allwinner_h3_dramc_vmstate = {
 static void allwinner_h3_dramc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_h3_dramc_reset);
+    rc->phases.hold = allwinner_h3_dramc_hold_reset;
     dc->vmsd = &allwinner_h3_dramc_vmstate;
     dc->realize = allwinner_h3_dramc_realize;
     device_class_set_props(dc, allwinner_h3_dramc_properties);

-- 
2.53.0


