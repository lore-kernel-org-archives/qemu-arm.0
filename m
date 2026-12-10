Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FF8A606A327
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 12:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QHnCHHml
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbdYa-0000uC-B0; Thu, 10 Dec 2026 07:47:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXD-0000Wg-0r
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:18 -0500
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX5-0001Sb-Pg
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:03 -0500
Received: by mail-ed1-x530.google.com with SMTP id
 4fb4d7f45d1cf-6ba380cd8dbso2891766a12.3
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 04:45:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906758; x=1797511558; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8YHmdee+qnQE3dRkuCczJz8pkOhCpPHOnsP8Ma+D7sk=;
 b=QHnCHHmlbbYUpF6zX3Y8G1CwHEOuDcBNPyCCJoCkVOkFsmLgK7YwCr/Wt9H0D0QGle
 ZLHVt6o6eGmDHqJV8TWCrnASC/rtFmFjWSzAkKDbqTNkAJIfTRQPqLQtVPUSbyQ2v8IZ
 b5ylSNGi3LDn1q8PZGmoNqVzjHo2aPlfWrHkMOmrdWQnBck3wYYhQ7hlqRUyUMU+UfFC
 skT5Aij8FeK94VZsuQJUn2IBVRtufbQvnxZHRzpFTc9KOQZHMtQMy8K9NANbDo1beSP9
 LES+QzXdWXBZWc6baJfJJVhFEd9fIu7NSZ4P6wgPl8dGEX3BsJNVJUpXpnn1OEzRoQkQ
 xPGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906758; x=1797511558;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8YHmdee+qnQE3dRkuCczJz8pkOhCpPHOnsP8Ma+D7sk=;
 b=HNp2ZPcVpgaldTu0C/pRQxTTM0NJlrIOt6j7nbSBQRlHRrMMSYQqafEAKIUoqIvVdn
 4KPKCjJvZflT5OtQnqMTy3/R9sP3G9ErVZye8ZPHcVv8YxA8TiC8y42PJt/cHNZo9Xec
 /ZsI0GGe4/ojjtLh3OveeaiY+Fa8bDMbNwbbmX5glGw07a0VgXsFDy/AS7UjD/LNGr9z
 b/WOY4ZwZfvUnTsKi4UVJffP9LPEPp3ASxpPVNn5Pe0guWxFxhoSslZjHIsAHiJURdRY
 U55b8yQ4GmjeIS3jI+2zBlVBaBqnnEPbhMWwHsa2excuFS6Kppeppiazej0qB2jwzrfA
 41+A==
X-Gm-Message-State: AB4q+uFI2HUbezU8RqxIet62kqxYsLYzrRHt10IpcpVe8VL5KXZnOYhv
 6J6Hp21EwQf4+TeEwqUei6lMNv1hVH0OvY/+9v614jQr52J5JnshOs+acuGYxncXUy0=
X-Gm-Gg: AZFdTZexOwUVIEgvIAfAoeh57aN0cieq7HI59URtgiPy2fskjhuwg1jugsQqW5paH3r
 0Gev8ID9nud4SGH+ZtnBsmRoK3yKnlddCKhCIqAYGL7yx4p34RZpPY69BvEN+S0MHm0SIVrbu2Z
 QrFWCNyGuGPxV/OghwkFQtLoUaDNf9ZdkT9zrfTSAFrNOUgtfW1ouKbQWm4P9rg3yQBFyOQohuN
 fx0O0b9IpIaVBkJXBytoIJBpxGPCdJxLLsJgyvaX7aQgpPmDja26avW4E0HstyzNTVDBIt/DMyv
 oj1TMxlsF9XoEMVN43GHaugEidrjnLFROzF2LZhCgMRXz6JPS1AZ/GitIESm6VEYEcGbjCF2XPn
 YImsEtP4y+aDvPU5rF9fMEfEVfBrfb60+x5rekx9lAcIzNdMR+qmKSdDnzMzJOWGkcyDK7oZ+WH
 0F97ErV3bwaxaweRSazlHRPY1AUy1eJRh1jrJ59763QC7+N9QxENzY7K+smygogp41v+QKndVOS
 RkcYVg2AqwmszAeCDRtyAWfyv6e/gpctmNIbkiL4MB9KQrUOKCiW+YG7Ef20aqFkFtCbMWkNt1f
 WiNa7YKVsQ6qkIhIpHdUlNuDCSKog/5F8nlY+y97zkdZmhzWfIkrLCb0ekZZhUt29GhRC3OfJDi
 Ario07DBPI1xKGjz8clv53AaQSg4q0RaZ/1pfot27WIxj
X-Received: by 2002:aa7:d34c:0:b0:6ba:139c:47b2 with SMTP id
 4fb4d7f45d1cf-6be65f717e0mr2687873a12.25.1796906758094; 
 Thu, 10 Dec 2026 04:45:58 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.57
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:57 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 07/10] target/arm: m_helper: CONTROL and EPSR for BTI
Date: Thu, 10 Dec 2026 13:45:42 +0100
Message-ID: <20261210124545.79727-8-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::530;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x530.google.com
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/internals.h    |  2 ++
 target/arm/tcg/m_helper.c | 22 +++++++++++++++-------
 2 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/target/arm/internals.h b/target/arm/internals.h
