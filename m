Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE33E606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 15:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eoRmjY+h
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPsr-0002A3-EQ; Tue, 01 Dec 2026 10:35:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPsk-0001Wl-91
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:35:02 -0500
Received: from mail-pl1-x62a.google.com ([2607:f8b0:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYPsh-0005hs-LQ
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 10:35:01 -0500
Received: by mail-pl1-x62a.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so50795265ad.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 07:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796139298; x=1796744098; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VawyEfqcvsbTPTnBHJ4q+fblHfwc/03e6CI+ecipucw=;
 b=eoRmjY+hXF/6ZP8XJW/CVVpos2LLOwoKIGir0HZhK6W02AG6G2WNQy5ecYQAMwwVgv
 e+iX855AMXVEBCjZdpcdAaeVd1IZmHuey/B7IDXmo6N4H5ah4d33WtK4o+bakyKKVDzu
 gPMmY3US2mz0atbL7vkn5VSvyB4N3x6Jfc+dxS3w6XtaK2yVUV348rEX5/OP48SiDKXy
 nYcN4uPftvMky5SUDpIGCwQj9V0Yk6+uufNxLlv02QbjBkLUl0t4o3vIt2LZCXiZk8+c
 n/XZQUyFQNrxvGHQBJSBqu58TEMFLZdyzzGfmyFkp2F7SzKXYvQbr2bvn7Kd7TrmSnTh
 6BxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796139298; x=1796744098;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=VawyEfqcvsbTPTnBHJ4q+fblHfwc/03e6CI+ecipucw=;
 b=qFE9liYDL60OFtZiVFrB1gEo2nO2o0/FcYBtQzOXYdGXmKh/WDCf48IGkix8RB/Q0P
 +u1kkRq1lA3YmVos/oMeTw/QrA3urtwOXxGXHmOkoulz3582Pldrcgr6I8YlU/Ho30nH
 TfpzfoCOSQhb4pzrVuE5QEdSpolLOFUL+TE6dkUl7dNapYUzyTMLRt8TFulu8FcLRemu
 z7E6AJVzzanAXbGxL6ri3Tl39BfaMIVqqrKTDU1s7jPQsrrqEa74aRotfBdjPK8TvRg/
 xSsysN19omMHprQ2Ra+q80VOLyPZTO8PUQXzdHYe3GyHuhI/Hw/L1/sa4VYVQ6eeuChT
 6dYg==
X-Forwarded-Encrypted: i=1;
 AL+hErHi5RYMLzVUDEH2/GuCEhjXlhy225ijlOXPj1vHMPmXRJopxVoHZx0zbHJXhj1OfnHGtBxcCGVvDA==@nongnu.org
X-Gm-Message-State: APuU4Z8siG3+Uo56ryqUV+VbJWsPMueyeDzuiXEKwuKhdZ3qYaBQ5aC0
 YI5EUNvUOvufdUtrYadQfY+/0EOAlt1zEpRdx569Q+7vv4xb4bNrn/p6
X-Gm-Gg: AZFdTZeUcl8JKoJYoCvxuiHrbVziBsoOZsail+312rmjQuiEHx19SunCccRneVkLL7p
 nXGnmg8tIwu+JFJjfRb+cgn2IRhF2z9TGYDl5ym3Z7CJgmAopfdqAFk1eUpNcd5kSFR5VaTDShc
 TFj0iELu5fqfeEu5WkIfU0YyO3By/Snq07Vcl89/DztpwAN8SvFjgCW6L/OTULo9i6N/QGVtD3v
 EDmn8xuSOdhd8vVLNOfP2ZDvVJ9gBxzmsTfkD+acvcux+T1xTKqz/xcdul3gpi0/BaQ87sV27eN
 JI9IgmApODtYe8NuiSuq1NXgYZiLa41uPHAEZ/5MWKuZwc9M1pWgsZm+WAFaJiMKzQ11GOYDSqH
 PVtaTvBvMdLHh5glt9v+xUxQKh3F4Hv4MUCsDNQlRSmtUkI3x/ZTQsDTEcKEdopdJFXfOCZks6l
 C5fgU9OmIazOl+e+AdqAkhujEanqvUmm1UyJDsjEZZPi+q44PZlr1Q///Kz7O5wEM0RgKc2a21P
 0Ff6EYCShRYfovsih15NirAwPNM+iA/pm7vdqBW4I0Pj5r2ewDRs64j4wo0BkdaIi/m5LL3pOil
 UK3dpa//OE0HiZ8StNWqfT8eGPMjuco4gvu7PsUOeMitoO1KqumczXJmCeCYrwTMdY8Lto/VR5B
 I5tsQm/sdEFup4HLZJXzOok5ov1SkJxY=
X-Received: by 2002:a17:903:298d:b0:2e9:740c:36c with SMTP id
 d9443c01a7336-2f03f1ba67amr386246955ad.41.1796139298020; 
 Tue, 01 Dec 2026 07:34:58 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f08164dacbsm154804915ad.68.2026.12.01.07.34.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 07:34:57 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 15:34:52 +0000
Subject: [PATCH 1/2] hw/arm/armsse: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-arm-resettable-v1-1-9e01ca9e7a72@gmail.com>
References: <20261201-arm-resettable-v1-0-9e01ca9e7a72@gmail.com>
In-Reply-To: <20261201-arm-resettable-v1-0-9e01ca9e7a72@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62a.google.com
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
armsse_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/arm/armsse.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/arm/armsse.c b/hw/arm/armsse.c
index 8ea4caa..ea5787c 100644
--- a/hw/arm/armsse.c
+++ b/hw/arm/armsse.c
@@ -1880,9 +1880,9 @@ static const VMStateDescription armsse_vmstate = {
     }
 };
 
-static void armsse_reset(DeviceState *dev)
+static void armsse_reset_hold(Object *obj, ResetType type)
 {
-    ARMSSE *s = ARM_SSE(dev);
+    ARMSSE *s = ARM_SSE(obj);
 
     s->nsccfg = 0;
 }
@@ -1892,12 +1892,13 @@ static void armsse_class_init(ObjectClass *klass, const void *data)
     DeviceClass *dc = DEVICE_CLASS(klass);
     IDAUInterfaceClass *iic = IDAU_INTERFACE_CLASS(klass);
     ARMSSEClass *asc = ARM_SSE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     const ARMSSEInfo *info = data;
 
     dc->realize = armsse_realize;
     dc->vmsd = &armsse_vmstate;
     device_class_set_props_n(dc, info->props, info->props_count);
-    device_class_set_legacy_reset(dc, armsse_reset);
+    rc->phases.hold = armsse_reset_hold;
     iic->check = armsse_idau_check;
     asc->info = info;
 }

-- 
2.53.0


