Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E66606A32D
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:21:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrhkBmWj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2EL-0004O7-4i; Mon, 30 Nov 2026 09:19:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EI-0004L6-RT
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:42 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EE-0002M7-Iy
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:42 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f06ff94acfso49438675ad.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048377; x=1796653177; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BL7Khawadop6SMlV4pt4npwVXtVz9vKi8YqpKlyMoWc=;
 b=ZrhkBmWj/XVqDsvsAMx4pLma9lOZdnZMOsM0iuWDc3H7PoMAZ8AR5rWZzL6d1S0iYu
 ppg1S9QtWKgBJQplDkj62HeXtJ1Bb/apf8ZP8XsSlNWybfkUaoMKy+NGLAmzC7eDaBTh
 PdF3ZPLRkny1sNzVJva98w/pNFuqgdLp+4jiQ92rfwjXvL1j1QFfLROp5pxmr8+P/PLF
 SWC0rIEzZXtF042FUCX+SwF80yD+u82OzH8TjPsFjkCjC78XP72G9TS8kaLW3/r/sXuW
 47xRzE0pqMr4S/z46DbZb/nsvI2DTrRDp//Rd7fFDnnNvCrCdcvp7r4GS74YxgFk/fNK
 HAPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048377; x=1796653177;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=BL7Khawadop6SMlV4pt4npwVXtVz9vKi8YqpKlyMoWc=;
 b=dp8tBMoXkTjrrALTLcwKxQczenKYfVExjRDVwqOXQsiogK3ZrW0ZmMnQFDNwm4WjcE
 18DbNPc/uQbmbkK//CQKAie9NIso1R6Z8WIjH8IG6cMuILtCKB4TwvJ6WsTF3RkKO9Vf
 68Z9Alb2peBI11muKwKwR280N3lJYwfK+q0WFiPq/CBTU8G5J+z9dts64FCJuNAwWgTd
 onWav5j98RQLS39zC/IAQKsn9uhAai0kij7czdY7V/PxO61Bnpd8XdOkiM6ScJiGTvbG
 Cjqqq27g9cwQbvGMx2bgsx35nK/VhR9n7X7h9y4uD6m0pIDrULtsB9/FaCM3kE/ufH2Q
 Y/sw==
X-Forwarded-Encrypted: i=1;
 AL+hErE89NMqhsHqz9QOuwDd7fWRbS+ng3EoFH+2ozY+4n10yLzjGVALdYAUayF0Nqm9HPk18wax0Oi+4Q==@nongnu.org
X-Gm-Message-State: APuU4Z844tiq67k1R6GbK2Kxg+bAnyCxsOGCBmlD9AXWQhTLX0QGTaCj
 OcIHi7q5JYO6ODDlkWF51KTmZx+B35bAoFELNhM9lIy3r8TtTCnXkZiU
X-Gm-Gg: AZFdTZcKQXL6dTApk5hq8aqa7H6F7og19YKZj1UFXElVOFMgcktz9DeD01VmFFG9iPA
 nFLxFYpGiIkA86eY+PyZ0AeqYKNW7B9Fnn2FbLjxVPahYZ9tVZ0/3dxd4c9zj+tVqckU0K7MfGs
 S+nrA30oU+VRZqKGoAYP0PBF+4AgbUEtjJu8smos3OWQfx6abxa8c6RYlVGfDloPRvc4Mk6LXe/
 xa0Gy1DGdcKBRjRjbmsEuH4VRH7Q+/bNZOPdXkZkaULyGFGaK5wr67ImnbnIZcvQ/ahM7ct9skA
 G62jfly05oj2wp/aqLhCkBnWw+BESkttGYxl2XdlPqd5rSFmUd/EjTZfLEnjt4LQz4/F3zbvOc4
 szcOZ4pBL4+kzdewjradcfEJqsGMDl0AJbioQrIguqke6YbBy4W3vOBAdADmKbZ8VZipCnTJ5dW
 Jw4Wp7E5WD5yFrA5EJVMXoWQR9Dx8lNf5APt8FDEU7+4qZwQI4ZEt+e6oC4iwbKhiTREEpLhSJZ
 e4IDsz29IK7S5FvwyB8oXD1R0zBoQrkpdH6KEyaolkuIKKF9KPlR2zP5HDCHzA/A4e97UDK+eTP
 WgJaWkG92KpqY9PQTui0gygafJpCBVKUXw2HdrCQyA9rvo2IzFlEYtS7+W2YuJ/Cm0ZpWWBWdzv
 TdfEcC7N4IR4daF5PHKmK/7Vuggm+uhw=
X-Received: by 2002:a17:903:4586:b0:2dd:ad73:5b6d with SMTP id
 d9443c01a7336-2f03f1452bemr321636235ad.29.1796048377008; 
 Mon, 30 Nov 2026 06:19:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:19:31 +0000
Subject: [PATCH 1/8] hw/sd/allwinner-sdhost: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v1-1-363b45b4769d@gmail.com>
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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
allwinner_sdhost_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/allwinner-sdhost.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/allwinner-sdhost.c b/hw/sd/allwinner-sdhost.c
index 87bb7df..2becd08 100644
--- a/hw/sd/allwinner-sdhost.c
+++ b/hw/sd/allwinner-sdhost.c
@@ -835,9 +835,9 @@ static void allwinner_sdhost_realize(DeviceState *dev, Error **errp)
     address_space_init(&s->dma_as, s->dma_mr, "sdhost-dma");
 }
 
-static void allwinner_sdhost_reset(DeviceState *dev)
+static void allwinner_sdhost_reset_hold(Object *obj, ResetType type)
 {
-    AwSdHostState *s = AW_SDHOST(dev);
+    AwSdHostState *s = AW_SDHOST(obj);
     AwSdHostClass *sc = AW_SDHOST_GET_CLASS(s);
 
     s->global_ctl = REG_SD_GCTL_RST;
@@ -896,8 +896,9 @@ static void allwinner_sdhost_bus_class_init(ObjectClass *klass,
 static void allwinner_sdhost_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, allwinner_sdhost_reset);
+    rc->phases.hold = allwinner_sdhost_reset_hold;
     dc->vmsd = &vmstate_allwinner_sdhost;
     dc->realize = allwinner_sdhost_realize;
     device_class_set_props(dc, allwinner_sdhost_properties);

-- 
2.53.0


