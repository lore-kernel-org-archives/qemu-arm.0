Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86DE606A32D
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qbKSShtg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyrM-0006OW-U4; Wed, 02 Dec 2026 23:55:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006Jx-7v
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: from mail-pf1-x430.google.com ([2607:f8b0:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyr8-0006tR-MI
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:44 -0500
Received: by mail-pf1-x430.google.com with SMTP id
 d2e1a72fcca58-8d2d4cdb478so3360311b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273732; x=1796878532; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nq50P9g7I1zOsCq1yUdiWfO2ZUlrlqjbzEJuqRD43TQ=;
 b=qbKSShtgVfT3un2Z7SCf/kliVfh7LHWT9rGErHRIcMFN8BFh659YIbxADrYKP+fxJt
 rnPXJh0tJ2si1nkWoGOKVzwlkFArJRIovCak65vTnRMNWNwha+EkfV/7EUBcYWo5dQUf
 BmzTXWaVAtyZrhKwbLfw50udRTNFx7EqU97sQtKJ+qZARNFruKw/RsplyHDLgzS6UBJ7
 ymD9c6+lIyKSDiOokawhg0Iup9MI1W4PffU22Zf8Sq79Ns0XswHMAXiacg3xbxtE5OHQ
 HSD2de5MuyomvTokrrrseLrieH/wSXKaQAlTcsg0otA+HB00S71ZSgXe4lSHGDujDmFy
 azhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273732; x=1796878532;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nq50P9g7I1zOsCq1yUdiWfO2ZUlrlqjbzEJuqRD43TQ=;
 b=paXgWFTedELUUJpMJsP5nUywMuL+bneGTFWWu+zWsViuB+BmNVcp5fhBZ6CqFnYm5W
 lkLuuX5FhiBPIiPmdM5TIKMmJuyaUCcZKX+jyKAntFDZ3jUZQAWrt7XKNz5CpvKD/fDa
 tJvWIx88H/4jskzQ9EqOnfo9pVhj5PAnj8p6vRo9c2kP1pHIrLsjmgZzqiPL2a9Knn2H
 CT6X6N6yQBnCCbYQaujLHwilXYmz2JH11OaFgd+bxwLjJ9GP7MEKa2Byby28YyRwuzE+
 pcW+EPtN9rkD8RXoK7t4ptXPzgOAkAqOBeFZlWtOoZ5//2B1HuArMzXwDRBf6DCPBs+6
 II0w==
X-Forwarded-Encrypted: i=1;
 AL+hErGIZoiiEQUSVqc+FT1ettM7N1J8CNV7SKFr6plJSn50BtlfbgZ0Oh0rn2SRZru0ZYHAUYgHIwcWeQ==@nongnu.org
X-Gm-Message-State: APuU4Z8qg/oo7IwMB1oKU6nWT8cmAomKmwVmrlhbEzx8BHlWtVj1mbiC
 57gOP238HYN+382JlYLNTgA7PSpqRnTDuo0ZMtFC8vaWI7tfN4jnM80C
X-Gm-Gg: AZFdTZcsWiHlkO/KFePdwQcSubDf6N+HfVILOmb4WFhvzPJ19gBdnb+GIgNGSTwBQuq
 YMKg2vieuR3z6Gf6Dq8axsGgHMxLkmL9wIkWpDB4E6zfu0hMsLHy57cJp1T3fCupa40wcu9oYd8
 xVloEES5L8/9dfxo7mMecXa5ZPwcJSTjpwvmzKaIJf1FbE2ZXxK+1z3qe+5T8KS44OT0Xj0JA+Y
 BpxFqelKheqXDP2VkyzmyFQhQv4zoqmyO23J9/f9Bp3CNip67kcoQU+fxYd8e+mNUyYhC9I6F01
 w1rPe2/X14LVQcr/fzqzQwf2/8WxPfMIfUe2dCTvQVu6JKANL/WTzNW6HVAsPONcfOHcgZXX0M/
 csyawRrLQD8qBDG4LUxa84NVsWurAI0rjVtidB7yF4FukLFoxgpVWYW5HhogP83UlMc/89I8JF8
 vkXSQnMj7pQOlAPSTjQNQonWnwkhxN/70xfaeW5+hsXcygCrQkBS6WVuyLXzLq/9irUqLNA+6Ty
 9FT0rAQ8GRm2CCIxilQIkqgyKA3tyPAuDUCBuFZoI/Nt1JHoC+zAxIth8MfxQrZdz4DXD9i4Rz0
 w7BWcL9ztYOkAQLdXQfEqh2LaKeon0nZcKpncVsCqPKc2Y/ENSk4hKCR1xZ9m7cOjVKxKAhBi2+
 oTs/7Z7RiI/E//CAZSo6D3Ou6GgG00LiU
X-Received: by 2002:a05:6a00:178d:b0:8dd:a9c:d3ad with SMTP id
 d2e1a72fcca58-8dd0a9cd833mr430818b3a.22.1796273732256; 
 Wed, 02 Dec 2026 20:55:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:28 +0000
Subject: [PATCH 07/13] hw/timer/sse-timer: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-7-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::430;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x430.google.com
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

Convert sse-timer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/sse-timer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/sse-timer.c b/hw/timer/sse-timer.c
index ea60711892..a14492fdf8 100644
--- a/hw/timer/sse-timer.c
+++ b/hw/timer/sse-timer.c
@@ -369,9 +369,9 @@ static const MemoryRegionOps sse_timer_ops = {
     .valid.max_access_size = 4,
 };
 
-static void sse_timer_reset(DeviceState *dev)
+static void sse_timer_hold_reset(Object *obj, ResetType type)
 {
-    SSETimer *s = SSE_TIMER(dev);
+    SSETimer *s = SSE_TIMER(obj);
 
     trace_sse_timer_reset();
 
@@ -447,10 +447,11 @@ static const Property sse_timer_properties[] = {
 static void sse_timer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = sse_timer_realize;
     dc->vmsd = &sse_timer_vmstate;
-    device_class_set_legacy_reset(dc, sse_timer_reset);
+    rc->phases.hold = sse_timer_hold_reset;
     device_class_set_props(dc, sse_timer_properties);
 }
 

-- 
2.53.0


