Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A435606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 17:46:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0X+mTY4T
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZAsZ-0005wC-2D; Thu, 03 Dec 2026 12:46:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZAsF-0005rn-0q
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 12:45:40 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZAsD-0004pT-3l
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 12:45:38 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-33fb4680717so3409535eec.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 09:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796319935; x=1796924735; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=D2Qhvzm0XPtGRcPgqGUi6KyL3wCnK5BWedno/wQS4pM=;
 b=0X+mTY4TFxKivRrtsiGiE01cAxBygUJ7SB4wMmmd9aASKCHXF3SzGnNABZltKIp4UL
 ZEAaesl9wiCcH1glROGbcIKUQygzOsBD9jtzGSasufZ/D2+V2CfbL/7HCWBnpUPr1Xl7
 Y3mUQbsBqZDoDO80gGHnVeRSXj2zegc0PR29gm98Kz1cMH3RZgOb6RdhYl9flsyukxXN
 6A+u43wV/WoMx73zghpQuhIY51ykiS3rf61FXOkcEszFx6eun0mwmuRsJO6ITc/bjQD1
 DvgAjloYwnFYkjJUJKcUROwHnEZoNr5Rahzj3qjc5exRUMaV2LMZhbtWiorpRqDxB6HH
 ZXbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319935; x=1796924735;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D2Qhvzm0XPtGRcPgqGUi6KyL3wCnK5BWedno/wQS4pM=;
 b=U1f6uPuQ7meL61h6kwfd+5MLTXzKla4iRGPwyeU52N1oz9QDVXFhjxo7Jz/OghsR6e
 A4Wapjm5OWf84n7x7fzgGf9sN0uEkqjRhpw+HYJw4+SEWQNM62Ahhc/XXcSHIX9TRd4U
 dexALSONa+Ja5f93P0D4pxvrjKbzpsyIadscM+jvShEdMYVbJKjN/C1+ZVIZYLRPQ76g
 cEMZKMJ2M3cj0byJ2Lynz6gXmpG7jVr7myFIggnJDAj+arECVWvlgfzyaUlO80ZHuhRm
 LfvnSrc0v9rKYMhnagGGi1Ju3FazcA8/J26ePl046eoIEhVrzUZzJv+9g4vx2E12YAPf
 zESQ==
X-Gm-Message-State: APuU4Z9hJRb8vJIGFrgehUAqE1Ddx+mPOi72EiWQaCH1pTN08lrHXdCj
 q0YJo1eaqUMcgMsD3H9jl3JPnDvfbdQtIipoc495UfPkw+ivM/1zB1VuRfzRClX5Z9ULLH7f
X-Gm-Gg: AZFdTZcW7E8ljUGEg43PFOjmgK9Yf0zoCefLtLrCcLVAP3GcqsSLSo2hp8VcEcS9uxO
 T47efXVGdafpLJLz85RvHV+r+PwIdoMZBQU1mnr5yrmss6wLh2UfTG87BwiR4KdY0ENarvXEHZv
 mccYbekMHzjb2wrH7zuW8gEQhcuj5VN5KGS+Fq0cPLMJMn+6R3FlUuYHCMvWu3rzXan5Hg8WjMF
 Kh4SWrS1byxGdaQVT4/gOqmtZeNqJcVIekGthlVC1tzYlYRjdeC1c45JTg6Gqo9o2sR6AkVCEVF
 wVFatHsZ4NbmI3yqmTE7ruifngvzf9mGHOp6XgVZMYAJor4s1f4x3b1s5hb2bp6Ei/T8u9p+EEa
 0zx/p8aj/fp8X42gS88VBCjpeWKa3x379V4RwQC3lNk4clGa88kcTrVqfHloTrx4x2zIcjtHwAP
 2XADlGHa98mg6kteuTDFDRM04Qsukg1hdTSeKKT1I6pDkVBmpjIdgVqrCUqdwirS3zBNC5UGv3F
 nmzKMFEIp7Vk0Ri0ZqOcE4JA4GRzjPdjLp6m+hSDs6BQRuDXUWQdtVG6bn9pK09iXxfnvZE6FL3
 Q8rR2A6RdsYEYtVxZVHGBeHwWkCXVv+vzRukf4dE00+D9o6eAuqJf8gcP3+83SLvEjvVVlBZ1tS
 5DN4=
X-Received: by 2002:a05:7300:b599:b0:387:4b50:f0e7 with SMTP id
 5a478bee46e88-3874b50f74dmr1204242eec.32.1796319934856; 
 Thu, 03 Dec 2026 09:45:34 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-3866f299d0bsm115963989eec.19.2026.12.03.09.45.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:45:34 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] hw/intc/arm_gicv3: compare Non-Secure NMI against active
 Secure priorities when `DS=0`
Date: Fri,  4 Dec 2026 01:45:30 +0800
Message-ID: <20261203174530.185388-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x1335.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Fix priority inversion and incorrect EOI group selection in the GICv3 CPU
interface when a Secure interrupt in `0x00..0x7F` preempts an active Non-Secure
Group 1 NMI (`0x80`) under `GICD_CTLR.DS == 0`.

