Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1120606A32C
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 23:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uxMpR51x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKny-00045t-63; Thu, 17 Dec 2026 18:22:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnh-0003xK-77
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 18:22:18 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKna-00005S-0K
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 18:22:16 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-4eb2bb4c578so982013f8f.0
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 15:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549728; x=1798154528; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3IzCvTkMDfJw2ibS5QdCoKAYVS4YVw8GXe0llL/DAwM=;
 b=uxMpR51xrWd6lrOBLm8QCCi4ycmzspvqBB30fpVRUnH0gqt+CtzCygInFV4q6Ob0Qb
 D88PxdraoKwd5+QfW+jgL+6Z+aIE0H6LR167z7h3CoE6GJgTvrKUZ7IjY6gDvooZDMVU
 x7lyqmWtXpEXnZo3H6MdXQIEdrvt31/iln5sFXYohMkNnwfArwgvqWyzty9BqUAsfLGH
 09nkNigHIEDUt5n4oNfjVN+Zevw30EjQoL++p2Jfw1JG2mI7R+uFHm0dYjUZcwmRmKy+
 yP4bsDVODAYBlKIcK4ae2tCJ34dJRpVAFiIQR4HsdQmh4GbAT0vD3m9SLME/7XFMU6Kf
 4JUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549728; x=1798154528;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3IzCvTkMDfJw2ibS5QdCoKAYVS4YVw8GXe0llL/DAwM=;
 b=1r1aN2NeiUY3LE6hwswVhZQpd8l1Er2taiVP6M1iibn3Hxu/EnAP4avACrBUZJxSLQ
 23oi247zvj022MVYJinri6FOrvRs6WpmdmbfgjiatoZW01CnhyTluiZ0hvyM388SH7Au
 UGcZW1ovl38PQs9h3tdh3D2CdhbwAMozXVjAHkJflOgY6sOhT2qND61jhEveTSI2jb6t
 CWzUFzZyQTbzL7AKVGf3srCLxxDvwdqIkjf4+/pgrHufqyZ7iXvlkrzNackT1GooNkLy
 m5nsycx7NRng224WQpGRv5RR9QYTU8xzLqzBfq2M0Dr/8pQi4X7iDLRyNgCmjGwRhDr5
 701Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGP6W4ESyfxJHnxq7ZGiQfpgDCNXAP0hkUlv63M3oEaKUSBrD7gbnI62fh6CpHdPwypPwKtmeZcxw==@nongnu.org
X-Gm-Message-State: AB4q+uFBO5v1BSYt/2mLw9j+BJSk0F9U/P+kqA+RHdoaNJWD3afzxdlJ
 H6YXCyB6U2s4QzltU/Yr1Z2jiB4kBHYwoC73H/XtkrpWaQkFUkXwhKOTnor+M0cZzjk=
X-Gm-Gg: AZFdTZf1QKfhziaDxNz0Vxw5efAVpGzQ6CnIHzkX0GQQ5/XORO8Gs55zgAo1l3O37ss
 tV4t/pQcou0keGcMhMo7niAweNyAc8IvUm7l779DIWNrdNqqDjrt5CR+hZy9dNYcRlsIm3CSiVS
 mZgFvHN4OvxoukA4MznoFTbIFvurOoTsvBzjPnZHogj5XLQOKIEE6sBRDlaXFZWV5e3IO4X2Te6
 D9hgBA9H96fogCxEdWem4lEg/kKPPV8ifJ01Hge4mXUGB1bWXkjdWhRQyJ3qkHetHWTnDGmFH/b
 53M5TUA/Gk5eflntARe01X8FdktrozEGLAasC2T5tedFpK6vviaptFAlquk6IE2BrA2ep2597Ov
 nCCHebWhQZcejpezz6oZjJ4WQvv/W8ZblIclg0NBjMRz6Ubb23EkXKVacsQi3yYhvWpQD6JZZiX
 wFlNN9wphRMXmyAFsiOCx5d9lry7fRW2qocMG3NQyNhOUNGyxJC5SZhXedxBKDxBId5t/ylLg2r
 SxDvqmFyh909YT63+zjmZ5Zp5Jazbj4RUZwkxF7Jyt1kHEu5hFeIcj3XdEd0FqJC7JcnC6YHMiY
 G2HhVxmUP4VlP/uG3lBzs3SYyJmvYxJsw5spBjTotupK3rMCQA==
X-Received: by 2002:a5d:5d86:0:b0:4a8:647c:f963 with SMTP id
 ffacd0b85a97d-4ec1efbf6e7mr6642222f8f.51.1797549728383; 
 Thu, 17 Dec 2026 15:22:08 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea58396485sm16071037f8f.8.2026.12.17.15.22.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:07 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 4A5E55FA3C;
 Thu, 17 Dec 2026 23:22:04 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 David Hildenbrand <david@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Song Gao <17746591750@163.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 7/9] accel/tcg: introduce probe_access_check
Date: Thu, 17 Dec 2026 23:22:00 +0000
Message-ID: <20261217232203.679653-8-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x430.google.com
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

This introduces a probe only check that will trigger exceptions and
watchpoints but will not attempt to invalidate TB's via
notdirty_write(). It is intended for helper functions that are doing a
probe check before actually invoking the store helpers that will do
the writes.

This will be useful for helpers that wish to avoid introducing a
STORE_GUARD (for example when the follow-up stores will be inline
ops).

