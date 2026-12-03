Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5095C606A337
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:43:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QH+thE9z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4jA-0003nA-MQ; Thu, 03 Dec 2026 06:11:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iw-0003ch-Um
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:40 -0500
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iu-00084m-V8
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:38 -0500
Received: by mail-wm1-x335.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so6048925e9.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296294; x=1796901094; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TUzQqDBz+8lpR2VqWQXsKGJws5vKxM2TzhSuWagI02o=;
 b=QH+thE9zeKR0P4PZUx3pmNiMaNx3fd7fZPY2ITbxZ5g+wOw+Ngj7kj0DfTQFk2cduK
 C0/idhmUPTeJ0+RGVVlFhUv2yucCe28ChMqZ6UPDB8L9VpBZJ7ydy9wUXntEI4OJfBZo
 SeRPKNm9VwDugSuPNQJ1yvyvZnVL/lxWAUGvW8/202l/iXnL2GcfDpcHtnAFO/5qk4nA
 m6dZ+bWIIdQQZUVrDWgK8QD2c4OHSoygnTVHMngUy2ATwCzDtRocc43o4mQBaWEZH7pg
 l7qZF8wRLGXvYBwsufroyImYuM7ELOYYvz8EycSpGknNTk38sSYYF8eAj3YyB5IuH2Pv
 Cohg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296294; x=1796901094;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TUzQqDBz+8lpR2VqWQXsKGJws5vKxM2TzhSuWagI02o=;
 b=vtK0bbg1n24JxmGtzJn+psIeTWW4C67cakKE2sByiCy/OXLWoErYeB2TWqWPg4CODT
 fWMPeNWHndGKojZLN9S+brTVuEX6YYuXFsFltfM29pKp2UCLL/mJcnmdxdXesguq8jvg
 5Y3k+UFrQqsL5IFtXVAm69LzHPU2V09sorQjAQSUJIz8DyVtHHR57oHF8NrY0KhA4ZgQ
 JfVz8WymepaNByYDVTZ6iA0/SRIPukre89D5dKutc1PnN01DI781Xr1FcgUPS6hcEoFi
 0I33ZT+Z2/lvq1Gi6AePZSlLqL40ycdEX1UXYVixfcr8mEwvsUqdhpnKRmwzY3vSHpiS
 3+EQ==
X-Gm-Message-State: APuU4Z+jP91t21znlHJRLsbKB5ooblpXLIZodkvu97TIsPRxMP/7EEkE
 VaQbCv17Q7V/WDfxziU1p7ZfA5gXpQy5Znn1HZgQVV7dTCwdsE0bvJDWsSbd5lmTFT8WwsxjWsB
 csiqy
X-Gm-Gg: AZFdTZeuQNTTP2ikghnYWosuu/lgmlhGzM9Ey+4QGF9NhT5NwFceoGRr1aIoq61G1Uz
 a/riM+Pt6CXVpPXfHcEmCy8o2LYNXyhJj+HMQZ8Mkg1OZS5PgWlCs1CLT0m6xorDGTU1Hsf8z6v
 QrlSnSUSkT6u5igeLi5fTZYLTk2sWqojbmQNVEIwh3pRcn+J/12qRV+9EGP2w7LEdOAs/C9aKBA
 +0koL0aEDzxK+94dMqz3YMEPQhwsmPuPj3pBYhBlilCnb/oGtk0Ja51WVAohc2W7V2EDALPMPl4
 Qm1RaKGqbmYkvcsTp4VtnduBgJhDk6cPOC+IcXrPkRgCyM8MGy1kz9thqaUaYBEYGwdHl6aK1TV
 z+d3ZYsBnI/fflLg/6qNgfKGrRWsdR5QybMUlfHAx1Q+TVkCVC6EsfwdlkR7BvRP3axFd2bpcT4
 JP+ofG+8SZOLeHZrEAfm7MrKq5J88HvgdERsrXFJ0PQfqufbdt65OM5AfUHRHnmq8psIcscv38C
 jnGtwrhAJzdHIM4YvNzrY306dDGVK41yoYOxCa51AY5bC4EGbtjIIrI641ge+X1bkcQUUrvlLL/
 eCi88CbUXbS975Px/l/oi6ITP23X/IWCntVzXyFwrRYkMjOQ0A1Ze+UBaIHtlniCFeCml19IOj4
 Ummwipbf1RKn2HCc303WqFDkP+/cnIRgDeA==
X-Received: by 2002:a05:6000:41c8:b0:4d0:3569:698e with SMTP id
 ffacd0b85a97d-4d035696adcmr1938933f8f.7.1796296293887; 
 Thu, 03 Dec 2026 03:11:33 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:33 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 14/77] target/arm: GICv5 cpuif: Implement ICV_APR_EL1
Date: Thu,  3 Dec 2026 11:10:15 +0000
Message-ID: <20261203111118.1380524-15-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::335;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x335.google.com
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

Implement the redirection of the ICC_APR_EL1 encoding to the
hypervisor guest's view ICV_APR_EL1; the data for this is stored in
the ICH_APR_EL2 register.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index e012bd76897..ef37e33fded 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -99,6 +99,17 @@ static bool gicv5_legacy_enabled(CPUARMState *env)
     return false;
 }
 
+static bool gicv5_icv_access(CPUARMState *env)
+{
+    /*
+     * Return true if ICC_*_EL1 accesses should redirect to ICV_*_EL1
+     * (i.e. we are in a hypervisor guest). Note that unlike GICv3 we
+     * don't need to care about HCR_FMO. See I_XVDWC.
+     */
+    return arm_current_el(env) == 1 && (arm_hcr_el2_eff(env) & HCR_IMO) &&
+            !gicv5_legacy_enabled(env);
+}
+
 static GICv5Domain gicv5_logical_domain(CPUARMState *env)
 {
     /*
@@ -522,16 +533,25 @@ static void gic_icc_apr_el1_write(CPUARMState *env, const ARMCPRegInfo *ri,
      * With an architectural 5 bits of priority, this register has 32
      * non-RES0 bits
      */
-    GICv5Domain domain = gicv5_logical_domain(env);
     value &= 0xffffffff;
-    env->gicv5_cpuif.icc_apr[domain] = value;
-    gicv5_update_irq_fiq(env);
+
+    if (gicv5_icv_access(env)) {
+        env->gicv5_cpuif.ich_apr_el2 = value;
+    } else {
+        GICv5Domain domain = gicv5_logical_domain(env);
+        env->gicv5_cpuif.icc_apr[domain] = value;
+        gicv5_update_irq_fiq(env);
+    }
 }
 
 static uint64_t gic_icc_apr_el1_read(CPUARMState *env, const ARMCPRegInfo *ri)
 {
-    GICv5Domain domain = gicv5_logical_domain(env);
-    return env->gicv5_cpuif.icc_apr[domain];
+    if (gicv5_icv_access(env)) {
+        return env->gicv5_cpuif.ich_apr_el2;
+    } else {
+        GICv5Domain domain = gicv5_logical_domain(env);
+        return env->gicv5_cpuif.icc_apr[domain];
+    }
 }
 
 static void gic_icc_apr_el1_reset(CPUARMState *env, const ARMCPRegInfo *ri)
-- 
2.43.0


