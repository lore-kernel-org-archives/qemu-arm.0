Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9CEA606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/37yDw1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLu7-00067m-S9; Fri, 04 Dec 2026 00:32:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLth-0005vZ-KR
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:54 -0500
Received: from mail-pg1-x529.google.com ([2607:f8b0:4864:20::529])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtb-0002TB-VC
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:50 -0500
Received: by mail-pg1-x529.google.com with SMTP id
 41be03b00d2f7-cddac941ed1so261983a12.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362304; x=1796967104; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YW/ojGG7dKh+jfXFOIb853hxdLyXONVjPoGoMSi/4z8=;
 b=R/37yDw12SjoFXJvtYnjjivVMdgz1qeZ2s5XVAmkChYomuvEr114hI9lru+RyHBTzY
 YnXPHU5Foq9cndIQH1s4S0JhJ2T8mvAUAHN1oosmjdxmzy9FNT4q3Fyp/Ejfi4580Ktp
 c21lz9baaPeNPS2zv4TG5vmPGKy0auTt0lyae95G4bhRipknU5caCZpdE6xfl0h79KYo
 pSDjj+x/lwD590KypvtmxU+MvmkwYFe29DKLwG3ZzCkVMYRqTWmJ1BbfvYXoicHOe7JB
 0/3f3aEiZX/ZHp8FAlz0mKP84XKiX9tNF0aRvVY304w8ygWnljhEsoIRya7RUWdMbmoU
 TKOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362304; x=1796967104;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YW/ojGG7dKh+jfXFOIb853hxdLyXONVjPoGoMSi/4z8=;
 b=SipBGzka0GmS1EQGMHdWZJlyOrwx3GAyqAs9jWU/pA0lE74nrJIA6Uy3MIMj8K2TDt
 SIuhul7/AWRJeUR5bpD5P2LVGA7TP6mysOhcWMgAn5R0kU6q8nmXKrGFiRj0FOPFiVcf
 5AyGD+f0ylNrIs5jp8diaodiIgJBlEqDb8kfFN9WzTqMZXkHQU98HWW6erDtjg0Kvsg4
 4pzMZS9HVwjcAD1iadgkw6GgXPhShgW8eXONdLQct2a/7ZCx9Ydca3ipc8pfUodGI1Z6
 voNQhpzbH4GNFzksATYvAUP8Msu4VKPUIsykLB1Vu/0zVgW9agUKgwUz5Ckm3JpJtWbS
 f+bg==
X-Forwarded-Encrypted: i=1;
 AL+hErHRyPxAgMgS6pycGCsAhfWIwI52DgbiDr+SaDBDf3E7RGWJbbqb26cs7hOYMXOWy7pRkfpJoaR/0A==@nongnu.org
X-Gm-Message-State: APuU4Z/ac1YvWsB3YZneSiYQSZa2YQNQL7CtngF/LQVYa67kZkLPrTYq
 c4XrD3kybLvTuabdcrtp8y+SGNXkbSrZeKFlHtXuzTe1+k0FpfuHbgXF
X-Gm-Gg: AZFdTZebv9kyUkSLGF6rLbfvAADg5dP6usAq7rk0BnkzBnI5n55qk3igqlRPXat8XcZ
 sXj7DjQFYqTMliLZmHH6nibvJ1vuW/POsx4taP9fBY00FGQ5UO9ZanwrJxCWVW29zIMU+XLkLDx
 9bFF9gbs3FlZFEhZ/L2UNHcHqRMDTOqHIzkjXW05OfpB2NuX9Sf9T/NqbgqPKHdabsZi7xD9IZm
 +J3K803XD8dl78RFwDPcbDC/X5hystFkuhOdsudwaPWT8jeDleBC8WwjvH8WsPARcDjvSlHl/vv
 bXbt6n0wfMNXAmnjtSod0e6Qf8QHoYqzwkDqIts+Mccfsl1TaUPboO6FCHygMSn/yHdeKU6Wtr0
 VdYKHNd0KpCmZJxMAw6E++1olxk+oyuBNA0bt/wqA3+6j7wDz38dN60A+PbE6QEKe0RtGx6zV74
 7JowDsdxKDR3GgdX2lCaVIGW1nStpvRiVt2q2An8yGX1R5GiLR8f3czLTpb1aMernLj2lybB+Zd
 rLJXmQtSFCixL9l0g8mLceH3mUyZyb7+dsOJ2oHfEykTOv40U9/wFjOmJCrO2K3IjUyJKoUTcoV
 T5vuyOTAU1yStyoaDSaLpZuubQLgRv1r6/cJ15bgf/AourH3ZAKK3VIBzVUSTRDeJZ8npGWqkGT
 hI0jo38uvQzYJP0dcEQGKK9rr8Vsjxjs=
X-Received: by 2002:a17:90a:d44d:b0:3b0:9183:23ef with SMTP id
 98e67ed59e1d1-3b5e054f7a9mr811401a91.3.1796362303967; 
 Thu, 03 Dec 2026 21:31:43 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:43 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:31:41 +0000
Subject: [PATCH 2/7] hw/misc/stm32f2xx_syscfg: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-2-adf22a6aea13@gmail.com>
References: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
In-Reply-To: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::529;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x529.google.com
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

Convert hw/misc/stm32f2xx_syscfg.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/stm32f2xx_syscfg.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/hw/misc/stm32f2xx_syscfg.c b/hw/misc/stm32f2xx_syscfg.c
index d285896ea7..0bb64180b3 100644
--- a/hw/misc/stm32f2xx_syscfg.c
+++ b/hw/misc/stm32f2xx_syscfg.c
@@ -39,9 +39,9 @@
 
 #define DB_PRINT(fmt, args...) DB_PRINT_L(1, fmt, ## args)
 
-static void stm32f2xx_syscfg_reset(DeviceState *dev)
+static void stm32f2xx_syscfg_hold_reset(Object *obj, ResetType type)
 {
-    STM32F2XXSyscfgState *s = STM32F2XX_SYSCFG(dev);
+    STM32F2XXSyscfgState *s = STM32F2XX_SYSCFG(obj);
 
     s->syscfg_memrmp = 0x00000000;
     s->syscfg_pmc = 0x00000000;
@@ -140,9 +140,9 @@ static void stm32f2xx_syscfg_init(Object *obj)
 
 static void stm32f2xx_syscfg_class_init(ObjectClass *klass, const void *data)
 {
-    DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f2xx_syscfg_reset);
+    rc->phases.hold = stm32f2xx_syscfg_hold_reset;
 }
 
 static const TypeInfo stm32f2xx_syscfg_info = {

-- 
2.53.0


