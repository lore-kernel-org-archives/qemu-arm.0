Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8EA606A32D
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WTvHPhvS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4j9-0003ma-80; Thu, 03 Dec 2026 06:11:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4is-0003b8-LJ
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:38 -0500
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0007w2-SL
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:34 -0500
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-4c84abcb7bdso2278220f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296288; x=1796901088; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=f7pmUnZAOjoTkgrv5/zOoa8REK14bIlRfY8JdCSufvQ=;
 b=WTvHPhvSgdURu7Yv5ovVMHCal9XmsgtCI/Yg7xN2LG8kt+QvVo/opPiqlZJ7B7Mf+b
 xQLuH4XthA+V8Zhdr+DbolVC4Rw5QeMp0w6NF5XQI+3LYR1NVT88kW+0CD5sbBIOSuWh
 jgKMBk3PIf38SYhyNXeWVrYR0s8mCY2doAbu3szckdpM9oWzj+zSlvkOK1TfVLaVxH43
 IrSbC7WyO7OB/0JYBxnPTLRtLMYf5q1vvSm6N9zUV21oaX8a3JgTMOSdxr17yLYPxZGu
 Mn09LDqR99FyK9Rmkzgz9cp3BaIdRgOag3IEs5tQPLQSXC/uu31WEhEZMoCNStaaZhzk
 +nVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296288; x=1796901088;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=f7pmUnZAOjoTkgrv5/zOoa8REK14bIlRfY8JdCSufvQ=;
 b=SgmPPyiURWWnKSzZNaZDEQYnN698ivzZY95+zhAjfF/2pamkdTCo4p9h7Bqfpa3UUp
 BxzX+vzMKMuMaXxrr3PBnhLKEfxT4QqwvqRDXabjgJEIweHZl6tmhxUdH/u3uxNo+Yfg
 T+8rJXn12SJ8gqZs3kCl89jbNbgU2UO1yrA+ntUUznuQeZB9JG0uTDerVxkRHFaOrsCe
 QHeSdDghbx0f+feGZS+XdXdB9D+cPJ17GmILGr29nvmVfGY+T50YbipMsrCsPIe20inX
 XhkYFfcRZqMG7e2poRDguA5atpSDTwtVJHAk5b60tMQ9CRT2pDPzBaaKNZDpOasGiCe+
 jVyw==
X-Gm-Message-State: APuU4Z8jBLhCnN0wOviumtA4dgjzy4yefsOQ0ekmqcZX/ST76A0bshqs
 Yd8ciUGmG5bZGdx7EwL/gMY6NiJRycjFRaGHWkaN/jE5jKgyGwzrGR5Iea8Ija+rBXUGGXaFPwP
 +BTfX
X-Gm-Gg: AZFdTZcNgVm1YxhYfwjX51BsRhOv1mv7/k6B7lIrgNfCiHNySvi+6lfbrb+KKvT0Dgw
 GmSy6j3VD7Zn/u0ZvrjN5I4q8Zx7B/BzroQoXtr+1IDERkk+fIX/pHbtVUpRhdfkOzpgkFFn/Oi
 Zeuhb8J6grBzfxxrzuv61ewPnyBiy8J0Zfum+YPEE4Fp79QS/IAR1vsZjUvhR8a/EVHfkkxyoZN
 6TDioSkTu598pJ13QfWnio+E1qFtyDAtQINcpvtW3ufWR4dOrxvsjH0VK+2nfi+3LhU9tEgFKit
 nbbW9hCEI/q/a3nksrssv4nfd6wYMUrTU2Yd6vghZMuLBWd4xJPwhbfSb0q8oZqanVZdjv7iCKh
 e4sNnxxyyi6Uc0QIzEVTFUYbNy24ZBNqaL2CtRa6l3TTjC2Jn5fxp7UzEhx2ZGc+9ts4/VtZuUB
 GIyW7sB7hVpxsEa1YYFrXe9gt9by7/MzMEsvBM8Iln3ApXMcouk/6NfcqxHW0VxR/yG9/Bmbjw3
 YHqhb7VfoF7wb00wYiOq4oa6HNQnx0R1dRLiqaFNrS3pP502ewFqx+Ba0xIsOMoQmCcuK+ER1Nc
 QaMl2d83LL6OgSXqJjb484nRGfZ9RyxVYNsQ1Xf5UKlyn0OMELf/wpaQXI0dpFkx/4+jcfDhsEp
 wlBL4tUPbjhNmGfyNt8pAs41mkGtAKuNwSXcIW/qnIGD7SX8uL2f+X8A=
X-Received: by 2002:a5d:5f86:0:b0:4ac:f79a:28ab with SMTP id
 ffacd0b85a97d-4acf79a2aa2mr81714335f8f.8.1796296288098; 
 Thu, 03 Dec 2026 03:11:28 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:26 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 08/77] target/arm: GICv5 cpuif: Implement ICH_VCTLR_EL2 and
 ICH_VCMR_EL2
Date: Thu,  3 Dec 2026 11:10:09 +0000
Message-ID: <20261203111118.1380524-9-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42c.google.com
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

Implement the ICH_VCTLR_EL2 and ICH_VMCR_EL2 registers, which hold
hypervisor state for controlling its guest's GICv5 virtual cpu
interface.

We give these write functions and mark them as ARM_CP_IO even though
they currently don't do anything special on write, because later on
we will need changes to fields in these registers to trigger a
recalculation of whether the VIRQ and VFIQ interrupts are signalled.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpu.h             |  2 ++
 target/arm/tcg/gicv5-cpuif.c | 28 ++++++++++++++++++++++++++++
 2 files changed, 30 insertions(+)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index 384c15586eb..5e52d552a8a 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -598,6 +598,8 @@ typedef struct CPUArchState {
         GICv5PendingIrq ppi_hppi[NUM_GICV5_DOMAINS];
 
         uint64_t ich_apr_el2;
+        uint64_t ich_vctlr_el2;
+        uint64_t ich_vmcr_el2;
         uint64_t ich_ppi_active[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_pend[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_enable[GICV5_NUM_PPIS / 64];
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 233adc42440..1a89f56b94c 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -493,6 +493,18 @@ static void gic_ich_ppi_dvi_write(CPUARMState *env, const ARMCPRegInfo *ri,
     raw_write(env, ri, value);
 }
 
+static void gic_ich_vctlr_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
+static void gic_ich_vmcr_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                               uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
 /*
  * ICC_APR_EL1 is banked and reads/writes as the version for the
  * current logical interrupt domain.
@@ -1034,6 +1046,22 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_active[1]),
         .writefn = gic_ich_ppi_active_write,
     },
+    {   .name = "ICH_VCTLR_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 4,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0xb28,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_vctlr_el2),
+        .writefn = gic_ich_vctlr_write,
+    },
+    {   .name = "ICH_VMCR_EL2", .state = ARM_CP_STATE_AA64,
+        .opc0 = 3, .opc1 = 4, .crn = 12, .crm = 11, .opc2 = 7,
+        .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+        .nv2_redirect_offset = 0x4c8,
+        .accessfn = access_gicv5_ich_reg,
+        .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_vmcr_el2),
+        .writefn = gic_ich_vmcr_write,
+    },
 };
 
 void define_gicv5_cpuif_regs(ARMCPU *cpu)
-- 
2.43.0


