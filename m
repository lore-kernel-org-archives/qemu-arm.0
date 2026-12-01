Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE584606A320
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w6ETajbK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPk8-0003dx-Eh; Tue, 01 Dec 2026 10:26:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk6-0003bD-PQ
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:26:06 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPk4-00007W-KF
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:26:06 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8c5ebbc5150so8091972b3a.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 07:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796138763; x=1796743563; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4Q5Np5ATzuUf5gk18YBTZdKe/bBmwUQkf1/9WrViqyQ=;
 b=w6ETajbKODJprw/nD3pgnx+xBqcPLsvyE8SKBcSejCiAR/MDnAc9eugtiQ+CdQlH7F
 0ceJ80Ifa30BtxNB/HHO7fxw6sGJUOn4xfKeQDSLqCNYg9AyqiI7ZyQelX7Cu+KmV25j
 vcJv9L2GiaCj6jKR6BvqKJBAhfgvvJwzNVY9PnAlPVWKp99ASiPfTw78IjqqOvIl9D3o
 ZEjMrv2Sz/5OmrYha00qMWchPdBuGecn2mvqzuUwJj0PnMPpPWpfBJc22/v1dTXcTA9j
 gYJB1a5JiLoec/XGvNZXOhH/+vcBpxSEOwjJeebYlaphzkqLu2iVOBXW+/Etn5onA1De
 6New==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796138763; x=1796743563;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4Q5Np5ATzuUf5gk18YBTZdKe/bBmwUQkf1/9WrViqyQ=;
 b=wrR2wuZMY4iPsKc75MsfU0hQIbpyjAO6fRKJ9MWJI8Lrpsi2Pn5C9n+E3Mh9HeW1Oh
 bO65TT3QaYzu3DiYLjpekQk/OzII3Ec0LpeK/9tmBUk6MWJptXldLUBjrtSIz7rA8k9s
 1hRVP+5YX4sT/S3DDPBwQi66TCwZDTQJRCR/W70I2HhaVOWwlbbdXV+cCiu+Lu9NieAW
 YduEDaVEHA2oWz1vpo9NkvXIfvTZggN0RhzZfpVDH/7IL0wEkb+R9l8YXIJnpAjCLEjI
 PVkbsezyzKQD9+zT2NdXy28fCgMCvVkOAWM2gmIU3Q9JwnNvQTat0VXNVPUbpkBSckaZ
 ec7A==
X-Forwarded-Encrypted: i=1;
 AL+hErEny5DgAmtlX9ZW0JLv3b83IPM0tYiPiEskcBnewXvgwcp/kcS30/Q0nZvtCwLlH+suEB0+HCLP1Q==@nongnu.org
X-Gm-Message-State: APuU4Z/2T9Ykl5wdq/teD0hTgNeCu8A+t3mVOMF35uTNwN0Gp6/hAzwe
 BrE0lzedJ8TT++hHZnKuQ0NhBZFKjqXxVjWLZBHhdVHId9l+qVlzhdJa
X-Gm-Gg: AZFdTZfXyBPTLJQBiZIwUEIZJScXOcMmAqOSYiYLUqVbXSRbDgCXcIRUwAQn2JF4n9V
 pCJq8wWbEOAZqMq8vS0qk/22CurGNzxw5+8Ha7szNfXxAIwl512PTMTtXkJgtb1cGkX/j8RIkq+
 z5sFTcZBwbXcPG0ulRhsayAjncbNIF1RV6d/84Y5xZ1Zo0OIRreiwbJilLo1avUIlvzenSE08xq
 ufvOhkfctfchik3TI1N8GqPeLSFNdXgdEnOW7n6Z+KZ/R5yvY5lSAcgArWvFE/RblpWIW5p3QqK
 agLbIgqoA6I0gWOezAS490yHfGZFhKhEo8M6JB8kd/MeVMflou5fM9DWRkdYHdaLR7zxtywYLxT
 YY2IgCfw+AHepcCwZneT4d6u8FUiW3MjriY9lKXhitEVJj7p1TSQZq5jrO72kNyoVtt0HEeQJf9
 QqKPdH2U8wL8UQg6qrsEARXrkfDAGw4G35t6Vl3LipYWFjH0Omh9MsHvAJHVUU4nbh6NjOHi63K
 Ls8hHm2KaRNyebAu/t4b6tAwJA1iIMeBBXxoqWaB51oa0G4VcmB18KsQnWhvtlq3gyMISarhp8i
 z00iHnWy40hRYD2r8q9OkWDWDS6NOlW9vYkv8pELxreXGZZp3+qHMGh9SVkirb3V3TdO5hvaRHX
 uGJeiyhia6Wb9cirmSqyNrjwEVnQrAu20QcE/bdg5xBYdsvSiO49h
X-Received: by 2002:a05:6a20:7350:b0:3e1:282b:b69 with SMTP id
 adf61e73a8af0-4014d25bf36mr47036301637.28.1796138763213; 
 Tue, 01 Dec 2026 07:26:03 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e485f5sm20349983b3a.22.2026.12.01.07.26.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:26:02 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:25:58 +0000
Subject: [PATCH 2/2] hw/adc/zynq-xadc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-adc-resettable-v1-2-e15a10928486@gmail.com>
References: <20261201-adc-resettable-v1-0-e15a10928486@gmail.com>
In-Reply-To: <20261201-adc-resettable-v1-0-e15a10928486@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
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
zynq_xadc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/adc/zynq-xadc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/adc/zynq-xadc.c b/hw/adc/zynq-xadc.c
index 1934ef0..ad747fa 100644
--- a/hw/adc/zynq-xadc.c
+++ b/hw/adc/zynq-xadc.c
@@ -89,9 +89,9 @@ static void zynq_xadc_update_ints(ZynqXADCState *s)
     qemu_set_irq(s->irq, !!(s->regs[INT_STS] & ~s->regs[INT_MASK]));
 }
 
-static void zynq_xadc_reset(DeviceState *d)
+static void zynq_xadc_reset_hold(Object *obj, ResetType type)
 {
-    ZynqXADCState *s = ZYNQ_XADC(d);
+    ZynqXADCState *s = ZYNQ_XADC(obj);
 
     s->regs[CFG] = 0x14 << CFG_IGAP_SHIFT |
                    CFG_TCKRATE_DIV(4) << CFG_TCKRATE_SHIFT | CFG_REDGE;
@@ -284,9 +284,10 @@ static const VMStateDescription vmstate_zynq_xadc = {
 static void zynq_xadc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_zynq_xadc;
-    device_class_set_legacy_reset(dc, zynq_xadc_reset);
+    rc->phases.hold = zynq_xadc_reset_hold;
 }
 
 static const TypeInfo zynq_xadc_info = {

-- 
2.53.0


