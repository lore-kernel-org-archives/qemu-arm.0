Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A91606A320
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 18:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=agaXQriE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYSJf-0007U8-NC; Tue, 01 Dec 2026 13:11:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSJ3-0006l1-Rp
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:25 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSJ0-0000Wt-89
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:21 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cded697ba49so2046842a12.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 10:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148617; x=1796753417; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=drpIuxjtGIFw1IOWMIo3VmOrcXEHj7W6Uw2r3zJq9OM=;
 b=agaXQriEvmMGGy3LJCJ0pDZCEBDBMZoyknM7wUGImnHKoM7HhwyFgfpI+5MJSIh8lj
 AbTsqzFpWvMTSLBIFXYgIbLu7COVVpE9Lfa1pmkidZRHB/4iSOG2citQnp7XKVC650Xw
 xpIqxckEpGx7KjANTC176pG056WUdrzi83hUxvAzyOXGRqg9tI6lJ6it0TwEn2qOJ6zl
 Wqw/YP4hzqF1leIII8B6nWv9vcac6GRAGcePBPmUqODXI6b0CogEtWhzqDfVu4QH8Jx8
 Lojf2YQKVxPToB+fwQtEsHbKx6UJzzOaWtTCSQ0tDoDxj6pKU5ONfvlwWpAGRL1/0rPY
 ouNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148617; x=1796753417;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=drpIuxjtGIFw1IOWMIo3VmOrcXEHj7W6Uw2r3zJq9OM=;
 b=dSgOByHXxUiosV9ritGLB+zsgaKnEfaiXOksHXp9T32GOA5xuImkMf0MbVZfjkCUNf
 KO8VL43MJCBoakhxLDmWHnJ9oKffwS65lMpAapKg/vtxFy3q6HpAWAcTIGKFrpuUC8nE
 NbbnXVmTMd8xRp47xxUcol/uzK4JXg49g9PTVrPMUIEiNtGjzb2lOgwnlE+9Bgy3MPki
 5DIHnylrjBIavKsNIVvMGK92l2alXtYMHGJGMTvlaMeSJfxM8ydLYjdZtP48TaFH65/t
 yL+MRImt7+jrWRahXKUsvrYra+K0U5QQkw9ROGRq2b2Yf5u0lCyzPNcPiFrMrFJd7Ngy
 kQhg==
X-Forwarded-Encrypted: i=1;
 AL+hErGBHz5ZZWW+XN7Fl8BxjCA3HCgGG4a6R5CoojqWCpbJq5WazcGiq9zj+jVN2NUiLR/0Av2lTA5SVA==@nongnu.org
X-Gm-Message-State: APuU4Z925dHgnYr1tYfaVjlluZ6b30c0ej/O/KJ8Wz2+EPLKoblFKXt6
 9C/Aaff7qQa1fQf+dQQiETppzVBelD3/vDuEtmKwaoYYf7N6FULUghFZ
X-Gm-Gg: AZFdTZcv3fJilq2oeKb+dbpR9oLmIxCcgzY3Mp8tJMQ4OHH7NIkttbfmRe/8cUPf59E
 vAQRb7O1cbMwXJdGIN+qr9gmre6WdrCejZs3B+Ul4NiA7NYC/VlWHPf7UBNRGJ5IorZ5KH2ABGq
 nBR7L+cRtjqWY5ZT/5hua8BEerQxU9yJPSVk79V6RInn8/ek4aWgdttWxGualLQwVuekuHsOsQ0
 0+0FvNXMZLcWlR0SRB9n6IgfAwHkeb35nXQeVVvgZPG0m2C/YnbD9I9hCBPER7JdJqCcv4KOFcN
 40hrZXZRhQpXMokOqAPwSlII5g1A4GL9WtX+zjQ7SfbFujVJHJLRlL+RkoHtO3a9YslE+cSCzu4
 AohpLulkUc1vzDjQLC9uw3hEbmmTXQHTfJlibeY0lrpqclnbMNx7frF6aJjMI+R5u6lNbG3iZFl
 gxmL33+KZB7uLsvPh6rGDJsxxuSn4Xx023v+SLTOQ89iMunKiRcLdJbExaB5dBi3Cw90Stub0vZ
 tKQkv81uls6/DyL0DTtpVWs3lrm7DnQ2YWUATszq0O7EZJ3wXx0piC52eAtOjPVF9A7Rr/D20LN
 eCMvgxgAATtUVq/Bjd2iFaJkd469g7oE+SVG8UDI/jZgcAB4SwY2iwYdW5KrX8Ecp3RZl0o39de
 r/omRcu6kgVhQQrGDRSvdpXHrs938E/KtxWo89q5ts2Bqs0gD/3Ve
X-Received: by 2002:a17:90b:5543:b0:3ae:8106:6074 with SMTP id
 98e67ed59e1d1-3b41c8dc6ccmr37579918a91.16.1796148616440; 
 Tue, 01 Dec 2026 10:10:16 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:15 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:12 +0000
Subject: [PATCH 10/10] hw/dma/rc4030: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-10-947a4c5ec46b@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x530.google.com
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
rc4030_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/rc4030.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/rc4030.c b/hw/dma/rc4030.c
index 546ff67..9676b6f 100644
--- a/hw/dma/rc4030.c
+++ b/hw/dma/rc4030.c
@@ -526,9 +526,9 @@ static IOMMUTLBEntry rc4030_dma_translate(IOMMUMemoryRegion *iommu, hwaddr addr,
     return ret;
 }
 
-static void rc4030_reset(DeviceState *dev)
+static void rc4030_reset_hold(Object *obj, ResetType type)
 {
-    rc4030State *s = RC4030(dev);
+    rc4030State *s = RC4030(obj);
     int i;
 
     s->config = 0x410; /* some boards seem to accept 0x104 too */
@@ -706,10 +706,11 @@ static void rc4030_unrealize(DeviceState *dev)
 static void rc4030_class_init(ObjectClass *klass, const void *class_data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = rc4030_realize;
     dc->unrealize = rc4030_unrealize;
-    device_class_set_legacy_reset(dc, rc4030_reset);
+    rc->phases.hold = rc4030_reset_hold;
     dc->vmsd = &vmstate_rc4030;
 }
 

-- 
2.53.0


