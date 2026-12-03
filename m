Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3BA4606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JxVoutQS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4ld-0000uC-GS; Thu, 03 Dec 2026 06:14:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jc-00045A-B7
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:24 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jU-0000yd-5A
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:19 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bb5b8ef642so116854625e9.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296318; x=1796901118; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i355ULRlG2Ec4vb+ydnu7us/x9+5ZBWSh1P1og30Ljw=;
 b=JxVoutQSexvD3G4e6cwdQht6Uq65dalrK2P+ZaNCUMWpSUHNXVYRtfImBmXdx1BPRP
 MPvdR1Wkm97v5XETBFbLW7TNMjUUsEI9hqsnjAGiOlL3RppIpnjUHACeN2EHhJk11Bik
 eo+XTFLW+i6R+kxcFNOL+Q1hr66Udt1zvVJrLyjDBlUjQOzl3S9eUUdHahDbQjfvNrwY
 MSjVG7pWTQ33BWzIb9Q5Wk2GRWYu8Gjzflhn5Wy/p/JRYfMhBZ0clyaB4eiEdrKolp/m
 mJpumXxHpcQGunjHBKB6H0DOOH8oZZ7HW0HO34lzmOScFNBY/59qD7YJ4sRtPqrbW7uN
 p1rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296319; x=1796901119;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i355ULRlG2Ec4vb+ydnu7us/x9+5ZBWSh1P1og30Ljw=;
 b=NC1KLyKDjQ8TI+ExkaP4w3ArmxnUXcqMGwRIdiG/yoB5QLgIkZO0AUOZtnPumuE/al
 Fu4KAmtbblth9HqaLfv1NKkHghsdqaYeAqOCPLvnvpkC8qhEbSpAbCnVwAq8AgFsGvW6
 kQSUpEBseZU6YnZ/ag8lRyglpTxw+YduHfWDUqUOSZEwPpFiXUASp/5acOU3AofL42k0
 kXFy1oLGV7524q3pCZPYvtz6SYYJ6b5fQU1y5B6jrYEan2oAxkmYxU1WI468Wg9eS9+/
 yPZ0NWor4RYVqWmpRFeJJRkSrPN7n3/h7HuD2Ip67zS8H/B8He5ELL70IwBtt5rNr+ko
 JZOg==
X-Gm-Message-State: APuU4Z+Qc+w/4/ZKqMjQ84IOaFent9+5gaomUEMv9WgO+Acpf3yst5so
 4z7rAt+XVDNH7POTX1ovokS5nxZv9XcKjccVW5aJ5pfai25Xkm6vmYGSGtUU0ExpVg28QwaeQvS
 +5dmP
X-Gm-Gg: AZFdTZfOd1y7P6AgZ2sAjE2unt3RBkaGIDo8e3DwSOdpmGMP58koriekzQHI0qqMMKJ
 qwGAfTwt7+d6fqlI9IdX3Ggcfmz7uIXKrxfUOyrTrfepfHalp/uh47s/iYF6W4sZhh6pCde+HiP
 nrAUu6lzRODKTvgLTqq+7pXzkZT/4kGO91zi/dE6Cf43sN+VpDj+SO9epsqIo3PJ99gyNZoOiqj
 iIXYuDzdRsyp60sgdLJa/kdGeopekUGInYQuST24G42P9VIzXMkvsnQbiQwNifbv07Y3eylC00f
 bpajEGNq7mWjUmheX6WOsYYjr54EAJHJipV+QTUVSISFFBAh6jipXZNEPUORjASIfuLhFKU87a4
 ezElRHKVH7f+lXAZLq1UADjUGlcZFev3+VL7XlCHPzRpQyp3VDS6dOnaHRvLM9jbJrIodf2X8SE
 TXgr6ul3HQj4UEDjw1ungJ8dS9OheRJYbOsONUvyuqVUPV3y1mh/18w0Z9Iqe9mhUjPUaWnchRB
 Im99wf0ixWOwYu2WbCP4LGyFW1WRoXuosJMsAGYyx0JJ0FSQa2jM0Ewk8nzUf49yfbA2ZQ3ETfF
 aPS46NcgzOrcZrizCM/o0z7AYPtzWJ6NdzkRJg/AWF+Rjptx0XWasI7yDzgiiaxlPEcVKzqjMhR
 vaI2SM4hCIYsWyvk3EenbGIE9F/N2RMEInjI=
X-Received: by 2002:a05:600c:1546:b0:4a1:fc98:1cb1 with SMTP id
 5b1f17b1804b1-4bb887c2cb0mr928433785e9.2.1796296318653; 
 Thu, 03 Dec 2026 03:11:58 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:57 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 37/77] target/arm: GICv5 cpuif: Handle injected PPIs in
 GICR CDIA
Date: Thu,  3 Dec 2026 11:10:38 +0000
Message-ID: <20261203111118.1380524-38-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x332.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When GICR CDIA for the virtual interrupt domain acknowledges an edge
handling-mode interrupt, it causes it to no longer be pending.  If
this is a PPI which is being direct-injected, we need to update the
physical PPI pending state, not the virtual state.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 2e9528bb2c3..6b667b5729f 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1322,6 +1322,27 @@ static bool gic_hppi_is_nmi(CPUARMState *env, GICv5PendingIrq hppi,
     return hppi.prio == 0 && arm_sctlr(env, arm_current_el(env)) & SCTLR_NMI;
 }
 
+static void gic_clear_vppi_pending(CPUARMState *env, uint32_t ppireg,
+                                   uint64_t ppibit)
+{
+    /*
+     * Mark the specified virtual PPI as no longer pending.  ppireg is
+     * the PPI register index (0 or 1) and ppibit is a mask with
+     * exactly 1 bit set in it.
+     */
+    uint64_t dvi_mask = gic_virt_dvi_mask(env, ppireg);
+
+    if (!(dvi_mask & ppibit)) {
+        /* Easy case: vPPI not direct injected */
+        env->gicv5_cpuif.ich_ppi_pend[ppireg] &= ~ppibit;
+        return;
+    }
+    /* vPPI is direct-injected: unpend the physical PPI */
+    ppibit = gic_ppi_vpend_to_ppend(env, ppibit, ppireg);
+    env->gicv5_cpuif.ppi_pend[ppireg] &= ~ppibit;
+    gic_recalc_ppi_hppi(env);
+}
+
 static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
 {
     /* Acknowledge HPPI in the current interrupt domain */
@@ -1386,7 +1407,7 @@ static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
             env->gicv5_cpuif.ich_ppi_active[ppireg] |= ppibit;
             if (hm_edge) {
                 /* handling mode is Edge: clear pending */
-                env->gicv5_cpuif.ich_ppi_pend[ppireg] &= ~ppibit;
+                gic_clear_vppi_pending(env, ppireg, ppibit);
             }
             gic_recalc_virt_ppi_hppi(env);
         } else {
-- 
2.43.0


