Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E67606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nr4oB3Bf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKGF-00008M-0B; Thu, 17 Dec 2026 17:47:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB5-0001u4-1I
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:31 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAz-0001dP-Eq
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:18 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8e1602a5d15so565619b3a.2
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543487; x=1798148287; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=QabwaZ3QztE12fUnRQUDmJLjH3Q7qN4pzyHF5b0I4hg=;
 b=nr4oB3Bfv52oY5qLRrgMynUxs1jJl4RQa32PeUW4mgDM4LjH5tZzeZ/FqY8fnBYkFX
 q1zpSCpqJCy9aJZhq/TuoPISSXcIT14SpxF3pkcjK1zMOgFZSKxec128Yx1oULcGBz5F
 Sd4iRtOXms0h2WwS/jzvpwJKj+YpSUcBrhTT0kd5aS7GLgFfbOJzGyGD5wgIfFPXmzPg
 Npqtww9lr0BU966MhJY2AR+EphoJzJiX7a06yh5J/e4cIiUbsfNWnh5nDFjPFd9FE9sG
 5iqfYXqFn7md/X7mSD1ePbLYHDPDsFHsthER3wpXb3IGP6yW4yKvj5IoUovV+nOIu9sM
 6zLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543487; x=1798148287;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=QabwaZ3QztE12fUnRQUDmJLjH3Q7qN4pzyHF5b0I4hg=;
 b=zYkjaeJlhBtr2qiAGNrXQm5BXZ0kxS37ICjL9YbWeN40cg3VN+t5sbXCkOe3WbzMP7
 LEvtQHDZwQ/OUout5P7GJ4A2YoAeAtnZP+1Tvd6IO81+mrOUvv7DmlQCsSn45QXrVgQ9
 Lc1T9T63Vh9ymI0AGzEUcIW+3q4PsvmrFgsTKhPH56O3V7fCol+8iF9niIseHWH7HVEf
 +YDEyK60XWpgjdtRRREBLMCRjlKuGYsf7m/1FhoA4VnouJgnJA0yxCgdXeGCw/3qVtvH
 gg+VTkiRDmGMVdzJ28LlHD2fy5lZJ1zdgOk0aryrF7CZxE8ownuawvPcy0cPWHZqCNhq
 A7ig==
X-Forwarded-Encrypted: i=1;
 AL+hErFUR/NMvLyC6Bs2EPm4Pfk8hIz8Zn87cx7KUfk71x5td+01TtLF/DTE+TLnVhTmEKF+rKyFspz3mA==@nongnu.org
X-Gm-Message-State: AB4q+uFVlFTaUwVFthsDe5CbpiMze7VPYPEeu0tKDfqQieeAhuV/EVu9
 qYolULTpWjJBHtCPwEr2FXVKb4zmD+Lp0ib502VccSp8m1Zcn93pDjnfe1OVLh+pmXQ=
X-Gm-Gg: AZFdTZflVp7cxTfyz2RpkLraeWgvg8W9r+qB4LmJbkRcfvffRrYpUzO88aRxmP90dRE
 aY4HWr/tOd8OtkjZ7EFWb9IOl13DQu4oYlHUV36udBa6AJtW7NuyDy5cpoH90c5gBYF5kNvTXNM
 zPCfKOh0EnmYpoOLwgU48rnfl2aKa3BufbLCewt6ckkU2+0nPFXEuPSCQEmBnlXYXwTJK0qahOj
 syWtnM3sRHbvXkD+xrDpsqKGnXe4Xli7wRGpHm641PIe1U6hRFibJZnS6KMFUWMX/KEp4F74Cnc
 iXJSDYNLuLDEy4N5WECkYmVe9uwuiZ8d/uP+GJvhynk4Tc+su/BhbtWcLVfUwIAfpIM3+6dly+D
 QUBtCNEx6Y3DhrDNSf3Pzg8vNgs9RqpnEZK+VC0cxt9NF9pL2rdxJY1Wh07141zvoVeTql0bZlu
 EnKa2o5wD45RmCj0Rjo6KJyEooqIHbI5IrJ6ndgwgU1nZ+nORSGmC/ItziB2ZQTAL48GQX8KJ85
 RLAPC8DkvOS2GUNhgBSaq/oc/FBJG3nCJ8z2hBg6tknEIRm/fEGdeE5Kg0al1T2gK1GMwg3cF7z
 SLPmhdeLX7eQqR6dJeIlOXa5iaRbunliZSuYTrxgWl67d0APbXib+Dplb5IAd0WY2rzySKuGKc1
 mqjw8e2zBNZ0zrigmUBWHzw==
