Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46262606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dTQiupqR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLWT-0004gU-S3; Fri, 04 Dec 2026 00:07:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWH-0004dE-Dw
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:44 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWB-0002De-02
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:37 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-ccca948203aso349607a12.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360852; x=1796965652; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OfHnVuziO8nxQdIhHUxP8xAdXl6/REFDDKgNMvxJHdk=;
 b=dTQiupqRiOH88O5jbAwBa3tcDX0CXLDhWkwFvOunKOsWkcE3rC1uzmPKTix95Y8+M6
 wboFLZMYtEz8lekURR3GgcCAo3euqwqcMhq/+rCro1pq/prGJ0cV9DJoahPN3DgK79m7
 67FMIJF0xFjlB0YKxHS+B+bUTBGuZFbk/pIid03rhuW4oVRt2URfYUsWkkBRdudBjyH8
 e+ZRUVH9bGMQI1y2fZsIsEQJNcktRRrLlVAqyUpV1XjoXlbm1FRMl7qjIT7vJ6AkrXBR
 MziH/yLpxgyDMhrL6yWHKT6Nu2GEUwpVzx5twC2Y/0nWqdm7YZ/Q7V/H2RvZYrquzm9w
 js2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360852; x=1796965652;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OfHnVuziO8nxQdIhHUxP8xAdXl6/REFDDKgNMvxJHdk=;
 b=K5+P/x+u+6fTfFOuZBjE7laBcKNQhdV9qtrW8hIsa8/Gazhc2YaFTXeZ2n+z5G7hk6
 dHpwjh2/l4e1iJeEbN5sGe7lWU1NS4uNqCq7eDC08JYvWyGhdxITAd6HyS+4qsDE/Cva
 jaZh7YoBrf3GsTmfXT+FjayLcJhl1AH88Gjl158KVj17N49j8cPJR6SEbDNaTUKpvqaA
 ryXz4ayY9g3A02IqJmos+rLKSKpPg4OhlktmCIxmtqUsMtPD/tYdcOigTL6GAWYzkhKc
 W9Ap27rIJJLakN6Ae1vrkJvGDaGztFDTC3qkpCiWAKbrbKgrMxIv182GzozaS3IGaLx0
 mZsA==
X-Forwarded-Encrypted: i=1;
 AL+hErG5odX82o349PTpTsFRDbSAiqjp/iIox7dNpaZmnng8J1ZDYiLRIZNyFRwgpvGn6OJ3WGThv4K+Vg==@nongnu.org
X-Gm-Message-State: APuU4Z9vH6AII6RSYkimSLpjnd38k4KMvprn2I3rtSzSoXCiBe+uDJnY
 KfkqCau/5XR/UiyyoqUIJxrBS6fkfjDbhPY1CQ37rJDw76gg+7oSw/I2
X-Gm-Gg: AZFdTZeXZ2znw/aPaHslt5ZAhpu6lA5JA7TLpsI/bHS57V0rA0l4jiKvbkubo5Lod5i
 KSniq4AM9xGZlLRMPkMpDkLO/YaQiA2mldb68radBgafED9fwkGgJz4aA3QquJ2q9ayhd6LDb+3
 CODgqkCj4Lnr2zIUZeZXXGuNatSB5XJSoT1orsHqlYmTSaszRVYScSC+3oN5CLgQ7QG7spHKMmI
 Rnz5bfH2WUX53tQ3ZGfgj8U+pIYG3zIb45+jbLBfGCrQm/U2UhFV8G16fsR4yPEXNL0hXZ+kjIL
 WvGDL7tMzzxAafHmlojQ7gBqYi7iFgLhD4wOnYuxiFdrlq9EgqhD7sh4F23oFjkykwcpqseE+T0
 KtstPp18O2N0A4yFyx4uL2HLohW0WWzept+yf6x8+vJIze8HQk5UeSlHMyCQANUDheOy0xM5nhs
 85mhpED4zKz9xNvHj6n9lF9evIOe8hHFH3D3GAk5j+aWUhhEC6tpakFQTr570pDzSy1RLU49W5N
 /G6y52KTQYMjCeNvgZPOSuTJXwOkX3LCES1MMuZ8eEbIiECefrznIxprZL2ugL47fiBLeRzjsTV
 1TILXIZOqLuYfrgggzoDEA8riFbwB470JoGx9qfE8omlZrMh2QEFA0gyEsrNRqLOBfkNIn4kSPK
 EhSfu2fcIHElcBJs5aAGe9T6/cYNj0A1d
X-Received: by 2002:a17:90b:28cd:b0:3b4:f23:43f8 with SMTP id
 98e67ed59e1d1-3b5e063db66mr630080a91.20.1796360851918; 
 Thu, 03 Dec 2026 21:07:31 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:26 +0000
Subject: [PATCH 01/13] hw/misc/a9scu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-1-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x529.google.com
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

Convert hw/misc/a9scu.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/a9scu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/a9scu.c b/hw/misc/a9scu.c
index d5eb985044..108b3e9dd2 100644
--- a/hw/misc/a9scu.c
+++ b/hw/misc/a9scu.c
@@ -91,9 +91,9 @@ static const MemoryRegionOps a9_scu_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void a9_scu_reset(DeviceState *dev)
+static void a9_scu_hold_reset(Object *obj, ResetType type)
 {
-    A9SCUState *s = A9_SCU(dev);
+    A9SCUState *s = A9_SCU(obj);
     s->control = 0;
 }
 
@@ -130,10 +130,11 @@ static const Property a9_scu_properties[] = {
 static void a9_scu_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, a9_scu_properties);
     dc->vmsd = &vmstate_a9_scu;
-    device_class_set_legacy_reset(dc, a9_scu_reset);
+    rc->phases.hold = a9_scu_hold_reset;
     dc->realize = a9_scu_realize;
 }
 

-- 
2.53.0


