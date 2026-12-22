Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68144606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jML8PDUv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxfO-0006Hw-3B; Tue, 22 Dec 2026 06:04:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxed-0004f9-JR
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:03:44 -0500
Received: from mail-dy1-x132a.google.com ([2607:f8b0:4864:20::132a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxea-0001sR-Ne
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:03:38 -0500
Received: by mail-dy1-x132a.google.com with SMTP id
 5a478bee46e88-38431138772so834587eec.1
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:03:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937415; x=1798542215; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=OdjD9xlCkbo7QWxBRrdKddhyA+N2r7u8Wqq+euktGsk=;
 b=jML8PDUviYimZM2CpMPdkyTvrDogUENAC3q/JwSNWm7gguY12Qvn/YphF5a9WNgE8N
 MY1bzMfhgv5JR7mz6rR3FWrQwjVHZcbBCSOSwkGGC6OUPQBJRPGOrl4uwKjVBEqjWHyq
 qW6RfDZ+oUaTHb4Cozjsryd8o4Ts3g1wxMa9GnnxoxmjXmlOQxsYFRpXUUnFjfzHJveh
 jsATI7A7c/jNE5VUDMaFTDHqEMpjgWFzclVZCdi8CJkiu7v48TPbxWVNv5sTQmGw5xue
 Q8rJqsIu0lHcA9WgAKXKp7x1sELv66FJCzY/tGz3JwZ2/ETnPR7Pq5aTLneB6h221DKb
 4z1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937415; x=1798542215;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OdjD9xlCkbo7QWxBRrdKddhyA+N2r7u8Wqq+euktGsk=;
 b=CqQFJH3kXQZmGdqbY7MoKlQz1VXntSGd19OzNVWUVfj4bHZqV+6Z9LUSniYAfP/hXq
 ZGr6KmJl2qjzUAJi9c/Rpb5CT7iK91FBqq4nQLYuW1veyQ7KsYb3TA3ScKBMe9sUx2xx
 nMuiviMuvQj2ENbvyQygBQ3T/k3IpyYUmcZc6Wkzu2ZuCeP8RVvZWsa/0Zo/2RhVcgKT
 /80tAdCpGh1x1noTNz2U42fnOuIr4pxivy4GiVMUO2ZQlInFeYUVzCAP/+Z1ntLenhm+
 lFI0Wd+6I5do4tuCRjt0ixI8NSEAhA/8s/V/lxnls77c1QBMV/qEY2cXVSnzHcl+uFXf
 bG0w==
X-Gm-Message-State: AB4q+uFIRxuCqeW+kbWwM55VuNrkl3oXx2jiOjgiYpy4IIz62Jr4Wyty
 KKpWTYQUTMk2wuT0hrddPT69rKgWbHLIdGaRNXu2H1F+aeaCeWrBMYRo6NAqDDEpsqA=
X-Gm-Gg: AZFdTZecVLTYJQoN2yuN2KmtF47vbRM6YY33WmtUl2rTHe9cN8Yjx+TtayV7GyeEYSa
 64AbFajpWXLBiufcR46ZtOQYL8vdNzTnHhk3dLC4aOoONdVg/VdItzfWhE0fnB3EGDVVksMRmTW
 UuvW927v+T8vPMbEq1daKu6EkRDkuI8aI8Bfw4gk35+ug53I2Zdplj493cUcxNw9DS+uSlbJZIx
 hQr0go/moZ6oNhjpjCQeKRKlWdj71tV7OwzKeH+KQ8wfAsQLvnRByeL8eHm8BcLxHSbjJAgMASD
 bUB8xxLoZS9TJjgPe12wBXVkLOVnRhIEZUK8jB4CqgfjDEaO7q2aD8rT9kk0HCchMtutPilQTsi
 kzs5WNM52IHLjZ3zR2VfYC6DgX7Q76YQ1SE/i7fmD9m8RJqpRRM1uDXgYYnf9BCLIe8ybg3MkZN
 BAO/jccfn2jgNFOMLvm6EEM7TYQr6VfHqLVfIxu6AQt9bFyZk4a2E3V/pVUB/4ifnkRm2peZEiD
 +83FLtg6rUPCx8tpYHGINZ2NT6ArID/SPI/UyAVH2x/Eyhyw+6t/ueUw+Be1AgPc8obLGwWJ33G
 grwgSmZzSHSQAR66FYhuN6JbQlts24UNzEajve3AOWfK1ezgrXvhx8v9FGQ9vn0IYvbEeAhCYNV
 S
X-Received: by 2002:a05:7300:6115:b0:38a:cbdb:36a3 with SMTP id
 5a478bee46e88-38b278d06eamr2245757eec.15.1797937414909; 
 Tue, 22 Dec 2026 03:03:34 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:34 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoshkevich <iii@linux.ibm.com>
Subject: [PATCH v4 28/52] accel/tcg: Pass breakpoint hit to debug_excp_handler
Date: Tue, 22 Dec 2026 22:01:11 +1100
Message-ID: <20261222110135.3769238-29-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132a;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132a.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Record the CPUBreakpoint in check_for_breakpoints_slow, into a new
CPUState field, so that the as-yet unconverted target debug_excp_handler
functions won't see it.  Clear it as it is used.

Only call debug_excp_handler for BP_CPU.

Reviewed-by: Ilya Leoshkevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h |  1 +
 accel/tcg/cpu-exec.c  | 33 ++++++++++++++++++++++++---------
 2 files changed, 25 insertions(+), 9 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index de557e4796..01af20843f 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -539,6 +539,7 @@ struct CPUState {
     /* gdbstub and target (both system only) watchpoints */
     IntervalTreeRoot watchpoints;
     CPUBreakpoint *watchpoint_hit;
+    CPUBreakpoint *breakpoint_hit; /* system only */
 
     void *opaque;
 
diff --git a/accel/tcg/cpu-exec.c b/accel/tcg/cpu-exec.c
index 14ebd9c93d..f12a352562 100644
--- a/accel/tcg/cpu-exec.c
+++ b/accel/tcg/cpu-exec.c
@@ -363,6 +363,12 @@ static bool check_for_breakpoints_slow(CPUState *cpu, vaddr pc,
     return false;
 
  found:
+    bp->hitaddr = pc;
+    bp->hitlast = pc;
+    bp->hitattrs = MEMTXATTRS_UNSPECIFIED;
+#ifndef CONFIG_USER_ONLY
+    cpu->breakpoint_hit = bp;
+#endif
     cpu->exception_index = EXCP_DEBUG;
     return true;
 }
@@ -687,19 +693,28 @@ static bool cpu_poll_while_halted(CPUState *cpu)
 
 static void cpu_handle_debug_exception(CPUState *cpu)
 {
-    const TCGCPUOps *tcg_ops = cpu->cc->tcg_ops;
-    IntervalTreeNode *n;
+    CPUBreakpoint *hit = cpu->watchpoint_hit;
 
-    for (n = interval_tree_iter_first(&cpu->watchpoints, 0, -1); n;
-         n = interval_tree_iter_next(n, 0, -1)) {
-        CPUBreakpoint *wp = container_of(n, CPUBreakpoint, itree);
-        if (wp != cpu->watchpoint_hit) {
-            wp->flags &= ~BP_WATCHPOINT_HIT;
+    if (hit) {
+        IntervalTreeNode *n;
+
+        for (n = interval_tree_iter_first(&cpu->watchpoints, 0, -1); n;
+             n = interval_tree_iter_next(n, 0, -1)) {
+            CPUBreakpoint *wp = container_of(n, CPUBreakpoint, itree);
+            if (wp != hit) {
+                wp->flags &= ~BP_WATCHPOINT_HIT;
+            }
         }
+    } else {
+        hit = cpu->breakpoint_hit;
+        if (!hit) {
+            return;
+        }
+        cpu->breakpoint_hit = NULL;
     }
 
-    if (tcg_ops->debug_excp_handler) {
-        tcg_ops->debug_excp_handler(cpu, cpu->watchpoint_hit);
+    if (hit->flags & BP_CPU) {
+        cpu->cc->tcg_ops->debug_excp_handler(cpu, hit);
     }
 }
 #endif /* !CONFIG_USER_ONLY */
-- 
2.53.0


