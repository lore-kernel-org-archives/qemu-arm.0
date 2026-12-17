Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B1ED606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GudBDSRz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKKr-0000aX-BH; Thu, 17 Dec 2026 17:52:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBB-0001vn-PZ
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:36 -0500
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB5-0001PI-Kt
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:21 -0500
Received: by mail-pj1-x102a.google.com with SMTP id
 98e67ed59e1d1-3b59bcb3301so938387a91.0
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543486; x=1798148286; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
 b=GudBDSRzlJjgzWV64tkGyeZqMVk2SFHXaItC0yL0oMe2yMtSDYNsPoUzYVpnlAa1+v
 xxcfKdIjYIX35/O87f9128971bzGPaoiZrGGQ9OHBADWOzN0IH/BvFqBy14CcImjo66r
 wuYO4f2t3wb5RFXWS7l4hNpoGge5SsRIzUHnqZqcCxtRkB8CIAVW/3KTWkKww2AcQ8ic
 O9ZN0TOT+EKmm5PXCsLEOres1Gx/CiPDLF9PRsInxRppqf8Iuomn0C/HMW8RMEhE1KBj
 41eYx5enKLq34qdgxkax5Aomb5RPHckDXgPp5D8asJ/MLM0bSR7mdK7kyr71Mw/rM4Dr
 rHMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543486; x=1798148286;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=R6shKTPJO2OMKOtP1Scv42yaR7N4lg4logstoB5OC0Q=;
 b=Tzz6p6tuMJ9xxDnD7vXoQMsVULubfU4Okh3ZgShqKrNyZj6qr5hA4RuMha7iZO6iiF
 S6JKuy+1icdKVKzxnLqHHM/0ZmJsAwsvrUum2oobVAZPuqFpTCoh7ybk4p+4n2YtmA+V
 xiV9nHMn4mF7UWBDNthZ4YC7UWFVy4oE1aNUQqhhA/VsZWb1Qe0+4cwfy1zGjMvD8dh7
 OaAn/E3z0tC3Q4KnmEo12WffTespUzhdNATSUxO3qDr8HxczreV1439uqM3/26Ckd6c9
 67AAXMZ34HsbuyaV8ZQM0I6tbwIDEXhpa37aKkgmJvmb42NAM4DupHl/kolx1fygiLPC
 K6+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF5+HZZ+8DvBjP2sIQFRZIX8L1teI1cRb7SKmu9dG+uG80KDKoY8BG+ThC5bj9rcYLxeXnCWIfHhQ==@nongnu.org
X-Gm-Message-State: AB4q+uFiky3tsyZmwexkEr79ZPhBScOL7xSSKg6N7NL4VL87cyjYXAQL
 Dc32D0AQReNHgye213hz8ZOkteVMJEEAsKTaQ0ZEm1lgyBl5P/KIqVj3LmeHkbWv6Ko=
X-Gm-Gg: AZFdTZd4VBfrgIL/9AsFEgw1gNZ3fvy5WZn7k3AMAo4nImfqmhyjlTDtD622krHedrf
 8xH3TRfKWpReMG9iXceQaRD81MCvTUikT1h4dtvP8UGzBe0f8qhjakGYJoFtq0T/bqOd+X6x93E
 0ggr3sajpwruck5IlO3CKkE48cQS2RoGjsZzmhYvEls9pk1LA/ZdUYVmz2qV0pH1M5H+nMBcvvc
 7RpjFVYtYRE1PNaORBiGA8d0aFP965VAxvfI1h2qO5OL1798GNqWMdYNqLTN1l5FdlbvEZkMUaM
 k80+u7xzQSwA0ye8kO90RJARUF3sOi08B7tGN/SKgVj8cBX9XhFsi8noRAXDKDuVcM6SjDgB0ml
 UmVuNtZ9qdXXOF5rOHPIJh1Snh0HaAJZgupE1BGkYrUHSK/aoCjwSkN6ad+74kcN8EAKw+b7MgU
 tmLncOLbfg6IOFaOSifOZIIo1RQdBZTydFjetkZnhxVthnuw0d9U6G7T4aH5axkg/25RSmVeVBN
 CtPsomJp9jSSe5qQkERUr1ttEHb9bRmKAzSv1Rd0zuDpodoLh+9MUjRGbMLmOSL0iLuXnP7n84X
 2+tXmY8Ty0XQ9LqV3bwh9sZbKxYkYtslKlo9NhMtzsuss8VxcL1GSpXpxCO+vhaCte4tpHnANIw
 K
X-Received: by 2002:a17:90b:3952:b0:3b4:fcba:8c50 with SMTP id
 98e67ed59e1d1-3b97013dd72mr1566255a91.23.1797543485603; 
 Thu, 17 Dec 2026 13:38:05 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:05 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 04/24] target/arm/kvm: Split kvm_arch_get/put_registers
Date: Thu, 17 Dec 2026 15:37:37 -0600
Message-ID: <20261217213757.2945959-5-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102a;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pj1-x102a.google.com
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

For a Realm, KVM is much more restrictive on the registers a VMM can
initialize.  To prepare for Realm VM initialization, split the get/put
register functions for a non-secure VM in their own function.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 30 ++++++++++++++++++++++++++++--
 1 file changed, 28 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 04dd85ee2776..5f40b665cb7d 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -2257,7 +2257,7 @@ static int kvm_arch_put_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
-int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
+static int kvm_arm_put_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
     uint32_t fpr;
@@ -2360,6 +2360,19 @@ int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
         return ret;
     }
 
+    return 0;
+}
+
+int kvm_arch_put_registers(CPUState *cs, KvmPutState level, Error **errp)
+{
+    int ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+
+    ret = kvm_arm_put_core_regs(cs, errp);
+    if (ret) {
+        return ret;
+    }
+
     write_cpustate_to_list(cpu, true);
 
     if (!write_list_to_kvmstate(cpu, level)) {
@@ -2442,7 +2455,7 @@ static int kvm_arch_get_sve(CPUState *cs, uint32_t vq, bool have_ffr)
     return 0;
 }
 
-int kvm_arch_get_registers(CPUState *cs, Error **errp)
+static int kvm_arm_get_core_regs(CPUState *cs, Error **errp)
 {
     uint64_t val;
     unsigned int el;
@@ -2545,6 +2558,19 @@ int kvm_arch_get_registers(CPUState *cs, Error **errp)
     }
     vfp_set_fpcr(env, fpr);
 
+    return 0;
+}
+
+int kvm_arch_get_registers(CPUState *cs, Error **errp)
+{
+    int ret;
+    ARMCPU *cpu = ARM_CPU(cs);
+
+    ret = kvm_arm_get_core_regs(cs, errp);
+    if (ret) {
+        return ret;
+    }
+
     ret = kvm_get_vcpu_events(cpu);
     if (ret) {
         return ret;
-- 
2.53.0


