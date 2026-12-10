Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40DF606A327
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 13:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/8Nc4Yu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbe2Q-0007QE-Vv; Thu, 10 Dec 2026 08:18:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xbakR-0007aD-Gw
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 04:47:35 -0500
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xbakP-0000pf-LY
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 04:47:35 -0500
Received: by mail-dy1-x132f.google.com with SMTP id
 5a478bee46e88-38699cf08dfso578117eec.1
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 01:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796896051; x=1797500851; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=d9aPCt1ELwmGQERoxk2P/sc+tbSv0V8SsV7ZBrIvjQk=;
 b=t/8Nc4YuHoCpuUBdYcyj6BBwPMsSZsTBQUY5GU2y9iZNji8Gdh/cJENwd72ymJ36QS
 IwX9mWO9fQxh7GavNq+xZ0oGWNHBf3+NmHLhtNEvHFyfX0FJyi4o4hV9fcwAFa/K0eqc
 HBHjiNykoyYsji2EG0+Dtb4kb3t+zj2j4w3Fw8CEammSiIEI4JQRbkYEkE5LrpKo5cUp
 ya0LWiYQMx056KKL2bpkjAfm94FymsvLlCvPBf3Jnu/BNbzrt/R7ZpzjA6vDI36m/4fL
 EiCvfmFhh92GXyuR1E7W5EMG8sforsxOD1t6xxCcFVSz7Wq+/qr/xNFJMB6UhYy/bB+F
 rR4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796896051; x=1797500851;
 h=mime-version:content-transfer-encoding:content-type:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=d9aPCt1ELwmGQERoxk2P/sc+tbSv0V8SsV7ZBrIvjQk=;
 b=XOarHSCAd3CTBHHj8Tb3ugir+xlIcgsOlcmrEioDXlW9YgVHaOt1MbNNLaE89F5i+u
 6mLkGJ5lgnWV0H3RNNi7/I0OHatX+0EEaEAvXVx/haju6QH+68RHkLOG53ui0MNb39iA
 rcrZ7e5Gw4TlAMC5ktcXP4QCVitF2GAtbhU/YSqEHxYmeRYkzsKz9HuYjfCtZg+EQ+Z5
 8q65q6L0cCunJuGebTn4m0MpyojD7K3gJ3edkK7UX1nyNGy7/NP6sdp03RAXRQIMlGg1
 /9OYadaMa8ep7ZC3sj/vxxLQmFTgEj6mvQtnFcpW2fVqRx6nJPM49GFn7UOa9IGYHy9u
 oZJQ==
X-Gm-Message-State: APuU4Z+3vB37qjnP0rVAJhPhLHXqZd0cbuKWxoyHrsl5ozElYhmIJx6r
 ZmFbTxUlZ2UpSM8RMiz7SC8lIV9HCd3P2EKQi997vn1yFp7tVYAk5KpKk0S43oq9
X-Gm-Gg: AZFdTZejHMr7UaieD8DRtB8LddvHJPCKiYbunluBeI2s3m4ghmnYFiEgg6j31iV66Ey
 C6f5YxPihOBtJ4QnsWZlBrMsv/Kd2pqPPG2B+XCDHvElyfDlz1spRkKsobd/dWRhFsgGGMgxrZd
 g5YpcoLlh4LO4eAWSh2z7hZUFkzlQHLVlGI25TOfVJTcxoQGevaH+2Lt7oEUIaFhNF/PaEp0pUN
 GP7EX7cMVmB+/WLNRx8KX8lASuVAxNH07Qxj4dd6nlsbQo2NNpBrURK433e4fivvMpH5w8wIQF2
 0BZhmUNmx0jRyb5ij/sBVDRR/32wNkInJaUqKWqD1IRECZ4chjBGifHt3cv4C0/rXLpokF5EGBP
 LzASJtT5aXN6F3Rn1DPgpSnfVsBaq1G4qpw9y+KKpIBytlzzlDoyagAq25khA/CcNQvbhpLsWAr
 gx04SqZnFCWRKdvKDlArvj+2yZrn4Ye+5C6PlnryOIoHqwPUQIjuRpp3S47qRReMm/UQVHOmqiC
 ybKtO+oAyD59YoJkR6DmcPciqSPiUeDVm2q3QOwep1l0qgt08ImSAOEwyUIexNOGPn2NrnaDVNN
 2kHZYyolYYPM+dJ9u/3L6TEm/Nw1w/w=
