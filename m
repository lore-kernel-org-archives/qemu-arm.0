Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FE1606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:05:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=T6XBqi3H
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxdv-0002rK-Q7; Tue, 22 Dec 2026 06:02:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdm-0002Jz-OM
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:02:46 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdU-0007Fy-87
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:02:41 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso1590096eec.0
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937346; x=1798542146; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RTMA0a/BAtvahv2qB6w/NkUriKJXIWTb1jGZ/93XjpA=;
 b=T6XBqi3HcJZJUpGAOa2MCGOY7vS6ZNQSMUTioaNSM2PUwWJYtM49xQJRZvY8LfcWz8
 em5rbf0yAnkp7TqIdeKS6fTgwRS1eHL1C5/4xRXRtKt8NXkV0iSU+HTvyM+/317Nm9F9
 voiqQo/gR3Kwu0KFLa3rL2qVrlYn/+Ad0cUXRN2sIqaLzM4A//psbpJ2dtn13qVoxo5S
 8j8qZvZd2p/ApYpHqUos3UV1EveAEgpHJTM4OeynMQiI4dDw4PEnzYvxsHygQXoTTv7b
 x1O5jZxCuN3yNZzVlsZIotP1j4zYYGZO8StMmn/enhS5hCFBR4nfxvKBoKI2UvwLPoXX
 eWyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937346; x=1798542146;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RTMA0a/BAtvahv2qB6w/NkUriKJXIWTb1jGZ/93XjpA=;
 b=PJZlhQP4I2wGQaAoizm0TU8eCx3VwQyP9Pen+po84pDUQ9kngWNLhRYMm0O+yZOSLr
 MvtR011ftJV2U5d6ivrUnhC9i9JaT9nkFMJofuhkcvYw/YXwuCdKCXvMTD/kqhtdt/3N
 jYgvqo4hX613cZsNa2cgHCznqcEjjhxKR3puoNMf+1+z66rpls0d4SEQ3airZKYg05Jr
 2bGuxD1mDfl2ZVwW2B8GJpGDRDp9uclk3SJ0KacTdmUJp9o/HfXvmdZT0NhLmdy2UhZf
 OFYiPXahlA3Uls6y1hHk0ULu9r4Dl9UIJ2BVUxZAwfXP3oRGQZDdfKAAR4nK4BFZNwju
 Ve3Q==
X-Gm-Message-State: AB4q+uHfbnbTel88PoQxnGJkDTj7/JIO5DEeyXW7crZa8hdCAQn77bb9
 wtol2n62njNiDgAmFUN0hTKHcf304wGZqzQV1l7z5fUGKQTs711CNiEebqll3W5HW2E=
X-Gm-Gg: AZFdTZcdEeu0d4UzhnBgMQFChEiNAqj9Z/LhQXWx1fJ5XPc4osJHk+HUKp9YNTBL2Vi
 H/Pl2/UiPkK88H/o+d4Oqsj0iWLl8WBwVOVEVHPYc/p1L/qJqatqkebQ18VNOLYc/Xy3MGyVbaP
 9WFyyHCJ0fz6lyd07rNnfP9Ug2QXQlhNhIEimrt5gc5+pRcHep28dUSuf1uL+Xplx+5ofXZJzgG
 gn/M2senQEDUhYaKS+1/f3L/twgj5kRBZyOz6A1IqPD4Tg0VFllmXmGYOI9Q6u0HkxNOCRZgQR4
 ALRGPyGggm/TwcSyChMSYJIozSvjMopuybFggV1XuPZTQRDSF+lE+c19D8NOqAEoxuHMwS8a6cz
 eK6kCpSU+//qnFibDsU+K+VQnuRm2ZSUDFYC7SyVELQEifrqADP255SUMAIMhcLzOMhulwMVNGl
 OLSxlMl2KbtgSfkvpu9NRS/qWhbtTvzjzL/NQ11vGNwK2YHc0HMAbjLPZobmYchndCSfC0lqfnf
 Uq081ydTx15EuFGYLtCGXB6nck8Rv854d7WbN332KfJVJ6LIoIeySI0UxKR4xiKSOBRf75HNLBj
 HsUt3PE3f27ovcrZGqWVbhLLMKMiXeL0FJJwpnpjGUobXdTQEu8/OtY=
