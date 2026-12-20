Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A288B606A31A
	for <qemu-arm@archiver.kernel.org>; Sun, 20 Dec 2026 03:22:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kQxybune
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xf7U1-0003DG-5n; Sat, 19 Dec 2026 22:21:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf7Tu-0003Cf-BO
 for qemu-arm@nongnu.org; Sat, 19 Dec 2026 22:21:08 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xf7Ts-0008BU-Gl
 for qemu-arm@nongnu.org; Sat, 19 Dec 2026 22:21:06 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-3869f03af6aso2179600eec.1
 for <qemu-arm@nongnu.org>; Sat, 19 Dec 2026 19:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797736863; x=1798341663; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=oBOkMus/sj21ybP5u4zKG2rWJrfELG+apATZoypGRhA=;
 b=kQxybunelcO05Hv3x6X1oLU9x3wgkJAZUMANSjtptiUfiLinKh9sJkIcleRUC18Pqc
 PqMRu/KqRdxxvCCWaJuLRLRNIwrDaV4no//IHL1aKxTfUNIUevvFFTl3phpA8x4TzM/m
 +gYQf+roy33AGxLxOatWsJnqz5gJt4I4+aBGxuztuLpNtyHPUueYl6zHKs0QX9FI55I+
 pvImMJwDERD7zI2GX3rZ73b8w8tv9F4I8/UunCXyG2wb4zorfqhFZ+b4n63wxbIhoUPk
 CZLyK66bU+jy6ICfNAtD0iAO1G5giDj4XsuTYK0lRySBZVdo21C/4vM2F0joH0cdpNOD
 7baA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797736863; x=1798341663;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=oBOkMus/sj21ybP5u4zKG2rWJrfELG+apATZoypGRhA=;
 b=Is2jmPXpxpZ34Cl63yUpaBF0+8n1gxl5TJqtdBFcvAU2FlMgXKoM8DMJ5ebsTNwBPa
 ke4GutTUCoz1ERwiap+u/bTtr4FCRtk9zN7BL2JQYGhop2j3z5C3ehvpYiLtLJ5CbaI2
 7p/LIs0wxX3SOSJZLXVW9pU9RsE+Y13vWcFg9H9V5Vk5iDAKyG+rzijyRiKIlg1X/D/7
 zyUlHyeI14sDEVUTy1buKNjYPNpEo9SJOge/GQQ+TQ1IAtIktoZ4VAHTw8rteTKtm03e
 O0yTW34StRgvb7DuwVLq6ag5w2drrBjzqFKmJUXCMFufCsgkA/dk63ORv1C18qfodb/c
 N49Q==
X-Gm-Message-State: AB4q+uGhbxwq8766EtzHEEHKck+nQ4BqyXNIzXMCFi6V/PbhjUuJpUZl
 zK+cNKvBMHggZDA1eoqkmK4j8EY8F7PO2YsQudADnKwMbv5ApywK0C6d
X-Gm-Gg: AZFdTZf9iy1NPz+oqttTYnM0ksbe+9mh+1S+3MxEsQuveRyONPSSQZGs4Otgq0oWzID
 /2HSMR62VF0PO+JXzXb+vJdxbxuqoL6xSsIlJ0LGP0/ZZlp9T6WTkf+3fkV6m17wyUW7gSllh1F
 VAPJLXgjLT+Se2ZsIlg+iUtpO4t5EOiVrhSJ9YYX2bIO27uNADIN8V0IVDD+iWoPKoT3kWVRfdd
 BVe2lV/0EFccl1TwXDnHYOpWkgBtPSHJfef6du74yYGGqne3fDyGcl3CLZL772BdzeV8ldRJjK3
 9S/IiIUo7C0FkwYuxqV0aQwFgJUdhC8uInNCI++upc9HFqWWYI7VFzn0wEyX0j1zvr4vAP4KjuX
 sNFgAw443G7vXfnJLqKo/2MtrIErX3FT0SNEtSW8lpWnLfUToKTo7EP2ffj2YDYf4EyvEzB51qt
 E7lGdmTVs2InYfwYGvvZ0XTQOMPJSILHSnGapVOZ4WVqNHBOZPp9Cwbc9uEI8iUjiT7V37KnW/6
 NrQc3uHzr0lO7uO4UmZt2y7Crl7ADtonqqypQdoo0ChtgfFaZDxA5Vk5kHskzZLbewnFTm0b7XJ
 CrxpMsiSVo8qBV/cy/7TkAj1f0gv4cgu5x/AYHhW27IozFjjh4JiSxg11gOqL5vGi8pskVr0uor
 mBFiqei4=
X-Received: by 2002:a05:693c:2285:b0:386:9e9c:867 with SMTP id
 5a478bee46e88-38a9a0dc397mr5573458eec.10.1797736862662; 
 Sat, 19 Dec 2026 19:21:02 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([144.225.124.35])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a392856sm10610863eec.23.2026.12.19.19.21.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 19:21:02 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, peter.maydell@linaro.org, richard.henderson@linaro.org
