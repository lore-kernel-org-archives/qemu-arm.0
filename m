Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E85BA606A31D
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 00:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=fvaD4EhJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeLyy-000497-9G; Thu, 17 Dec 2026 19:38:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xeLys-00048e-JT
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 19:37:56 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xeLyq-0001I5-Ck
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 19:37:54 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bc2532ec42so13719445e9.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 16:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797554271; x=1798159071; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=uVvXWwDZh/1NyvVUxaPP5a/2xGJdyk1LWTc0M8CMkU8=;
 b=fvaD4EhJUQwml0z9IO/pccYUxdTKfFJnKOb4SQVU17xMUXgAY+ao3H01QetNoso2aA
 +KS+lqYr2d3iNj2+0ZRlDNM+BC9JTKqJxOPTD505xqDIFHaDFaj42+mNeqfDyAAOt8Hl
 +RcVZkfZ0i/HeqYcOHlRyyY9lw6jBYYBrGDG1d/3G1BkngkxA4rEtAx5kwTzSLmK3FVz
 VFmPPbfNalfkrEGoI7FWS3yE3ogiUfQC0YZ1qw3SZWw1y6yWJAMWrCeOE12tqVasnHcp
 fiI+t9t8iRk5mUWpH1B0wg5lQKEfkMzLHq3k3nnPAm4qU18JHeX4+0oEKpKBWbdTorNN
 cKJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797554271; x=1798159071;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uVvXWwDZh/1NyvVUxaPP5a/2xGJdyk1LWTc0M8CMkU8=;
 b=CZWTM5UcMUOSNNBnpT1GpBqBEjRLvPfmEgHLKCGbBetVtACRLTZPiZwt782mjLnPpn
 gM3+ZslJibxhZe+5T0aSE5yMXR/+BUSMJTMXJ0txjUadFdq1X4v7eGBkh0uszyDqlDE1
 9Nx8BxXEPEAwXrZejELkuS7Ch9Unop9GZYPnEnAo1hJuslklqNUm8bEvKuBnEv665q83
 2U8hHZB07QwUjcXdFlcWLB6P8VRJ8bdSUBoKLbGQa/niikXFGEVSh1x2zv27q0vp3Yfl
 4rmGP9mPKYW8lFH8ZyhRq4sEpGb6H5nK3yNDVkHq02hxHvd8wwGidbtViVo3JhKqODxU
 Anpg==
X-Forwarded-Encrypted: i=1;
 AL+hErGVhiASqLeyiXT4hmRysKT54xGA4XQW3KbLmCtiJcOA24lqsrC85YqwcAu1KaxeXQkbKS+/efBVdw==@nongnu.org
X-Gm-Message-State: AB4q+uF6i/VuqWWeoG02dT+vhY9HN0opAQXSrcB2wUKjotTg3RY3FhhA
 pTii8WRolCw5Sh9MesYTTr4Axm2F8Axkx6pJDq/UWVn7p0yw2XsdYNrTpSsu1G0Vlpo=
