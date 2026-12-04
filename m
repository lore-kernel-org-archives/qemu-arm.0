Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A0C6606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:35:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Jtpb34k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLx2-000125-Ll; Fri, 04 Dec 2026 00:35:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwt-0000yV-Cm
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:35:12 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwq-00020C-7q
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:35:10 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f04fab527eso6203665ad.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:35:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362506; x=1796967306; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E0WvZwyTTnSoOpS1gAB1M9E8e7oJIcSFP42m8WgPrsA=;
 b=0Jtpb34kM1HYpEKCKfSa6PIWB6So1p8faah22G0A4XEfoXAJR7QHvV7Cbkg5oa/f9v
 mrKqYZez0JfoJlf+YaFsl49L+RN2E1ljsB3w0qaxrvsELydsxYC11vD1vMfby/+2Tm6E
 E3YBPF4jh/aaVxOpUPsFVNedpGaxY7Zkcm1vT1Reqk8W5OOFsSvu/DU7nlEx2TACIdcf
 mBJC7n3luyKBtkasaBdI8/2x6AIcAkWwgI8E2ve2r3oj9nhzrm7RrTDjAs9TAlN4xlCd
 V1g8h+miNOapm4P1dtH/2avTXwwGyYVbwtENuN5zehnrEhBf5C3gPNBVNjOc8HiiCBq5
 AOhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362506; x=1796967306;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E0WvZwyTTnSoOpS1gAB1M9E8e7oJIcSFP42m8WgPrsA=;
 b=xHdkFKi0wNcBeQompsVGhtSFIv5G2c0FiTwzu57oB1Me6JOPJXHXy/p14mu0j87J3y
 D89Osk4ZRYzOx3orVt3ShZz9Roy8hBjVUchJfYpx8NOyhvOMrk6ivcb8vmBHIeV3/rcG
 U5KjNrrE8MsKfTfxQALOF8k8iVWEXb7l6JE84LWQyGTn67Tz+fQvk0y+3wYMy51VeTTy
 pVqkdoqxl5+zMO/4BYbUnleo7b8ZLzczlTc0nRCy28URZzyrAzoa6XSC2mU7rZyOTgv5
 TwoPJsqi8/9exvgrNN8l56zM979gWrnb5ZZPFTbBQlOtdIrjdpG1x64kwmp2Z24udJIv
 vewQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFI+kHuc+MyPwg9uTQ7dh8gOzv3RS77E6Gi+3j8IUDQDcdw5gdt9XDdMEX1LNHxPbFU+z9Ub+mbjg==@nongnu.org
X-Gm-Message-State: APuU4Z9ib5PmGS/Li4vi+Ii3gF899lSh3oCG94N66DA87q0LNx7GMMmJ
 OjFST0repxQ20XVAP/j2q95/Nctg5dg6BV8KOCVBVggoY3W4DPEmyS121pwpoohrSRE=
X-Gm-Gg: AZFdTZfheE9bnDZVvhs6q4GDoZ4/7kFlaEKlRzhGvcMY/g1FSV4aHvrdbFhMUoXjmpp
 OyQgleJUlpk2iFQkG1n5pSeYZ2qtjFvNUKW90ob1yVStR+2OqVZ03HZ/8aH33GOwKXQOucm0gzc
 56fo2toFDzIwA2lLiZQoQ7T22ScZEcebRVVQ+Ba9M/1V3JD9hXZXBJ3sR0U8pSemVavGFEew4T4
 uuHzksf3kJNNdJ7cMSOn9d89yZmm9IVnakDbSB05lNAW7kNYkcFg8P1/jM94+oHMk2oQrBz/7uv
 JKePeV+0FVkGkYwgAWGrjQjtYbsW9ZQVmD0vYBsz/PGW5ERbSUr83m3xp+ekMf/O8vQThWhrQXN
 QVkXXW8RwSiPn0ZHCmRxI8P6W4d3zLmymqGykdGBi73negzEn5JvtTmG8oMadbx0suAqG7SO1y7
 vm4UuxpRW+hiwsllFtcERn2CwmqtNRSxfQs6d/2qMesuqavuRWhIDxno6328XadSKWRyeGkSw6k
 vs6Be9cglpDsM6y3ulk3EBsJFcWeMo8fxh6nIA4YfxLYbXkv8/QlXDvtWzEirmxh5PkveJX0BTw
 HcXsQApJSAr92NNK+iQ+NNqqMGf/dLjTH1/DnRs8EDow98PSVORXTLaeHFjVAdAnqwzuqJ1l71/
 hmRrZWDYpTTkd75N/Iix19Jxn52tcXKdAwrJOVT4ztxHZYSUGYfUj
X-Received: by 2002:a17:90b:4ace:b0:3a4:7730:33dd with SMTP id
 98e67ed59e1d1-3b5e06a9140mr721937a91.58.1796362506389; 
 Thu, 03 Dec 2026 21:35:06 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:05 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:34:59 +0000
Subject: [PATCH 4/7] hw/misc/mips_cmgcr: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-riscv-mips-v1-4-76f33ab672c5@gmail.com>
References: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
In-Reply-To: <20261204-misc-resettable-riscv-mips-v1-0-76f33ab672c5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair.francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Jiaxun Yang <jiaxun.yang@flygoat.com>, 
 Subbaraya Sundeep <sundeep.lkml@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x632.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/mips_cmgcr.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/mips_cmgcr.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/mips_cmgcr.c b/hw/misc/mips_cmgcr.c
index 3e262e828b..67ae2ad51e 100644
--- a/hw/misc/mips_cmgcr.c
+++ b/hw/misc/mips_cmgcr.c
@@ -186,9 +186,9 @@ static void mips_gcr_init(Object *obj)
     sysbus_init_mmio(sbd, &s->iomem);
 }
 
-static void mips_gcr_reset(DeviceState *dev)
+static void mips_gcr_hold_reset(Object *obj, ResetType type)
 {
-    MIPSGCRState *s = MIPS_GCR(dev);
+    MIPSGCRState *s = MIPS_GCR(obj);
     int i;
 
     update_gic_base(s, 0);
@@ -232,9 +232,10 @@ static void mips_gcr_realize(DeviceState *dev, Error **errp)
 static void mips_gcr_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     device_class_set_props(dc, mips_gcr_properties);
     dc->vmsd = &vmstate_mips_gcr;
-    device_class_set_legacy_reset(dc, mips_gcr_reset);
+    rc->phases.hold = mips_gcr_hold_reset;
     dc->realize = mips_gcr_realize;
 }
 

-- 
2.53.0