Subject: [PATCH] target/arm: Transition CPU power state to PSCI_ON_PENDING
 before async CPU_ON
Date: Sun, 20 Dec 2026 11:20:57 +0800
Message-ID: <20261220032058.3580239-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x132a.google.com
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arm_set_cpu_on() and arm_set_cpu_on_and_reset() both check for
PSCI_ON_PENDING to reject overlapping power-on requests, but neither
actually transitions target_cpu->power_state to PSCI_ON_PENDING before
queueing the asynchronous startup callback with async_run_on_cpu().

Until the queued callback runs on the target vCPU, target_cpu->power_state
remains PSCI_OFF, so:
- an immediate level-0 PSCI AFFINITY_INFO query reports OFF (1) instead
  of ON_PENDING (2);
- a concurrent CPU_ON from another PE succeeds and queues a second
  startup instead of returning ON_PENDING (-5).

Transition target_cpu to PSCI_ON_PENDING before queueing async startup
work, keep halt_reason set to HALT_PSCI whenever power_state != PSCI_ON
so arm_cpu_has_work() keeps the target halted until startup finishes,
and clear PSCI_ON_PENDING back to PSCI_OFF in arm_set_cpu_off() so
rapid reset-controller off/on sequences (e.g. xlnx-zcu102 CRF_APB) do
not fail with ON_PENDING while queued FIFO async works drain.

Fixes: 062ba099e01f ("target-arm/powerctl: defer cpu reset work to CPU context")
Fixes: ea824b97424a ("target/arm/arm-powerctl: Add new arm_set_cpu_on_and_reset()")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5227
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 target/arm/arm-powerctl.c | 15 ++++++++++++++-
 target/arm/cpu.c          |  2 +-
 2 files changed, 15 insertions(+), 2 deletions(-)

diff --git a/target/arm/arm-powerctl.c b/target/arm/arm-powerctl.c
index ef14a1f..2fc3220 100644
--- a/target/arm/arm-powerctl.c
+++ b/target/arm/arm-powerctl.c
@@ -50,7 +50,7 @@ void arm_set_cpu_power_state(ARMCPU *cpu, ARMPSCIState state)
     CPUARMState *env = &cpu->env;
 
     qatomic_set(&cpu->power_state, state);
-    qatomic_set(&env->halt_reason, state == PSCI_OFF ? HALT_PSCI : NOT_HALTED);
+    qatomic_set(&env->halt_reason, state == PSCI_ON ? NOT_HALTED : HALT_PSCI);
 }
 
 static void arm_set_cpu_on_async_work(CPUState *target_cpu_state,
@@ -175,6 +175,8 @@ int arm_set_cpu_on(uint64_t cpuid, uint64_t entry, uint64_t context_id,
     info->target_el = target_el;
     info->target_aa64 = target_aa64;
 
+    arm_set_cpu_power_state(target_cpu, PSCI_ON_PENDING);
+
     async_run_on_cpu(target_cpu_state, arm_set_cpu_on_async_work,
                      RUN_ON_CPU_HOST_PTR(info));
 
@@ -233,6 +235,8 @@ int arm_set_cpu_on_and_reset(uint64_t cpuid)
         return QEMU_ARM_POWERCTL_ON_PENDING;
     }
 
+    arm_set_cpu_power_state(target_cpu, PSCI_ON_PENDING);
+
     async_run_on_cpu(target_cpu_state, arm_set_cpu_on_and_reset_async_work,
                      RUN_ON_CPU_NULL);
 
@@ -273,6 +277,15 @@ int arm_set_cpu_off(uint64_t cpuid)
         return QEMU_ARM_POWERCTL_IS_OFF;
     }
 
+    /*
+     * If a power-on is still pending in the async queue, transition back to
+     * PSCI_OFF immediately so subsequent reset-controller or PSCI power-on
+     * requests do not fail with ON_PENDING while the FIFO async works drain.
+     */
+    if (target_cpu->power_state == PSCI_ON_PENDING) {
+        arm_set_cpu_power_state(target_cpu, PSCI_OFF);
+    }
+
     /* Queue work to run under the target vCPUs context */
     async_run_on_cpu(target_cpu_state, arm_set_cpu_off_async_work,
                      RUN_ON_CPU_NULL);
diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index dde03ff..2e06e22 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -150,7 +150,7 @@ static bool arm_cpu_has_work(CPUState *cs)
      * Only another PSCI call can wake the CPU up in which case the
      * power_state would be set by arm_set_cpu_on_and_reset_async_work()
      */
-    if (qatomic_read(&cpu->power_state) == PSCI_OFF) {
+    if (qatomic_read(&cpu->power_state) != PSCI_ON) {
         g_assert(halt_reason == HALT_PSCI);
         return false;
     }
-- 
2.43.0