X-Received: by 2002:a17:90b:4a4a:b0:3b3:7759:d2da with SMTP id
 98e67ed59e1d1-3b96fe84820mr2456234a91.5.1797543487199; 
 Thu, 17 Dec 2026 13:38:07 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:06 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 05/24] target/arm/kvm-rme: Initialize vCPU
Date: Thu, 17 Dec 2026 15:37:38 -0600
Message-ID: <20261217213757.2945959-6-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x42d.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

The target code calls kvm_arm_vcpu_init() to mark the vCPU as part of a
Realm. For a Realm vCPU, only x0-x7 can be set at runtime. Before boot,
the PC can also be set, and is ignored at runtime. KVM also accepts a
few system register changes during initial configuration, as returned by
KVM_GET_REG_LIST.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 52 ++++++++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 5f40b665cb7d..941951a9bc05 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -2257,6 +2257,29 @@ static int kvm_arch_put_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
+static int kvm_arm_rme_put_core_regs(CPUState *cs, Error **errp)
+{
+    int i, ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+    CPUARMState *env = &cpu->env;
+
+    /* The RME ABI only allows us to set 8 GPRs and the PC */
+    for (i = 0; i < 8; i++) {
+        ret = kvm_set_one_reg(cs, AARCH64_CORE_REG(regs.regs[i]),
+                              &env->xregs[i]);
+        if (ret) {
+            return ret;
+        }
+    }
+
+    ret = kvm_set_one_reg(cs, AARCH64_CORE_REG(regs.pc), &env->pc);
+    if (ret) {
+        return ret;
+    }
+
+    return 0;
+}
+
 static int kvm_arm_put_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
@@ -2368,7 +2391,11 @@ int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
     int ret;
     ARMCPU *cpu = ARM_CPU(cs);
 
-    ret = kvm_arm_put_core_regs(cs, errp);
+    if (MACHINE(qdev_get_machine())->cgs) {
+        ret = kvm_arm_rme_put_core_regs(cs, errp);
+    } else {
+        ret = kvm_arm_put_core_regs(cs, errp);
+    }
     if (ret) {
         return ret;
     }
@@ -2455,6 +2482,23 @@ static int kvm_arch_get_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
+static int kvm_arm_rme_get_core_regs(CPUState *cs, Error **errp)
+{
+    int i, ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+    CPUARMState *env = &cpu->env;
+
+    for (i = 0; i < 8; i++) {
+        ret = kvm_get_one_reg(cs, AARCH64_CORE_REG(regs.regs[i]),
+                              &env->xregs[i]);
+        if (ret) {
+            return ret;
+        }
+    }
+
+    return 0;
+}
+
 static int kvm_arm_get_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
@@ -2566,7 +2610,11 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     int ret;
     ARMCPU *cpu = ARM_CPU(cs);
 
-    ret = kvm_arm_get_core_regs(cs, errp);
+    if (MACHINE(qdev_get_machine())->cgs) {
+        ret = kvm_arm_rme_get_core_regs(cs, errp);
+    } else {
+        ret = kvm_arm_get_core_regs(cs, errp);
+    }
     if (ret) {
         return ret;
     }
-- 
2.53.0


