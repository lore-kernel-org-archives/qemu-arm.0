Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ACAC606A334
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=K7gGutra
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxe4-0003L5-Qd; Tue, 22 Dec 2026 06:03:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdz-000309-8e
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:02:59 -0500
Received: from mail-dy1-x132e.google.com ([2607:f8b0:4864:20::132e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdv-0000yg-Li
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:02:58 -0500
Received: by mail-dy1-x132e.google.com with SMTP id
 5a478bee46e88-386bd881d39so1328723eec.1
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:02:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937374; x=1798542174; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=nyVgjvol3tiVwFvxfwOi6978RJ3mx+6hAFQXDSxWZKk=;
 b=K7gGutrajyoO5y9fQYueTVv0prTE3+CtICb1KLj/dFAqw4xWimFaEB5wO58R2Dfer8
 b9xEPWO0Py+NIYSZcPqSNN4fZ0ymOaIIcrtshjrq8u6vIGAsaALZOyP6kTSCqLJ4wp8S
 SdJQhNESbz+Lej1NsLNdHYbXfJvudGRY89lmid03yeTJP6+dm8wziecGvEFsgLgJdHgr
 oTyJh3+i2IFDtMKSWBWf0ZzB4jwp/f3VfZzJXyuL0+MGyxwgZ7K3yTXlM9xHY68zbgmE
 33RByPsyhe0cnFscMxSpKSvVD41L6+5BOL9DHvWslR6VgC2Ap0LgayLKcyPxov2FNylj
 B2TA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937374; x=1798542174;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nyVgjvol3tiVwFvxfwOi6978RJ3mx+6hAFQXDSxWZKk=;
 b=QjMg66YboqFp+0KIZX455MZsqdc0/L1kqLfXOhHPIMSAkaCjT7EPA/I5FZN3l7ys2F
 qedKzQsyNdgOipDot/JWWepzRT1huwcH/9tJysjb/Ut980GGqc78eCdRfxHTcYzHkiwS
 kgJjPkNFZfG0JJ3cm1aT89kgm2aTqeKvsBoasBE0tnwMDBBoY8z29v0box1+6yxPKhm0
 eNWrL1d+l7Mrdx7srg2djZhfYEHqZmU3X2MCuJxmSXknQVFSnvDZksZ3qR4v8zodlMDH
 MsoriULW3jLIUKjoo1ujTDBx6WDH5Q9HflvTqeFliKKZsTuPSPsWQZrsssrFLx5U+9vb
 F/6Q==
X-Gm-Message-State: AB4q+uE0YrJOl7GIpez2NPRfXGCQwCNFQQ2PiY8vAScm94TmZ/DMNxtK
 ZmBJpYGKQPcQWO9knuHs1jdlAhIJGor2XmNMCAd0ho65yvjO/3cdYSTD8uNGCEXX8Ds=
X-Gm-Gg: AZFdTZernk52wyscsKm1/27ndzesFvA0IKXnonHwMBc+3Wy5Cb799Blq4mL0eIKYkiJ
 z5pTK2XkJWlPrIArQ8mAwhIGR8LYqHUpp8HoAKnDEe9yqiI9QcbM8wrlcwooeI+8GrkXr3FYuQa
 NCyvEDwVECZhl/OXL4aQcS8KD8Nenm/gMSdjAg7p8ieqUiIVc4QjXih1gd3vy1Uo4nRF4MBdcTV
 tD5g/N3tUnNFWjRHmqyqHCtlULAGPA4OnovX7TVWHgFt5sfS3lt7Aq7mtBFEAO2CcJcTbKHpw7Z
 h48BSr4uSAXWdmreix4slrboS7joVLuzhJPRsDxP03NeS1XyLcCPYbeFEo0PADLcZ+GNQLxufRZ
 Y6hOuAQAgYA4AFyJKgNXSvvDmEYnOfn8OOxu7xAIwzpNYwvyVc90JFrA7GKfanN61KhcBjJyB4n
 7ziZJCNpV/gyv0TACe4swDzNo6ndpQq/ItK03GNbV+K5pm4zol3aP552dgDjqz2wpp3TNgU/gv5
 cpFVfXpUz72T4inrXvDhmfcT684VbuNbI53baUBZHnpdH7hkWGhWku2lbXf1ylP7RvpnAu1/Mw4
 i6FHJ87lbjL3h9LOwAJm2+/IA0U8zlK/okgJRRP8r8IHmjzSAGUf/7g=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-38b27906c26mr2183674eec.26.1797937373983; 
 Tue, 22 Dec 2026 03:02:53 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:53 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 18/52] gdbstub: Report actual watchpoint trigger address
Date: Tue, 22 Dec 2026 22:01:01 +1100
Message-ID: <20261222110135.3769238-19-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132e;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132e.google.com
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

While gdb doesn't care either way, it seems more correct to
report the address of the watchpoint hit, rather than the
beginning of the watchpoint region.

Adjust all virtualization hosts which construct a dummy
CPUWatchpoint structure.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 gdbstub/system.c       | 4 ++--
 target/arm/hvf/hvf.c   | 1 +
 target/arm/kvm.c       | 1 +
 target/i386/kvm/kvm.c  | 4 ++--
 target/ppc/kvm.c       | 4 ++--
 target/s390x/kvm/kvm.c | 2 +-
 6 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/gdbstub/system.c b/gdbstub/system.c
index 15484dee0b..d122fc4450 100644
--- a/gdbstub/system.c
+++ b/gdbstub/system.c
@@ -166,10 +166,10 @@ static void gdb_vm_state_change(void *opaque, bool running, RunState state)
             }
             trace_gdbstub_hit_watchpoint(type,
                                          gdb_get_cpu_index(cpu),
-                                         cpu->watchpoint_hit->vaddr);
+                                         cpu->watchpoint_hit->hitaddr);
             g_string_printf(buf, "T%02xthread:%s;%swatch:%" VADDR_PRIx ";",
                             GDB_SIGNAL_TRAP, tid->str, type,
-                            cpu->watchpoint_hit->vaddr);
+                            cpu->watchpoint_hit->hitaddr);
             cpu->watchpoint_hit = NULL;
             goto send_packet;
         } else {
diff --git a/target/arm/hvf/hvf.c b/target/arm/hvf/hvf.c
index 4334ff866d..1827fd904d 100644
--- a/target/arm/hvf/hvf.c
+++ b/target/arm/hvf/hvf.c
@@ -2397,6 +2397,7 @@ static int hvf_handle_exception(CPUState *cpu, hv_vcpu_exit_exception_t *excp)
         if (!wp) {
             error_report("EXCP_DEBUG but unknown hw watchpoint");
         }
+        wp->hitaddr = excp->virtual_address;
         cpu->watchpoint_hit = wp;
         break;
     }
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index df86ad387c..97bb413fdc 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -1587,6 +1587,7 @@ static bool kvm_arm_handle_debug(ARMCPU *cpu,
     {
         CPUWatchpoint *wp = find_hw_watchpoint(cs, debug_exit->far);
         if (wp) {
+            wp->hitaddr = debug_exit->far;
             cs->watchpoint_hit = wp;
             return true;
         }
diff --git a/target/i386/kvm/kvm.c b/target/i386/kvm/kvm.c
index 4963e83e41..6953d76371 100644
--- a/target/i386/kvm/kvm.c
+++ b/target/i386/kvm/kvm.c
@@ -6288,13 +6288,13 @@ static int kvm_handle_debug(X86CPU *cpu,
                     case 0x1:
                         ret = EXCP_DEBUG;
                         cs->watchpoint_hit = &hw_watchpoint;
-                        hw_watchpoint.vaddr = hw_breakpoint[n].addr;
+                        hw_watchpoint.hitaddr = hw_breakpoint[n].addr;
                         hw_watchpoint.flags = BP_MEM_WRITE;
                         break;
                     case 0x3:
                         ret = EXCP_DEBUG;
                         cs->watchpoint_hit = &hw_watchpoint;
-                        hw_watchpoint.vaddr = hw_breakpoint[n].addr;
+                        hw_watchpoint.hitaddr = hw_breakpoint[n].addr;
                         hw_watchpoint.flags = BP_MEM_ACCESS;
                         break;
                     }
diff --git a/target/ppc/kvm.c b/target/ppc/kvm.c
index d30c91ac2d..27484e468d 100644
--- a/target/ppc/kvm.c
+++ b/target/ppc/kvm.c
@@ -1593,11 +1593,11 @@ static int kvm_handle_hw_breakpoint(CPUState *cs,
                                         KVMPPC_DEBUG_WATCH_WRITE)) {
             BreakpointFlags flag = 0;
 
-            n = find_hw_watchpoint(arch_info->address,  &flag);
+            n = find_hw_watchpoint(arch_info->address, &flag);
             if (n >= 0) {
                 handle = DEBUG_RETURN_GDB;
                 cs->watchpoint_hit = &hw_watchpoint;
-                hw_watchpoint.vaddr = hw_debug_points[n].addr;
+                hw_watchpoint.hitaddr = arch_info->address;
                 hw_watchpoint.flags = flag;
             }
         }
diff --git a/target/s390x/kvm/kvm.c b/target/s390x/kvm/kvm.c
index f2917b9007..f3bde7d206 100644
--- a/target/s390x/kvm/kvm.c
+++ b/target/s390x/kvm/kvm.c
@@ -1890,7 +1890,7 @@ static int kvm_arch_handle_debug_exit(S390CPU *cpu)
     case KVM_HW_WP_WRITE:
         if (find_hw_breakpoint(arch_info->addr, -1, arch_info->type)) {
             cs->watchpoint_hit = &hw_watchpoint;
-            hw_watchpoint.vaddr = arch_info->addr;
+            hw_watchpoint.hitaddr = arch_info->addr;
             hw_watchpoint.flags = BP_MEM_WRITE;
             ret = EXCP_DEBUG;
         }
-- 
2.53.0