X-Received: by 2002:a05:7301:e81:b0:38a:b47a:1a2c with SMTP id
 5a478bee46e88-38b2789b702mr2486182eec.17.1797937343555; 
 Tue, 22 Dec 2026 03:02:23 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:23 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 10/52] target/arm: Split is_wp out of bp_wp_matches
Date: Tue, 22 Dec 2026 22:00:53 +1100
Message-ID: <20261222110135.3769238-11-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1334.google.com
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

This function is only called twice, once for each of
breakpoint and watchpoint.  Hoist the separate bp/wp
code into the respective callers.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/tcg/debug.c | 49 +++++++++++++++++-------------------------
 1 file changed, 20 insertions(+), 29 deletions(-)

diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index 306106b7e8..519a06fbc7 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -252,41 +252,16 @@ static bool linked_bp_matches(ARMCPU *cpu, int lbn)
     return contextidr == (uint32_t)env->cp15.dbgbvr[lbn];
 }
 
-static bool bp_wp_matches(ARMCPU *cpu, int n, bool is_wp)
+static bool bp_wp_matches(ARMCPU *cpu, uint64_t cr, int access_el)
 {
     CPUARMState *env = &cpu->env;
-    uint64_t cr;
     int pac, hmc, ssc, wt, lbn;
     /*
      * Note that for watchpoints the check is against the CPU security
      * state, not the S/NS attribute on the offending data access.
      */
     bool is_secure = arm_is_secure(env);
-    int access_el = arm_current_el(env);
 
-    if (is_wp) {
-        CPUWatchpoint *wp = env->cpu_watchpoint[n];
-
-        if (!wp || !(wp->flags & BP_WATCHPOINT_HIT)) {
-            return false;
-        }
-        cr = env->cp15.dbgwcr[n];
-        if (wp->hitattrs.user) {
-            /*
-             * The LDRT/STRT/LDT/STT "unprivileged access" instructions should
-             * match watchpoints as if they were accesses done at EL0, even if
-             * the CPU is at EL1 or higher.
-             */
-            access_el = 0;
-        }
-    } else {
-        uint64_t pc = is_a64(env) ? env->pc : env->regs[15];
-
-        if (!env->cpu_breakpoint[n] || env->cpu_breakpoint[n]->pc != pc) {
-            return false;
-        }
-        cr = env->cp15.dbgbcr[n];
-    }
     /*
      * The WATCHPOINT_HIT flag guarantees us that the watchpoint is
      * enabled and that the address and access type match; for breakpoints
@@ -390,14 +365,16 @@ bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
      */
 
     for (n = 0; n < ARRAY_SIZE(env->cpu_breakpoint); n++) {
-        if (bp_wp_matches(cpu, n, false)) {
+        if (env->cpu_breakpoint[n] &&
+            env->cpu_breakpoint[n]->pc != pc &&
+            bp_wp_matches(cpu, env->cp15.dbgbcr[n], arm_current_el(env))) {
             return true;
         }
     }
     return false;
 }
 
-bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp)
+bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *ignore)
 {
     /*
      * Called by core code when a CPU watchpoint fires; need to check if this
@@ -417,7 +394,21 @@ bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp)
     }
 
     for (n = 0; n < ARRAY_SIZE(env->cpu_watchpoint); n++) {
-        if (bp_wp_matches(cpu, n, true)) {
+        CPUWatchpoint *wp = env->cpu_watchpoint[n];
+        int access_el;
+
+        if (!wp || !(wp->flags & BP_WATCHPOINT_HIT)) {
+            continue;
+        }
+
+        /*
+         * The LDRT/STRT/LDT/STT "unprivileged access" instructions should
+         * match watchpoints as if they were accesses done at EL0, even if
+         * the CPU is at EL1 or higher.
+         */
+        access_el = (wp->hitattrs.user ? 0 : arm_current_el(env));
+
+        if (bp_wp_matches(cpu, env->cp15.dbgwcr[n], access_el)) {
             return true;
         }
     }
-- 
2.53.0


