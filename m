Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 184FF606A32D
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B++z40vi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyre-0006Ud-9d; Wed, 02 Dec 2026 23:56:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrH-0006MH-QF
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:53 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006t5-BR
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:50 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8b5c3288e6cso5546321b3a.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273731; x=1796878531; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Ah55xzuangWF4enwHbhvrsHI1HE0eSmGeih7IaFXIEw=;
 b=B++z40visDdn2KWjngv41JVWl7NAYDm+STV8CGKf3ASDiYPmhY99ht6eGoFF/dRQ6p
 oT/2uwLmNg2DYL2DBcS1F1VnXZli8vThBMKNBEF5uFSNdnerhx7ajNje7rCUQ+5YLOFo
 w9gv4ZL3G7cwkAffo2iUs6I1DTY8at5SCE1F+DE7xifGuJhf5NCp2FOcTjkEV1gm5Mrt
 b73HpDu9hC0qNzD1HE+ZhHcJwQHlRV2CsglvgChZjtq8VSSLVFy6YP8UCmuKCpSkJuZD
 lnYGsOVefZ3Xfh72g0j1Ud1S77OyVr3J3u3wxdE3o3zstM0QfwyALamyFj59OE8MiG3z
 gDRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273731; x=1796878531;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Ah55xzuangWF4enwHbhvrsHI1HE0eSmGeih7IaFXIEw=;
 b=gVAJ7QDf2ZZkCaY+lMtDHPCO9bvxDKWqxrcX7gyPwrZeLxPAHd3mx5SdaVQA5DjEqG
 Wcts6Um4yv8P7HGHDoZjszG2zu0Otld1rOoWtmhZWRC2X3pwPIMNJsUsTiqb+CUkByGk
 hGVDBTLs8JW/utH1gIYm5Dkd6HiMrs+Y0HLKAb7F9YuGD5XEfL2MgiZpQxqXJbBHIuGq
 VoZlE8pVUEfsx3lUH1e9qQ65bKuX95eRK/v1Ufi3K2d2pPHboGcdix6v7uTM5kr6gaAE
 EoPpyhyIdrIwJebLCf6S/kz7Ft/ug/N/DQ9m3FhZVJlxkB8qf1b2sWptuE8wdwPNxGJD
 OZvA==
X-Forwarded-Encrypted: i=1;
 AL+hErFipT+RFdoT+MKvsnBtC5NyrbzMDc6ffs91g4LrrTMS+S0lg58mUsSPJvfNuM7ZLcoUfx14SAkl0g==@nongnu.org
X-Gm-Message-State: APuU4Z/zz01zpMPkMeN0TmVQ56CnCmtTERYBtdYlLhE3MddeyzsD0TGJ
 8EjZpmU+HIzi2T58g4dO8SCWAh7yJZOkz9b+6qR9FTfuGuZIPpe9SBOxpaiBCwUF
X-Gm-Gg: AZFdTZc3FD8cAW71bwr4O9Yh4CIOcpr8OnnddN0wdObvVqXhenYrFFCgw8/8CRQb4tH
 pg+huVh1a2WW/5xNmpZK8NNETDr2sa1VQOO5kFgZFWgdP4aJRqFLbZ+s6k7BICrUXeDZnIKSUaU
 v+GbVDwYHOCZXEdEION0gpmhp/2EtLIgtw/vC+CPo+lZMFEOROnXGaXuja0Uy500r+rQYjb0l00
 g5SKVPYDlbMbDdgVqaHiMFL8QdOckVM2RKCiHNLT9MXP8EP6yt6ooSC3rSnsUP7X5pNLQQQvgwk
 a6+MskbiNk8R11f6/Hv5eR1PACv5Qc3IpEbEdjy1CAW9HnSUwEUAH0m+oH8ZJZ/GWwlMnhjh7of
 XhOimc4P7PKE9a+3Ju0ZT+fY63/I2AG3VdZtE4cb9W7FRXLukQ9Vu3rDgKA+YH3wRURnzwb91QF
 p0DVYByyDnp/VLEDKyRHZkYOJk3uXneTDpJjCP/krfDqKV/LV21eXY+++771O70Oh0g2SEiNFWJ
 B+7jKzgrHkqYsm/BrPK2sse9U2ReADbWA/IJnzzhbyf/yOCvE6gw/jNcRmQ07tsJn+pD3REVGmi
 pqPwiyhTI7CBt5CrNZ+v9kq+fnI5Hpd7Kilhy6pocGIA/WxhRRz3VU9kEw2tR7CG+1D+eR/UpB+
 eJjyCVjFDoFF996KNgRsryEyKq8U7wQY=
X-Received: by 2002:a05:6a00:1c97:b0:8b5:7fc8:866f with SMTP id
 d2e1a72fcca58-8c87d32b004mr39227739b3a.44.1796273731408; 
 Wed, 02 Dec 2026 20:55:31 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:30 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:27 +0000
Subject: [PATCH 06/13] hw/timer/sse-counter: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-6-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x432.google.com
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

Convert sse-counter from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/sse-counter.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/sse-counter.c b/hw/timer/sse-counter.c
index bec3333b0d..3f4dc59b1c 100644
--- a/hw/timer/sse-counter.c
+++ b/hw/timer/sse-counter.c
@@ -373,9 +373,9 @@ static const MemoryRegionOps sse_counter_status_ops = {
     .valid.max_access_size = 4,
 };
 
-static void sse_counter_reset(DeviceState *dev)
+static void sse_counter_hold_reset(Object *obj, ResetType type)
 {
-    SSECounter *s = SSE_COUNTER(dev);
+    SSECounter *s = SSE_COUNTER(obj);
 
     trace_sse_counter_reset();
 
@@ -451,10 +451,11 @@ static const VMStateDescription sse_counter_vmstate = {
 static void sse_counter_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = sse_counter_realize;
     dc->vmsd = &sse_counter_vmstate;
-    device_class_set_legacy_reset(dc, sse_counter_reset);
+    rc->phases.hold = sse_counter_hold_reset;
 }
 
 static const TypeInfo sse_counter_info = {

-- 
2.53.0


