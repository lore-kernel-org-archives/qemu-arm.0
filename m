Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C6F606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:37:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xZ/p+b3S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4lf-0000yQ-5n; Thu, 03 Dec 2026 06:14:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jB-0003oN-OW
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:54 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4j9-00005D-O9
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:53 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-48e09aa5264so8185426f8f.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296310; x=1796901110; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ebgtkVVREpx23T06AsYiyxv6nO1IGEfgBygQKvbn92c=;
 b=xZ/p+b3S8cn6DcOJXvRAIisgBzAW0Rftw2/xdjW2hbXDXCBiHUPWewjAKFGsWyHp8f
 83Fg85I4LUwRmGjSMAJ2FCHTA4XKkZGJPoDqci6uyhOuQ39Nj0THVaNnaTuR3PUscEbS
 6PZqmtbnGqjVW/aB5ZBo7fzNM69X2P5iQLWxDVZSlWaABXaxUU2dfXnmiNhw1VmEFJpw
 uVJmgwzrX/GaxDAuw1bEbbg9YYh46lTK+P1a+8OOzR2dQb/ECskeS6v9F366edGG9LrX
 FWTdLdXMl/DQ3Sibcwr9aTvyYjtAz1gJI3BNRN8Nomr1niKh+o79L0JwRANGfNvKVN6D
 wkig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296310; x=1796901110;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ebgtkVVREpx23T06AsYiyxv6nO1IGEfgBygQKvbn92c=;
 b=qi2+dsZQrYpMIN4JqmcZ9XbUPm83O66z39suUBUFFFRdsYAhDYESl4euJ+93VtG2N0
 57P2TUrRhHexpHiG4duPQ5HDPOQQqyQdhfv/IgtUYSCp4ziUl/TNR41EAnRGv9pebC7D
 9FO5mwT+w1aSDxe/O4YyIzT8ID6SIqFd7FF2ug8f/7rOMhrt5umCNj0rizz8nteEwaZQ
 zTsNdeaA2hnlnzCCBXafXonIT3hSlskpAqa8VW74QBx3upOxJcQL+xomEljH4rNgNy3W
 9L9lNqtREdR1Fg40QCQ6LF/9z2yW0SzTN3tRo3PR8/lEnas9z++Bgmf/iqAwpptwbV7C
 Hu+A==
X-Gm-Message-State: APuU4Z8ouPP2WxTeMR4tEpcqA29lxFdA29xtirWvjWw3WBpIr9Vus8zn
 /s/lk1vj+4nwN42q52uG0LNb9dcBbUDsEUa+gCt//wvonY/jpE6aJ0lj1/vahue7Yj5upaxbmKP
 tqTol
X-Gm-Gg: AZFdTZd/4qHqiaBtAn2VYAs7fdoRTJTcGhbb8Ga5vNWfB1Y9VLNIuh/cswsjYn5XXDN
 qYs7NRSdY8/1t1ypLECto+EgOX/IuKy0OeOqpvljbikoqg/XvPAaCXyamIS7UWz54jQz7MTBJH0
 f73WDWzDLu3NelxGWi87KW9GBPTXWnBL9m/TVW44Yd+AJjcQ6JABxkon5+Vp5o/KS8O9xZi6qp7
 PofzCFDCRnHAcCZl03iO7TV1l/cbPrLbTemCcOXuR8kSXs2HEKLI52kvGVW6EKJeLJC7mDBxAjd
 So6pShRkR6D8xTu5BOS7xWq1uUV69fTY5quH40xH/pt3alNcVvEHQ5mqJaJ6koUoj3JXrSsgZQW
 QHWvhj/XKvr1/E5wZUu2skBGMCrYZo6dmUd5Hwdc5bJlF7UewvRokV52z4+eODBFhVjx/t64UpZ
 oEEFW7Kb1j4kwMipoLLZRcbxmjYt1CVbZ5bhqFVt5mWRF3j3pqUQbAcJCQwN6Y53wPR/XrKjBh/
 4HGTZKNFtIHzcjN/CR+Ds9GVbm1OfShJqm/d5sIE/yODmIIy+mpvA3uugFtlGurCTvVQj/R0zTM
 ERfFIWlO9jSr1FIZoU/S7QT621t+JsKXgql2SU6aYixWjghu1l6R5L1UakdjmlvSXH3F4YxtbhP
 dDJhO/wW1FUmZP8c9ZYlpQ87XS3ftz1/frQ==
X-Received: by 2002:a05:6000:200e:b0:4aa:76ce:4b9f with SMTP id
 ffacd0b85a97d-4abb6746af3mr83897747f8f.56.1796296310142; 
 Thu, 03 Dec 2026 03:11:50 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:49 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 29/77] target/arm: GICv5 cpuif: Handle virtual interrupts
 for GIC CDEOI
Date: Thu,  3 Dec 2026 11:10:30 +0000
Message-ID: <20261203111118.1380524-30-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

GIC CDEOI does a priority-drop for the current interrupt domain; when
this is the virtual interrupt domain we must update the virtual APR
register rather than a physical one.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 21 ++++++++++++++++-----
 target/arm/tcg/trace-events  |  1 +
 2 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 9fc24c62789..0d03f784cff 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -1221,13 +1221,24 @@ static void gic_cdeoi_write(CPUARMState *env, const ARMCPRegInfo *ri,
      */
     bool virtual;
     GICv5Domain domain = gicv5_domain_for_insn(env, ri, &virtual);
-    uint64_t *apr = &env->gicv5_cpuif.icc_apr[domain];
 
-    trace_gicv5_cdeoi(domain);
+    if (virtual) {
+        uint64_t *apr = &env->gicv5_cpuif.ich_apr_el2;
 
-    /* clear lowest bit, doing nothing if already zero */
-    *apr &= *apr - 1;
-    gicv5_update_irq_fiq(env);
+        trace_gicv5_vcdeoi();
+
+        /* clear lowest bit, doing nothing if already zero */
+        *apr &= *apr - 1;
+        gicv5_update_virq_vfiq(env);
+    } else {
+        uint64_t *apr = &env->gicv5_cpuif.icc_apr[domain];
+
+        trace_gicv5_cdeoi(domain);
+
+        /* clear lowest bit, doing nothing if already zero */
+        *apr &= *apr - 1;
+        gicv5_update_irq_fiq(env);
+    }
 }
 
 static void gic_cddi_write(CPUARMState *env, const ARMCPRegInfo *ri,
diff --git a/target/arm/tcg/trace-events b/target/arm/tcg/trace-events
index 75f40c44f26..8e7e4c119db 100644
--- a/target/arm/tcg/trace-events
+++ b/target/arm/tcg/trace-events
@@ -7,6 +7,7 @@ gicv5_recalc_virt_ppi_hppi(uint32_t id, uint8_t prio) "virtual domain new PPI HP
 gicv5_gicr_cdia_fail(int domain, const char *reason) "domain %d CDIA attempt failed: %s"
 gicv5_gicr_cdia(int domain, uint32_t id) "domain %d CDIA acknowledge of interrupt 0x%x"
 gicv5_cdeoi(int domain) "domain %d CDEOI performing priority drop"
+gicv5_vcdeoi(void) "virtual interrupt domain CDEOI performing priority drop"
 gicv5_cddi(int domain, uint32_t id) "domain %d CDDI deactivating interrupt ID 0x%x"
 gicv5_update_irq_fiq(bool irq, bool fiq, bool nmi) "now IRQ %d FIQ %d NMI %d"
 gicv5_update_virq_vfiq(bool virq, bool vinmi) "now VIRQ %d VINMI %d"
-- 
2.43.0


