Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B438606AA42
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M7p6UvlA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mk-0006US-2Q; Thu, 03 Dec 2026 06:15:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jx-0004bt-MR
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:41 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jr-0002A5-4i
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:41 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4c84abcb549so3056467f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296354; x=1796901154; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+n8W5ibaaafneHpm6RuUjh6ezRs29QRIFTzrJdk1lyM=;
 b=M7p6UvlAXhGypPX8XT/Jc4QAlTUmSEP/C3kgF0DyTh91qnxlfzAILuYXs9fGCmPd10
 Aa+/g3UHi3qncBhZDj/96shbicTUXLFGbmmT0BRVyThHCQPzIksQ+MlDUp7FffkKr2ZJ
 eBkLy7mCmFJLdeMCKZqx6fUI+H2nm2R3H+fE349yQTi0vq1fOWW+b49fg/gluzF+u00w
 ylnFvbFKlI7uCOM3imbUtAqsP5AdL9D9j1aYQmBa2961FErsnp1MAtWtER6IWezlM1pU
 9hJnW1/rqteS5c7X60LtToOvAwM0Mm/cJFyrj423P/gQ4w+lMGuNNokB3DsJnFzuAmk1
 MiFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296354; x=1796901154;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+n8W5ibaaafneHpm6RuUjh6ezRs29QRIFTzrJdk1lyM=;
 b=qed6N0Baq//wM6y4CzwBELh4QCDzcEfdRq3kHS7wWWhyZWiSe1KuGVyyCO27NDe1cm
 WHoGjqG+r95IguS7XsD6ZtjnVDbfbUKUuQNOpr94k4mf//KbFtlLz98I5oTK2M+uNwRD
 Em+Dpi9mGt0Xe9v6//HtghXF4WeUXjbvlZJ/Kbnn+KItiRjKyMVPRXWhwe1++Bpl0tdu
 gl8T+g6TOg44yNVyi3BmBeE9qyOr4CVJlBd/CuNJMpS1FH2XrAfhOto/riM5tWhEjkRp
 i9bkpFxds2C9MmkZuBdK0Ts+E36zhUf4HPW5kLFKfgbt5bUKYUOy6+4H0J3WUIKssFlH
 sj0w==
X-Gm-Message-State: APuU4Z8Vdt3bDKVZY7mcLrBrD9UovwxsCG5bN/SZQ6Npa+wG78IXunCv
 C2l0oC5qIG4EQMgxKNLOnUIhY/fO0ESUm53GHfc+zU2/nBuHaOeFkcgr/6tRAEArwDer3P5q5VN
 RY7Ft
X-Gm-Gg: AZFdTZcKzcIhiXDKlWz0NB5BIkgKrJl+cDkC94PyHxfO3eQi+HpW8d5bKsxcS6act3L
 OYzokdP3kX90FUaPgFuGSPVh3C+EB1HZOszzpjiikDwvjypk4rmjEmfmFl0IbvOGIGcilmMaPu3
 IL2Bb1edHEigu1hmdAHndmOWGVrh6vZGGxOZfYoP6LY+qiP5unT6l8Ie0QRKfDtG5guAgscRfN+
 Z2BAxF+x/9B1zX+sBuFQiUuxVvsIHUUOwgqS1kLC1hG9nSCz+hL7eNLZKiWuV+JCAOeovK1ySZ6
 Owph1uuOkhopaVpIzlz30Y1dTrKOgtzcg3SbDXyuB/Mp2vi4lWn4j+6+6qjfhl7ctb5K0dZ54WS
 a9NSdJc/Q4ueRilgmnTPyUfVG3fxUgvCoehDimstMxcQN2Vxi1kgcFNHPmqf3LS40eZt56j66it
 xpgyEFFMO4jA2SixRfalCU6Og0pvFlKtMB+V+08PCWxbZeyZYCib798C2ALaRwXDblKW5HmkigT
 qhSQyXPAQOjqwQe7Nzw/ObJAqbwOgvC6ZSuz/AOKDHCcoCv4PlTVq/qdyJleJ1Rr9fHPr1/QNoT
 S0L3IJbdiGv8Ofg6u5QouKh9gGfnWnONde/dAeJ2WCG5LSNmUXMVo4DB+Cf/cDYVhdudhSftiDC
 uW7UkZHH6/qabbp0W7YCgWr7RRK+6v/Ti6g==
X-Received: by 2002:a5d:584f:0:b0:4b9:8ac3:f5fa with SMTP id
 ffacd0b85a97d-4b98ac3f6d5mr52829020f8f.48.1796296353463; 
 Thu, 03 Dec 2026 03:12:33 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:32 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 71/77] hw/intc/arm_gicv5: Implement IRS_VPE_HPPIR
Date: Thu,  3 Dec 2026 11:11:12 +0000
Message-ID: <20261203111118.1380524-72-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x429.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now we are calculating and storing the vHPPI for each VPE, we can
implement IRS_VPE_HPPIR, which allows the guest to read the current
vHPPI for the VPE it has selected using IRS_VPE_SELR.

The specification allows the IRS to return the current vHPPI on
reads, rather than having to sample and hold the vHPPI at the point
when a VPE is selected by writing to IRS_VPE_SELR.  We choose to do
this.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 39 +++++++++++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index af00c099be5..078c90c765a 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -2319,6 +2319,21 @@ static void irs_vpe_selr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
     cs->irs_vpe_statusr[domain] = status;
 }
 
+static uint64_t irs_vpe_hppir_read(GICv5 *s, GICv5Domain domain)
+{
+    /*
+     * The spec allows the IRS to update IRS_VPE_HPPIR as the VPE's
+     * vHPPI changes, rather than sampling it when IRS_VPE_SELR
+     * is written like e.g. IRS_VPE_DBR. That's what we choose to do.
+     */
+    VPE *vpe = vpe_from_selr(s, domain);
+
+    if (vpe && vpe->vhppi.prio != PRIO_IDLE) {
+        return vpe->vhppi.intid | R_IRS_VPE_HPPIR_HPPIV_MASK;
+    }
+    return 0;
+}
+
 static void irs_vpe_dbr_write(GICv5 *s, GICv5Domain domain, uint64_t value)
 {
     GICv5Common *cs = ARM_GICV5_COMMON(s);
@@ -2617,6 +2632,22 @@ static bool config_readl(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VPE_HPPIR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = extract64(irs_vpe_hppir_read(s, domain), 0, 32);
+        } else {
+            /* RAZ if no virt */
+            *data = 0;
+        }
+        return true;
+    case A_IRS_VPE_HPPIR + 4:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = extract64(irs_vpe_hppir_read(s, domain), 32, 32);
+        } else {
+            /* RAZ if no virt */
+            *data = 0;
+        }
+        return true;
     case A_IRS_VPE_CR0:
         /* RES0 when VIRT_ONE_N is not implemented */
         *data = 0;
@@ -2963,6 +2994,14 @@ static bool config_readll(GICv5 *s, GICv5Domain domain, hwaddr offset,
             *data = 0;
         }
         return true;
+    case A_IRS_VPE_HPPIR:
+        if (gicv5_domain_has_virt(cs, domain)) {
+            *data = irs_vpe_hppir_read(s, domain);
+        } else {
+            /* RAZ if no virt */
+            *data = 0;
+        }
+        return true;
     }
 
     return false;
-- 
2.43.0


