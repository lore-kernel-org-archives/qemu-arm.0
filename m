Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CD1A606A32D
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qwYD4SvM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLx8-00012r-Gc; Fri, 04 Dec 2026 00:35:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwu-0000yb-BM
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:35:13 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLwq-00020R-M1
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:35:12 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8b271e573adso255853b3a.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:35:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362507; x=1796967307; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ixviq6Vpy5LaIV0oYGnlIHImspHGVEzI1YUkSdtt6Y8=;
 b=qwYD4SvMmsSjY9MCAWsmBbgOorPuR+e+65Ip0GB91B51WS3H8gM15/pWkmVtyHpHul
 nVqHz7G6THaGsaXio6dtAv/VEj1C7qv9tcBC7PcvvTPwN20WjzpW1i9+0VlRjIE4kTBL
 bqRqfPzD1jlzSlpjlb8atWPX8F/GHWLx80zIk4qb3XNIu1TrUlCBPM3z7lCSoMPvqGuE
 9megYp0MRiXpzEY2QApRmonJdYPzXvHo+0rkAsN2NTqB9orj0hw2fpzaxT/OmEh6kcyC
 8CatX2+WcMKH9IDH87Td/a4Qxp1C+s2xNTjrgPzdetcT2O269a/h601/Xv1Pq9Z7pCsO
 6jfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362507; x=1796967307;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ixviq6Vpy5LaIV0oYGnlIHImspHGVEzI1YUkSdtt6Y8=;
 b=KjB09WFaJu0489okIEvbUpFuasQLYDOqShPKL6+zGFLF1qRxML+IeBMr6mJ7ah+73Y
 AmAv237NqTKd0ssMgbHG4ejT2HhgpIMh0ok2K7Y7BIwX5jE2uHASYGvTwDuYjYUEjMrz
 OZKFLr2UsJmUjfn/H6C2B7F2+OC8x/CwbmKpIB7jwfksYBiH9i3efDBJV7I2AxeHYRDT
 4iwqvyktMJG4G5uCg1Mtwkhd58nnJk/oFr3QVB6xVaQ27lowvI+YT6a3jSSPiUcvlnpT
 en7WvW8ss4v8REv5344KWVLA6yjvv8WJYcDrIxzBmorValmdbyNsCexxlIpKwHsdG/wY
 bxcA==
X-Forwarded-Encrypted: i=1;
 AL+hErHPg0TItG4v86+BuIqQFaYe3Fm5l3wRqUz0W7omOPZEO9lTpqJlDiDRs9agLOiwGTUAO5cVx0WsgA==@nongnu.org
X-Gm-Message-State: APuU4Z8qbZ+GdJt/dQuwJfPds2rTgGPfxk8pXffOqoqffLUc/9jr6Kt7
 iD9/4v48q481iwwSZjPtXVdAapCqvVIhgSgup2a1R3KLSuHwOyzZwCjv
X-Gm-Gg: AZFdTZfYUuY4s9O+AcwSy288wD8R641HnxeWvUDyEQMNMWX66a7r1bteE3jnmXTeHh0
 g8wKFLPcqrRoeP5rXdjvHSdX3ZtpDlY90Yq43Hq9202oHbifstGTYY8SOYRKjhwp3eoy+ups7ZZ
 NAPS/cP1rDaCaqGwquWmZ49CncAmYxPl6x2uhRavS72/YjajISLU0XAHQlPb84K28BwsR0coeFf
 pGjZ65KYpRhJd13aikLoYvd+lkonzshUswsOsW4/hQ7IZgI0I66XelPYSmk0inDaT2mnOO3CoaL
 oayfPHmG9MebEQV7lTKi/+wAUHVB3MJJTklg/4D0qpk6u5zxed07zsyoDCNSwWI7271Yu6KyEBK
 /vj3eSq48tWaLhTpOrinXg074E+awrzHz/fSagFFSqANanRf+DVl0IYxwm5gdZT5wBfXSk29C2G
 vOM3YKtCBrh1wd/2Qc0GzXZSPG29cz/s2SfqQUcNe7txSc6Y+amJ70E9pPJ1o/dU/MNL9kvg1PH
 48tHmMrYAcNCC2HPkYGm2Flh3berIZAzyVn/+kykz7I+o3g81fYpgzRs69PTJBkR47RcRcVfDH5
 zFfccI2EvubXjTyOkULb2wdGTmZAZbv1xMRDe0HyeI5fF9Y3dHcyyFlHXHgECY3iDhHrFzIklld
 7x7I+AsoSPmFUYMws5QxUztCxrWhk2Mc=
X-Received: by 2002:a05:6a00:a245:b0:89e:99a6:4671 with SMTP id
 d2e1a72fcca58-8de2e0efc16mr1003303b3a.36.1796362507338; 
 Thu, 03 Dec 2026 21:35:07 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de130a15e5sm745029b3a.40.2026.12.03.21.35.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:35:06 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:35:00 +0000
Subject: [PATCH 5/7] hw/misc/mips_cpc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-riscv-mips-v1-5-76f33ab672c5@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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

Convert hw/misc/mips_cpc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/mips_cpc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/mips_cpc.c b/hw/misc/mips_cpc.c
index 9ce37514d5..9758e73081 100644
--- a/hw/misc/mips_cpc.c
+++ b/hw/misc/mips_cpc.c
@@ -141,9 +141,9 @@ static void mips_cpc_realize(DeviceState *dev, Error **errp)
     }
 }
 
-static void mips_cpc_reset(DeviceState *dev)
+static void mips_cpc_hold_reset(Object *obj, ResetType type)
 {
-    MIPSCPCState *s = MIPS_CPC(dev);
+    MIPSCPCState *s = MIPS_CPC(obj);
 
     /* Reflect the fact that all VPs are halted on reset */
     s->vp_running = 0;
@@ -170,9 +170,10 @@ static const Property mips_cpc_properties[] = {
 static void mips_cpc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = mips_cpc_realize;
-    device_class_set_legacy_reset(dc, mips_cpc_reset);
+    rc->phases.hold = mips_cpc_hold_reset;
     dc->vmsd = &vmstate_mips_cpc;
     device_class_set_props(dc, mips_cpc_properties);
 }

-- 
2.53.0


