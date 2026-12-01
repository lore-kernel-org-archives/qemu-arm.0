Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5B62606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 19:23:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOieHtW2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYTRg-0004wC-FJ; Tue, 01 Dec 2026 14:23:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTQ1-0003aB-7T
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 14:21:37 -0500
Received: from mail-pl1-x631.google.com ([2607:f8b0:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYTPz-0003mj-2K
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 14:21:36 -0500
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so106240205ad.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 11:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796152893; x=1796757693; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dJFm3JsO9ge+KFYXbvCBSSHVxy4GeEpRlHSqj1DKTe0=;
 b=qOieHtW2V6nSVf9+1+tHpX+8Yg/mKWK40T8NSaxMKJtLgtkE1YrAdTWTuOLo+QoTVS
 fheBxhOT8G9xGCssA/JkK6QlkuQOVJwfsH0c/jim03FbgavwRZlBqAoEMaLMqkyt9kj5
 EaBnehKgcnzsqdHRo71yVMf29qmMxCZxcbunhlQxGAYLhvhX55e4pZhszIjiPjGY+yDQ
 dD4bHy9cIpocK+jwRxQdIeWj5y5QJEM2GVWskkSLguv8tybN84QzBbeQf5Emlq0o8ox2
 0gx5XryG0cQ4uUUc8WNAEHGO9zzBeH4KKQaZSqYGRb38wlucJY5IlImZwpNr+CNeCpAO
 pm2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796152893; x=1796757693;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dJFm3JsO9ge+KFYXbvCBSSHVxy4GeEpRlHSqj1DKTe0=;
 b=tpz95iHJ+EJZODkzE/YCWWtW5OrgfrYiK2kcnyNZwtZP2Vb4EdlisL5wN6xV94H5Nd
 TMKtIANmGQW6egmNG2T4DjufR9MY2CYh5njXkIeeX4srX78JpYvZdohiNxcHeRA6bXl5
 FRQF16VNc/v3sNPXEghdwYugDR1IU4AXkPGy4SK5GABMGlU/XYrzJGe+piUoOVN4wLM5
 ihklaFsf728VlN2y5k6Xt2sZ1LgJ32BvP9WTJJwjkUeqWCTQmkmlcFeyVWdxkfUvzpr3
 q/S9HUFYHW/g+t9RCDvTTX4SRUmnODLoXha846uov7MqhjkHiD2w5rJoImjjgmUUr5IR
 kd3A==
X-Forwarded-Encrypted: i=1;
 AL+hErEtsDhD2v4reOuoVutyU4XP3MoUGVoZfWJHH8s1/+RTriRlK5fdI8xRMQjrpdE+lXmCsJDTg9IJOg==@nongnu.org
X-Gm-Message-State: APuU4Z/VurmEOBQftqMqS3vnZFlPJfw7KYFuBWtAJ2DPyITBfrVRQSVv
 WdFTfqsBzPTN8ZvK1LqhJHj0pBigcD7ViKt0oa+mOkHGROILfz7olS0o
X-Gm-Gg: AZFdTZeAfdfOeN588vu8vw9pIqbPN7d9JvjyNBSXncjhyzmixyM6TUXNfUA5/v/pkKD
 BD099EjRSC8LEZU1UnCFeeSW5WmAkJy83n3gEvQovUq8/xmBEpaAn40+kDiE81anSoPmsJpOuqy
 OtCfeQEXYq6htsZ9c4bp/9dgYh+qZmUxckYBdpbxQRXsuxYX8xNNRi96jeOfe1SlixG9oAH3Ahh
 Nov9DBbMfO40UfpDU/z+nFzKJqmy0K6S0h4bSU//skHjOPPHRCLunjKHrZHAYYpXs1rFScWnbll
 o5FqYO/C/h1CNlnwEwt7xF+neqYO63I73xqThwo4uj3foNEgrW/LTRFWhHvyoQdgFDAD0b5APo2
 GStybC3Ky0UJZurcftyNpp7tqx8BPSw9xTSIqEdpwvtI5rH3ex65X2sg5bLHO0kaforn/cu4jEo
 SIFR+q2VWJkKES2GopjpsXhN2vGz0jKpuWjBhyzWkXBSE8kfX4Pqedo0rZNrimAELQaUly0e0HQ
 wUO0cg3sezhWQ7Z4lvyvAjj5TRK6NAJqsCvqtyjA2rbeDmpyamJNTXwoDJU9bpH0jcmXvBjbv0m
 HG5ibwEFIDYWK7NI4ynvVqH8pnR2y6XSFKGweRrVq/dimsUlqrFHBDCaLNDNuEdBeSW2PfSymKJ
 OKCjw00wh8QNsN7x2vM3OTNDNQnPEMOPoZJRgMeaYKX8k1C9PaHL9
X-Received: by 2002:a17:90b:17cd:b0:3ac:6fcf:91d2 with SMTP id
 98e67ed59e1d1-3b41c8fe3d1mr40693927a91.19.1796152893221; 
 Tue, 01 Dec 2026 11:21:33 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b56bb13205sm15511580a91.14.2026.12.01.11.21.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 11:21:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 19:21:27 +0000
Subject: [PATCH 5/7] hw/rtc/m48t59-isa: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-rtc-resettable-v1-5-a447e795eaf6@gmail.com>
References: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
In-Reply-To: <20261201-rtc-resettable-v1-0-a447e795eaf6@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Song Gao <17746591750@163.com>, Bibo Mao <maobibo@loongson.cn>, 
 Xianglai Li <lixianglai@loongson.cn>, Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 qemu-ppc@nongnu.org, Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::631;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x631.google.com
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
m48t59_reset_isa_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/rtc/m48t59-isa.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/rtc/m48t59-isa.c b/hw/rtc/m48t59-isa.c
index ea0f307..e40746e 100644
--- a/hw/rtc/m48t59-isa.c
+++ b/hw/rtc/m48t59-isa.c
@@ -83,9 +83,9 @@ static const Property m48t59_isa_properties[] = {
     DEFINE_PROP_UINT8("irq", M48txxISAState, isairq, 8),
 };
 
-static void m48t59_reset_isa(DeviceState *d)
+static void m48t59_reset_isa_hold(Object *obj, ResetType type)
 {
-    M48txxISAState *isa = M48TXX_ISA(d);
+    M48txxISAState *isa = M48TXX_ISA(obj);
     M48t59State *NVRAM = &isa->state;
 
     m48t59_reset_common(NVRAM);
@@ -117,9 +117,10 @@ static void m48txx_isa_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     NvramClass *nc = NVRAM_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = m48t59_isa_realize;
-    device_class_set_legacy_reset(dc, m48t59_reset_isa);
+    rc->phases.hold = m48t59_reset_isa_hold;
     device_class_set_props(dc, m48t59_isa_properties);
     nc->read = m48txx_isa_read;
     nc->write = m48txx_isa_write;

-- 
2.53.0