X-Received: by 2002:a05:7023:e61:10b0:1b5:c353:7efc with SMTP id
 a92af1059eb24-1b5fe80a9famr4429121c88.12.1796896051006; 
 Thu, 10 Dec 2026 01:47:31 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe65774csm20941330c88.3.2026.12.10.01.47.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:47:30 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org
Subject: [PATCH RESEND] target/arm: Cancel PMU timer and deassert
 pmu_interrupt on CPU reset
Date: Thu, 10 Dec 2026 09:47:28 +0000
Message-ID: <20261210094728.5123-1-q1969730106@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::132f;
 envelope-from=q1969730106@gmail.com; helo=mail-dy1-x132f.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 10 Dec 2026 08:18:16 -0500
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During a per-CPU warm reset (such as PSCI CPU_OFF followed by CPU_ON),
arm_cpu_reset_hold() zeroes c9_pmcr, c9_pminten, and c9_pmovsr, but
leaves cpu->pmu_timer armed and cpu->pmu_interrupt asserted if a PMU
counter overflow was active prior to reset. Because the GIC
Redistributor is not reset across a single-PE warm reset, the
level-sensitive PMU PPI (INTID 23) stays pending after reset with
PMCR_EL0.E == 0 and PMOVSSET_EL0 == 0.

Introduce arm_pmu_reset() to delete cpu->pmu_timer and update the PMU
IRQ output under tcg_enabled(), and invoke it from arm_cpu_reset_hold().

Fixes: ae2086426d37 ("target/arm: Split out performance monitor regs to cpregs-pmu.c")
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5123
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
Note: Resending from Gmail because earlier attempts from 126.com timed
out against nongnu.org and never reached qemu-devel/qemu-arm.
Omitting direct maintainer Cc to avoid duplicate noise.

 target/arm/cpregs-pmu.c |   13 +++++++++++++
 target/arm/cpu.c        |    3 +++
 target/arm/internals.h  |    4 ++++
 3 files changed, 20 insertions(+)

diff --git a/target/arm/cpregs-pmu.c b/target/arm/cpregs-pmu.c
index 46df6597..69f41503 100644
--- a/target/arm/cpregs-pmu.c
+++ b/target/arm/cpregs-pmu.c
@@ -11,6 +11,7 @@
 #include "cpu-features.h"
 #include "cpregs.h"
 #include "internals.h"
+#include "system/tcg.h"
 
 
 #define ARM_CPU_FREQ 1000000000 /* FIXME: 1 GHz, should be configurable */
@@ -438,6 +439,18 @@ static void pmu_update_irq(CPUARMState *env)
 #endif
 }
 
+#ifndef CONFIG_USER_ONLY
+void arm_pmu_reset(ARMCPU *cpu)
+{
+    if (cpu->pmu_timer) {
+        timer_del(cpu->pmu_timer);
+    }
+    if (tcg_enabled()) {
+        pmu_update_irq(&cpu->env);
+    }
+}
+#endif
+
 static bool pmccntr_clockdiv_enabled(CPUARMState *env)
 {
     /*
diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index 81ec1ce2..bca86149 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -670,6 +670,9 @@ static void arm_cpu_reset_hold(Object *obj, ResetType type)
     arm_set_ah_fp_behaviours(&env->vfp.fp_status[FPST_AH_F16]);
 
 #ifndef CONFIG_USER_ONLY
+    if (arm_feature(env, ARM_FEATURE_PMU)) {
+        arm_pmu_reset(cpu);
+    }
     arm_set_cpu_power_state(cpu, cs->start_powered_off ? PSCI_OFF : PSCI_ON);
 
     if (kvm_enabled()) {
diff --git a/target/arm/internals.h b/target/arm/internals.h
index e849e357..4767a7a1 100644
--- a/target/arm/internals.h
+++ b/target/arm/internals.h
@@ -2089,4 +2089,8 @@ bool arm_cpu_match_cpreg_mig_tolerance(ARMCPU *cpu, uint64_t kvmidx,
  */
 void arm_set_cpu_power_state(ARMCPU *cpu, ARMPSCIState state);
 
+#ifndef CONFIG_USER_ONLY
+void arm_pmu_reset(ARMCPU *cpu);
+#endif
+
 #endif

