Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2E9606A6B3
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=z54q6YyT
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mn-0006nT-ML; Thu, 03 Dec 2026 06:15:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jz-0004g1-6r
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:43 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jt-0002JF-GT
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:42 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso3330151f8f.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296356; x=1796901156; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xwrfIuuCEDmZUmzuWw3HuuNp7Y+Q9Pj3KEM2PoubW3g=;
 b=z54q6YyTWo+S+Tl2LBulECTmoUGxugQvCqGsgeaB1IKQX6LqtjvdAllpr37JAgRZvq
 B4aE0kMmhOBCKj0wn3aDIODOFQYEdC1BjvZ19k79LvfpMJEZeLqAOKPdrt2HdtIVcFBi
 F6FqDVwM1fi0JdSfJvDcaoKrLBd9tNalp4nSLmW3w5TJq7uNgSXKAczvMkcuWQJpKBSS
 E134DuFfVdZcRPPBOx+hXuVvxsJXTsE52FEcYYui0pMqi+sO+xCqcd1Vqvcir1Nbn8Jx
 M3q7RAQ3H98Rr4dTM0eLAZChvstLzbo253BG/GQ1ZYDfBFC4iv6ibvSDXT7tEe142xDw
 KdwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296356; x=1796901156;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=xwrfIuuCEDmZUmzuWw3HuuNp7Y+Q9Pj3KEM2PoubW3g=;
 b=IYrRcEyCjbIyi0nQZDR+DnoF3lJkm690ZlQ3NM53MPbRSKp4BCl9Cq21wWaxhdf4h6
 HtcXlUkwUY3yTf4VASXLCvvJsJRNWyjYfU2suQx25QijZLX4EJ3P3y2v2GceOL+9Iru8
 lANsUiHmdpwPeCSuBe4Exz/9IJ5qtjxio6QmveCdlMnmd1++CqDI1+fw18nbVgyMEFQI
 8tObHst6lcaYhmM45zevWA/84zIHHW639lAvfXp8tzEeAiCPMfQ3q46SmjdYhkt2el8e
 j46RQCLwbCU8sjOFj983/emGYDOSzPEmu37xQeYfox/3IiFI7dTDKNscDNHZhln73AEW
 vagg==
X-Gm-Message-State: APuU4Z88TNt0QjLnJ9/q3AuzXa5Aq9LFv5v0eQFOxb/tWIlv4wwdaEOJ
 xlCODcCZI0ZZd1qlEmWNsUYu8XJOD+s/I2qNAtWxardbX60JUvZg2i5ZOMHjqteE+qo9JDCE4hc
 +2Qas
X-Gm-Gg: AZFdTZd2voJYqDhhT85ju1hkkrQOOKlft9O8Nt1LoTVPbh9a//5xOj4fxaXgSWdeqae
 afRnrUZy7qQyZNNh10qSwGUyfZOePQGaCzRc/IflmcGOTf0eqN2dynVCNoQTsiqRyBaBRg9D18e
 G6hhR1DJzBTvw+N2X+C869eD+djcWd4IYcmZil+WcP2UUrc2gPKOeIhhgjz3c8Z4FQEdhjsw7ly
 m/Dv6QPdfBX10CJ3+4VJtX1yjSG67jDrnnLBfokNE/EBm0Jo2o6M7FK9gI86onjncwp59LPIPA4
 B41MSXyBFuhBldAOPEhqoGSXCNio6BrYPlMrmCQsTOi2uPnMOeJyAQLp3hjkBIsj4WaaJ8rKFJj
 c1RYd05zRz9hwWZFgeu8MtGqNldF6wFDm95vaUVSdqcRJmkQ9bGH1PDKOFnVaF63WTEzxEemTFa
 pbFaVcda5jXZSaMYa0yP+WBgvxqBUReGg4jYfoe46Ggi09tsXOdZCrr6DG9254Y5isTgy3xHeVE
 O8vVE2NIoW85Zla6OatdhMbZnXSb73fnZtG9W8yb/24Vt1slNow5AvfC3yC1kQjTJk4ZhL0V5uJ
 CEBYkrc4ceo93/IuyEVBeOBuTEsRcVSjWnGQin4VIWmr4JonVx6zvMdgpWo4ABnBAvltFSo2b1O
 jprVJgAPnlW16USxShnWztk2i2l9/sqRjpA==