X-Gm-Gg: AZFdTZd8P1QIB/3S3jzC5rbxGxuoJY/WxT8rCviiZliC9lwwGkIcxPdOMCKw3gKEx0Q
 IpR0lCMydcnOAYTHd/PZinxg3T7RjePfFogWbRUTyMEu9/my2LRwzjc6Nbubb5h/v5HSAzzO4mY
 /zmEBvpC8naHafdytGovJL0NZ6QmFwnBki8x1RN34JJMZ8iy1Gw6fZ9TAR6mqdY35putJRJM/xi
 fzeXEV9xjTcciR3L5rIoz1aEsidahabrZftredW1u02re5vvD2mwo7ksUci4aeaCqG7S0MeJ8ss
 3LeDnugtw66O0NsOl5vLb4FP98z5rXKnrklFJK5l10POFWiPN2yrb3ILzj5Ow43gEyhdJaOSznQ
 otY2MSrB5sA/O4Hq1Bgv9TncE0lzxKSgGvxbN7lMXdtCKwXtqeTDT6M0mTHIYw0QNPE6pN21AAO
 2L7EsxervNaT2kkxsmPXPRZDCrjrK0GRejvqdrPWqs7sCeI2ZDOZuYcpF3iFHhBO4FlnevrmSkm
 X6LmNNTuTbder2Yn5mR4H0Hfa5I0tXvO/MfmTIyacHlsq/NCIrpEkveghkQKWl4Irru7HyCj53U
 xAnvYCXk3wRw+XXpNn0bdhlpxbdH7NVXLvqYQgODoSAQ3UvTxknvXskhlRSxFWRIbs0nIjBNm2m
 ZjBFekYSWNosbsKhv9LsaFPObi0iP4M3iP3LcjV8biqJWLJVKVFNj4GPJWopDJ/zxLWyWfn9uuA
 Qjg6eHWPsnN5w8fANiSA/PmJnakgitrcHOZ8gYuZT1vZNQZ7X3Nw6W
X-Received: by 2002:a05:600c:6303:b0:4bc:2bf9:ed2c with SMTP id
 5b1f17b1804b1-4bd9df4bde6mr63252865e9.4.1797554270636; 
 Thu, 17 Dec 2026 16:37:50 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm15683192f8f.41.2026.12.17.16.37.47
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 17 Dec 2026 16:37:49 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Alexander Graf <agraf@csgraf.de>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org, Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH] hvf: arm: sync pstate on system register access
Date: Fri, 18 Dec 2026 01:37:45 +0100
Message-ID: <20261218003745.85944-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x333.google.com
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
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We didn't do this, and it turns out that stale accesses
did matter for ptimer emulation.

Given the performance impact of syncing all state,
only load pstate for now. This is an unidirectional
sync assuming that the system register access
will not modify guest state.

Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5179
Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/hvf/hvf.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/target/arm/hvf/hvf.c b/target/arm/hvf/hvf.c
index 4334ff866d..3b1eae5e2e 100644
--- a/target/arm/hvf/hvf.c
+++ b/target/arm/hvf/hvf.c
@@ -1700,10 +1700,33 @@ static bool is_id_sysreg(uint32_t reg)
            SYSREG_CRM(reg) < 8;
 }
 
+/*
+ * Syncing minimal set of registers for system register accesses
+ * by the guest. This assumes that guest state will not be modified
+ * by that access.
+ *
+ * For now, only read pstate. We might want to sync more state but
+ * we should avoid anything that needs a syscall instead of being
+ * covered by the shared register page.
+ */
+
+static void hvf_get_regs_sysreg_access(CPUState* cpu)
+{
+    ARMCPU *arm_cpu = ARM_CPU(cpu);
+    CPUARMState *env = &arm_cpu->env;
+    hv_return_t r;
+    uint64_t val;
+
+    r = hv_vcpu_get_reg(cpu->accel->fd, HV_REG_CPSR, &val);
+    assert_hvf_ok(r);
+    pstate_write(env, val);
+}
+
 static int hvf_sysreg_read(CPUState *cpu, uint32_t reg, uint64_t *val)
 {
     ARMCPU *arm_cpu = ARM_CPU(cpu);
     CPUARMState *env = &arm_cpu->env;
+    hvf_get_regs_sysreg_access(cpu);
 
     if (!hvf_irqchip_in_kernel() && arm_feature(env, ARM_FEATURE_PMU)) {
         switch (reg) {
@@ -1981,6 +2004,7 @@ static int hvf_sysreg_write(CPUState *cpu, uint32_t reg, uint64_t val)
 {
     ARMCPU *arm_cpu = ARM_CPU(cpu);
     CPUARMState *env = &arm_cpu->env;
+    hvf_get_regs_sysreg_access(cpu);
 
     trace_hvf_sysreg_write(reg,
                            SYSREG_OP0(reg),
-- 
2.54.0 (Apple Git-157)


