Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90167606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:08:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zxW39UJB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLWK-0004de-NC; Fri, 04 Dec 2026 00:07:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWF-0004cv-8X
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:39 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWA-0002Dj-Va
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:37 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8a9f9473029so195543b3a.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360853; x=1796965653; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qDvC2O2KskD1O+CbRN0TGRflS6UuYWeRE0P47TY07Lg=;
 b=zxW39UJBdl9umhhn0cz7v/gC4kUkTvbtzW/5H+yOQStpVkRtj/qIjpS36cfwwkvsf0
 bsNpl7mVCz1xtOZqxDxQHLqMEjEdih+dfW0/rg0dDXrJqrQ2VLl0krQ2L6exuz38HI+a
 4whfm/GBAW/61hTv1JrsyyDGrG9enbFLpFZ4c9/UU9eP6h0UXIrX/hpgnnHkYBUyyIh9
 +6LS325RIAFbzM8KJpMyzpgF9QSw3otAOc5tnMNGC+jtmJutOX9G3vzH9cE29pH3hp0Z
 o+s/xwuQZUoStcc/2PfXu95vVpmH244fyWO9wbrqhqitbH3T7umurBlWl/zqRf9nCqhq
 B96A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360853; x=1796965653;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=qDvC2O2KskD1O+CbRN0TGRflS6UuYWeRE0P47TY07Lg=;
 b=u5K/m3rtKt5qkBf0g/rnJFmNY1njon83YmuN09UHQCM87z7Zi9c2zpdU6EG+x6APsd
 GiAax4vp+vsqPaNC+9/wU2Y1NdymT3iIG6PUNjPplJIgG0lsasLBiR00oLIJFJWlS908
 wSubNnea3H2hVFSIkR2pClgeh9SEHFS6nHdnxfYWeaL0jn9ZxNAWz6Kl1o0XFE/mTkTS
 /DVcKJoPQGPqT/5uFifZLPbJUc97McwIHeqV1ulbod0ZPOJ3x9nUtFisWjHXIKP3D1ii
 RLho8V32oHWim9HXFXSxLsJEjMHres91xZizREih3FsXdxeCeM5UJSO+gwPE/UpeXYkw
 2sCw==
X-Forwarded-Encrypted: i=1;
 AL+hErE9tfREL3mkowwYuo65rX10E1guLGFi532Ef+7QSapq9qufRFmUqFWwRxvtrrBwRlMsDoRD8HsDsQ==@nongnu.org
X-Gm-Message-State: APuU4Z/xObr8oD1otZ2r9WAzQvUReIYxAkqWHg/u7Rms0K3nvOWOfYmI
 vKVj8J4c0DBvaOdogXCcqcNEz1elEVDgUjb2TG1Ve1Du0pa6xHESQ6Xd
X-Gm-Gg: AZFdTZcto69zhEOx3uKMf0a/kP1J7nIMUrGWwltihCzGqasPzSBo7Y/HRw4VGX67Gd7
 jK/GpOQ7FauO4iwhoCO0Kf+IMESZ/vxCTo4bHJe4th7ZpbiR+n7Qt79XQkDpiWOcR1OAWJRZmmI
 yp3RyX4w0vEj54HWtfoIfvtepLMWXnAoPRxYb4Fj0YPT3OTqbuI1PgCPMJM+G7G0ISGk3qKdvO/
 A3BIGucaNvf/b3Q0AtBl04n7nA1m+tJUKaD4nGzcr6D+4/+IoyKQT9Lo2ufqyJOfMoycH+tOylM
 Qt/yH0+MxJJa13MT21E3oooNIN7Z20xjhkPqw7gIgi7BgNzfz3cAAi9jYJ1PVme3jCW4LTfaw14
 Yjzfz93oNOYBgxzx/NQApbXRsfZFlVe9KZsTQySm1vYvM6YSai46wJr5dUfEAYSsbARx6QVvx4a
 39BuJrckIZqj8Er68HOZIzh6Lar+jPMhycTlNX68oZYIzapeNLwt8WgRTerhzaBnxmlwonZpSZ9
 QNScJebQvcZXu/HBnNK8GmB5/JDDGyezZHXYjyDMgqdTRuq3xe5RITqaezkkYctBVIkAYXxPeV5
 eXX65p0eKUwGDDMEshL6q+u29tLiBMmA7rW9ojU94/czLJikRNoClzljoJvPxEg8qSBsetsBEBD
 Pt+YzpaNZhtjuJ5E0lMofxnwgLChvoQY=
X-Received: by 2002:a17:90b:2d8e:b0:3ae:533e:7e40 with SMTP id
 98e67ed59e1d1-3b5e0649eaamr753550a91.23.1796360852711; 
 Thu, 03 Dec 2026 21:07:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:27 +0000
Subject: [PATCH 02/13] hw/misc/arm_l2x0: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-2-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/arm_l2x0.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/arm_l2x0.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/arm_l2x0.c b/hw/misc/arm_l2x0.c
index 039f1b0f2c..ea20a0ffc6 100644
--- a/hw/misc/arm_l2x0.c
+++ b/hw/misc/arm_l2x0.c
@@ -145,9 +145,9 @@ static void l2x0_priv_write(void *opaque, hwaddr offset,
     }
 }
 
-static void l2x0_priv_reset(DeviceState *dev)
+static void l2x0_priv_hold_reset(Object *obj, ResetType type)
 {
-    L2x0State *s = ARM_L2X0(dev);
+    L2x0State *s = ARM_L2X0(obj);
 
     s->ctrl = 0;
     s->aux_ctrl = 0x02020000;
@@ -180,10 +180,11 @@ static const Property l2x0_properties[] = {
 static void l2x0_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_l2x0;
     device_class_set_props(dc, l2x0_properties);
-    device_class_set_legacy_reset(dc, l2x0_priv_reset);
+    rc->phases.hold = l2x0_priv_hold_reset;
 }
 
 static const TypeInfo l2x0_info = {

-- 
2.53.0


