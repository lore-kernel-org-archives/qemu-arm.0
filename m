Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6D29606A333
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:56:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OsroQxYn
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyrY-0006Qk-6F; Wed, 02 Dec 2026 23:56:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-0006Jy-92
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyr8-0006mE-Mf
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:44 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8b5c3288e6cso5546302b3a.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273729; x=1796878529; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jokeMxIDaI3X+PU8zKuA5i/1+notsAZtr2lWSrZ5Vhs=;
 b=OsroQxYnSaHcEiby2xDAdm59dNF+xFiVUm3YYEPL5AMJp2j4zORWzhSFRWTEjstm+l
 qKTkdtj2fC1z6M5ltl6lPs8BSCIz336awPlwgkvQcNoBsis+mnPti8Ak5e3K5fSUUZd+
 NBC6mmNGIgibzP1HzKQ7pynK227omzl1qWDaxUi9wGrEbdyvJWpHEYM9f1/+piUjaktT
 Gn7BX0FAydav1Wh+IHKMzuTqQrgvqHWQA5m3Z7XiHbJ/KVTxfrWSVPBW/Xfoeop/dYQD
 LjyWHuedo2aB4olk+PBLLU+Mi0VmPCcPy1qenaTAbT1DhGj4OmUDQtjV+8tEPXFHwmm2
 kKfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273729; x=1796878529;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jokeMxIDaI3X+PU8zKuA5i/1+notsAZtr2lWSrZ5Vhs=;
 b=neOY7WEB7GFmQjazTsW9kpd2kYpMtLb56MepyiQx+otqZDW0SG+lCqthC8lXWWjoYF
 Gf6mF95N3zCXY1giil01vurt9OkEUbw0jw/iVnu9kkYBxyfRSCpj9dgsYUUat8EGLMVM
 Y0LkeZN0jV/enaXA4f8yAYHEkimEI4FSCnszfmkiGi18wJAu3LrUmvKQlCEw9MqjAlyE
 huJu1jzXkksvoq24d3VFXAaWtyOI/ON6QR4b42+03GZddZSEKgnD+Xu9+zvZxiL5W6tZ
 Cmb7lepT75iPnGAPMDRgI5K6Zh1aj4H/sgME2BWzZNplB0jftwj7cBqfitJ3Vy1c59Zs
 PUMg==
X-Forwarded-Encrypted: i=1;
 AL+hErEeEqKvhnqxguAM6ve9sz+jLdcS9eyhVLXmI61i2FVq8SC6JN3bj98FDJ1YRenC3PlwlMpz0R9hZQ==@nongnu.org
X-Gm-Message-State: APuU4Z+WUo77Wmmyurh3zmodUa/nUkrIf1Se+1vFZG4ZVDeh35Es4YG0
 LEmDDNAwalyiB9Y585Z3HaG+3/bjN0ujmozF6RozFck9Zfo35yCS/x5W
X-Gm-Gg: AZFdTZdWra+CZ6Yekbn+jkKQH7jy0cruqUieVVcSmR0ry61EtPQ2QCwIg+fuesv04n/
 eLSQ8oMufWA5Ma243mxASMhSJQSCAnwQyk1mUBOJlIRhfw0Fy8PaADUiT7UIXxgajkEbvCO+IYs
 zn/R3vaqd783e0Yl9CtPp4K9qw2EVnMU282pj9sLW5lcusJaenxUmjZvqV4tlbPJGHXTYDFYAM3
 Dgnnduy8OeBb5gy76vFulqXFt5qGbUHanisz822NGnlUli/lMQ/qGi51qrB0Jl6K6li1lOkeRQH
 SDNS+GwtAV++E8mKhVPRtiVRPsFVZzKS9T+OG3CLZ0Iw1zQY1N1QfD3MG4jGV4mVDCqHJBlCnxr
 s+RK7LqsO+SmukwJxvlI5f1U2qdcuvQKmUSu5Vz/TqklX0u+08JYOxfhk6H2x2m3BCx4Y/HOpoN
 wJ20nNBWdQnazJW+nzoqGDluwemoL3muKYOFb8aA32hy4FsHk+Nraa12ys25Q+rShVqjCWwElej
 1CEBndtXLhIMfI9P33w076ETZjnZNtgIPaiH4GKhvv/1PbjdkWvx7Y+71j5rbC0GlxGQ2FFX/eA
 rj6F6h6QMUNv2TLIPq64U3U8ye/Dgqo2iQGTtlHx4QdZO7MrntnWVatzqwBQQyNIwUyJh6afk1S
 H3l8PdmnX/6gt4+ezFvXtJOkCcpvSFq7lXGMfPVe/eYCmaFJ/ekOv
X-Received: by 2002:a05:6a21:6e4a:b0:3f9:da7f:317a with SMTP id
 adf61e73a8af0-4014ee4f4cbmr44201305637.70.1796273728748; 
 Wed, 02 Dec 2026 20:55:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:24 +0000
Subject: [PATCH 03/13] hw/timer/armv7m_systick: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-3-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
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

Convert armv7m_systick from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/armv7m_systick.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/armv7m_systick.c b/hw/timer/armv7m_systick.c
index 65cfaf4914..eb4e03f4ca 100644
--- a/hw/timer/armv7m_systick.c
+++ b/hw/timer/armv7m_systick.c
@@ -197,9 +197,9 @@ static const MemoryRegionOps systick_ops = {
     .valid.max_access_size = 4,
 };
 
-static void systick_reset(DeviceState *dev)
+static void systick_hold_reset(Object *obj, ResetType type)
 {
-    SysTickState *s = SYSTICK(dev);
+    SysTickState *s = SYSTICK(obj);
 
     ptimer_transaction_begin(s->ptimer);
     s->control = 0;
@@ -288,9 +288,10 @@ static const VMStateDescription vmstate_systick = {
 static void systick_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_systick;
-    device_class_set_legacy_reset(dc, systick_reset);
+    rc->phases.hold = systick_hold_reset;
     dc->realize = systick_realize;
 }
 

-- 
2.53.0


