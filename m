Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC28D606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MPs2JbuV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLu7-00066x-HN; Fri, 04 Dec 2026 00:32:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtk-0005x1-FN
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:57 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtg-0002g7-H1
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:56 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f046b0adc0so4402545ad.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362306; x=1796967106; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jUvWh4kf9P/P3tQ83O3JLr6Q4IwMHa39AuEdadWLFko=;
 b=MPs2JbuVnZjzVQbSZOsHBPtXnipciSmTWrZmKDvmGeDyOWDaeLBqTZAy9ce91/Sh8b
 EznYF6yuFFgAEfB88sw+nc3Bq456IePT4wGHydgJAhIvvHZF4pwXAGL6deigXv5tG01M
 PYc1kz0Znb7ccmOh0eQl2rfEf8WLei6YHczdMCf1rpFmAh7YQTR1uYeeG7dEnIfU+UoF
 rBQzgWxQIhtxhL1xxRNcEg3e8QqhhcmwAKXbgVfqrlPWSKINzmfnRfAOV4PHi3msMxTV
 5zaLxwBHubq5AjfGI9ZY8NkzdTZGUDFY3XKlgqzEkXB+3YySPRzxkYzAEM6hdxxEbKvl
 ycoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362306; x=1796967106;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jUvWh4kf9P/P3tQ83O3JLr6Q4IwMHa39AuEdadWLFko=;
 b=h2fwElLlt+RH6qDzKINi4NJlOsnfw2H9N1hTxdhRnLbw/I/cvgaA/YQOQTvB2J58SV
 sWvl2xOXm6g9v0PoPArHC3DAO/8PJq+/g4U4QNt5KvHpi623MeJyJsyWPWHtDVOi2XFv
 rOtMmLAwPjQSIB9yWgPLdxtfQW0AW2gig/826uLMBQAf9+6BYbdK6JjFLWaDbPRZXDok
 p7+DAB71jhazhWJpreS9z3+BSX0jOyWo8bCdEn8lLmIKGurqVrRosUl58StgbiOaLsa6
 RfJ4SIU7xjCZsp5HWpFdrM+l6Xz57q3CLcl3gmyfvh9n/zOckMsDZrCZX1w4H5vokTQC
 weaQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGbdgh63gv7A+9vrqlewOW9C4RBbVoT31ohyn3IgCpo/EzVuKN4V0/a1kj4fq93AsY+bP0fikqOEA==@nongnu.org
X-Gm-Message-State: APuU4Z+UajiYQK+t3kIlsQhLjNl29DCAUHNaq65fiYLU1oxdshhlQ7Ed
 ZnsBdNSJlkEDJHHosDv/nxdUlqQsgVM0UWfYlVBSn6SZj0A0e9w4Mqpw
X-Gm-Gg: AZFdTZeyi3qJYVygYh5r/m6ilxwsZtagwJj3h1Biut8FheaoPjQMdd3STVsdk2LooAT
 rRgU9fzSU5TerJqCJGRyusOx/Fy6TTrOjhnqhJm73ve0mHIqiXUqSyWJhGWecaVroCcFoKkTHBp
 BgHtLeRuh3LTbG/bbpz5sgwhTW8Rx0+TqrK2HKN/lku5LRUy6pCeEiOvMuXaoHs3gz3sewVNtGJ
 Tlorru25dAgrP4Ihmv9Iy1SoSrQdr0aofhRUpWBXXZifKvqpj34wRaJpckisVS3W4jf95OuyidD
 KyalvZeym/fIAjkOqeXRrLXmRCj70OdM+O+bnzHhZ77/2GxD7nN9d8+/jT8l4bUvX7lUYn0q6UR
 5cQLkdd/96/2RIHtmwUtP9Hzd9V84AlDfsVer1IT6di+wROx8/trdXjc21/skFhir26+swivzR2
 zRyCAi2US5JzOeNbAy3O3O/Y9yMkZc1wZVu83O9NHfFwwuLAUFcahvLQWmgb3nKkVkZkn/c9iuw
 BeabZsYW/zyO3zOq9xtaRlDMIs0BuXiViiWf39+pwr7cgrHrJSXaGGEUohd2Zhhtg1zDx7CyD0m
 7X1UI8kiq17VnPRMoUetA2BT0kaKLVtLl1Gt6IHLwMjuDbW74cSjX8TK+kX2vr6AIeGA/g/JbMJ
 aa5VYt+KmDzK+9ksEUo5zs2WYLajSS/EuYCD8yWCAtdIAApmfAnN/
X-Received: by 2002:a17:90b:3c43:b0:3b3:b632:7f2b with SMTP id
 98e67ed59e1d1-3b5e06986cfmr727254a91.51.1796362306343; 
 Thu, 03 Dec 2026 21:31:46 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:31:44 +0000
Subject: [PATCH 5/7] hw/misc/exynos4210_clk: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-5-adf22a6aea13@gmail.com>
References: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
In-Reply-To: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x633.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/exynos4210_clk.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/exynos4210_clk.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/exynos4210_clk.c b/hw/misc/exynos4210_clk.c
index e752679219..6d320c1fda 100644
--- a/hw/misc/exynos4210_clk.c
+++ b/hw/misc/exynos4210_clk.c
@@ -109,9 +109,9 @@ static const MemoryRegionOps exynos4210_clk_ops = {
     }
 };
 
-static void exynos4210_clk_reset(DeviceState *dev)
+static void exynos4210_clk_hold_reset(Object *obj, ResetType type)
 {
-    Exynos4210ClkState *s = EXYNOS4210_CLK(dev);
+    Exynos4210ClkState *s = EXYNOS4210_CLK(obj);
     unsigned int i;
 
     /* Set default values for registers */
@@ -144,8 +144,9 @@ static const VMStateDescription exynos4210_clk_vmstate = {
 static void exynos4210_clk_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, exynos4210_clk_reset);
+    rc->phases.hold = exynos4210_clk_hold_reset;
     dc->vmsd = &exynos4210_clk_vmstate;
 }
 

-- 
2.53.0


