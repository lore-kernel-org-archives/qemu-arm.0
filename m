Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F93B606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Zm79JCBi
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxiw-0006ls-7n; Tue, 22 Dec 2026 06:08:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiU-0005Ss-Da
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:07:39 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiR-0008N6-IK
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:07:36 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-3869f03af6aso759498eec.1
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:07:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937654; x=1798542454; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=BwHVCti2CY6kcAsl2hLGHU8Ois4wC9bSY1afDceqprU=;
 b=Zm79JCBi79PljNPyVgnzohoNcYm7OIzdLAB/Lq7qIWLYehyNLBXqRGnO+4xIjs2Od0
 XQ1ZXhwZfEQti47wNTbs/5/rsIsqr3RG48eTbmcXNMOaCqshY5CDFmw446sQBpu3IHsR
 xVoiR1bYpO0COXLV42ouQs2rgyrejlzYv4/8aQIJuex6nSVI1e3uHuy/VNsu+VtSnRSr
 INoBJCm3GgSOlTCbaYMRxNC14eg8lTif9YwZUmtBz/Oru8HO/hqdlwA8PPNx3OlBQrLL
 Wvz+6/OUwiPkkuvcTpfBHGqzVMIPYWQgLXPNR2eoys2txkI4ZdZFqHNAPOXS3yOI8nGw
 1zvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937654; x=1798542454;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=BwHVCti2CY6kcAsl2hLGHU8Ois4wC9bSY1afDceqprU=;
 b=tz9DGsYAGf+1faUgV6p6N3kiO65VcEjqvRfMwkXMCThAf/FFGC6OLAvkLZwFOw27n3
 ztF5FFQZy8zpjhvGFcx7k6Iean8TM3xu0q3bop0rF5Qa9zdrjAL/pj0ykcw8CiOrdJS6
 k5BUA2KFKvy0jTTAs+yDDycl6ia0R72WlDKXdS/Q2Z8gorxjTeiU0wOOa/4gFvcWuXEl
 sB3CQ8kq3D83oII3SZHDVitZw1AVZJs9iQZo5MZEdJU8rhSWuxYpeI044KY6kM3r62zM
 yUpakNhqdfXUxtLtQC6wn7QkKvR9drFbpv1RKww2e2V1sjmenJhtyESTG2C3J0KIj9yH
 NivQ==
X-Gm-Message-State: AB4q+uEhA7JLTcET3aJLKbwfBkxmv4NGbRdglvaa5mipTGREqudDZla3
 Hg36mQ0Z/Y4YyQJBpWVe+lkBllWdQTn5xb0sK3U5GE0Zrwfo+6OJDkvAiK67QFaeRseITgKFpS9
 7SwQ1eCQ=
X-Gm-Gg: AZFdTZdAlaaamOSHgumFX40ZBY6uQrwubKIbBAm7/4gJ9OrGb+S7zGHcc2MyP6GyHjV
 eC1fBq/KocAy5YgEirvjNP1ERW2FH+/bK+aQNWpawfAwrDOtqwe5jRYqVFp+iqkkt2jm2FvUX8u
 oVHw/pxTMLR6NCPCxhbTj+Z5JulblQehGQ0nELGBWSAtSDv9FtHDxyjem6Z342/XiMf9aVy7+bc
 M0ynuw8JIlq0LchDFyJSzF6jXRSv4HGLOi7OTKBifMmaEOl+ZawdzIJdx2YzwyBH5/YQq7wU2rr
 uRcbGI2oz6tJ/hYME7O8jV6evRv+K6j3e4pRrScj1BUH3qpMNPcc9CqjSI8ZRpP4TvEfhnOpuQq
 XFO0BXAycxPbEyt31uzF8y3wLvZy1UrvSopF8fWJb2griYIAjpiMsB8owfrK2hxDbHoJp36bWtd
 yDFg2OK6AP4ExtiTUB1ERdo6FObHRzCCDOT5md7aDpteJuMobSowHnj1tGtn0rnkkijNFS9G/S3
 8fe5o6bAi2SETid/xpE/6mOH+njUqwcwrtZ9e+tnXuKRYTreFVM+NTVSJ9hoVrDF7EtoY0b8BmV
 xuOc+xZstU+7QEAwxYOj8UKci1+RnsgD0b5FmKJ1ja+TnOmgXQeWIOhBKSnh6dqQ60jMyt7Qjc1
 g
X-Received: by 2002:a05:7300:4305:b0:38a:a118:b2bb with SMTP id
 5a478bee46e88-38b278ad987mr2437767eec.5.1797937653898; 
 Tue, 22 Dec 2026 03:07:33 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:33 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 43/52] target/xtensa: Simplify xtensa_cpu_debug_excp_handler
Date: Tue, 22 Dec 2026 22:01:26 +1100
Message-ID: <20261222110135.3769238-44-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

No longer need to check BP_CPU.
Use hit->id instead of a search over ndbreak.
Unify the raising of the exception.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/xtensa/helper.c | 42 +++++++++++-------------------------------
 1 file changed, 11 insertions(+), 31 deletions(-)

diff --git a/target/xtensa/helper.c b/target/xtensa/helper.c
index 7643e97b2c..c3b271e657 100644
--- a/target/xtensa/helper.c
+++ b/target/xtensa/helper.c
@@ -207,47 +207,27 @@ void xtensa_register_core(XtensaConfigList *node)
 }
 
 #ifndef CONFIG_USER_ONLY
-static uint32_t check_hw_breakpoints(CPUXtensaState *env)
-{
-    unsigned i;
-
-    for (i = 0; i < env->config->ndbreak; ++i) {
-        if (env->cpu_watchpoint[i] &&
-                env->cpu_watchpoint[i]->flags & BP_WATCHPOINT_HIT) {
-            return DEBUGCAUSE_DB | (i << DEBUGCAUSE_DBNUM_SHIFT);
-        }
-    }
-    return 0;
-}
-
 void xtensa_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
 {
     CPUXtensaState *env = cpu_env(cs);
+    uint32_t cause;
 
-    if (cs->watchpoint_hit) {
-        if (cs->watchpoint_hit->flags & BP_CPU) {
-            uint32_t cause;
-
-            cs->watchpoint_hit = NULL;
-            cause = check_hw_breakpoints(env);
-            if (cause) {
-                debug_exception_env(env, cause);
-            }
-            cpu_loop_exit_noexc(cs);
-        }
+    if (hit->flags & BP_MEM_ACCESS) {
+        /* watchpoint */
+        cs->watchpoint_hit = NULL;
+        cause = DEBUGCAUSE_DB | (hit->id << DEBUGCAUSE_DBNUM_SHIFT);
     } else {
-        if (cpu_breakpoint_test(cs, env->pc, BP_GDB)
-            || !cpu_breakpoint_test(cs, env->pc, BP_CPU)) {
-            return;
-        }
+        /* breakpoint */
         if (env->sregs[ICOUNT] == 0xffffffff &&
             xtensa_get_cintlevel(env) < env->sregs[ICOUNTLEVEL]) {
-            debug_exception_env(env, DEBUGCAUSE_IC);
+            cause = DEBUGCAUSE_IC;
         } else {
-            debug_exception_env(env, DEBUGCAUSE_IB);
+            cause = DEBUGCAUSE_IB;
         }
-        cpu_loop_exit_noexc(cs);
     }
+
+    debug_exception_env(env, cause);
+    cpu_loop_exit_noexc(cs);
 }
 
 void xtensa_cpu_do_unaligned_access(CPUState *cs,
-- 
2.53.0


