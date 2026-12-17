Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 903B2606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XjUUVhvs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKKp-0008Qm-Gp; Thu, 17 Dec 2026 17:52:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB5-0001u5-1u
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:31 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAv-0001C4-JE
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:14 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-ce3f051738eso728995a12.2
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543484; x=1798148284; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
 b=XjUUVhvsP7IviqpO9MsyeJtHzef43iMoMJv08nC68uHYmmvRDNALoZGtF8uYQc1sB3
 Hej06a5mgDg02lJX7cLHKJELG2ucSvUlXYEo3Mo9ukoYjPI+ZlG/UgyjWHVkOsRpoHPB
 3SLj4rdNxP5SZGAGZ6pBShY7dplvnUW0VAn57gmeaKHlsE0lFv/bMQe88bSTAbi5GELs
 tu7y3BO6aY1fFobgAaEjSH9MdUfen2QlukNyI1rWNsIhcpJuxoVNzKsCJN8isX3euRvx
 hkieFBfOHV5k/XVTPWX50Hxfh0+fyaHR/ete90J5SXSkqPKIPq37crIz/glj+Zg0wXMF
 aO6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543484; x=1798148284;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
 b=P7sEdZfRr0Y0ee9rhnMKAxaQIgkxRKSISDf3x4YPoM1UN3srhTL7ndMichstO1R+wM
 rQThiWTr0mpZ7uDa0idUmZxwek0Kmk+Bw8zZ8AwS2xkIMrsFeL0xSaLN0uRXIxAgoQyk
 h4cETnOTkJfpR1r5WtJ4xJh12OyDIQa652yRGAypJljawp1sqayRxBa1OpNxoeSLlOkB
 P6Ebj/qBjQmVh47klKuMBuMMdSoz2gKdkNIo35godiCVBGt7gRn5XUjnUwRLk+5kWsAr
 d5cCfnZvs8nmsHS4OyYtw20suq2/gHiyO4wwQcrwnvuKqIGdOkrqLwDJ6ahozRkkr79w
 5bzw==
X-Forwarded-Encrypted: i=1;
 AL+hErHq4kWhtksrL24xPDLaYmDObG4G7ihgzfE+1eb5BYy9W0MS8qwpQEYHEsvxbTLadeovjVNrDJIUpg==@nongnu.org
X-Gm-Message-State: AB4q+uH1O3z2QEQ2Ov7/obo4SzQFiM9jzz/TkBCkrBQduZ/3Uwub4OJl
 8orZCOBXHPewdJzgV+VfVjhNLkFnSAhiOOuhRdvyqPScHazDVDd+AHqN8rIrCX8PdHA=
X-Gm-Gg: AZFdTZe9nMaCgdoR8KEE5Se5BIbZIhll/0vcfUSqJOFex7xH3UQ3AKh1U1mBCHMISXe
 +lS+lfLM3CGSM4/6RBAVdLDCD4synfr/x01I1mKfgWp833UPMVrcQ7aWdmb5w1p8b3cXkgLF8g8
 ZetZyXC6zEI/K+pouZQ7h+z/ZGdBKPfbNOTKHTlaCPWAzSjqemiwMK+0EZEK20vrd2lipUWttdW
 JypYfMe33HqmfpZn2dVb2nRPoHeeWfMLhuTH13HDui/05HOrIrt51sNu1eGdKZQUhjA6wa2Wr64
 4splJmyeHWHil0QGHaza1MRuytA2paZ/lKwcszDE5dRjnuobYJo3lwOpkrxgekDLVvsmj5kUjR/
 bCtZJqDf69gZlKLlZCuhsL7EmtiA5IJVRwUCtZPFrW+Zcbgn5RP4P4+5/hOVxfDb6vC2j3dHtXh
 Wif+9FiLy7bnAWbIl0ivdiInZiHKQmldmdev1ZLodz7Pi+7yaBp5Y8vckTGzRWvXRB4tLDDPtUA
 DvlH2oUsSaU8o9vowwOiR0T+Q/rftLaJflga6MDFc5QsnsLuJqLcGHF7vcpMY9MDDoTT8eR5pfT
 42ApdmANy57FnhDOQTbIRJfxm/2kq8iFiWaZ0mii3jdCpuQaKafk1cNKdkHkMX+OWNdp8Jlcfwi
 Q
X-Received: by 2002:a17:90b:39ab:b0:3b9:5a57:2f9b with SMTP id
 98e67ed59e1d1-3b9701f7364mr2381746a91.19.1797543484024; 
 Thu, 17 Dec 2026 13:38:04 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:03 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 03/24] target/arm/kvm-rme: Add mechanic to initialize realms
Date: Thu, 17 Dec 2026 15:37:36 -0600
Message-ID: <20261217213757.2945959-4-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pg1-x530.google.com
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

