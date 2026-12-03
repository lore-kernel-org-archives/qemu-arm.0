Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25661606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:34:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RtZOqysf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4kc-0007OE-Vq; Thu, 03 Dec 2026 06:13:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jD-0003pv-E5
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:55 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jA-0000A6-Pt
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:54 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-48e3b22e971so7279275f8f.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296311; x=1796901111; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=J+HHRO8KwL04dtu4xI7vo7PTd/Iad0TUQpDTeIgzvQY=;
 b=RtZOqysfnP/bKQqlckzgCsQxLJddasHG1xJCzxcz2LTLWl47Ud8WNNxRAKkggNLnDQ
 N0YoZEsOwAY4LRxIRQydP5KDRl4DFq57RF/4p2LTqzmQ69E2rW03h5/egc6LCdzubnCE
 +LF1wnrt2yynwPNk4F/tkVTPUinBPnqJWETRdK68aAJk/jQepTvNyLsYu33ePr2wEbqn
 ZvNA+RCWvpOxT9F0cFNC6cLUWey4MjGJ2Oq9e4S/J3vwqvitnNT4lZD6ZbV9o5TCBJ62
 gxBKPWP+z4hm0L5B1EbnxxBrAnFsK96orQKoLH0xwjGHw774FpzJurPUjevNuxwZEOVA
 u4CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296311; x=1796901111;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=J+HHRO8KwL04dtu4xI7vo7PTd/Iad0TUQpDTeIgzvQY=;
 b=bKiE5f1w9d3VT98QOYkb3/Adkf3jNibxTUgNx2jb6HrLA5rxqjLkNzHgtg0TzLAIOw
 9vz47/CGExyhdwMJMprY2LVC8NUl+EysAJxIrPShQAtSXyI6xHiOCoPSA0f1nUpL2g9T
 +qEFjqxtCPwPiPIEBs/VEfagQQRbDNbmxJHoURXymYYPsyllot7wE7e4S18+cDVPS1b3
 +42Tz+BOkgtKlG+4hH2Wc/m0FU1xz+gYuEYqRjK0wgAB3ePPVc2wR4pG0ya/ajwYUPGb
 mba5R/WjG747tq8+dTX7QAZk82m1x+5Xbeug6W2cGMf1o2dtmMjap6QIMXmOTu7r/hK6
 UbHQ==
X-Gm-Message-State: APuU4Z9/Pjj+kZGom0Bwu1T+VXv1GTdquDuuNkcQbRsUWUw/eI2xaqNv
 L720VM1Wmf2khRwnbdjGUXmD4n8gZ3cfWeP/bJhvyPiLc3gbqOMetPVd5PshN9f+lgz8OiWlZYq
 5udVq
X-Gm-Gg: AZFdTZdtvycAaYY/pdU3EICKpJBOjQ4vxzTmh55YFIJLjg10+xm6a98ZUGAUe4dLNXR
 GsiJq+sjNG+O5TmFedQgSqeTQHkUnXog3yOWsfKDzfgXvRnEQKOkV4G4SjCvI1VJL7Aq5WOG/4F
 TawTUTKsMsXoy3ln9/pXvQgGSJh6P4KMsg8U3zPM4aO3OxJZ6eWQ75UXcHyhHCh8k3CPBSGQhB6
 iIdDY8YpQ5SntWCKipJ6aNyZfj5LYjJRSqjHHi4Fu8ga4vaxP0/tRaKkdIkAmR79cySZ9QisH7k
 CcJEOhS/eCknB1ie7K8vSP+bdXNVhR5SCbWxt7zjG+tncx25xkgwRNS2uTRgHxbDVRXghlBkL1f
 twafSl1rUz0dKkMl41lmYAN2ndDo4DsHbLC0adeacEj4O/AEG2irGREZAD1VD0FJx9mi3a/4kz4
 xxZCIunX0oL2Cnp2RbfB1ZJXg3T1vD8ID3Xu5StGvC8f2CXXENdAYc8xfx6GC4UlxVQR9SECHQc
 hxfj+1vYmq3k2KXhXcqByQh0la9QhnN2UuAeS0FYu+k4S8s9eR1TeP9cpqc3IBEiFlo2vGoD3BK
 C3qt6qBPqC7VM0RpFGKtymu85GTV21ExDiSaW5Ou9tREUk1dY62LlfppkVwgzFi/+MMoImuVjd5
 0wK5FRrEmL9Td8QOUV4ODKh/eKoGTFW8PHw==
X-Received: by 2002:a05:6000:2990:10b0:492:b5e9:4916 with SMTP id
 ffacd0b85a97d-4abb079237dmr59585673f8f.24.1796296311012; 
 Thu, 03 Dec 2026 03:11:51 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:50 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 30/77] target/arm: GICv5 cpuif: Handle virtual interrupts
 for GIC CDDI
Date: Thu,  3 Dec 2026 11:10:31 +0000
Message-ID: <20261203111118.1380524-31-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x433.google.com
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

Handle the virtual interrupt domain in our GIC CDDI implementation:
for LPIs and SPIs we just pass through the "virtual" parameter, but
for PPIs we must look at the virtual PPI state rather than the
physical PPI state.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 11 ++++++++---
 target/arm/tcg/trace-events  |  2 +-
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 0d03f784cff..cf67f0ed94d 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1254,7 +1254,7 @@ static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
     GICv5IntType type = FIELD_EX64(value, GIC_CDDI, TYPE);
     uint32_t id = FIELD_EX64(value, GIC_CDDI, ID);
 
-    trace_gicv5_cddi(domain, value);
+    trace_gicv5_cddi(domain, virtual, value);
 
     switch (type) {
     case GICV5_PPI:
@@ -1268,8 +1268,13 @@ static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
         ppireg = id / 64;
         ppibit = 1ULL << (id % 64);
 
-        env->gicv5_cpuif.ppi_active[ppireg] &= ~ppibit;
-        gic_recalc_ppi_hppi(env);
+        if (virtual) {
+            env->gicv5_cpuif.ich_ppi_active[ppireg] &= ~ppibit;
+            gic_recalc_virt_ppi_hppi(env);
+        } else {
+            env->gicv5_cpuif.ppi_active[ppireg] &= ~ppibit;
+            gic_recalc_ppi_hppi(env);
+        }
         break;
     }
     case GICV5_LPI:
diff --git a/target/arm/tcg/trace-events b/target/arm/tcg/trace-events
index 8e7e4c119db..31c6eafd8ed 100644
--- a/target/arm/tcg/trace-events
+++ b/target/arm/tcg/trace-events
@@ -8,7 +8,7 @@ gicv5_gicr_cdia_fail(int domain, const char *reason) "domain %d CDIA attempt fai
 gicv5_gicr_cdia(int domain, uint32_t id) "domain %d CDIA acknowledge of interrupt 0x%x"
 gicv5_cdeoi(int domain) "domain %d CDEOI performing priority drop"
 gicv5_vcdeoi(void) "virtual interrupt domain CDEOI performing priority drop"
-gicv5_cddi(int domain, uint32_t id) "domain %d CDDI deactivating interrupt ID 0x%x"
+gicv5_cddi(int domain, bool virtual, uint32_t id) "domain %d virtual %d CDDI deactivating interrupt ID 0x%x"
 gicv5_update_irq_fiq(bool irq, bool fiq, bool nmi) "now IRQ %d FIQ %d NMI %d"
 gicv5_update_virq_vfiq(bool virq, bool vinmi) "now VIRQ %d VINMI %d"
 gicv5_update_ppi_state(int ppi, bool level) "PPI %d source level now %d"
-- 
2.43.0