The user-mode equivalent just provides a handier helper as it deals
with the page crossing for you.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 include/accel/tcg/probe.h | 44 +++++++++++++++++++++++++++++++++++++++
 accel/tcg/cputlb.c        | 35 +++++++++++++++++++++++++++++++
 accel/tcg/user-exec.c     | 19 +++++++++++++++++
 3 files changed, 98 insertions(+)

diff --git a/include/accel/tcg/probe.h b/include/accel/tcg/probe.h
index 0b788901ba0..5fb70bf9d9d 100644
--- a/include/accel/tcg/probe.h
+++ b/include/accel/tcg/probe.h
@@ -46,6 +46,50 @@ static inline void *probe_read(CPUArchState *env, vaddr addr, int size,
     return probe_access(env, addr, size, MMU_DATA_LOAD, mmu_idx, retaddr);
 }
 
+/**
+ * probe_access_check:
+ * @env: CPUArchState
+ * @addr: guest virtual address of the start of the access
+ * @size: size of the access in bytes, which may cross pages
+ * @access_type: MMU_DATA_LOAD or MMU_DATA_STORE
+ * @mmu_idx: MMU index to use for the lookup
+ * @retaddr: return address for unwinding
+ *
+ * Check that an access of @size bytes at @addr would succeed, raising
+ * the same exception as the access itself would if it would not.
+ * This includes any architectural side effects of filling the TLB
+ * for @access_type, and triggering any watchpoints covering the
+ * range.
+ *
+ * Use this when an instruction must fault before changing any state,
+ * or must fault like a store without storing, e.g. a failed
+ * store-conditional. Any later access must still go through the
+ * normal load/store paths (cpu_ld/st*, or a TCG qemu_ld/st), which
+ * repeat the lookup and handle MMIO, clean RAM and code pages
+ * themselves.
+ *
+ * Unlike probe_access, this never returns a host address, and for
+ * MMU_DATA_STORE it does not mark the page dirty or invalidate any
+ * translated code: nothing has been written yet. If the caller means
+ * to write through a host address, use probe_access or
+ * probe_access_flags within a STORE_GUARD instead.
+ */
+void probe_access_check(CPUArchState *env, vaddr addr, int size,
+                        MMUAccessType access_type, int mmu_idx,
+                        uintptr_t retaddr);
+
+static inline void probe_write_check(CPUArchState *env, vaddr addr, int size,
+                                     int mmu_idx, uintptr_t retaddr)
+{
+    probe_access_check(env, addr, size, MMU_DATA_STORE, mmu_idx, retaddr);
+}
+
+static inline void probe_read_check(CPUArchState *env, vaddr addr, int size,
+                                    int mmu_idx, uintptr_t retaddr)
+{
+    probe_access_check(env, addr, size, MMU_DATA_LOAD, mmu_idx, retaddr);
+}
+
 /**
  * probe_access_flags:
  * @env: CPUArchState
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index beeef0afd1d..31f6c3c65cd 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1475,6 +1475,41 @@ void *probe_access(CPUArchState *env, vaddr addr, int size,
     return host;
 }
 
+void probe_access_check(CPUArchState *env, vaddr addr, int size,
+                        MMUAccessType access_type, int mmu_idx,
+                        uintptr_t retaddr)
+{
+    CPUState *cpu = env_cpu(env);
+    int wp_access = (access_type == MMU_DATA_STORE
+                     ? BP_MEM_WRITE : BP_MEM_READ);
+
+    tcg_debug_assert(access_type != MMU_INST_FETCH);
+    tcg_debug_assert(size >= 0);
+
+    while (true) {
+        int len = MIN(size, -(addr | TARGET_PAGE_MASK));
+        CPUTLBEntryFull *full;
+        void *host;
+        int flags;
+
+        flags = probe_access_internal(cpu, addr, len, access_type, mmu_idx,
+                                      false, &host, &full, retaddr, false);
+
+        /* Nothing is written, so TLB_NOTDIRTY needs no handling. */
+        if (len && (flags & TLB_WATCHPOINT)) {
+            cpu_check_watchpoint(cpu, addr, len, full->attrs,
+                                 wp_access, retaddr);
+        }
+
+        size -= len;
+        if (size <= 0) {
+            break;
+        }
+        addr = cpu->cc->tcg_ops->pointer_wrap(cpu, mmu_idx,
+                                              addr + len, addr);
+    }
+}
+
 void *tlb_vaddr_to_host(CPUArchState *env, vaddr addr,
                         MMUAccessType access_type, int mmu_idx)
 {
diff --git a/accel/tcg/user-exec.c b/accel/tcg/user-exec.c
index a35aca78893..b00faabc69e 100644
--- a/accel/tcg/user-exec.c
+++ b/accel/tcg/user-exec.c
@@ -814,6 +814,25 @@ void *probe_access(CPUArchState *env, vaddr addr, int size,
     return size ? g2h_vaddr(env_cpu(env), addr) : NULL;
 }
 
+void probe_access_check(CPUArchState *env, vaddr addr, int size,
+                        MMUAccessType access_type, int mmu_idx,
+                        uintptr_t ra)
+{
+    tcg_debug_assert(access_type != MMU_INST_FETCH);
+    tcg_debug_assert(size >= 0);
+
+    while (true) {
+        int len = MIN(size, -(addr | TARGET_PAGE_MASK));
+
+        probe_access_internal(env, addr, len, access_type, false, ra);
+        size -= len;
+        if (size <= 0) {
+            break;
+        }
+        addr += len;
+    }
+}
+
 void *tlb_vaddr_to_host(CPUArchState *env, vaddr addr,
                         MMUAccessType access_type, int mmu_idx)
 {
-- 
2.47.3


