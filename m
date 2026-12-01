Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F435606A32D
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 18:11:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sc5kmKal
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYSJb-0007Fs-Or; Tue, 01 Dec 2026 13:10:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSJ2-0006kt-Gx
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:25 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIz-0000U9-LK
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:20 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cdb2dfcca94so5213539a12.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 10:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148616; x=1796753416; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=A/GHd8G9Z6zIM+qaSUSVpRj3TrLEq46LikHaz+7znPY=;
 b=Sc5kmKalXLlqU/yR7NJ1j0Li5ta8GpyUGB7kYQzI30DorPJ/n9Ep3MOtOVe8s9DTtW
 Z5YOimmIuXCeisjcQb4HLYZDjW4f+wQK+K4UB6qyu8274E6nqa9HIXGd66qCik3ai2B8
 +yMNOvabxFdlgFDE2l1uDzPt/W/P7l3g/JwuRKNoEdcZkNrDBcuAOCPVoj7+0jOm4YwV
 /4Kcsft16CiOunkXVCJcWNhaVzhJhiSgfrsOa5PV2VHhHCj2svOMOedOXR2h7U23lyoa
 6vMm/ptDutI2JQpWmcQtbMfK/Z8JYl6sXpKDaUeI74ilYcdtJaAMNpgJmlRReoclB9wy
 WcCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148616; x=1796753416;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=A/GHd8G9Z6zIM+qaSUSVpRj3TrLEq46LikHaz+7znPY=;
 b=EMNeFPPk30tC1GyL6KC9FuPiK68HDkUiFfBS2E4cVglQJdUvt81JUShFjUqliJQvR4
 vYvtJiBdB7bHPmgmuQJltUvXh/BlDf+XCiRAvimdYfYkKU4fdxiGBSd4LU5ncbbdRzI5
 Hyn8j/Z19F8fvUerNKTX6SGAjg/+9k2V7uYgI1aR/w0ub6pC25PliZRFrTbfpFtmskFZ
 gn4KyZwJFBLdY4zc+ePv0+gQvl1mKwc2G2TKAlXBcIXjz3sV4jIlJQLzqDwfivGdksI6
 T+BAEkk5H3SR+nMuZFm0qcE2QnM5rlX2vE4WV3KMHWrAUHt+d9MdcSzQKLXiJFpzoq2V
 ZC7A==
X-Forwarded-Encrypted: i=1;
 AL+hErG4GiDOKbFLt3tp6AVsM8P6vK8xHyJ2WtoqLYpEDe+nF+Y+el+3CJMTtZ/S1RuPqudqUaHPvHul0w==@nongnu.org
X-Gm-Message-State: APuU4Z/6usWoOWj5Kdy5RqqpH4YX+eomK5Z7GELpQV8n3WLeojt0fGBN
 WBrIUNDkqzT9TRD9oZXn898l3YryewU6pE916TX0UjRzPen0cu9qbkIg
X-Gm-Gg: AZFdTZf5RWy/ZqXNrc8Z52BJwqutozOXVHNZHKy47opsAsyaURZv9yYhgK1m34NcYjm
 flLaLC27VKYd8ZePVH/cBtYz4xvPnV3A8GrSKRCYWat7bj0vzNHDQTv3s9IPKom2Xu+uPEGTfZU
 XxuP0oXdn6jjG8h4C4voa+EB3bptE2f920hDFFSL+p0oGU1OMqnDOJYqAVHk/NmgVoOWJ/C2pDq
 yn8hCK5CIdT6AYI6PCMjwNKQJIHborcYs/9TCJAjBh4vk4KjapzJRAz7Le3sov5dJqHLL5VOVUe
 64+ZQV/tkF0SazeJOUhIorzqS0x9uiDzqSBChXNF5oM7c5bCGjT0KzUhxbEV7mT1Te0daHm6RlS
 1FJEDxmfW3qZguOL26G59aHzseYQOJALkZtZrKFQRkV52GT52bBBME71Bk/lMP2JE+go8s0pVN1
 bJ4Yfe60fHcYhGEAGMejVyBffDNvmB4iy7bLQRrVHB75ghxS7FTO3MDGF+My8DrDcWiiWF5Dz8V
 uhwEPUaEOxQVye2xLinzP8ZV1/K/vwBTRJvOoR1YaSjk/rdMkKR6BwyxNIhper985Bry0oK/isH
 szTbF6VkGUK59KR7qyHiAmh1zfp1SeyZm2m8J6qWHbFHTdU1vVQ9sAgZUPHWKurM/j5byGIQO0H
 wU1lixvLU0nT7htc2Pl4doBeU72Y48aA1TXXSPiDs3x/X4ykXPhHU
X-Received: by 2002:a17:90b:2407:b0:3b5:728d:2d30 with SMTP id
 98e67ed59e1d1-3b5728d2f81mr7297536a91.40.1796148615492; 
 Tue, 01 Dec 2026 10:10:15 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:14 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:11 +0000
Subject: [PATCH 09/10] hw/dma/pl330: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-9-947a4c5ec46b@gmail.com>
References: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
In-Reply-To: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52e.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
pl330_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/pl330.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/pl330.c b/hw/dma/pl330.c
index 5a8df39..ea5ef0b 100644
--- a/hw/dma/pl330.c
+++ b/hw/dma/pl330.c
@@ -1524,10 +1524,10 @@ static void pl330_chan_reset(PL330Chan *ch)
     ch->fault_type = 0;
 }
 
-static void pl330_reset(DeviceState *d)
+static void pl330_reset_hold(Object *obj, ResetType type)
 {
     int i;
-    PL330State *s = PL330(d);
+    PL330State *s = PL330(obj);
 
     s->inten = 0;
     s->int_status = 0;
@@ -1672,9 +1672,10 @@ static const Property pl330_properties[] = {
 static void pl330_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = pl330_realize;
-    device_class_set_legacy_reset(dc, pl330_reset);
+    rc->phases.hold = pl330_reset_hold;
     device_class_set_props(dc, pl330_properties);
     dc->vmsd = &vmstate_pl330;
 }

-- 
2.53.0


