Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17CF606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:03:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CLJcGDDq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxdp-0002Vu-0g; Tue, 22 Dec 2026 06:02:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdB-000240-CQ
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:02:11 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxcw-0004kT-8a
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:02:07 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so1561176eec.0
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937311; x=1798542111; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XGBbgIKK06tcwSx6dV6id78cLbP8Qschc6n8IPJwWqU=;
 b=CLJcGDDq5zOPgk7n/ic2sZqup+rNpLj1B3gOE39984xAV2lyW8FHYmqtMUMVV5I7JA
 2tGRGWPnTyHjGM1OS0fxefhmr5jvXMcchxHNo2WfeFEZc303kaqNZORbr2u362cZfddU
 GniqjoG3sxYUnS4e2LEa0BdKBt+d1B/yakTE749agXPNUtxHnGL5MtvZCnbXMygaRIGa
 v6z+IgnWZwBH0TO1dK4MOzO+/MCJ4a6WGUYeI8cmWfCJdIdiKR+t61ec3KogXa+4YBCE
 axptfv4SXz3jTM9elSOTIzsNcOwvGd/WxWr81naGPo2lskgj1Rbw2HADV0Bl2jsGoyo3
 PchA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937311; x=1798542111;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XGBbgIKK06tcwSx6dV6id78cLbP8Qschc6n8IPJwWqU=;
 b=lZl20cDbTr1w4RHpYlabQREuU/CsJkX3O3BHrXFzFVUhrqAWI7w5Go60nUn1Wxk0v5
 4b2Mtr88SFeHE43x9WV5tbhQJkYYqVqZXU/BzHy97dUOjTMjlzW2p9eUqiVJ+br1UCSl
 z0QLipaEVJSvlZfkII5GmDYZBLe1BL+LTVGlKZM5LRQmZuPsrUTkts0u39tyOOqOv70l
 EPEWeEYPJAURHX7h5sfTAijsnwW25/+3Tx4Beu7KWsRu3UTyuSiyhWjgoZM5oA5UznPq
 l/KtCMX/TSs2QpeVloEDr0SFWjA5gDN+UWfZZEeyfQPgpfhTZGmnE4yqKvgQRsq7iFHb
 p06g==
X-Gm-Message-State: AB4q+uF5CI61IHMZpoUXO1h1o/Rl1RKeVq5VgLn7hgt/HqkRrGveDsCq
 2QoMVThYrPl+LJ13ShEQVmUSZCCC80VN8x0e4X+TurgPA+AECfNitOmJ/4sPxSvBg/Q=
X-Gm-Gg: AZFdTZcupTHpPWWAmo3jyvrSH1YjZ2Pmg8rnpbv8VHhftDoeYDZ9347alINiwRMJmWk
 VRurNHuOAvpCxhUgiUMjlmaACVQvBHU41MPlfx3PwCHSQL8myfeD/vWRkjqrEfax/Kh7Fx3WVru
 pEeWgH47Ln1eLXmR3bIhGko4hmCqkhVXLWppC9UBk4eT8ySOPH2Mu58hFn46TBQWXjoM1kHWq3L
 q0omJHpzkxBt+SN+cTxBevruWiwT5Ed6WtjjXy6Ndsyn9wTHvXVop87cMfIavebGR/9aLD1F6+H
 kDqtQWSAiPorOQhlSuI9NGbukVmspPLrAXiEzY7XsBms+TroJ3HyRELtePHYG4dn6uk6EtP9wma
 k2TNcDgfebU7X2LZNsAGaID+YDXZVaKUcc8BCAvkfKmrA5ArmDCIAZho3IU5hx0LWF+f4KlAo1p
 92ZaAXpnvERcivjOs64ce85+gSnvMdHghwfcDLFj32laaQtCPIlAetDVGMY/nHx+XR9ERpZZJSk
 3/n4du2M3GpAi0Th4tpXl558CPfMKjfIrFu8Ak8fBqYCVn4E7x0sb3pkaRPCSFCvRDi6DPa+bPa
 XNnDy1uqSxQD8odrwDqwQmtFTHmZVMfKljIbX3GOFT2K/2w7avv/zx8=
X-Received: by 2002:a05:7300:d0c:b0:36c:a154:db1d with SMTP id
 5a478bee46e88-38b181e7639mr2249550eec.4.1797937310769; 
 Tue, 22 Dec 2026 03:01:50 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.01.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:01:50 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>
Subject: [PATCH v4 02/52] exec/breakpoint: Move BP declarations from
 hw/core/cpu.h
Date: Tue, 22 Dec 2026 22:00:45 +1100
Message-ID: <20261222110135.3769238-3-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

Move cpu_breakpoint_* declarations to exec/breakpoint.h.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/exec/breakpoint.h | 7 +++++++
 include/hw/core/cpu.h     | 7 -------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/exec/breakpoint.h b/include/exec/breakpoint.h
index df772dfc70..e6aa630d17 100644
--- a/include/exec/breakpoint.h
+++ b/include/exec/breakpoint.h
@@ -43,4 +43,11 @@ typedef struct CPUWatchpoint {
     QTAILQ_ENTRY(CPUWatchpoint) entry;
 } CPUWatchpoint;
 
+int cpu_breakpoint_insert(CPUState *cpu, vaddr pc, BreakpointFlags flags,
+                          CPUBreakpoint **breakpoint);
+int cpu_breakpoint_remove(CPUState *cpu, vaddr pc, BreakpointFlags flags);
+void cpu_breakpoint_remove_by_ref(CPUState *cpu, CPUBreakpoint *breakpoint);
+void cpu_breakpoint_remove_all(CPUState *cpu, BreakpointFlags mask);
+bool cpu_breakpoint_test(CPUState *cpu, vaddr pc, BreakpointFlags mask);
+
 #endif
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index f01cb89c80..0380a20b5c 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -1190,13 +1190,6 @@ static inline bool cpu_single_stepping(const CPUState *cpu)
     return cpu->singlestep_flags & SSTEP_ENABLE;
 }
 
-int cpu_breakpoint_insert(CPUState *cpu, vaddr pc, BreakpointFlags flags,
-                          CPUBreakpoint **breakpoint);
-int cpu_breakpoint_remove(CPUState *cpu, vaddr pc, BreakpointFlags flags);
-void cpu_breakpoint_remove_by_ref(CPUState *cpu, CPUBreakpoint *breakpoint);
-void cpu_breakpoint_remove_all(CPUState *cpu, BreakpointFlags mask);
-bool cpu_breakpoint_test(CPUState *cpu, vaddr pc, BreakpointFlags mask);
-
 /**
  * cpu_get_address_space:
  * @cpu: CPU to get address space from
-- 
2.53.0