Initialise an @rme_guest object and install a handler to get notified
when the Realm is ready to start.  That way we can finish readying the
Realm once we know everything is in place.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm-rme.c | 51 ++++++++++++++++++++++++++++++++++++++++++++
 target/arm/kvm.c     | 15 +++++++++++--
 2 files changed, 64 insertions(+), 2 deletions(-)

diff --git a/target/arm/kvm-rme.c b/target/arm/kvm-rme.c
index 42e1d1e7b859..b3edfa8e0a95 100644
--- a/target/arm/kvm-rme.c
+++ b/target/arm/kvm-rme.c
@@ -13,6 +13,7 @@
 #include "kvm_arm.h"
 #include "migration/blocker.h"
 #include "qapi/error.h"
+#include "qemu/error-report.h"
 #include "qom/object_interfaces.h"
 #include "system/confidential-guest-support.h"
 #include "system/kvm.h"
@@ -29,12 +30,62 @@ OBJECT_DEFINE_SIMPLE_TYPE_WITH_INTERFACES(RmeGuest, rme_guest, RME_GUEST,
                                           CONFIDENTIAL_GUEST_SUPPORT,
                                           { TYPE_USER_CREATABLE }, { })
 
+static RmeGuest *rme_guest;
+
+static void rme_vm_state_change(void *opaque, bool running, RunState state)
+{
+    if (!running) {
+        return;
+    }
+
+    kvm_mark_guest_state_protected();
+}
+
+static int kvm_arm_rme_init(ConfidentialGuestSupport *cgs, Error **errp)
+{
+    KVMState *s = KVM_STATE(current_accel());
+    static Error *rme_mig_blocker;
+
+    if (!rme_guest) {
+        return 0;
+    }
+
+    if (!kvm_vm_check_extension(s, KVM_CAP_ARM_RMI)) {
+        error_setg(errp, "VM doesn't support Realms");
+        return -ENODEV;
+    }
+
+    error_setg(&rme_mig_blocker, "RME: migration is not implemented");
+    migrate_add_blocker(&rme_mig_blocker, &error_fatal);
+
+    /*
+     * The realm activation is done last, when the VM starts, after all images
+     * have been loaded and all vcpus finalized.
+     */
+    qemu_add_vm_change_state_handler(rme_vm_state_change, NULL);
+
+    cgs->require_guest_memfd = true;
+    cgs->ready = true;
+    return 0;
+}
+
 static void rme_guest_class_init(ObjectClass *oc, const void *data)
 {
+    ConfidentialGuestSupportClass *klass = CONFIDENTIAL_GUEST_SUPPORT_CLASS(oc);
+
+    klass->kvm_init = kvm_arm_rme_init;
 }
 
 static void rme_guest_init(Object *obj)
 {
+    ConfidentialGuestSupport *cgs = CONFIDENTIAL_GUEST_SUPPORT(obj);
+
+    if (rme_guest) {
+        error_report("a single instance of RmeGuest is supported");
+        exit(1);
+    }
+    rme_guest = RME_GUEST(obj);
+    cgs->convert_in_place = true;
 }
 
 static void rme_guest_finalize(Object *obj)
diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index df86ad387c56..04dd85ee2776 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -34,6 +34,7 @@
 #include "hw/pci/pci.h"
 #include "exec/memattrs.h"
 #include "system/address-spaces.h"
+#include "system/confidential-guest-support.h"
 #include "gdbstub/enums.h"
 #include "hw/core/boards.h"
 #include "hw/core/irq.h"
@@ -657,7 +658,8 @@ int kvm_arch_get_default_type(MachineState *ms)
 
 int kvm_arch_init(MachineState *ms, KVMState *s)
 {
-    int ret;
+    Error *local_err = NULL;
+    int ret = 0;
     /* For ARM interrupt delivery is always asynchronous,
      * whether we are using an in-kernel VGIC or not.
      */
@@ -671,6 +673,15 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
 
     cap_has_mp_state = kvm_check_extension(s, KVM_CAP_MP_STATE);
 
+    /* Initialize confidential guest (Realm) if needed */
+    if (ms->cgs) {
+        ret = confidential_guest_kvm_init(ms->cgs, &local_err);
+        if (ret < 0) {
+            error_report_err(local_err);
+            return ret;
+        }
+    }
+
     /* Check whether user space can specify guest syndrome value */
     cap_has_inject_serror_esr =
         kvm_check_extension(s, KVM_CAP_ARM_INJECT_SERROR_ESR);
@@ -721,7 +732,7 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
     hw_breakpoints = g_array_sized_new(true, true,
                                        sizeof(HWBreakpoint), max_hw_bps);
 
-    return 0;
+    return ret;
 }
 
 unsigned long kvm_arch_vcpu_id(CPUState *cpu)
-- 
2.53.0


