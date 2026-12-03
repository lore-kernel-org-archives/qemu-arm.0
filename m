Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6598D606A332
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 05:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNuvBAe9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYz4x-00078R-NK; Thu, 03 Dec 2026 00:09:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4n-00076p-2K
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:09:52 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4l-00061t-2M
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:09:48 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cc4aa18f9afso5782327a12.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 21:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274585; x=1796879385; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=LWykjLP1OfuqeSD7qM7qb+ni4yZEDx7AbZWor/Gg970=;
 b=uNuvBAe9Wis91D5cinl7DMdxyFy9Q7bCilbAlTxpXcI/LMMzkfFsodfpdd/uRH2AEk
 J/+xskq9/GmgtxdRXlV6PPPs45a0VWBA99ByvsQgFem5iVOt0yMHCOKeEPFEniBbU753
 wG+EJfUdbORSVDZioHC2yFamqXOrU7EE+xoStdl83RqhMQj6jPPYOvsJgW9/CX3c0r50
 LG1h6TgstWZbnhr4UqUzy7pwJj67ujyNOvWh4n8ONanZn93vKXa5vasqYHyPtiF4dZJ3
 zGwe8Ig9UWeqIiJjYFtFSMpGn855FQWMsOqJ63twFSl1fj38Lph3m4PcB/FuOjUCrZgB
 rSqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274585; x=1796879385;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LWykjLP1OfuqeSD7qM7qb+ni4yZEDx7AbZWor/Gg970=;
 b=lEDc6h0T4qds5bUTuleJdFk16yrpFlDpUc0aw+wR2JhNIgIFhPs3Dr89mhEqICLhkE
 uQqt+Bt1OIARLpjpNRGZLUSpG8TXTJFiX5Cg6hoQ7AnE3wdAjNoLPf84Qt8I/LWsLnDP
 +SWU/J5r64aPbxHf2uGDfinKxNlsqg+xxhbPK1FRfJTvYth9pESAnxdqVsdfO64+Pu2P
 X6l7ZEOhAKqXIhTLZySaNf8By8Yorab5wAJnwvu+B3rkSQWf4bYvuVFVw+qRY1q/Z7D/
 JeW7ytpSgDd5NyaP5d8nI7+D+kvbgsSFEg0b8RLIL09bvLFMvpWL2LDUjl0ja3c+kikZ
 +G1A==
X-Forwarded-Encrypted: i=1;
 AL+hErHCUSzbF+kK7Wfv0/XBAsOAYLfRM5XoBiAjtDHBRNJT96bHIVYBQpVFdePus4QkhyWFvYQH/LJzIA==@nongnu.org
X-Gm-Message-State: APuU4Z8O/QgjlJ/WsmbnboMHsy/2D41mZd+VfkLOgjV0k4A5TgX3W/AF
 2wr2/OVZLG/hG4UDA4hS2ueP6fnrVP8G7B0UzZpTV9a9RCEBpnzV7KU9Dld+0hck
X-Gm-Gg: AZFdTZdh3YNUkliJu5fzx9vve/TQwS1aAsVZCWlCkYaGIuiA8LvheG4uW8m81qaYQx8
 hLLgwJ4JwTQRcWC2/hYrD/iWUOdJMOxUyyk/3HvldIldYaUVD7UkEi3eS8enjIuF3MMnlnZBi23
 v582UteAiWe9opgEYn65DZwll1rKCMUTbyGYg3iqYv41OgVcr4YRHa/zUXXUiDzccltheNQU8KO
 7jmeFMPdAOc9Eg4DNGIsa9rIdvzhynPyRjeJjfQLODjg6TWHbt8l8uMJUuYehwJbu0+kfbivy3N
 cHa91lnSZlotuOBIbt7DBS7MNUhmVmvgwT4WzTAR6QvHbYq43mabcsmRWeyWH+aFy/rLytUxqns
 CoNF825SPprkIO0bPuyNab5Q7Tc7poEOdGGd4fodjhgIUllLPaiMtntpAXOumc32khl+/t7YJ25
 LjR4b+Ke0nhjgEJknxB1E1zzIua0ffDMAGBfTyBiYD7kB6PTpnZHM7qrsA9BCHnpsjQCWnyT61N
 cFwXGurSyfylSWbCWz+xRo96Uutgc2bzl7IZQIRR6aWfJrgw2V7B/j7iv8JIgx/tOiPSHbqswUw
 bMjZb7N3aLp/9X98Ch/ElPTRvUHoazrsW5Bh79zt3epArG2LtIOZSxvgyPJ5ayosNWoW13dd2pX
 1Bpf2nhr9BIrvddfshbUlAkEvhOjoXow=
X-Received: by 2002:a17:90b:3f0e:b0:3b3:fc1f:a5c1 with SMTP id
 98e67ed59e1d1-3b41c8fed40mr43789018a91.28.1796274585342; 
 Wed, 02 Dec 2026 21:09:45 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm18063867a91.2.2026.12.02.21.09.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:09:44 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:09:42 +0000
Subject: [PATCH 1/4] hw/intc/armv7m_nvic: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-xilinx-v1-1-678098a4b557@gmail.com>
References: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert armv7m_nvic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/armv7m_nvic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/armv7m_nvic.c b/hw/intc/armv7m_nvic.c
index 1f7209f6b6..b31949be86 100644
--- a/hw/intc/armv7m_nvic.c
+++ b/hw/intc/armv7m_nvic.c
@@ -2650,10 +2650,10 @@ static const Property props_nvic[] = {
     DEFINE_PROP_UINT8("num-prio-bits", NVICState, num_prio_bits, 0),
 };
 
-static void armv7m_nvic_reset(DeviceState *dev)
+static void armv7m_nvic_hold_reset(Object *obj, ResetType type)
 {
     int resetprio;
-    NVICState *s = NVIC(dev);
+    NVICState *s = NVIC(obj);
 
     memset(s->vectors, 0, sizeof(s->vectors));
     memset(s->sec_vectors, 0, sizeof(s->sec_vectors));
@@ -2809,10 +2809,11 @@ static void armv7m_nvic_instance_init(Object *obj)
 static void armv7m_nvic_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd  = &vmstate_nvic;
     device_class_set_props(dc, props_nvic);
-    device_class_set_legacy_reset(dc, armv7m_nvic_reset);
+    rc->phases.hold = armv7m_nvic_hold_reset;
     dc->realize = armv7m_nvic_realize;
 }
 

-- 
2.53.0


