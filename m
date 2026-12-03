Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DA0606A337
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:41:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GhU5J+gP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4j7-0003ko-78; Thu, 03 Dec 2026 06:11:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ip-0003YL-Mp
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:32 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0007pR-28
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:30 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4c3f0acc1easo567691f8f.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296285; x=1796901085; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8+SyVtBHyCIu/o54vHMhX2nKVINqCrA+te4x0WZUBBw=;
 b=GhU5J+gPENRfNulpqp0HqejHU5h8PBoMcFCuoggmLfOArz29Revixt+qGYhArIpSDD
 wr//NEOS7Gkw3YQtRwFUMN0BZz0VsoxdWgxSQAjSXy4L2R/02/NpZaHn7+pfdayZ4ydy
 QQSS4PPkRY74x4ItB19+xXPIqdArE0nCp8TPzKx5IBYhiKlcS6RHul2rMC3rd9v6R2OM
 VXpCrCeY1wvsZji/h2JhiPTON15iNHzjgxcMqBA+asl5Ul/h84SsLysLILwSjXJ4yyqg
 0pJKX8LLtL7zjZIOR4Z93/nQfPW8xRjzOVUEbMfiE7bv39wwKOUHWQBrHLxGrlPlhWYz
 VnHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296285; x=1796901085;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8+SyVtBHyCIu/o54vHMhX2nKVINqCrA+te4x0WZUBBw=;
 b=aFyKwFEeOgVNK4s5re4sHIYh23gDdsybJ9mztGHRvAzm/GjvejejjewzqiLLM7wyXe
 lbv+XJVQJsBayYUqgULOup+zjn/DXjyICJ/YkcwNyCvu4MoL+WG9K0IFeW3VmXSgLLyT
 zBVeplBeoF/J8BvMjeFJ6PruFpfJM58z6QIVEZvmDJROtX2ZbxBpx7QFOFwqGhA784Cb
 j7DKugseBFdFYHw0FcaMj3u6vI/5ntgd7J67u+3JCu1BOiLIfMB5ikP0iIPbe5cg1flv
 EDNKyKx6wB4GxFmG5yXP3OyYrPyuL8b1IaVdUdfFjpIYD4+zIpNSoiQZPxy2n0XeC366
 mREQ==
X-Gm-Message-State: APuU4Z+VFzLRrKlaWoq6Mz7E6tmoTj8+yj5cnw3BXDqAHblvgr2v0pD3
 duPE0oNrJA/k0wSSIgb+IdOrLaOqyDbVrkI3W2slwXVOqGWMnsAKoVdpX8j54T68SLrqLj/mpi2
 Ph2sm
X-Gm-Gg: AZFdTZc6cHENbHES+rGD1BRMhPkZICoFpo5edLxJFUtGvT25pVzaTzgK/SoE8kEE/pb
 4G2p89QaHSEXF+okp159ZOKiS3IgqslVO3flCgXrLNQnPZXYvwvF5L1YjNWTldqhrnyAI4sjY0Y
 Gr4VizpDkfA4adgnJ+vEUzK39XDN4LWsrl1ByEm885RYwkWL6Xlnnuc2kkJV2vzvXWn+E3gCU2Z
 1pYfBmtccYn87BSeVlidXgldG78adXF3PpWs2hE1RwV7RNUrHSw8MGIAaE7oWiOWrbvxPWMnkBT
 QJeGUTAjBuBreaCfQH/lAZS78ANHSY9VopEOWJt4QpPBAAxvgbjS6NBMCUrqKoFKvGcRbXxYQMm
 PFgWnviS8u3H1yl6qmn9YVmD54cf/mt03dNq48f60tfkYV5uMFhjT4Fy8mlns27FWLii5xLy3eI
 xOgtQeX1I7WldlQz/KLB5K42/K0bJr5L0meXrYSrx+gm3yox4F85WHQAQf1GaSedI+yCogDwNWs
 DWDUxr0c4SpLbSMdld1Q7wV6lN7HWfhwxxhyq0E2wfWB0nNWf1r7EVBzCvU4Hq4cqNkC77PE5hV
 NsbR/kri+UVjpO/Oqpw9oL+CIFQ0GXeH1lun41kqrN3Xm+1cqFkxafHAz57RL6uW2vhGea60Q/5
 oUGwzdvJtvLZXlnrr8kKFIlT1Oar+WGh2tCxsxUI/vQOKj/W1yP9n6y0=
X-Received: by 2002:a5d:64c9:0:b0:4cf:f441:d72d with SMTP id
 ffacd0b85a97d-4cff441d8d3mr2558206f8f.9.1796296285443; 
 Thu, 03 Dec 2026 03:11:25 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:24 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 06/77] target/arm: GICv5 cpuif: Implement
 ICH_PPI_PRIORITYR<n>_EL2
Date: Thu,  3 Dec 2026 11:10:07 +0000
Message-ID: <20261203111118.1380524-7-peter.maydell@linaro.org>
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
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_FILL_THIS_FORM_SHORT=0.01 autolearn=ham autolearn_force=no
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

Implement the ICH_PPI_PRIORITYR<n>_EL2 registers, which are the
hypervisor's interface to its guest's PPI priority register state.
As with ICC_PPI_PRIORITY<n>_EL1, we define these programmatically to
avoid listing out 16 near-identical cpreg definitions.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/cpu.h             |  1 +
 target/arm/tcg/gicv5-cpuif.c | 21 +++++++++++++++++++++
 2 files changed, 22 insertions(+)

diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index fc919deeaa3..3944a2ef104 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -601,6 +601,7 @@ typedef struct CPUArchState {
         uint64_t ich_ppi_active[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_pend[GICV5_NUM_PPIS / 64];
         uint64_t ich_ppi_enable[GICV5_NUM_PPIS / 64];
+        uint64_t ich_ppi_priority[GICV5_NUM_PPIS / 8];
     } gicv5_cpuif;
 
     struct {
diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 2f9da181d58..24065274690 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -481,6 +481,12 @@ static void gic_ich_ppi_active_write(CPUARMState *env, const ARMCPRegInfo *ri,
     raw_write(env, ri, value);
 }
 
+static void gic_ich_ppi_priority_write(CPUARMState *env, const ARMCPRegInfo *ri,
+                                       uint64_t value)
+{
+    raw_write(env, ri, value);
+}
+
 /*
  * ICC_APR_EL1 is banked and reads/writes as the version for the
  * current logical interrupt domain.
@@ -1024,5 +1030,20 @@ void define_gicv5_cpuif_regs(ARMCPU *cpu)
             };
             define_one_arm_cp_reg(cpu, &ppi_prio);
         }
+        /* Similarly for ICH_PPI_PRIORITYR<n>_EL2 */
+        for (int i = 0; i < 16; i++) {
+            g_autofree char *name = g_strdup_printf("ICH_PPI_PRIORITYR%d_EL2", i);
+            ARMCPRegInfo ppi_prio = {
+                .name = name, .state = ARM_CP_STATE_AA64,
+                .opc0 = 3, .opc1 = 4, .crn = 12,
+                .crm = 14 + (i >> 3), .opc2 = i & 7,
+                .access = PL2_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
+                .nv2_redirect_offset = 0xb80 + (8 * i),
+                .accessfn = access_gicv5_ich_reg,
+                .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ich_ppi_priority[i]),
+                .writefn = gic_ich_ppi_priority_write,
+            };
+            define_one_arm_cp_reg(cpu, &ppi_prio);
+        }
     }
 }
-- 
2.43.0