X-Received: by 2002:a5d:5d08:0:b0:4a6:4f91:284c with SMTP id
 ffacd0b85a97d-4abb83116bdmr98203883f8f.51.1796296355705; 
 Thu, 03 Dec 2026 03:12:35 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:35 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 73/77] hw/intc/arm_gicv5: Handle vHPPIs when IRS_CR0.IRSEN
 is toggled
Date: Thu,  3 Dec 2026 11:11:14 +0000
Message-ID: <20261203111118.1380524-74-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42e.google.com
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

The IRS_CR0.IRSEN bit is somewhat misleadingly named: it is not so
much an "enable the IRS" bit, but instead an "enable having the IRS
forward HPPIs to the CPU" bit. If it's 0 then the IRS still does
all its usual activities, apart from telling the CPUs about
interrupt candidates.

This applies also to virtual interrupts. For physical interrupts,
we implemented this by not calculating the pending HPPI when IRSEN
is zero, but for virtual interrupts we can't do it that way, for
several reasons:
 * the vHPPI is visible to the guest via IRS_VPE_HPPIR
 * whether we should ring a doorbell interrupt depends on the
   vHPPI, and this still happens even when IRSEN is 0

So instead we need to check IRSEN in gicv5_get_hppi() and return
"no interrupt available" if it is 0. We also need to re-prod the
CPUs to ask the IRS about its HPPI candidates when IRSEN changes.

We could check IRSEN only inside the "is (virtual)" block of
gicv5_get_hppi(), but it's equivalent to do it unconditionally
(s->hppi[domain][cpuidx] will bo IRQ_NONE in that case), and
it's a bit clearer I think.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index fdecf8b5157..af08601342e 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -341,6 +341,31 @@ static void irs_recall_hppis(GICv5 *s, GICv5Domain domain)
     }
 }
 
+static void irs_resend_vhppis(GICv5 *s, GICv5Domain domain)
+{
+    /*
+     * The IRS was enabled or disabled for this domain. In hardware
+     * this makes the IRS either forward or recall any pending vHPPI
+     * it had for a VPE resident on the CPU. For QEMU, we tell the CPU
+     * interface that it needs to ask the IRS about the status of
+     * virtual interrupts for any VPE that is currently resident
+     * (which will return either "none" or "here's the new one").
+     */
+    GICv5Common *cs = ARM_GICV5_COMMON(s);
+
+    if (!gicv5_domain_has_virt(cs, domain)) {
+        return;
+    }
+
+    for (int i = 0; i < cs->num_cpus; i++) {
+        VPE *vpe = s->res_vpe[i];
+
+        if (vpe && vpe->vmte->domain == domain) {
+            gicv5_forward_interrupt(cs->cpus[i], domain, true);
+        }
+    }
+}
+
 GICv5PendingIrq gicv5_get_hppi(GICv5Common *cs, GICv5Domain domain,
                                bool virtual, uint32_t cpuidx)
 {
@@ -348,6 +373,10 @@ GICv5PendingIrq gicv5_get_hppi(GICv5Common *cs, GICv5Domain domain,
 
     assert(cpuidx < cs->num_cpus);
 
+    if (!FIELD_EX32(cs->irs_cr0[domain], IRS_CR0, IRSEN)) {
+        return GICV5_PENDING_IRQ_NONE;
+    }
+
     if (virtual) {
         VPE *vpe = s->res_vpe[cpuidx];
 
@@ -2738,6 +2767,8 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
         } else {
             irs_recall_hppis(s, domain);
         }
+        /* IRSEN affects whether we should forward vHPPIs */
+        irs_resend_vhppis(s, domain);
         return true;
     case A_IRS_CR1:
         *data = cs->irs_cr1[domain];
-- 
2.43.0


