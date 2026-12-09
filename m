Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF405606A339
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SKGMIvQ0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO6K-0005U3-2J; Wed, 09 Dec 2026 15:17:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5s-0005Il-4N
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:52 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5p-0001il-GF
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:51 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f05bc71e01so8188905ad.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847408; x=1797452208; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qffBcw2XnFNxd/1mYXvqBIjMdDc+fw6jbgfRGioxHxs=;
 b=SKGMIvQ0T5xTiIfCcSBXGazRx8er/20vitDd+XrnyH3cmHSMMS1jYgzMg3Vf4nzwL8
 pWjau5T/n8gcomtNXWW5yt+3LgrvOiDSNBSCmS4mhnu1l2+u9sLyuln+/Zx9aA+gQ1Ja
 fAbv8tJtHQFehexugjGSjeifaYqy64QYm62RllcHNh7oMOi5vsiG5A4wyl/4DE547War
 x2anaS/ketQOpOVEG1OaRnglfctrVhfj0QtmkSGF71hMvDgMeVrOeWsY5RNc0HJmsXSK
 DMvAl6+L70hN0orrMElCt5oKHjoLahifC0LHZTWA5Wr4UhwzZm9aA3tyEhTqeoTZVFll
 PSYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847408; x=1797452208;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qffBcw2XnFNxd/1mYXvqBIjMdDc+fw6jbgfRGioxHxs=;
 b=HP34YFUQQYSOOr/cphSR6j4GVhlZhitABpVD8v9zSFUoG2Y1bvEKeYdkWJmQEWb1O8
 SvqR9t1xDVx7u/ksZ42vNMC8ZLQb8dt0RdKPFc61SLVYuE7+2qRsuqAGK8EDxLUjtgaN
 qcvnMRXyaVjzMK715afOip6vTW4x9i+PGizKWCLsoG7i/Tth5n5Ikf8PfYCWt8ovAMjQ
 ENFhhGfMWdcg3DlxckTanPiRuJeH58jwXjo6o7L1Kzx4eR2h5i1tDt8JOk4QIXfNAHiy
 2fzVCAWbzRlyZYw5GUQ5HNkSQXtaVtHzWIBOctxfko5FhS9TIdh18a4a1tIx1+hx4d4R
 q5qw==
X-Forwarded-Encrypted: i=1;
 AL+hErGdssJuO2ni6U5M5ila6zWaFLI2+CodqX5SnkTvFo1f8RMHimd3H4BYAt1vGzqU0Dg/9zIPN/v3vQ==@nongnu.org
X-Gm-Message-State: AB4q+uFA68M1/JnxvUj6U34OXYGMmWANvpVdtgmj1/MDDLx+1LzCgPnE
 UpAQQGs/gTVzjFsvgO+f3FfhA/U2ao+lgCvlL5WIsx/Oh5iQZzruYzamGoxS2ZYydYI=
X-Gm-Gg: AZFdTZeJ9rU+/Hb+4wb8ihr545XvFo0407C6q4XNMK2TU62dxg32GbhCyTncHueP7mG
 BN4aAijt9UEd8/kxrAczFIgPh9R2SvlmUdojxy4hiV3srSZQGc0OxBVB4QPeRM+CRFU7clJRrRe
 NRn2ubvYUVdl9iecJ1VJ3ZhTNwRvUJ0abOA5Q4swMZbP+s15JLm1k4KrY8BBBmY4mjcdVYCr/nv
 DsJ8dfX4J2kEgekDhDg799Y9EdW0N1AjiO2BY4otw5WrLsJwj2LZJ6dIlzyUi3B5Tp56H449J6v
 NOoij+hpLYdS/2Qs7wNhXh+2c6AHTdQEywe1+PAkCbInKEM/swvg3dsoMXaiwusN7guPZQn505R
 snLAs3RerNi3P6s+DIBzayWlyQNlLqAIvpjxngw9y+mBhd62mCGwe6/mU9h2Wk0Bdw1XwCya0zO
 8oDSRRJrHsMEvZZocAMr0bzLNU9gwS67VoAH0yOr+J4+zyqK+5MdSxhBCZKVMoGA38tEXVrwxks
 8E8iv+no1fT1hZfd9wbmGMDY+7XET0VPKK1jPfispntzg2fjyR0qTzGmgvkQbakEnYSxP5J1es0
 Y+F5k6dHb4IvKqe1pt/K0Es9JZIYytuPzm6r5uB89ywYZeNXfvd5RedF
X-Received: by 2002:a17:902:e551:b0:2f0:4a4f:635 with SMTP id
 d9443c01a7336-2f42c599efamr42305645ad.49.1796847407544; 
 Wed, 09 Dec 2026 12:16:47 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:47 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 12/24] target/arm/cpu: Set number of PMU counters in KVM
Date: Wed,  9 Dec 2026 14:16:15 -0600
Message-ID: <20261209201627.358877-13-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62f;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62f.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Add a "num-pmu-counters" CPU parameter to configure the number of
counters that KVM presents to the guest. This is needed for Realm VMs,
whose parameters include the number of PMU counters and influence the
Realm Initial Measurement.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/arm-qmp-cmds.c |  2 +-
 target/arm/cpu.h          |  3 +++
 target/arm/cpu64.c        | 41 +++++++++++++++++++++++++++++++++++++++
 target/arm/kvm.c          | 34 ++++++++++++++++++++++++++++++++
 4 files changed, 79 insertions(+), 1 deletion(-)

diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
index 1c2f31db0d30..635ac2168b58 100644
--- a/target/arm/arm-qmp-cmds.c
+++ b/target/arm/arm-qmp-cmds.c
@@ -77,7 +77,7 @@ static const char *cpu_model_advertised_features[] = {
     "sve1408", "sve1536", "sve1664", "sve1792", "sve1920", "sve2048",
     "kvm-no-adjvtime", "kvm-steal-time",
     "pauth", "pauth-impdef", "pauth-qarma3", "pauth-qarma5",
-    "num-breakpoints", "num-watchpoints",
+    "num-breakpoints", "num-watchpoints", "num-pmu-counters",
     NULL
 };
 
diff --git a/target/arm/cpu.h b/target/arm/cpu.h
index dfabcfc5eda1..f36a9678a8cb 100644
--- a/target/arm/cpu.h
+++ b/target/arm/cpu.h
@@ -1207,6 +1207,7 @@ struct ArchCPU {
     /* Override the default configuration, only for RME vCPUs */
     uint8_t num_bps;
     uint8_t num_wps;
+    int8_t num_pmu_ctrs;
 };
 
 typedef struct ARMCPUInfo {
@@ -2166,6 +2167,8 @@ FIELD(MFAR, FPA, 12, 40)
 FIELD(MFAR, NSE, 62, 1)
 FIELD(MFAR, NS, 63, 1)
 
+FIELD(PMCR, N, 11, 5)
+
 /* If adding a feature bit which corresponds to a Linux ELF
  * HWCAP bit, remember to update the feature-bit-to-hwcap
  * mapping in linux-user/elfload.c:get_elf_hwcap().
diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
index a34de3d2947c..42383cb22431 100644
--- a/target/arm/cpu64.c
+++ b/target/arm/cpu64.c
@@ -764,12 +764,53 @@ static void arm_cpu_set_num_bps(Object *obj, Visitor *v, const char *name,
     cpu->num_bps = val;
 }
 
+static void arm_cpu_get_num_pmu_ctrs(Object *obj, Visitor *v, const char *name,
+                                     void *opaque, Error **errp)
+{
+    uint8_t val;
+    ARMCPU *cpu = ARM_CPU(obj);
+
+    if (cpu->num_pmu_ctrs == -1) {
+        val = FIELD_EX64(cpu->isar.reset_pmcr_el0, PMCR, N);
+    } else {
+        val = cpu->num_pmu_ctrs;
+    }
+
+    visit_type_uint8(v, name, &val, errp);
+}
+
+static void arm_cpu_set_num_pmu_ctrs(Object *obj, Visitor *v, const char *name,
+                                     void *opaque, Error **errp)
+{
+    uint8_t val;
+    ARMCPU *cpu = ARM_CPU(obj);
+    uint8_t max_ctrs = FIELD_EX64(cpu->isar.reset_pmcr_el0, PMCR, N);
+
+    if (!visit_type_uint8(v, name, &val, errp)) {
+        return;
+    }
+
+    if (val > max_ctrs) {
+        error_setg(errp, "invalid number of PMU counters");
+        return;
+    }
+
+    cpu->num_pmu_ctrs = val;
+}
+
 static void aarch64_add_kvm_writable_properties(Object *obj)
 {
+    ARMCPU *cpu = ARM_CPU(obj);
+
     object_property_add(obj, "num-breakpoints", "uint8", &uint8_type_info,
                         arm_cpu_get_num_bps, arm_cpu_set_num_bps, NULL, NULL);
     object_property_add(obj, "num-watchpoints", "uint8", &uint8_type_info,
                         arm_cpu_get_num_wps, arm_cpu_set_num_wps, NULL, NULL);
+
+    cpu->num_pmu_ctrs = -1;
+    object_property_add(obj, "num-pmu-counters", "uint8", &uint8_type_info,
+                        arm_cpu_get_num_pmu_ctrs, arm_cpu_set_num_pmu_ctrs,
+                        NULL, NULL);
 }
 #endif /* CONFIG_KVM */
 
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index c8a821d7fab6..572d0e294b1c 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -1025,9 +1025,43 @@ static void kvm_arm_configure_aa64dfr0(ARMCPU *cpu)
     }
 }
 
+#define KVM_REG_ARM_PMCR_EL0            ARM64_SYS_REG(3, 3, 9, 12, 0)
+
+static void kvm_arm_configure_pmcr(ARMCPU *cpu)
+{
+    int ret;
+    uint64_t val, newval;
+    CPUState *cs = CPU(cpu);
+
+    if (cpu->num_pmu_ctrs == -1) {
+        return;
+    }
+
+    newval = FIELD_DP64(cpu->isar.reset_pmcr_el0, PMCR, N, cpu->num_pmu_ctrs);
+    ret = kvm_set_one_reg(cs, KVM_REG_ARM_PMCR_EL0, &newval);
+    if (ret) {
+        error_report("Failed to set KVM_REG_ARM_PMCR_EL0");
+        return;
+    }
+
+    /*
+     * Check if the write succeeded, since older versions of KVM ignore it.
+     */
+    ret = kvm_get_one_reg(cs, KVM_REG_ARM_PMCR_EL0, &val);
+    if (ret) {
+        error_report("Failed to get KVM_REG_ARM_PMCR_EL0");
+        return;
+    }
+
+    if (val != newval) {
+        error_report("Failed to update KVM_REG_ARM_PMCR_EL0");
+    }
+}
+
 static void kvm_arm_configure_vcpu_regs(ARMCPU *cpu)
 {
     kvm_arm_configure_aa64dfr0(cpu);
+    kvm_arm_configure_pmcr(cpu);
 }
 
 /**
-- 
2.53.0


