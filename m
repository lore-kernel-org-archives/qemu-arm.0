Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCED7606A332
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVGhopMl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyrv-0006dL-8V; Wed, 02 Dec 2026 23:56:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrH-0006M9-Nh
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:53 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006zT-Bt
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: by mail-pf1-x429.google.com with SMTP id
 d2e1a72fcca58-8b5e5e64494so7468976b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273736; x=1796878536; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bOfOv8dDApFR/2VUdIkyVH8Cqua7RqEo18WlL2Sy2fA=;
 b=gVGhopMlbE+iymXBbXoZjJOrWbgV+iPQLWgN4CideSlDBAGe5k3Ab3iUrW5JosDVUo
 J5ArlIQsrSFC07XXCeuUTm4iRTRIWkWUzuASWJDYgLDN+V5TsHQI7uzki5bk87mRqUXZ
 Asxjb20+DPkbqzhpKI/QcFYXbkOcouwR5QYRtqzlZvlNkR4QPBWb+mDqK7euxmFh4Og6
 dmFpwST0T0RKiXCGIfnOvwtbUI1JDb5ZcaX4AjiSLBH/sU9//ncPxMCYV+Q0gWVvpMeR
 sFkzKFwymQdGNamAgKfqNmmK38zMJ8aV0AQBqFo3bGZG7iieJkMyFMQVPjFjlGGfHH+8
 dUXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273736; x=1796878536;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bOfOv8dDApFR/2VUdIkyVH8Cqua7RqEo18WlL2Sy2fA=;
 b=1U7ddK3cBsT9KSLtwJKCNo3UU9WXByDUddDwyx3olC9AQtsFFT/gSzr+5L6B3rRliB
 tVC/mOAb5v2fKJQVAFEoFUy/EgBrMVNN0rglMuki2GR7yZ44g43yYvauQpoyQtMclfKt
 8R/+R6t9Hivsh/A/TpvgBqUZMbOgwhfZuo12iAFRYmwi6kdw9eeSSZI7npaITVYN5qqD
 4nbfYSD4ZV+2cihXCeBz/DiDfFwiksvbDXLZEExkUyxFXVVBfNW9Q/KPyVHH2EeobvZ+
 MiihKF6JVphegjjNyvtEwnLCfcosjYJEWw2NBg5fbwsZZLwASUPIw2zpW1lc7vZtAfEv
 U+oA==
X-Forwarded-Encrypted: i=1;
 AL+hErF0khKjzT0ilRAq3J4nJ0ysutm9mX9xmwWmRGAn5u8DiIE2v5ku6lj4J2GKoq11auCalht39R2cNA==@nongnu.org
X-Gm-Message-State: APuU4Z9oBhRcxYz5HzvwbFDZLYaFCVXnEkHgO73ZlN31AIWoAWSwQriG
 VmmDOB3XB86PpyBG0cwyoPKd8Tw0oemMngaDmZx69bJD7YUOH+7BbcwZ
X-Gm-Gg: AZFdTZezO7QpuNCz1DgPEmgIJiLdyDzuPh/5AWjZ6BxHSRFMQtBmhpeQOFsR8ueY7KN
 RrlmDQQTbJzjzoQS1J2cQwE2e7loWATkTYNVam9VMsa/z5zvXQKIOaWJ+gzS8DZmdMPGclVVfTr
 XQHQEujoYjMiZ2U0bmfiprJY2tUDP+syOtzQGJfpq1FUoYN0J7jQ8pe8oQHoHFfkwgR9eeuZmyS
 FanM+sxeVJDpViaGsvZJFrd2OQ4+iiOXdXyr3bE9rHF5ORlysdmuyjnrL/+FPoefEXGLNBS55Bg
 wp2IYrMnb6Jti1dcwe062rcLxny5mqcBaLMlPwqxM+0Z/4osOfgZ/5eCekyJoL4JdeUADOS2ZU2
 R63JyjqxBTo4Fvno1HvE4EpYWNM/RQheU97sU/7XhkaDTKdtRSoKS01lA/ebnvaSO8frzbjOBtt
 gU+djSzFY3MT2pfHsSq7+sHT/a+0Hodw2BK7vBPMwZGCH4h2+Fp1guEqZEmhA/ned0MuZycIIcn
 CBoK80BfWRAOwSpp1ofgwkK5W3UjNhXfUxnb71phJ/hhhgiusDhXi5YInXSkzUCemI62385LM+l
 zSiA6L9BI8V/o+JWtfLZT65EvGtizVqXHn/xL907a6ylLywwXBqxeOc/otiL4VGdW4swVpfMdIA
 Jo+wyL2N/2yGmn3vezZnSCu1VyAoZuXYtSoFMNQcejQtVTNlq8pae
X-Received: by 2002:a05:6a00:1acd:b0:881:be70:448e with SMTP id
 d2e1a72fcca58-8c87d220cffmr42935647b3a.53.1796273736325; 
 Wed, 02 Dec 2026 20:55:36 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:35 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:33 +0000
Subject: [PATCH 12/13] hw/timer/nrf51_timer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-12-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x429.google.com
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

Convert nrf51_timer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/nrf51_timer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/nrf51_timer.c b/hw/timer/nrf51_timer.c
index b0443b9482..d3ca5419ec 100644
--- a/hw/timer/nrf51_timer.c
+++ b/hw/timer/nrf51_timer.c
@@ -327,9 +327,9 @@ static void nrf51_timer_init(Object *obj)
     timer_init_ns(&s->timer, QEMU_CLOCK_VIRTUAL, timer_expire, s);
 }
 
-static void nrf51_timer_reset(DeviceState *dev)
+static void nrf51_timer_hold_reset(Object *obj, ResetType type)
 {
-    NRF51TimerState *s = NRF51_TIMER(dev);
+    NRF51TimerState *s = NRF51_TIMER(obj);
 
     timer_del(&s->timer);
     s->timer_start_ns = 0x00;
@@ -386,8 +386,9 @@ static const Property nrf51_timer_properties[] = {
 static void nrf51_timer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, nrf51_timer_reset);
+    rc->phases.hold = nrf51_timer_hold_reset;
     dc->vmsd = &vmstate_nrf51_timer;
     device_class_set_props(dc, nrf51_timer_properties);
 }

-- 
2.53.0


