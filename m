Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D08C606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TJoxT2TO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO5v-0005L9-3b; Wed, 09 Dec 2026 15:16:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5j-0005GD-MB
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:46 -0500
Received: from mail-pl1-x633.google.com ([2607:f8b0:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5h-0001gl-6x
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:43 -0500
Received: by mail-pl1-x633.google.com with SMTP id
 d9443c01a7336-2f04b676219so9497555ad.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847400; x=1797452200; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
 b=TJoxT2TO7BxwEVT0ZaIlZlAwswofknyr69GrOjthxMJwGYY2DuSv0nLe6sQOimWwH5
 8P5ax+3SDo/QDEMOFhovKEdrNDRzeyqU0K4l2/hQzBe+KwJtfvDS+vOk/GyBuQsStYZF
 jbRuUZ8M4P1o6XvQKjZThnJZCxcCNqOemqOSK+zsYRE4nXGzesqVs+45qN0kC8OAi2TM
 0vY+1DfJG9Y4AcgH9baStTR6yM9UPYptpmfQ8xEAmyj1L69efeVlVtohZIH3lsscWJlp
 sP4WLA1FRWSSiLUsKARaD9kawCwyz5JGpwpE9GyrqKXKVzmVNMuO6ijUF0okqYZuhpEN
 dcVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847400; x=1797452200;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
 b=pJX6rqrSjSatESIXw4gh7Zt+J94I0Pduhuaoz2YfEIPgL0vrPVP1lbC+tFxaYH24HO
 VQex7QNPQlsl5b8OyUbOQJ1NZht5z/TJ//7oYSP4fZSdpZBWXQ+mBUN//eUjFbXr6/8Z
 ctrR6fgwepVQEaBpg9ml2P84xPNpfovWNXRyvyKG+8vCSGmOv6NRGpXV2xuRR2cXIdLW
 I4u+7e6jQitDsB1LTIbN6ft29WXRwoMtKhuNrgY2N/npUl1e6gDILk5z5SILmVhYt0rp
 wXjjwyN4DfH9s5WRoumy0WC7E9vIr1esUc0CTl9kc6iJntgbgmLS4ovbH83KaJmWM952
 GD4Q==
X-Forwarded-Encrypted: i=1;
 AL+hErG/uo0G9jkzSH02y5IhdlCk/kTQw+27b7v5jFsmJ2dRHkA3sOWWq81KlL6tB6khPxugzmLeg7OGVA==@nongnu.org
X-Gm-Message-State: AB4q+uHAZUW41dcqpMy/5OpmYLqa9wGbaKTPSaQR096dQWvOYpQJPJJD
 5oZx4plF7YXMpfMsYCuhBJ+m/gnCiuPC2zxrexgvVfpzw4t/p3LLV1Azl6s00lRyY3I=
X-Gm-Gg: AZFdTZc9oK0Trz7KZEAAaL1A+0NfxxDljbsBroKHa+j3hjb35rltviZeE9xQPMFdLzw
 VpfulYrFH2DLXyZZ0Xa+MC2/lCZa28nBO6m1ESV4aSle5ksvY73D/wiZ3CpxN/7arn6W2+Dj/cY
 Uw6Xw0RXX3bnrvQSzbMnd4UBm96myQtL5tgBZcm35e9o6qhEyP8Z9TQIZf0BgviSDzE/yivsVxl
 Jf59/bFB8ziuNFPB8eF5M171D/lszKHNK/MQPoS/YnPnDJQjNxOOIf96SZr9koQ5ym1hPb1ZZKl
 rlh1n6uTODG5l0h4rUo8ZHalFn7URTWPleuF7JVF/Io0mB8+sSZOc/OMAyP5zuPyzZqatjFqL2o
 2usq2q8AF/oEhY5JJrF+xaKGZHDtbvczQt8TAVw4GegLqwP+JOqTQXLs/RnKvscDkYGxcdk0Ye2
 ftGEaoBcHsHEqS1wmrCqzFPe2ETloSy2VZpgBJnZJijCRe1DDqAqpAHcL0UbUjnRlMJnrBKYrW4
 R6pHxvHN02k9tdz39BxsNAHnaT9t2PT+rBO3Bou3mmCDjWI8/QLpJ10HSinM/GjXobgzeEFXsz2
 QeBY88BXbuuU2CN+CrjBXHvkgXCMTxnD9H2m+vUWt2gsN8i3T9hzDRprVzVH8A9+0KlPmCdoFaq
 T
X-Received: by 2002:a17:903:4b07:b0:2ed:38c0:3328 with SMTP id
 d9443c01a7336-2f42c5725fdmr34504325ad.28.1796847399898; 
 Wed, 09 Dec 2026 12:16:39 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:39 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 07/24] target/arm/kvm: Use kvm_vm_check_extension() where
 necessary
Date: Wed,  9 Dec 2026 14:16:10 -0600
Message-ID: <20261209201627.358877-8-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::633;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x633.google.com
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

The Arm KVM code can return different values from KVM_CHECK_EXTENSION
depending on the VM type. Use kvm_vm_check_extension() where necessary
to ensure we get the right response from KVM.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 63a3e78efd53..dc1004785cb0 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -384,7 +384,7 @@ static void kvm_arm_get_host_cpu_features(ARMHostCPUFeatures *ahcf, Error **errp
                              1 << KVM_ARM_VCPU_PTRAUTH_GENERIC);
     }
 
-    if (kvm_check_extension(kvm_state, KVM_CAP_ARM_PMU_V3)) {
+    if (kvm_vm_check_extension(kvm_state, KVM_CAP_ARM_PMU_V3)) {
         init.features[0] |= 1 << KVM_ARM_VCPU_PMU_V3;
         pmu_supported = true;
         features |= 1ULL << ARM_FEATURE_PMU;
@@ -695,7 +695,7 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
         return -EINVAL;
     }
 
-    if (kvm_check_extension(s, KVM_CAP_ARM_NISV_TO_USER)) {
+    if (kvm_vm_check_extension(s, KVM_CAP_ARM_NISV_TO_USER)) {
         if (kvm_vm_enable_cap(s, KVM_CAP_ARM_NISV_TO_USER, 0)) {
             error_report("Failed to enable KVM_CAP_ARM_NISV_TO_USER cap");
         } else {
@@ -726,11 +726,11 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
         }
     }
 
-    max_hw_wps = kvm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_WPS);
+    max_hw_wps = kvm_vm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_WPS);
     hw_watchpoints = g_array_sized_new(true, true,
                                        sizeof(HWWatchpoint), max_hw_wps);
 
-    max_hw_bps = kvm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_BPS);
+    max_hw_bps = kvm_vm_check_extension(s, KVM_CAP_GUEST_DEBUG_HW_BPS);
     hw_breakpoints = g_array_sized_new(true, true,
                                        sizeof(HWBreakpoint), max_hw_bps);
 
@@ -1978,7 +1978,7 @@ void kvm_arm_pvtime_init(ARMCPU *cpu, uint64_t ipa)
 
 void kvm_arm_steal_time_finalize(ARMCPU *cpu, Error **errp)
 {
-    bool has_steal_time = kvm_check_extension(kvm_state, KVM_CAP_STEAL_TIME);
+    bool has_steal_time = kvm_vm_check_extension(kvm_state, KVM_CAP_STEAL_TIME);
 
     if (cpu->kvm_steal_time == ON_OFF_AUTO_AUTO) {
         if (!has_steal_time || !arm_feature(&cpu->env, ARM_FEATURE_AARCH64)) {
-- 
2.53.0


