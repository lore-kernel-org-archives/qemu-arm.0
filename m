Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD12606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 18:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z5KVn2o/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYSJC-0006uy-Th; Tue, 01 Dec 2026 13:10:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIv-0006cy-1R
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:14 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIq-0008I2-O1
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:10 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8d9a1df134eso721613b3a.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 10:10:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148607; x=1796753407; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=zEjXY+d6jI4DS5Ze1oELzJK8ov1yfzteh/bwdwUGNKI=;
 b=Z5KVn2o/8K9Rvyg2dWVi06tO3Qsza66r1IfiTFE/l5DdrUj7ygYyIYsMTHAeSANz+w
 /4oZHstlL0/rLw+avNfOmUK3eiT60sDC6TfD5VlEVUKXakydfJiNWSAObbuFkoOjLEif
 bzAx2lHvmrwLeHocSAmM4w9fSAZPpUnWptX85ZbVn0RQewTkJqm7otanIM9MMsP+LK3c
 lhA4DlNCAhe4IGOx6KWnZsnG3xHC3k6XblbIRhFfIYrZTha8GRLQjMUfqHzSdZ57YqHU
 +yxrEzr0perg9Og2SF0TUUyc1xBT4KiLN11JqBs5x9eMLo4SXXszS0Iq8Vzb2xYXPOYd
 kF4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148607; x=1796753407;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=zEjXY+d6jI4DS5Ze1oELzJK8ov1yfzteh/bwdwUGNKI=;
 b=zczZ6NC5V7RR/SH/62l9zQdY/agKh0VpU0+ja0g7xKCjxnCbNmR+LJmQUg04NpufaC
 nLhSXGIHAR4IPH4jwE8kpoRfNPBB0h748GekLJEOnoPMxl62E2mL6sum/TDyZ9dHKBB+
 xYusjhSjKwuLQKXirw7W7w/IKZ3nhlBxkkUhhK3YUeY/+YQodDuAsVNUhuc5rTeqk0Wm
 qwOe5mNEyZTMDV0h/6M8YrVnkRq4kNWfhSFXvfwKray5d836Yz0K6rWGR3rcFWEullau
 VE+BRVii6br+fuYAFMSxg0ZNC/BPsFHOZKTC+E4mWUjtId16XfqmyxPve0GU18GhEk6z
 tlrw==
X-Forwarded-Encrypted: i=1;
 AL+hErFj9jCVnCH0ILBTyMZdIklibtcwbyM5ehOwWwllsa1F429R3Gd8ASpfTY3H4Em7hrnj7u8moK5d6g==@nongnu.org
X-Gm-Message-State: APuU4Z9EeTHss774GJGReaGJvGpXHPXjmTzZH8xf6v/8IiNNsf5ANTgz
 RYgyEcpSqFEoE78xNbYtk0UTVG802Z5MMhXZBxwGn2mRBXpMthpiG2C3
X-Gm-Gg: AZFdTZeKACC/am92OcEHHFgryk1Nz+AS/Yh7j7hkjZiF6or+DQxHsFpsrDlYM50Vv0V
 MqoTvYBfCRvJ+IsTq9IUumr4taoaP4uMn/SiWMrTxYWDM0ed1sPrvVjZ4mLdDojfcgXUp5BwRVX
 G63JU3ID/QhRB+t16EALT7Db8RMqIhjmuVP1yv/xWXBUtZffxLI89PC8eO3q8WFCw2QkqaFbs5g
 HIK5zw6Xx+9ADknH2y4dwsmpM5sseCv2ks7vNXFRS9Z3jQhMFdMvYj3OJI/SQnuB4X/1ITbFVpz
 eeJ3DJpn8xvQklvvdHaXxc2g6UP8fV12KHzjx5EmASoHGpqXLjRIBHbaO0XS8Nw5MVl85eUKnZi
 +2/GnxYIoAXIOosGvGvJjNZQz0YPoe8CWCImpv7EWGE8vI9hOal2mCJUwGTm3JytUcJw8O1kt0/
 RD1Mfvx2V9sFnkS/nktcxudd+jvChVFcd7cF9G1NLSBTXI6+RNkBmNtkq2FD2b/dhq+zGh9WYL9
 GgH4TbshbAK/KOc9Xk/ExbxKbZgtyn+IZyZUKfM33pP9B1GqzricuJxZNF91/D8CvZqCAljZLNT
 RgPXt41NU0yv+/TKZboNWqwH/+WWuCwU6ZhmiE51RflG/D6ELt/cteX2cnPvOTP6mkmsLodhG6D
 AQzOpc5eJgJ7XNPGBxjYAddI9OmAn5wU=
X-Received: by 2002:a05:6300:6bc8:10b0:402:13e6:58b with SMTP id
 adf61e73a8af0-40213e6061fmr22588471637.37.1796148607365; 
 Tue, 01 Dec 2026 10:10:07 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:06 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:04 +0000
Subject: [PATCH 02/10] hw/dma/xilinx_axidma: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-2-947a4c5ec46b@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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
xilinx_axidma_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/xilinx_axidma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/xilinx_axidma.c b/hw/dma/xilinx_axidma.c
index 22dec8b..40f17e0 100644
--- a/hw/dma/xilinx_axidma.c
+++ b/hw/dma/xilinx_axidma.c
@@ -403,10 +403,10 @@ static size_t stream_process_s2mem(struct Stream *s, unsigned char *buf,
     return pos;
 }
 
-static void xilinx_axidma_reset(DeviceState *dev)
+static void xilinx_axidma_reset_hold(Object *obj, ResetType type)
 {
     int i;
-    XilinxAXIDMA *s = XILINX_AXI_DMA(dev);
+    XilinxAXIDMA *s = XILINX_AXI_DMA(obj);
 
     for (i = 0; i < 2; i++) {
         stream_reset(&s->streams[i]);
@@ -624,9 +624,10 @@ static const Property axidma_properties[] = {
 static void axidma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = xilinx_axidma_realize;
-    device_class_set_legacy_reset(dc, xilinx_axidma_reset);
+    rc->phases.hold = xilinx_axidma_reset_hold;
     device_class_set_props(dc, axidma_properties);
 }
 

-- 
2.53.0