Reproducer: https://gist.github.com/canxin121/c1b8138346c9562c311912e85544bb34
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5102
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 hw/intc/arm_gicv3_cpuif.c | 43 ++++++++++++++++++++++++++++-----------
 1 file changed, 31 insertions(+), 12 deletions(-)

diff --git a/hw/intc/arm_gicv3_cpuif.c b/hw/intc/arm_gicv3_cpuif.c
index 02e1e7c254..a33eef4498 100644
--- a/hw/intc/arm_gicv3_cpuif.c
+++ b/hw/intc/arm_gicv3_cpuif.c
@@ -914,21 +914,26 @@ static int icc_highest_active_prio(GICv3CPUState *cs)
      * in the Active Priority Registers.
      */
     int i;
+    int prio = 0xff;
 
     if (cs->nmi_support) {
         /*
-         * If an NMI is active this takes precedence over anything else
-         * for priority purposes; the NMI bit is only in the AP1R0 bit.
-         * We return here the effective priority of the NMI, which is
-         * either 0x0 or 0x80. Callers will need to check NMI again for
-         * purposes of either setting the RPR register bits or for
-         * prioritization of NMI vs non-NMI.
+         * If a Secure Group 1 NMI (or Non-secure NMI with DS=1) is active, it
+         * has priority 0x0 and takes precedence over anything else; the NMI
+         * bit is only in AP1R0. With two security states (DS=0), a Non-secure
+         * Group 1 NMI has effective priority 0x80, so an active Secure
+         * interrupt at priority 0x00..0x7f still takes precedence over it.
+         * Callers will need to check NMI again for purposes of either setting
+         * the RPR register bits or for prioritization of NMI vs non-NMI.
          */
         if (cs->icc_apr[GICV3_G1][0] & ICC_AP1R_EL1_NMI) {
             return 0;
         }
         if (cs->icc_apr[GICV3_G1NS][0] & ICC_AP1R_EL1_NMI) {
-            return (cs->gic->gicd_ctlr & GICD_CTLR_DS) ? 0 : 0x80;
+            if (cs->gic->gicd_ctlr & GICD_CTLR_DS) {
+                return 0;
+            }
+            prio = 0x80;
         }
     }
 
@@ -939,10 +944,10 @@ static int icc_highest_active_prio(GICv3CPUState *cs)
         if (!apr) {
             continue;
         }
-        return (i * 32 + ctz32(apr)) << (icc_min_bpr(cs) + 1);
+        return MIN(prio, (i * 32 + ctz32(apr)) << (icc_min_bpr(cs) + 1));
     }
-    /* No current active interrupts: return idle priority */
-    return 0xff;
+    /* No current active non-NMI interrupts: return NS NMI prio or idle */
+    return prio;
 }
 
 static uint32_t icc_gprio_mask(GICv3CPUState *cs, int group)
@@ -1403,21 +1408,32 @@ static int icc_highest_active_group(GICv3CPUState *cs)
      * we're in UNPREDICTABLE territory.)
      */
     int i;
+    int ns_nmi_prio = 0xff;
 
     if (cs->nmi_support) {
         if (cs->icc_apr[GICV3_G1][0] & ICC_AP1R_EL1_NMI) {
             return GICV3_G1;
         }
         if (cs->icc_apr[GICV3_G1NS][0] & ICC_AP1R_EL1_NMI) {
-            return GICV3_G1NS;
+            if (cs->gic->gicd_ctlr & GICD_CTLR_DS) {
+                return GICV3_G1NS;
+            }
+            ns_nmi_prio = 0x80;
         }
     }
 
-    for (i = 0; i < ARRAY_SIZE(cs->icc_apr[0]); i++) {
+    for (i = 0; i < icc_num_aprs(cs); i++) {
         int g0ctz = ctz32(cs->icc_apr[GICV3_G0][i]);
         int g1ctz = ctz32(cs->icc_apr[GICV3_G1][i]);
         int g1nsctz = ctz32(cs->icc_apr[GICV3_G1NS][i]);
+        int minctz = MIN(g0ctz, MIN(g1ctz, g1nsctz));
 
+        if (minctz == 32) {
+            continue;
+        }
+        if (ns_nmi_prio <= ((i * 32 + minctz) << (icc_min_bpr(cs) + 1))) {
+            return GICV3_G1NS;
+        }
         if (g1nsctz < g0ctz && g1nsctz < g1ctz) {
             return GICV3_G1NS;
         }
@@ -1428,6 +1444,9 @@ static int icc_highest_active_group(GICv3CPUState *cs)
             return GICV3_G0;
         }
     }
+    if (ns_nmi_prio != 0xff) {
+        return GICV3_G1NS;
+    }
     /* No set active bits? UNPREDICTABLE; return -1 so the caller
      * ignores the spurious EOI attempt.
      */
-- 
2.43.0


