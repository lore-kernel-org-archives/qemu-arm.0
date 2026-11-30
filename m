Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF91606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:02:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=upYdclL8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1wB-0004Gc-JB; Mon, 30 Nov 2026 09:00:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vy-0004Ap-CC
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:48 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY1vu-0006R9-Ki
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:00:46 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8b6b22be970so3911460b3a.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796047241; x=1796652041; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=j79X3BgMzy+ibb/et28kJp5HZGCZFr6NYkoNvgYKvoc=;
 b=upYdclL8zc8eeoztjlOdqOwAoAErvQ24m1EfqfJfMAXxmhH710hnOKU7V3CiejXTVF
 XwL8nqDHSGZ9299+lJW6zi+dtoM9U+/ZECweH8pPcv1xTg181tM5yvVhMdh5HFUxZHaZ
 Il1K64pGfyqBZNQ3EHtTC1BM7aCHFNOXJJBPknH8J7gjmNbyuikdfWsATv6y/MoFdnzu
 Tht5W5vimaVPOZ71lBcM0ugHLBJLDH19ChAneJlFX7d1n2SFxaR2HKzY7q0ASkTa5BZf
 cM/sSmjdiiQDeTZXVHFLc4MP7ir9KWDmyyRnVgJC7FtzW4KsS2DlnW+qtSvMpeBRdgn3
 rwcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796047241; x=1796652041;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=j79X3BgMzy+ibb/et28kJp5HZGCZFr6NYkoNvgYKvoc=;
 b=1xiGGKnSgi5Lrjl5I6z7KxTwgedjOaO9Mvh/nQ0+TaeBMOT38KYdHrESAGwG9OWLWq
 EJDY5E4OSmu99wqZkWfKe9fxFnj5LxtHqfCpZtGJb8liwzaw8K5pEbuPT16w3HRq1dle
 WLdEm0Ubw5ZEd2/Kf/vEThjkhdXSGHoKL1hdgwVM1CtSIIK0eO8PbasrQbyJYSrAqd3c
 5UVWavsHkM6c//cd1plnnWm1BdDLmnYL1QmmmC86b+8NTyka+WBL5rBbIpDUF/hE+Vgh
 KEWJQu6B6xxFdzUHEUFufrCfCO68ILnkvUmD4tUupjihIFSPtr6Y4J5jHUmfqn9D15gs
 uTMA==
X-Forwarded-Encrypted: i=1;
 AL+hErHYGEUGuZAtrGua99CJdnwRHue6j9UScR/oFqjsVwoBnOQ3gfowj0qpgvBLkG3rxQYD+OEPht6dWQ==@nongnu.org
X-Gm-Message-State: APuU4Z/boNaJKR/Cm5qYNcr28OUxCgFGd3wXEqeV3JqueeMYpq1ms/k4
 2CBOmrk0UbU10H5TcBXeJJCnbrxZi95YRB9gn1puJ/FiVIwJRUbX39+G
X-Gm-Gg: AZFdTZe1IRF1AfQFzxeXbafgyua8QXRw+yj3QyFPgAjXbitOAjwNs7ohoDGbau4QUHI
 X3V/koc167c2+gv0VC1U3xLMVJf1geAw2liTA70qkdsuzwyBvfWs/rl6NKlnKhpCGgkn0VFud+p
 dQSjmCOeJkngNcKGt7z17UkyDbKFdeJKgc1Qp2PxENDSHQ7oQRvXd1WuWuCYCpftT08rPmmg+OG
 9DMSBfc5ntGjzk6pBGkCObtTaAV4MOr/pnlDAWKUc3UQXBAyHCloiiOWVILMUYDeNEtF4s+gYy7
 1A5itgX0Q6g2e/DxKMWfVJ5+vUg73Aw6+ggTElaALg/2Qmw5UGZvhCeU4gvQ3iWV6kOGqir33ZU
 I3MjeYRYO/FqF8wauWLVMlkfTjfXZmUFa84eWPyhrYB7VAfDF8GOgkQsROPfSj1rSYQrlj6kgUL
 0v2MmP4S5yls+iocX5TWFn9g37kXLNcnI4jKGxyoWTo1Favdwdtg151LDeM0s+ngsncfltm/YGp
 zORNjoaS7XXJWbcfBvlaXps9IR651jKG/lTaXJD3vlFygEi7BdedsecdzboZDaxElJZEP9TyTY2
 Kk5DTRQYzN3W33RcTzK10IREr1GKmZYNhu1i59coV+EQLuR5ReSTQ545ZfZzIKmR8wMYoZvs7EU
 lss4Oam5xA+gKpKQ6VAV7ZEZ6OIQM306ef15AdabBc9Cx7MliJF8G
X-Received: by 2002:a05:6a00:3687:b0:8ba:f51a:1bc1 with SMTP id
 d2e1a72fcca58-8c87c38be55mr29835904b3a.24.1796047239592; 
 Mon, 30 Nov 2026 06:00:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c908a56acfsm17014413b3a.23.2026.11.30.06.00.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:00:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:00:36 +0000
Subject: [PATCH 2/7] hw/i2c/exynos4210_i2c: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-i2c-resettable-v1-2-20fd09c9c35f@gmail.com>
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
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
exynos4210_i2c_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/i2c/exynos4210_i2c.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/i2c/exynos4210_i2c.c b/hw/i2c/exynos4210_i2c.c
index 9fac588..95f5583 100644
--- a/hw/i2c/exynos4210_i2c.c
+++ b/hw/i2c/exynos4210_i2c.c
@@ -284,9 +284,9 @@ static const VMStateDescription exynos4210_i2c_vmstate = {
     }
 };
 
-static void exynos4210_i2c_reset(DeviceState *d)
+static void exynos4210_i2c_reset_hold(Object *obj, ResetType type)
 {
-    Exynos4210I2CState *s = EXYNOS4_I2C(d);
+    Exynos4210I2CState *s = EXYNOS4_I2C(obj);
 
     s->i2ccon  = 0x00;
     s->i2cstat = 0x00;
@@ -312,9 +312,10 @@ static void exynos4210_i2c_init(Object *obj)
 static void exynos4210_i2c_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &exynos4210_i2c_vmstate;
-    device_class_set_legacy_reset(dc, exynos4210_i2c_reset);
+    rc->phases.hold = exynos4210_i2c_reset_hold;
 }
 
 static const TypeInfo exynos4210_i2c_type_info = {

-- 
2.53.0


