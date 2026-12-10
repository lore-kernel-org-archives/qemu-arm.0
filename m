Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C916606A331
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 12:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cRsdk3XF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbdYA-0000gI-AG; Thu, 10 Dec 2026 07:47:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXC-0000We-Vl
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:18 -0500
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX5-0001E8-96
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:01 -0500
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6a642495d81so3338478a12.2
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 04:45:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906756; x=1797511556; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9BAMQu3G4DeL7qlj6XcgbEOjJ3u0fOixizRqsIEIPts=;
 b=cRsdk3XFyi9vgS3JiamdpzpxbzWs1Lijnih0KqC6kTQZsbHN+Wvg5tX9x/BZdn+6bT
 CD78ISvP06hoW6lno7JtLzJO0SIomJ3g27tvErsps+P4Vbd40fIOj1b0fGBpb2q3LwnE
 iOAIVHK/dLbEJaOigs0Ml4KH7cJ73hg4F8IfMtw91+t17QS4EZhMsGKjtIIDS/L30jGB
 SlO7hKRJAWcZMX52t2mc8THNdrj6enUNIH5ZzB5qKMn8++qK7mCGVxirsQd+h+CQP84d
 ekWD25JaYgFt211jmRGc0eDgp7htMTODP0TyVZnDzB0ZGlViJZ22O25Ko8WacS/fho7e
 iQbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906756; x=1797511556;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=9BAMQu3G4DeL7qlj6XcgbEOjJ3u0fOixizRqsIEIPts=;
 b=F0jRoTgdREolbB8VOX4FXIq3R8MzDuuSHao3gwi/m7SHv3sLjM4qFUEwfQF8H5aYw8
 01pdvYpYA/MHNh/OGshpubCMBr2/hjbbLGj/LaJErg61c8aT6IVYhizbhbO0zH8+78hw
 7lyz+iRlSF2erEmV4KvdXx5NRDc12W6PJ+DKhcyViGqQm9bkUnfmcPz1yLLLSal/j7k6
 HPD7iHsH3m+sZZ3NNCSCz/2Os04sx6mzhi7bG1hJlclAjEE3oEzDoqpUyPIYw8ejHuBw
 7/C4927gbhNH8opwgMP34DoTqxSWU25sY39E1GCwoNaW+o7WnPnRF4jl3sNFT5tDOrsV
 p+Fg==
X-Gm-Message-State: AB4q+uHPyqrC1XXDLtYusm32eAsqHGffuzlIEAa5Bb+xvyNimfHrZp7i
 TbUN4xI/Tr/n3SpSQbLOoqKK7jHPw6R8et3tbg9KlP2bjohrz4hNihykZyD5aTD632OaxYT8EJV
 RZZMjmC4=
X-Gm-Gg: AZFdTZfJqfDDux9jRV/svAUJQDstr3h0Dpk9jxwyXquN05RfDTALCKZ4X43f7GQ2uN+
 +mNiK9FLXrMqy9XLNOAz9FPchXSrDZxHg/tFo9kgwkpB5ZUgkizO1H5uh5QbNgCG7QPF6hG85T7
 kuAfGlWzjnbhHaE9OG+bAPidOFQ6TTrZzMub0j7IxHBDIZ8637FhrUefIVaNG0vfNB/mjPAn8cp
 cYKpIGoAPyU2UAhWulclMjHanyNmgsj2NLArGKovPOIvVe3avA3QNgdGz+VulcXWrXQb64QhEhO
 zKA/g3YaFD36Wkw/WoyOebs5htds79YYfNpuBcRlS7A2qLnMLe3wqtiPVyM8nI/+VIKywUEV3zT
 1eYEc5As3eTl6gku7tjwo/tTSlDw9ccdcS1QMFKR7/+gWPtvu3UDcuDXRAcUNgXrsgLralG9l+U
 DWZ8EVIE//5jCG6LlXXK1mIv3Yje8VtRt8twtbIgtuOuwOvmF7hCxnzIgxKzeWndcn7R2+o+jd8
 9ZLsbo6eIxyyvR94nAaTQDJVClM5E6ThkoYdtx+rIvgDl18aeNLeC9C+OkBo8lSEEootQN2dtPE
 bGfIaZhr7dGq3Cs/Zt3eHDrZDIh6+/T+3hFZv2aTA/3or1QvQkqxflZ/DH0fBT8mHn22NgmQ7+0
 FH5FJBTxaN40AxkOJGakZ8bY98QcOrce750RaQGbEvl9o
X-Received: by 2002:a05:6402:2410:b0:6bd:ad74:895a with SMTP id
 4fb4d7f45d1cf-6be65e0891cmr3274341a12.21.1796906756362; 
 Thu, 10 Dec 2026 04:45:56 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.54
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:56 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 05/10] target/arm: aarch32: make arm_v7m_mrs_control aware of
 priv level
Date: Thu, 10 Dec 2026 13:45:40 +0100
Message-ID: <20261210124545.79727-6-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x52c.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Armv8.1-M Arm says that CONTROL should be readable from unpriv.
Expose the user-mode BTI enablement value in that case too.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/gdbstub.c      | 3 ++-
 target/arm/internals.h    | 2 +-
 target/arm/tcg/m_helper.c | 2 +-
 3 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/target/arm/gdbstub.c b/target/arm/gdbstub.c
index d6e29c4cf4..6972385dd4 100644
--- a/target/arm/gdbstub.c
+++ b/target/arm/gdbstub.c
@@ -411,7 +411,8 @@ static int arm_gdb_get_m_systemreg(CPUState *cs, GByteArray *buf, int reg)
      * banked and non-banked bits.
      */
     if (reg == M_SYSREG_CONTROL) {
-        return gdb_get_reg32(buf, arm_v7m_mrs_control(env, env->v7m.secure));
+        return gdb_get_reg32(buf, arm_v7m_mrs_control(env, env->v7m.secure,
+            arm_current_el(env)));
     }
     return m_sysreg_get(env, buf, reg, env->v7m.secure);
 }
diff --git a/target/arm/internals.h b/target/arm/internals.h
index d888a6c942..8bdcae3098 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -1832,7 +1832,7 @@ static inline bool arm_gdbstub_is_aarch64(ARMCPU *cpu)
 }
 
 /* Read the CONTROL register as the MRS instruction would. */
-uint32_t arm_v7m_mrs_control(CPUARMState *env, uint32_t secure);
+uint32_t arm_v7m_mrs_control(CPUARMState *env, uint32_t secure, unsigned el);
 
 /*
  * Return a pointer to the location where we currently store the
diff --git a/target/arm/tcg/m_helper.c b/target/arm/tcg/m_helper.c
index 8561247ed0..3740057204 100644
--- a/target/arm/tcg/m_helper.c
+++ b/target/arm/tcg/m_helper.c
@@ -59,7 +59,7 @@ static uint32_t v7m_mrs_xpsr(CPUARMState *env, uint32_t reg, unsigned el)
     return xpsr_read(env) & mask;
 }
 
-uint32_t arm_v7m_mrs_control(CPUARMState *env, uint32_t secure)
+uint32_t arm_v7m_mrs_control(CPUARMState *env, uint32_t secure, unsigned el)
 {
     uint32_t value = env->v7m.control[secure];
 
-- 
2.54.0 (Apple Git-157)