index 8bdcae3098..cd0f27ca0d 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -93,6 +93,8 @@ FIELD(V7M_CONTROL, NPRIV, 0, 1)
 FIELD(V7M_CONTROL, SPSEL, 1, 1)
 FIELD(V7M_CONTROL, FPCA, 2, 1)
 FIELD(V7M_CONTROL, SFPA, 3, 1)
+FIELD(V7M_CONTROL, BTI_EN, 4, 1)
+FIELD(V7M_CONTROL, UBTI_EN, 5, 1)
 FIELD(V7M_CONTROL, PAC_EN, 6, 1)
 FIELD(V7M_CONTROL, UPAC_EN, 7, 1)
 
diff --git a/target/arm/tcg/m_helper.c b/target/arm/tcg/m_helper.c
index 3740057204..9eb42398a5 100644
--- a/target/arm/tcg/m_helper.c
+++ b/target/arm/tcg/m_helper.c
@@ -67,6 +67,12 @@ uint32_t arm_v7m_mrs_control(CPUARMState *env, uint32_t secure, unsigned el)
         /* SFPA is RAZ/WI from NS; FPCA is stored in the M_REG_S bank */
         value |= env->v7m.control[M_REG_S] & R_V7M_CONTROL_FPCA_MASK;
     }
+
+    if (el) {
+        value &= ~(R_V7M_CONTROL_BTI_EN_MASK | R_V7M_CONTROL_UBTI_EN_MASK);
+        value |= env->v7m.control[secure] & R_V7M_CONTROL_UBTI_EN_MASK;
+    }
+
     return value;
 }
 
@@ -96,7 +102,7 @@ uint32_t HELPER(v7m_mrs)(CPUARMState *env, uint32_t reg)
     case 0 ... 7: /* xPSR sub-fields */
         return v7m_mrs_xpsr(env, reg, 0);
     case 20: /* CONTROL */
-        return arm_v7m_mrs_control(env, 0);
+        return arm_v7m_mrs_control(env, 0, 0);
     default:
         /* Unprivileged reads others as zero.  */
         return 0;
@@ -2193,7 +2199,7 @@ static bool v7m_handle_execute_nsc(ARMCPU *cpu)
     env->regs[14] &= ~1;
     env->v7m.control[M_REG_S] &= ~R_V7M_CONTROL_SFPA_MASK;
     switch_v7m_security_state(env, true);
-    xpsr_write(env, 0, XPSR_IT);
+    xpsr_write(env, 0, XPSR_IT | XPSR_B);
     env->regs[15] += 4;
     arm_rebuild_hflags(env);
     return true;
@@ -2460,7 +2466,7 @@ uint32_t HELPER(v7m_mrs)(CPUARMState *env, uint32_t reg)
     case 0 ... 7: /* xPSR sub-fields */
         return v7m_mrs_xpsr(env, reg, el);
     case 20: /* CONTROL */
-        return arm_v7m_mrs_control(env, env->v7m.secure);
+        return arm_v7m_mrs_control(env, env->v7m.secure, el);
     case 0x94: /* CONTROL_NS */
         /*
          * We have to handle this here because unprivileged Secure code
@@ -2671,10 +2677,11 @@ void HELPER(v7m_msr)(CPUARMState *env, uint32_t maskreg, uint32_t val)
                 env->v7m.control[M_REG_S] |= val & R_V7M_CONTROL_FPCA_MASK;
             }
 
-            /* Only update PAC_EN / UPAC_EN if PACBTI is implemented. */
+            /* Only update (U)PAC_EN / (U)BTI_EN if PACBTI is implemented. */
             if (cpu_isar_feature(aa32_m_pacbti, env_archcpu(env))) {
                 uint32_t enable_mask =
-                    R_V7M_CONTROL_PAC_EN_MASK | R_V7M_CONTROL_UPAC_EN_MASK;
+                    R_V7M_CONTROL_PAC_EN_MASK | R_V7M_CONTROL_UPAC_EN_MASK
+                    | R_V7M_CONTROL_BTI_EN_MASK | R_V7M_CONTROL_UBTI_EN_MASK;
                 env->v7m.control[M_REG_NS] &= ~enable_mask;
                 env->v7m.control[M_REG_NS] |= val & enable_mask;
             }
@@ -2851,10 +2858,11 @@ void HELPER(v7m_msr)(CPUARMState *env, uint32_t maskreg, uint32_t val)
             }
         }
 
-        /* Only update PAC_EN / UPAC_EN if PACBTI is implemented. */
+        /* Only update (U)PAC_EN / (U)BTI_EN if PACBTI is implemented. */
         if (cpu_isar_feature(aa32_m_pacbti, env_archcpu(env))) {
             uint32_t enable_mask =
-                R_V7M_CONTROL_PAC_EN_MASK | R_V7M_CONTROL_UPAC_EN_MASK;
+                R_V7M_CONTROL_PAC_EN_MASK | R_V7M_CONTROL_UPAC_EN_MASK
+                | R_V7M_CONTROL_BTI_EN_MASK | R_V7M_CONTROL_UBTI_EN_MASK;
             env->v7m.control[env->v7m.secure] &= ~enable_mask;
             env->v7m.control[env->v7m.secure] |= val & enable_mask;
         }
-- 
2.54.0 (Apple Git-157)


