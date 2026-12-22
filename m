Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA91606A333
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VDdROsSF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxfV-00075B-FR; Tue, 22 Dec 2026 06:04:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxej-0004jI-1f
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:03:48 -0500
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxef-0001tQ-1l
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:03:43 -0500
Received: by mail-dy1-x1330.google.com with SMTP id
 5a478bee46e88-386bd881d39so1329810eec.1
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937419; x=1798542219; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=22UyXJOsDRY+LxKL6tCdWL+6sSHktlyta45xhMwHiFI=;
 b=VDdROsSF1DTwouK6w3sPImEoLt8KbmvJqrbUhrdkHA+59muvIPMyn7skXrzYOE0XbB
 Nlt3hKxiXuQAX51G3TWPVoMOr6zC+1iUunwhZf3X/nSFO+mpy7IdweQu+URhtif4tTxd
 4UuWL/0zjo0W47r0RmPEwi2r/Xbpfcp7zRBPiOH1tqW1InhE6edo5G+l0v32LWRRBXvm
 o+0ZZG6MxAvPyEHzExeTWCNoRl9V78gZuEaXAKiFsZkKivjzXRiuua4E6dWtoyDGgar2
 dlmBzGm6pPYALECxRTM3MApk39mIn4EhJ9+N27shkiUeePtRIPf/upRqAd6B2WtkqPFF
 lgAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937419; x=1798542219;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=22UyXJOsDRY+LxKL6tCdWL+6sSHktlyta45xhMwHiFI=;
 b=uGhbuAkXnqn1UuqQM0PngnuZ7snrilzTkvAyJYJcLKFlRw+sEB2FI5A8xcerB+rIe8
 srzoJ2y1h5hPd6+XzEv9PM4Y9U+gyAfvTE4zKTsvRZPhTovEwm5BAmnJFHxtk3uk5cw2
 oMGPdVlLqGQb6RhYa0UIo4qwJ3eMFzBGw2wxIZqv77/I3zBLz1hx+lUrFKbcFrNvQpSW
 aAT/qTtPMkewF/R4env9dKaDztCSk5T9dYhf5x8E5RvQV0VDYdLCaEP4L0Sj17MD8dHC
 TlddE6JJJvU01UjEoTIO2jvqROxeR0SBh9EJqZ2ab4q1UO6h+RzieOVaAD+ZyaiO+NuD
 RhbQ==
X-Gm-Message-State: AB4q+uGKsogIFddAkv1SB0T9fcPFJl+LJrIei2j+jR9KmEgdPAMDaKNj
 1I2Bs7dFr+6ZDHI2J7xpobUfxhTqxJiXI4uGXTVyYgW4DIbniGqH5tKuTCrM5cKHAUQ=
X-Gm-Gg: AZFdTZddtZEXvf5YU5KZ8WG1m6Mn6mPz3bsuZLFb4+GkrIXmUPm1NiumewJjPafHsrj
 4jXVbApnyeLPE9dk2iduY/KxAtfM4Z/xDk3UPz8Em5YQKPTwF3gVgvkYOGmmeYlcqiYopekGcN9
 xW2hZygo0lubLUSq2lWEnO2tgzl5lPw+PgchvSD5SCJa0dbsA9dwcHLvSJ9coJjMx6sjhf27+ib
 tRhWTJ/lwQp58FBPB2A1t6sSVcbbO4UMDLo+qsE9Fn/nUG1AI3Xm3XlXIo+wA0KBqb6cBJIC9ti
 b5cUyV2W9vs1EnWDbXbStZ0bG68GOH8eWQGOjE1BUkBYbo+1bJZv02kQx/lBRhiLcIrj2ZmCSBB
 pgbOZh0t5td3sPWgQ5UhHBcIHdcCp4KvAhhCifNwHC4fvJRK8nxA7/e5+dkC7Rcu6Sr2feYkQL5
 KsNY5Y+P7GURuropyQFwFFYENHRr0zOk+kxEsVzkwslyD8uqzedIC4I0CU++5CDvKmEszyiP667
 Mbdln/CStfBrM4McdXigd/bh7yj0AvY3hmTLSMABadN+nQNmfCuw7moCbUe3+pMJud5kbHlWLlL
 JTJsFYE9vTJEsmas73KUZTpOfK08yu7/1lsW6D1tg0LoexkWA51hArJY
X-Received: by 2002:a05:7300:a947:b0:387:4d80:eebf with SMTP id
 5a478bee46e88-38b2785aaaamr2613129eec.5.1797937418397; 
 Tue, 22 Dec 2026 03:03:38 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:38 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 29/52] target/arm: Use CPUBreakpoint arg in
 arm_debug_excp_handler
Date: Tue, 22 Dec 2026 22:01:12 +1100
Message-ID: <20261222110135.3769238-30-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1330;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1330.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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

We no longer need to search for a matched breakpoint or test for BP_CPU.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/tcg/debug.c | 35 +++++++++++------------------------
 1 file changed, 11 insertions(+), 24 deletions(-)

diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index fe8513a5de..ca9380e395 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -422,42 +422,29 @@ void arm_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
      */
     ARMCPU *cpu = ARM_CPU(cs);
     CPUARMState *env = &cpu->env;
-    CPUBreakpoint *wp_hit = cs->watchpoint_hit;
+    uint32_t excp, syndrome;
 
-    if (wp_hit) {
-        if (wp_hit->flags & BP_CPU) {
-            bool wnr = (wp_hit->flags & BP_WATCHPOINT_HIT_WRITE) != 0;
+    if (hit->flags & BP_MEM_ACCESS) {
+        bool wnr = hit->flags & BP_WATCHPOINT_HIT_WRITE;
+        syndrome = syn_watchpoint(0, 0, wnr);
+        excp = EXCP_DATA_ABORT;
 
-            cs->watchpoint_hit = NULL;
+        cs->watchpoint_hit = NULL;
 
-            env->exception.fsr = arm_debug_exception_fsr(env);
-            env->exception.vaddress = wp_hit->hitaddr;
-            raise_exception_debug(env, EXCP_DATA_ABORT,
-                                  syn_watchpoint(0, 0, wnr));
-        }
+        env->exception.vaddress = hit->hitaddr;
     } else {
-        uint64_t pc = is_a64(env) ? env->pc : env->regs[15];
+        syndrome = syn_breakpoint(0);
+        excp = EXCP_PREFETCH_ABORT;
 
-        /*
-         * (1) GDB breakpoints should be handled first.
-         * (2) Do not raise a CPU exception if no CPU breakpoint has fired,
-         * since singlestep is also done by generating a debug internal
-         * exception.
-         */
-        if (cpu_breakpoint_test(cs, pc, BP_GDB)
-            || !cpu_breakpoint_test(cs, pc, BP_CPU)) {
-            return;
-        }
-
-        env->exception.fsr = arm_debug_exception_fsr(env);
         /*
          * FAR is UNKNOWN: clear vaddress to avoid potentially exposing
          * values to the guest that it shouldn't be able to see at its
          * exception/security level.
          */
         env->exception.vaddress = 0;
-        raise_exception_debug(env, EXCP_PREFETCH_ABORT, syn_breakpoint(0));
     }
+    env->exception.fsr = arm_debug_exception_fsr(env);
+    raise_exception_debug(env, excp, syndrome);
 }
 
 /*
-- 
2.53.0


