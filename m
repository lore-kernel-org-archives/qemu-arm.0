Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB624606A32E
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:17:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vroYThOf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO5s-0005In-3M; Wed, 09 Dec 2026 15:16:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5e-0005ET-IP
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:39 -0500
Received: from mail-pl1-x635.google.com ([2607:f8b0:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5c-0001f3-7a
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:37 -0500
Received: by mail-pl1-x635.google.com with SMTP id
 d9443c01a7336-2f04ad2c46dso9442915ad.2
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847394; x=1797452194; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
 b=vroYThOf4TyETOYt2nzBTKLf7ZtImu87VbJPeSKqdXS6MM2MWAKky9JNWvVcSN3Meq
 mRE1egaEAMw/fmsgN70Jvj9zJ/aV3yRPEq2SnT8NffA9XXXYyh+orL5jWIHRo0v6EdAE
 rItYuEfJaDB62k88Zqhqe0d76z+siosjOQRq24LpsGItrAY5nO/ULM6on+29VbOG28Wd
 OeWHOXuxA/+aY9OwhvGNXIRZtW+xkCetgA/DqAZiK31EQlBSXXhUZi9qbW1mNsgt/U7G
 1T+KOGfWW6wm+RNJq3VhB7BU4Th8Mc0Kiio+3pXIhUu1UOGhONYYTnjCbtT2tRZOZqcy
 vQwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847394; x=1797452194;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=APq0rgpfgD0cfK5j1kfRyGHVlYdjJtePZaGLkcs8ieg=;
 b=Yiaqy8xnzuXMamWWJhI6YJ10hRKhDxks1uB9KeqAR2a3t4Y/yyiHpS495pXh7nqQnK
 zb2I5FfQrME5+Fh3lFxVOi0Kl51G5IxKtH/mxU82UJLHbAwRdI/ow8CASZnOV/buIDsj
 qvFRawlMu6HFPZ7UzFNmN3t2X6CtdAZ/RCYodcI8e5rp//G5i4/dHXzi+rMNQ5piN98Q
 7dfe/LIeqOU7uxB9V+mSQq3dxT95HlKgpYyehNlOtIenCoZOLPnR6yFkre95Gm9WBvC3
 3Qp1g6qBgtdcgbhWaFzrqKYg/YQgPxFZvepQgv0u1F6c/uouRvcFJ2IwVuljBANiKnCG
 PO/g==
X-Forwarded-Encrypted: i=1;
 AL+hErGuPjIHGlpKZm29gvHvmBazq7pLTj5Qv0ITgfkPB3hRaylDtN0It8ezGj5wP8oSXE7ejKdWh3x5Cg==@nongnu.org
X-Gm-Message-State: AB4q+uG6rvDaBjXfmYnH7OfC/o0/D0sjcL0KE9gFPRceTSt2oPr9MVwi
 fXx90VPKGUmWy38l4KaDWb6sRoULkGMuJVUtM4r8g7wSHfvF3DYvvaDiz79IJbYkUPg=
X-Gm-Gg: AZFdTZd03nyvBMh66/zDuPV81Hu+OwMHF5Qe5RLI51qXV70AvHpVzW0BDXibYsYZSrW
 0nW3X7tvk0LW00DuyGFmUhHfIYIoxRmwY6FBzmQtP14/npMod3Nb/7GPYIXuT4bFGz9qBOEpzfB
 mLsPP01ZY/czzJo3Jg+Pe0S2zLTq1r84cC250+rV+fKJxZB21EC3yB9OhMrQQTMeilVJdsND/ma
 jab8jVKn2PI5VYCSWN7oWNbjqGrn2v2wOxHTXmq0Cf8jfcWe9nk7Plva8Otu/Me/jdF6cXU4475
 0Nz6c/u8y9wFUme6wW3yC84AO01TzwooSqAwCHVdrBVKPBv92p1UD1IDgKHi4eQc0+2xbQJWzpX
 Bv55IbxlUQRs7guNS4fImyrmX7FYCY2nhQ4F0M/7HsllsrXrQFka7CxZhXUC/alsl9KfcRLbbnY
 yRTHk7SNbJ5JG7+sJ98EjqxTdmd8B67JyGg7wUl9H9tYvi3gMkRn0iBialiW2k5ZAPNBGlF9NGr
 fgTuBeB/BDaiz7EMoZlNr2unsUsxnrX3p4dOmti2Xn05+WqXmaaq33FFbyZmEoqMtkDxQVX4Aqe
 IM/pb47uNzvLJBg+k5Ujw0viTaJIdmxAWQXcO+fwlwoNBtNSYvjTodU=
X-Received: by 2002:a17:903:144b:b0:2ed:948:b68 with SMTP id
 d9443c01a7336-2f42c421e84mr38528135ad.9.1796847394274; 
 Wed, 09 Dec 2026 12:16:34 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:33 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 03/24] target/arm/kvm-rme: Add mechanic to initialize realms
Date: Wed,  9 Dec 2026 14:16:06 -0600
Message-ID: <20261209201627.358877-4-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::635;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x635.google.com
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


