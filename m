Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F6C3606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 05:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akwTr1fx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYzJe-000610-FU; Thu, 03 Dec 2026 00:25:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJJ-0005uw-Kl
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:24:51 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJH-00009U-Rb
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:24:49 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so5609680b3a.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 21:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275486; x=1796880286; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8zujJt2kpSPeXpZCQoRqEqO0GDrADrDpuccZRp5Y6KU=;
 b=akwTr1fx3RhfGSypVea2NITjDGbQKioUO0p/h0CuO85qKzBXwDGH2qo0Z2i5oZLaEz
 +MmtoTcwONg4qHmzkx4V/siqpkyfkYxDkXIoA9mzikWxrBt6z0XGHAwpLO9hMMf9znUN
 /JUUsw6wn2fs08qMffJkTSnbK6zLF9wn7FmSsef1SHUQB1e0hh17ObL+63vDe+68YSSY
 D5Y65udrlf1p2862/CqMA1o06PpX/OdjjroyO/34wa9YayRYFLbdLr94u8f929oh3Rfv
 9D8sJvhwRZzLeJlyVU0N4IKbbXClMFG2U5EKYNRR9jRVaE3fngrZrtM7VRZkD1WKf+iW
 9uWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275486; x=1796880286;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8zujJt2kpSPeXpZCQoRqEqO0GDrADrDpuccZRp5Y6KU=;
 b=ZrZ4lbhHwHpHvUmrrUux2JC29QAXLvEN3nHk9j1cAMX/61VHjjs7MAoYsVp9nm0xa3
 QKpx4w1Y0b6VmZjwcla4oKWUo481yjZX8IrILUdRiCPjyEbaU0ffBH9aq1eR9n9mt1is
 M2K9KRtelILimWM761/RJ27cR77LPCVitTWlcDCLqDPmqBM7X/uF62fpYgUobfo7/f9c
 9LyXVQ5oRmEINg9hTSjS47Q70rfckA1hQAcgMUvcn67agunIg+6XofHFTypDHdhgwAWy
 QPOdcqqlPenyS7byi1lH+5qCMfTuivRu9buOwNey9Ly4qUjEOK8jpZjZDeFLCODDkKHb
 J0gQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE8GK3jSVVXTfDF+AoawlhtoSf0ujCPCi7w2z1OO2dj2w84+yQYhy9NSCwV1Lym6tViL/NUZLDX0Q==@nongnu.org
X-Gm-Message-State: APuU4Z9xbpfJp8sr/8rMP4wBxEzwZ4oPcbRaer2lywlhwguSW/kX1tGT
 YVi67TimIwInal+vBEkuXiBCTD169PZae4HbgmMxma2IJPAzXMdGD7pSLTRSM5ux
X-Gm-Gg: AZFdTZc6Bf6xh+xaasdGAK0A+0P8k7hTat/QqHypLui+9Iu7eD8CV6zhPTRDDlEb8Q4
 +R0L/NmIfrbOUiuPE84FA3VY+nEuUenX2or1iODWcV8kc4pVkqSbcMfaMA+EjVGTiz0e+tG77vb
 heHfrVpAFi9F2EeJI8al1Iosd0eH8mHrYCNAwzoXRoPmHyWQiUDEmLorR9kuv8w1pQOe1IM0/a1
 G18v0VccOVhwI70R+kFEsMKM6hU+lAsjZTPZx/q08I+Goyb9TbgFd6gCr8bSypShs8aAC0u1GXO
 oG4FrkAXRQjRwwCtV2iPD7xDugmPLAsqKolt8wQECakp9AqBo3Zqv0QS9Hp8yfel9O02GNvJ9Dy
 75xCuHRfw0PpTiSjDTrhP21r6+k5JG6VETG7C7nXkNowO9ZZvP2BKPpBM2oQwLgnYI8KxjIPSWv
 BEUa0GvliIYoMe15DXYZ0msVHV+dq1PQ9MWUyctHAZ9xiQ9hK5Tvf3MFrjZrHA9dWd8rgRc9Dn4
 1/bZFN41esNyhsEgUuDFvHnmpZioD89dbpSDmaTMh+5Yw48kcCuu04z+nz4THeYBLo5/HcR1+jE
 yZXG5hjj9Pn0XjmCMmE1AL4CTznlKjLIDtiU4RxekfvO4wu5tVZ/xbhdap4bfkn+PvpWbjPDljM
 RaENvuVVasE7BjbqYVNKXarvhLbPkBQI=
X-Received: by 2002:a05:6a21:1f8e:b0:400:bd0d:8e21 with SMTP id
 adf61e73a8af0-4014c7554acmr41774028637.32.1796275486392; 
 Wed, 02 Dec 2026 21:24:46 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm23170992a12.30.2026.12.02.21.24.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:24:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:24:41 +0000
Subject: [PATCH 2/7] hw/intc/bcm2835_ic: Migrate from legacy_reset to
 Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-soc-v1-2-3c31f8b48554@gmail.com>
References: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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

Convert bcm2835_ic from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/bcm2835_ic.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/bcm2835_ic.c b/hw/intc/bcm2835_ic.c
index 262a620968..9926b38b0b 100644
--- a/hw/intc/bcm2835_ic.c
+++ b/hw/intc/bcm2835_ic.c
@@ -186,9 +186,9 @@ static const MemoryRegionOps bcm2835_ic_ops = {
     .valid.max_access_size = 4,
 };
 
-static void bcm2835_ic_reset(DeviceState *d)
+static void bcm2835_ic_hold_reset(Object *obj, ResetType type)
 {
-    BCM2835ICState *s = BCM2835_IC(d);
+    BCM2835ICState *s = BCM2835_IC(obj);
 
     s->gpu_irq_enable = 0;
     s->arm_irq_enable = 0;
@@ -231,8 +231,9 @@ static const VMStateDescription vmstate_bcm2835_ic = {
 static void bcm2835_ic_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, bcm2835_ic_reset);
+    rc->phases.hold = bcm2835_ic_hold_reset;
     dc->vmsd = &vmstate_bcm2835_ic;
 }
 

-- 
2.53.0


