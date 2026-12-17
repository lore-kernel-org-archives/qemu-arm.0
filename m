Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BD97606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uopL82Wf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKLL-0003BP-7r; Thu, 17 Dec 2026 17:52:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBB-0001vq-Qr
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:38 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB5-0002HP-NZ
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:22 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-cc4be0e5351so575268a12.0
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543491; x=1798148291; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
 b=uopL82WfiuuJxKEMKefNN2ToYRfHEpDJa0I7cSJ/6rIIWZyeAEm0dDmyf6TpoL2yFu
 630nxbPWCmuLbe5lFF3BGf7bDyez/mxGvSWXbdLTiChKizlaT4ZRr95hflfqeo2QfwSk
 Js5LfSfIWXc5O6Mv4nhlXALV1XU2ri7ln93NHcxSgAeN2Q+DEROWiGg/SlDZGSSzXNkZ
 fs7FrViFCedPUcp8J1smm9GTntrqiY4r8TnZ7Xc5FCtAvrZWFfMBmIpZASd+0RwFHJS8
 Dcy3qeawDvgIWtkSA21S4b2HzR6WuiTw6So81BsTHNShDm08xgTaGmQPL+XmAbGgSZIw
 uzJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543491; x=1798148291;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=sQYbIzhYybqZKpHEFkom106KOJMNZUoms04H7LpX2sA=;
 b=NN95MzQlsCYbj5Nei3w+rQ4ps76ciYfFbzTl3KsTDUnSQS7TMCfiqlHljJcmCqC3gp
 fcnHpB4ktHE0OTvmslwJBaDRi8EtYcvCBMr6lWM8A24uiE2GRVW/PDTeReJgdK911z3J
 RRj08Gor+CjwVDRH8kf725kJIoyHoSk2YgzggMgiVrU+j/pp2GpUiWG/MSV2eOBPbx0D
 bYhBRhqwugvDh8lbxOLGLbAY2MefN1/OvaAlDdTVSa1iTeEovIuSAb9U9a1GJWj9rZ9L
 4mTzg7z1Q6JQcdmVRC4Wgc/9KhNg2U+e9LCUnatm/n2PkZ2It8GsS23mndrQ6cKfHxKQ
 y6mg==
X-Forwarded-Encrypted: i=1;
 AL+hErHehiNKRrCQxBsq2t/D225oVq1Vy6SNmdUIVEguNhv9d9G+9CHYSA5zgk+GaO/dvzgifZJPEJ/ZgA==@nongnu.org
X-Gm-Message-State: AB4q+uG/deyuHNg5tNb0XSiIZTk31jiOZ+gWPL82tBiPcHpIzlNaz9Ga
 NIPk45zwCH2JhWXn1cslJFBrTi8z8WXBlrJi1szEwFwXvSSIW6yz8Cmcoo/2ne9LUtE=
X-Gm-Gg: AZFdTZfXWPW7aSccVDnNr72ZNNj1y3bNPbK2Qp5x3cxwxmdZaCOQvfK8czW5iEZ5Ayd
 4FxOCyjsTmRPm6aCNzNxo5+llHDXF53+yZQI8oiKhwxMitdftuy3KR9DIcBHmsf73ED/pNddDYt
 alVYHfin7BuoKrXdVwDkO8w92YzkxWmQUS29iNRBHtZhORvMfNBdKHDd4Q6wOibM2wh2klywJ2v
 u1wOSPNXXmJj7FCXinvIwoZayZEDkTQBrqAVXrNr02haEyaakc2Mt3OIYpxqtKDCGawg/A52ZR1
 6XtHcmVhPN8ODHY67FKikd6me2xvHMRHNaPhdwC035Gu+Hr4MaO7CxklVFOj/Lna9kVwOHdyY50
 RoWwzjVoNfFL/G/GXMlhIV0/rKAS2+bTeH2O1xwKgUlPgT75OqFkPzNlfj6ScwHgHa6UhlQy32X
 k/Yuuvr/oZ8hbY0Hd1RK7GP7YdsIOZnjxOw7OpkbzomaPQxW3oXJz+rIZkX3SEK5+W2exutmbfN
 EDnv/vsRf2pJtCwvFHKFRI6t8RdbQeMviIEud974vx0gmLXQNTu6/cLxs53twLWGchZPjBSOZG6
 BxroNHkPC0YqcW3xPXO/K7HRAS9lNjgxSJmxGQaTV15cdnN205Vsh5SBafxyKhAx+SchY84Ghnn
 I
X-Received: by 2002:a17:90a:1648:b0:3b9:7576:354b with SMTP id
 98e67ed59e1d1-3b975763cb2mr1713634a91.39.1797543491164; 
 Thu, 17 Dec 2026 13:38:11 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:10 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 07/24] target/arm/kvm: Use kvm_vm_check_extension() where
 necessary
Date: Thu, 17 Dec 2026 15:37:40 -0600
Message-ID: <20261217213757.2945959-8-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pg1-x52f.google.com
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


