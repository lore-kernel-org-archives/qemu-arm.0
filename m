Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18D00606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=kaxj3IPV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxe4-0003Md-VZ; Tue, 22 Dec 2026 06:03:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdt-0002mh-Hf
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:02:53 -0500
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdm-0007gH-EG
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:02:53 -0500
Received: by mail-dy1-x1329.google.com with SMTP id
 5a478bee46e88-387486ad5abso1285481eec.0
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937351; x=1798542151; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gwYi/DFCWQJuthP8LdaxUW2zUsGplj94pEradQlTo+I=;
 b=kaxj3IPVl2tg0vp0mbTmPu2UaeP8MWps04aQ4/LoNXiNUIt+rx4rbF2WeWwk/PykXQ
 TXbxZ3Pel9KDEmb8QaaNy+ONnDPUSwjFGSg0PhFRrJTJWfs20aGNfp6q55WHHTdobmzO
 +1q/x49Yly8RzvVJ/CchbnfoWv9lS7WoKdxTaxEnVHELm9rn4HQ5cxOuoVUIz4yYuLKz
 UxITPkUgP7Gk4dlJsI2Yw/1NLb0pdirepfMy9zqCXWjSMKmsvIZ7XQcGyx2mhwvFDLVI
 /D6A3YFjS8QrWHIFpRX6kYeQGHsgKTM1YfsjIDnWi7zisfInwsaF+SQS17BVZFyRoYRA
 gDmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937351; x=1798542151;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gwYi/DFCWQJuthP8LdaxUW2zUsGplj94pEradQlTo+I=;
 b=0sUnBoPHjDSsSqBqxaPWYcmiiQgfP5pDsJtVUKwV4ujQ0KBwrIPCVV8/kQlberK/AF
 ZK1Yh7HDazP4psca8DiXJ4uGyh22LrWsPaDsGLb15JRwWFB79a1TV59VzCkGGoXNrman
 fYhWv1NCx3jRSPbG4Vkf3Hf+3OG5hiK0SibWis9wuZjY7aCDiL5MwO/liaQvLlgATIof
 U0PSf75bEibLsEX0g6MxByUUNrxy08U2MVCoRdqJL3yI0LMIWw4ItqmgxzpzNuvLU7ca
 nLbc1fDkMuCcIwD3beNEYVSeJSaV2ZRrOQydqYgganwbBSCg11PK5J44jdJ277B67FGc
 HRQA==
X-Gm-Message-State: AB4q+uHnWU0gAlhXNVpHSVt9rmVox2Vfd9LvqBVNMhJVMB8UtBe5DFYS
 PrIkgpA3O3y7KyrjlChwczYN5gIvLXfrc5RxcWN4GuA55UawBVYUBoJxeL5rIygfHdU=
X-Gm-Gg: AZFdTZfFrzjApbL3lpqc7tLBxDLx9V0tpo08+hZDSa+iku44CKM5/C1xWLBwVPYTDz6
 O9V8vmLQ9IjGjSebcExlNz8Oy3mB1WVwpjfDcegy0OXfynp2HKRhkWX6+3x4voc1sF7FTIYaT6F
 7L5xSh6TiCNiyH2RGWbN0j2GDVVUez3sdZ6aRXsl9zE8lzgNqOEVu21Zf+7VbycpkKcJCaMcbSr
 1B8ARdnOi97UVMxtxLcC+qB9gkcZ9jv6/nje3ctx7LhkA4m1om7gbZssPtSiFmmtOX+DixZASkz
 1qhkyArd9EpsRGqm797fToBpUrh7kPWNaCrLBEx2KsW8jA4TpCzDyVR+2hIsD/Wm1a9KJwmupPc
 33JhgcPaqTiNpzDmP4Cej3AtkWuoh2H/eg8D8GcI6RaDqCcA5XPS6TC3twfYgys3l/8vQqqBD4h
 Y8UkP+p8qqZFtvR/MLBAALEbDDpJt6bPy7kH6AtNLIR+FYoerEhn0BLdfnUAqC0fJ97EmMfcnz4
 oVjeb7KED0tA7MBvEoMGrfCZQOLz211xfTLk1SiBkaWbc0CpBuxPdTYiiCqTLmcIRR2LopxOlw4
 8MAU0AMR0CDgcqWIDtKopbMyHQLPMtYgmt889tLuy4ypMwamfn02gZF4fg1LdTLtveFwLvAZ11a
 E
X-Received: by 2002:a05:7300:2d15:b0:389:a95f:28ed with SMTP id
 5a478bee46e88-38b18345f18mr2508646eec.11.1797937351118; 
 Tue, 22 Dec 2026 03:02:31 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:30 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 12/52] target/arm: Use wp argument in
 arm_debug_check_watchpoint
Date: Tue, 22 Dec 2026 22:00:55 +1100
Message-ID: <20261222110135.3769238-13-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1329;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1329.google.com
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

Use the matched watchpoint instead of looping over all.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/tcg/debug.c | 35 ++++++-----------------------------
 1 file changed, 6 insertions(+), 29 deletions(-)

diff --git a/target/arm/tcg/debug.c b/target/arm/tcg/debug.c
index 2389830b2a..daad2ac440 100644
--- a/target/arm/tcg/debug.c
+++ b/target/arm/tcg/debug.c
@@ -365,7 +365,7 @@ bool arm_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
     return bp_wp_matches(cpu, env->cp15.dbgbcr[bp->id], arm_current_el(env));
 }
 
-bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *ignore)
+bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *wp)
 {
     /*
      * Called by core code when a CPU watchpoint fires; need to check if this
@@ -373,37 +373,14 @@ bool arm_debug_check_watchpoint(CPUState *cs, CPUWatchpoint *ignore)
      */
     ARMCPU *cpu = ARM_CPU(cs);
     CPUARMState *env = &cpu->env;
-    int n;
-
     /*
-     * If watchpoints are disabled globally or we can't take debug
-     * exceptions here then watchpoint firings are ignored.
+     * The LDRT/STRT/LDT/STT "unprivileged access" instructions should
+     * match watchpoints as if they were accesses done at EL0, even if
+     * the CPU is at EL1 or higher.
      */
-    if (extract32(env->cp15.mdscr_el1, 15, 1) == 0
-        || !arm_generate_debug_exceptions(env)) {
-        return false;
-    }
+    int access_el = wp->hitattrs.user ? 0 : arm_current_el(env);
 
-    for (n = 0; n < ARRAY_SIZE(env->cpu_watchpoint); n++) {
-        CPUWatchpoint *wp = env->cpu_watchpoint[n];
-        int access_el;
-
-        if (!wp || !(wp->flags & BP_WATCHPOINT_HIT)) {
-            continue;
-        }
-
-        /*
-         * The LDRT/STRT/LDT/STT "unprivileged access" instructions should
-         * match watchpoints as if they were accesses done at EL0, even if
-         * the CPU is at EL1 or higher.
-         */
-        access_el = (wp->hitattrs.user ? 0 : arm_current_el(env));
-
-        if (bp_wp_matches(cpu, env->cp15.dbgwcr[n], access_el)) {
-            return true;
-        }
-    }
-    return false;
+    return bp_wp_matches(cpu, env->cp15.dbgwcr[wp->id], access_el);
 }
 
 /*
-- 
2.53.0


