Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEBA7606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 18:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIU0ugNn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYSJ9-0006qO-Ow; Tue, 01 Dec 2026 13:10:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIy-0006jb-Mu
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:23 -0500
Received: from mail-pj1-x1034.google.com ([2607:f8b0:4864:20::1034])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIu-0008Vb-N7
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:16 -0500
Received: by mail-pj1-x1034.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so6838914a91.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 10:10:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148610; x=1796753410; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QnA8cgffqNzWBf++ihOrL+F6/Q3/3aZNXcFSppauL/Y=;
 b=UIU0ugNn7QPMnUIp9aKt+ca5BeDMs2xmxeJBCf6cuxoWuulY+76bfPV641tiq6JgSS
 awbcb3xB/i207U6SNsdOtmN/91vUM8QwPPD3X3LoC1XuraatpfAT2+QnLN7bBZWoNNBO
 jojHcM6AXGXdob8aa8Go6B0rhwyeL7VZg+zkaH8njc9LXgbH4RbHEW8fKmY6OElVvkSq
 Bh2uKcCIz/bll7RVGqPl0ek9UK0RjMt0JZP4XzHqtwMlu439IoLP7sNBbjAgpDq9K768
 M4CuIFUpJo0+tRYr9UXeelWv8q3b0q6sSt6AxsasgT6tswUGo1m4cQLm/pFEuNDjMu3C
 5Z3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148610; x=1796753410;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QnA8cgffqNzWBf++ihOrL+F6/Q3/3aZNXcFSppauL/Y=;
 b=W3LMV53UlUBSvCk0wuBVWxwZjBKp+Aydc5Tg98RYtdGck7CbD+ZfWlGg8hM3298k+u
 oroFOUJOtBY9Ajhpy9dv6H3j1KFizZ2DtrwqZG0qRlY0MRaHJg4DUgv3kIZGhnOljYA1
 oyEI+UqOzd3TTuTJNaglwxNbJYDhUZ4czXIUXZE0WXADzp5KS1pBEZgsjxOMWlhnEn2U
 LARKYHQ0nK3grtYA6ZMVe8uGuseN/TCNJvXL2CYCN0w1+EW3jNZzfQ68bHxq/UbS616M
 3m1V9MrqROvKLk244Ia29PVlAq5yLt0Nrzd8Hj/cfYtfReIwNDAOVOGHzuJz1ZVsjPeB
 Ppww==
X-Forwarded-Encrypted: i=1;
 AL+hErGwIaI7xUjeSlUY7S9fvPVDfI9zo2fPv3ixT0Jd/2Zbjq7fmz7K9Q77VzqIMxMgoZhWNndp1qU5Cw==@nongnu.org
X-Gm-Message-State: APuU4Z+U/f+Lh9c1aDRl2D7gEmBCOFBXpaJWyFo6DIFt2J5HC65xfqP6
 NrlqX9s5Gs0C3g6xJwSZox8IMrBX8hFjFG4zJ9lrBnNAm8A3OtF91fNj
X-Gm-Gg: AZFdTZd99qx3ORmIJ0/vPqp/Wz5dk0g4KqWRAzoPh2AoiOBd5Ferfhf5XIwH5q8Sv4J
 F0gmNQl/VciDftVCYTZjb2iak+yhNCZwPTDlK8wzBJrgUq7H3n9L0uL4aqM3Z353oU+e17JYVD6
 x+yHNfxXuib7IXalrblZ/q8ISGf0t0Vhc9rtiKvG+hGmtKQ5p/Grv6WMZOKeJZ3XXMiRCYOB+Al
 Cr9b8H8K8/F5XIkVm+8DGO5bmp8IoHLaGrVLeI6dGn1kfJHfLHYGswjRrM3rV1cHvHRe6DiQSnE
 J+iCJkxSUH1YYtIPZfx0Mc4YOpGbfGGBTk0IO2rIUhG+XL8fRTfgbkmFi0NE7HVEwbkxo9MDMN8
 H+l7ftsgsZWLEoi7JP9Foc1uaLqJdrTlgsS1aTKt6JtQK4dBPouVf43ZQUSEyNeQL46IWTgxxkf
 eYzSqr5kH59XiMWZW/ag4AqIO+waAATf5Vw0LsYyCK66DtLUJ1r7feJ0qJT+XhHoyC+g9Ml4ThZ
 qPt/x2SnkSzOCwh/QmQdRpvHWTMNH4PelyNZfD06kiHJyhh2kDc24mKdmWmjb3zpQkMqpVsJi2U
 3YOc8o0qE/sAAWSyK6Ka3OE5q0fi1h1xYsVyR9QWEYvGcwT6E0HZxq2Qk2A8TncQ6X1VgwVdCg6
 wzYzXbx7s92e/tiNWwJGOUm6+pBUxBOY=
X-Received: by 2002:a17:90b:1649:b0:3b1:2810:dfd6 with SMTP id
 98e67ed59e1d1-3b41cb50c4fmr39128251a91.64.1796148609958; 
 Tue, 01 Dec 2026 10:10:09 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:08 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:06 +0000
Subject: [PATCH 04/10] hw/dma/xlnx-zynq-devcfg: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-4-947a4c5ec46b@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1034;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1034.google.com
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
xlnx_zynq_devcfg_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/xlnx-zynq-devcfg.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/xlnx-zynq-devcfg.c b/hw/dma/xlnx-zynq-devcfg.c
index 5608460..e344b4b 100644
--- a/hw/dma/xlnx-zynq-devcfg.c
+++ b/hw/dma/xlnx-zynq-devcfg.c
@@ -140,9 +140,9 @@ static void xlnx_zynq_devcfg_update_ixr(XlnxZynqDevcfg *s)
     qemu_set_irq(s->irq, ~s->regs[R_INT_MASK] & s->regs[R_INT_STS]);
 }
 
-static void xlnx_zynq_devcfg_reset(DeviceState *dev)
+static void xlnx_zynq_devcfg_reset_hold(Object *obj, ResetType type)
 {
-    XlnxZynqDevcfg *s = XLNX_ZYNQ_DEVCFG(dev);
+    XlnxZynqDevcfg *s = XLNX_ZYNQ_DEVCFG(obj);
     int i;
 
     for (i = 0; i < XLNX_ZYNQ_DEVCFG_R_MAX; ++i) {
@@ -404,8 +404,9 @@ static void xlnx_zynq_devcfg_init(Object *obj)
 static void xlnx_zynq_devcfg_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xlnx_zynq_devcfg_reset);
+    rc->phases.hold = xlnx_zynq_devcfg_reset_hold;
     dc->vmsd = &vmstate_xlnx_zynq_devcfg;
 }
 

-- 
2.53.0


