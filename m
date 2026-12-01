Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3740E606A320
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 18:12:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JiVKlCCK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYSJK-0006zr-3o; Tue, 01 Dec 2026 13:10:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIz-0006k3-Ve
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:23 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIw-0000BR-FQ
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:17 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so850688a91.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 10:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148611; x=1796753411; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W32Rz9wyGNCPybg8XMUdIYhdShmUqkuR5s98KSMKEXM=;
 b=JiVKlCCKQp2I6YGSyiLSWu7TSZiyhHs14rrd1hwGCKokccoqT5FYk7KWwdC/x7ubs/
 UMFHBHmUyHvwsRGAoBxg5u2eTJ1fcyEqwVmZq6lI9dIFcknH06gywauvr1Rizs1ukNmh
 +haFJvAzKnhMobRIB7qC4aAtP545nmA/L53/M+LHf6/K4qiLxo0c0pUa+zmEl1VN+//O
 j9B2tKqoOFOH6qF3/ZDaWqBQ25hMi81HjAHIjR6MA2GamBnw2I05uqZp5QaBntdPXIv4
 c8k7YsXT/recA/gMbh6veIl2EDqTv1Cs6QhdB/OSsGQ6NgWjJtNL7jr9GwMw7NCTHeFY
 zwww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148611; x=1796753411;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=W32Rz9wyGNCPybg8XMUdIYhdShmUqkuR5s98KSMKEXM=;
 b=dqpYYAiOS8WmSWfmuz7eg3STJzHd1j+YGbKesl8VOUvxwXmZ3u0Zj9PscQ+nhStDs6
 S2iEzGjxhVcabZCHnmjFy6v1Uzb6CAof7+QBoMLhMFJKNd6v1KON1BMMg4PXXsRS5uln
 Y59k0BmxoaB5OWX+ajlNswSdNw3kkZToISWiQI10Cli72m3pGWXB1xIkzhx2/uBMzr4A
 b60g6IABgaUIlTcscc3ityWeoe8tVdvKC8X4qb8LmkD7fBuNVmJyfdsoou5mffCDVOC8
 N7wbkVSYp/PNEUu9ryqGL2gZ/1hfhSc4pt2r1mNsUBs27VDCjydUoYWCw8rTRORNcE1s
 1iKw==
X-Forwarded-Encrypted: i=1;
 AL+hErEFpPxjjFQsej/Fya/qGzd+T51Va7lthP60RGG84nG195ANyXe31EIJTodsnO/joqONcsGCxyKLvA==@nongnu.org
X-Gm-Message-State: APuU4Z9paXThB7RvpZ3fM1yDbfQEgB4XcOuiRT5+PZd58z4hVZAXD/v2
 xwoOmFlQGtf+ghDuSNwlYBuDczIUII0Xhkdc3kjzSbOzJplcpv7Mitgv
X-Gm-Gg: AZFdTZfryqCm4xjGfIBzSC4NvOsyQ+7aPTdl7Ca/p2ncN1vk31SXZ2/Tbp7bh7OQFgW
 FJC1eGp/XD1PTyiFdVmna3GeYnKmex+NxMg0HInfI28bjfeD2c9RWmt6IpwH20D1U3+HMRINAl/
 7wC5X7Co3cWy1XlXZbFKj/UQxoMx/vSsQQKGap7G8krbyhmdyIw/3rIXkeOjqWoj/9+qup5MH+7
 WDVnagPF9CjwddRr7wWbFoHQDbyy9WcWELO9/LiOLHb0XMXAZxiXG1W+BK/LQVicehdU8SFIugB
 Bu3R0di7QxFvFlJQ7pR41wWgzooyarjc0li2knSILiFQSkuSLlUqCgDs1rJH3LC8UwlVeKgz89o
 GjYsyv3RA60jniQLHELplNcAI5AiwKaM6NJvpDBRC1cmfyvNG05796orHZMpE/4bJa+BlRp5Vhb
 O5tjfoVUXhOKjHdXXKh0WOuUpuwLFAHax0rRaOeFr073ghSm4aTqW/RYJhijNocmZKUqZhsuw/3
 g80LrsXd12GmCwPe2a+HdcO+ZL6Fti8kMlE3VIf1vq80+qo59V5m5DxaN9Zm/+ECCmYjmXt5fUD
 boJFvBa7dLwAB+C5nTsLNjy5N1CK1xcjfi9qDDx1aNDvDc2+ncwfUXuYNpL+DSEhWJOiT8SSpsX
 H71uk86EI4O41U7uC5e+rcx98DhM+PAk=
X-Received: by 2002:a17:90b:3e48:b0:3ab:55de:e089 with SMTP id
 98e67ed59e1d1-3b40a611fbfmr28940188a91.40.1796148611234; 
 Tue, 01 Dec 2026 10:10:11 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:10 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:07 +0000
Subject: [PATCH 05/10] hw/dma/xlnx_dpdma: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-5-947a4c5ec46b@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
xlnx_dpdma_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/xlnx_dpdma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/xlnx_dpdma.c b/hw/dma/xlnx_dpdma.c
index 9d8e759..ee41c8d 100644
--- a/hw/dma/xlnx_dpdma.c
+++ b/hw/dma/xlnx_dpdma.c
@@ -576,9 +576,9 @@ static void xlnx_dpdma_init(Object *obj)
     sysbus_init_irq(sbd, &s->irq);
 }
 
-static void xlnx_dpdma_reset(DeviceState *dev)
+static void xlnx_dpdma_reset_hold(Object *obj, ResetType type)
 {
-    XlnxDPDMAState *s = XLNX_DPDMA(dev);
+    XlnxDPDMAState *s = XLNX_DPDMA(obj);
     size_t i;
 
     memset(s->registers, 0, sizeof(s->registers));
@@ -597,9 +597,10 @@ static void xlnx_dpdma_reset(DeviceState *dev)
 static void xlnx_dpdma_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->vmsd = &vmstate_xlnx_dpdma;
-    device_class_set_legacy_reset(dc, xlnx_dpdma_reset);
+    rc->phases.hold = xlnx_dpdma_reset_hold;
 }
 
 static const TypeInfo xlnx_dpdma_info = {

-- 
2.53.0


