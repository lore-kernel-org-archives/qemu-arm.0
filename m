Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C22606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PCkwfTOj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLu9-0006AR-Sn; Fri, 04 Dec 2026 00:32:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtk-0005x3-JT
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:57 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLth-0002jP-6P
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:56 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so394457a91.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362307; x=1796967107; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KCPjyXhOcULN3SJXD62PCsMvPPMMe02hWbroEnfQ4vk=;
 b=PCkwfTOjLQ8d10QBGkyNExvbpl3mXKH5pI2xpuBjb2zu6sZYcEjG7/YJO4suo7fSDj
 1n5decAGJoPrNBm8M4jh4oHHnW6QKxrJ8Ho5sggLvN9j89giwZv0jfp57HczP9Ah9mue
 K7VaTMHZUyVmFZNOPmwQN/0JP8Q0MTLeelsRiQb43hGZF88cP5Y4LBT32aVQR27z4zK1
 8YvDkzxvp6lWbe2OdEvYge8hFNqxdzlMeV/Sy2aGk7glurkhDGlCE0++QlKUDUG/iV6C
 n38htm8yNO6mAljAUERKFvPk1p2i1F+7gHSkoYOIzSe1M/SHsobj28JRL0z5NJVmaoVP
 0enQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362307; x=1796967107;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KCPjyXhOcULN3SJXD62PCsMvPPMMe02hWbroEnfQ4vk=;
 b=JkVo4EIFOi7RuqW+Sr3Gj8CQGRArx5K0Mf//G2EIhg1snaDddBy19c3XrJMvQZvlh0
 xuqDETxelkXNmZxyvFzuVe/Bw5rOsR5+z6otWpdMpckTFKI/FvNkijTiG92Y1iC29ghe
 hOT/xvBIjB4LnbbXh4XtgVSW5p99IDJBPdgOs5y2eyD+f6sCOo9BLJf12G5PjxrTU2cS
 ERh8eYnVFGg1ilUvfJvXaQyqGYOjNQnX4McQHI4PgfrDsvDOSe2Ghd/tQCWyHuPbCR3s
 TKqtbAzipKDSQUcLY0ZT02YWliGXjiz26ME6sULiC7n9O7nssaI6te1ivkXVl0M+n+5H
 NIkA==
X-Forwarded-Encrypted: i=1;
 AL+hErHS4aPdIQ0d/Bgj5j/m8eRPHPlCuQ5qrmIh5T1AgTW0L+luWGRZsmSOPFsRRQetLgycgwcGMuKuNg==@nongnu.org
X-Gm-Message-State: APuU4Z/NAShocno78yXI2nNlRBSsu+sS46n5enhzugosG9EB8TOzId8V
 EE+qlW+Lg4kLlnwXGIKIaxgLGjBzcXth+FoILbUS27041JGPmlunDGeh
X-Gm-Gg: AZFdTZe5UEw5wsdaCD2KNM4zdDnBNyxXcSQHcXAoJK60zDermw7JaFOxygLM16du0WD
 ELri9OOPZ5wCmJ+7RR4h6Aab7xQ68vOSR15hyAhQhijj17VCHz+mqXqntBUmrJK6h86vgWa7vQc
 N+okgtOQV7deB+I0Kg6RLbNGftp2s5q0hQ4kfC2H43YpzFvmYla9DhTXobP+xx+HjVrJLu3C5HN
 SEz4F0uFfb0eEA8NfkDcd6JcbfqcligI0xnPdM4kz4V64cRMJI/z80wbjxxiGpPgWF7y3hLe/Pr
 divjY5y5IjTO3/QQ23tPuW5W8918noVl3yb8V3BYjDP+zVPRZaNAt6+8ismuRVd6khih32coFI3
 OI/btN3kwUgbfZSHRPPsgoDUgtp4HiAczea1IZSeb/M50FUBBKqLsB88cn8KuWraSIrI3X84t9e
 ebIj2So+xYhQKu5ym/SEBUmnKCqJtSVWJiKDuWhHdo/u1fB06Vn5pNG08f/lPv0Z4SgrdsAMyXy
 TgLp1MuykxHZS53UIIv+g4+ZNsUa+XNw/klttF1QbJh4UKn0YqamP+/Y9fRSUAQzzGlDetGViRe
 2MCYtF3v7swm2oix3MQByi5CAR9/6nUHm6rzFANM1Gt4snuW/9JsOYxoFiiCQdNMaIWLmpcQz2t
 uMNETudaN++o8zgrhsCzKp/v1iwic7SQ=
X-Received: by 2002:a17:90b:2b8f:b0:3b5:67cd:80a7 with SMTP id
 98e67ed59e1d1-3b5e0653b5fmr766833a91.17.1796362307101; 
 Thu, 03 Dec 2026 21:31:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:46 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:31:45 +0000
Subject: [PATCH 6/7] hw/misc/exynos4210_pmu: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-6-adf22a6aea13@gmail.com>
References: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
In-Reply-To: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1030.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/exynos4210_pmu.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/exynos4210_pmu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/exynos4210_pmu.c b/hw/misc/exynos4210_pmu.c
index 0be793b3aa..6c39316278 100644
--- a/hw/misc/exynos4210_pmu.c
+++ b/hw/misc/exynos4210_pmu.c
@@ -466,9 +466,9 @@ static const MemoryRegionOps exynos4210_pmu_ops = {
     }
 };
 
-static void exynos4210_pmu_reset(DeviceState *dev)
+static void exynos4210_pmu_hold_reset(Object *obj, ResetType type)
 {
-    Exynos4210PmuState *s = EXYNOS4210_PMU(dev);
+    Exynos4210PmuState *s = EXYNOS4210_PMU(obj);
     unsigned i;
 
     /* Set default values for registers */
@@ -501,8 +501,9 @@ static const VMStateDescription exynos4210_pmu_vmstate = {
 static void exynos4210_pmu_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, exynos4210_pmu_reset);
+    rc->phases.hold = exynos4210_pmu_hold_reset;
     dc->vmsd = &exynos4210_pmu_vmstate;
 }
 

-- 
2.53.0


