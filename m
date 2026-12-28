Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CBF6606A31F
	for <qemu-arm@archiver.kernel.org>; Mon, 28 Dec 2026 12:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PU/iwbak
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xi9uT-0005wb-B8; Mon, 28 Dec 2026 07:33:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <haseebashraf091@gmail.com>)
 id 1xi9uQ-0005w2-PV
 for qemu-arm@nongnu.org; Mon, 28 Dec 2026 07:33:02 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <haseebashraf091@gmail.com>)
 id 1xi9uO-0007dt-HM
 for qemu-arm@nongnu.org; Mon, 28 Dec 2026 07:33:02 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bf34cbec06so5387555e9.1
 for <qemu-arm@nongnu.org>; Mon, 28 Dec 2026 04:32:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798461178; x=1799065978; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dsw8gCfcGjtwNvrVCiU3O2yyitX5YbjbzJBJoI1eigk=;
 b=PU/iwbakiQQj0Np3/vV3y/gRJc09L52yuMNWRblrAhAhqE6o1v2m6Kccx2xxMENa11
 L44/xSgXld3Z2eDKcnS7BGvQAUdKN6ahjKG+AnX2j92j56QEHT09pOFB3JIq+CtgXug8
 ElkJH5eSrhPgxJY0iEfsBUVljtMnElEk0Xeid8w3CN39vMQ080/ySwKbZUGNd+HOE6jy
 tqlLRgTsD+uqdWRmmEpoCOtL4iseJYioOaNSRmxfpkR/Wvjx5K4fBfAH+xjioaqIMgK1
 iF4j95IazyAAR4uIKBsgo5EBBIAvIEwJAE9d5QHYEChsVsiwE4H2iD3zCJuTHbEp63IZ
 vFNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798461178; x=1799065978;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dsw8gCfcGjtwNvrVCiU3O2yyitX5YbjbzJBJoI1eigk=;
 b=Bf1ivCs0zB1zqCQrWqQTxJ5knuV1LKSkyHZRr+gEmorJaRabqo4toNMDLl6sWoGB9u
 KIg9DuFAe7KxeNNvterwokiPARBrcK3tA3/g1MqmJ2mJc6kH+bINS1HQdlskj5idcO5V
 4qbyqGFkaUM7NW+xupr7K8SWIhbnuosZixmdUKFZgzJYW57xkFmRZQUE48Qa+p/VZyei
 bfj5Yv55AXt/fEo9lh7CH1PUiR2ThvZgTJoK5OJqqTyaQH1Pvg9BKNMvaLkeOg9zLSRf
 CkMDYFU/EE3qkMgFGALgs44fypRXW9mCIoo+G/0565cwHwFfKDyvlDvuPqwfCkQ8zP5/
 Lr9w==
X-Forwarded-Encrypted: i=1;
 AL+hErFtNq/08j9DERxhrFhhLNiGRC1hVOpXMiLkcuGnaW11O6mcv70ddf9L2hDIX+aYTBpGLxjsnUqE9Q==@nongnu.org
X-Gm-Message-State: AB4q+uH0Zb1WaSTqQUi8oVaiNi+xLbFEAhqJBAxSGE+yoaNdKAFPLTsH
 gmziZvb7rOWMmJ2iV2C1nO/V6PF1p7kvbA/SotFiRY99E21ZPy8t2jot
X-Gm-Gg: AZFdTZdqxMvtvUXW17VTjywhELwpA3mV34z/gblpai0E4BH/tLSGeR1hfqgCXgTqFLK
 6a2MyMjE8AwFruRcu6EDYMTx5iPeCxl20tRaOoY5HhFzYkREx++YwjSt8Dyr7bhq6JtvZP3ZIV/
 Zr4ugTa/MkzAcLU8JP2k+7Ypgm0hN2bq7fH99Ds6XHtpC3e0NINyKDURU/+4t1d+ibE53jWengk
 KFITzDmz1/r3qjJMvaaQVte2AnrFDpXP6tbiLZl4DU8tEU9qiGO+flaLFdpwfcQHezOlj4/iO0a
 xi4NRgiTn7Rzo9HTuqdq/x0icc9PW4uJ4j11p/r3HMbZ/9+Nw7Q3IbIUOPuBHwWLwBxBspg8TyZ
 d+8fpROyaNsCSL+lUrOCY3J2PR4j4w7b3Xr+e1oU4Qj0RXfn/VaQkD/Gh/Kq5GY80Td/8BS3g+Q
 74F59Nyfp09+ecsmz7rNsZ6++XrkPjK6arHyrM6y/6dtVgJzTRhE7PsL8THVPOPRKC+PbrBpj3K
 i/0FZqwuASOVZKnO+ZItzn/5e8DeFqdjmMTukutEQ/XQiRu/aYB+oXOC0BFGLb0h4sB8MVNzWd5
 dR+VC0XeF8Ne0owX5RVqBk7QH5vZv5TY5t0wEPIqOUfS0XMsUavRJ+UTR8Wp6WHtKc2vRAqFsMP
 Vjae0LY5pBZqoW07/+WhB1pv4m95+Gcniofrc
X-Received: by 2002:a05:600c:3d90:b0:4bf:3937:aa3 with SMTP id
 5b1f17b1804b1-4bf39370cc4mr24430135e9.13.1798461178420; 
 Mon, 28 Dec 2026 04:32:58 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([223.123.13.2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf2bab3baesm299542675e9.9.2026.12.28.04.32.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 04:32:57 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Peter Maydell <peter.maydell@linaro.org>,
	qemu-arm@nongnu.org
Cc: Haseeb Ashraf <haseeb.ashraf@siemens.com>,
 Eric Auger <eric.auger@redhat.com>, Marc Zyngier <maz@kernel.org>,
 Mohamed Mediouni <mohamed@unpredictable.fr>,
 Khushit Shah <khushit.shah@nutanix.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>,
 Volodymyr Babchuk <Volodymyr_Babchuk@epam.com>, qemu-devel@nongnu.org,
 kvm@vger.kernel.org
Subject: [PATCH v4 2/3] hw/arm/virt: Add a vhe option
Date: Mon, 28 Dec 2026 17:32:42 +0500
Message-ID: <20261228123243.560011-3-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261228123243.560011-1-haseebashraf091@gmail.com>
References: <20261228123243.560011-1-haseebashraf091@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=haseebashraf091@gmail.com; helo=mail-wm1-x32c.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Haseeb Ashraf <haseeb.ashraf@siemens.com>

Add a tristate vhe machine option, next to virtualization, and pass
it to the CPUs.  vhe=off gives a guest hypervisor an nVHE-only EL2
(for instance Xen under KVM), vhe=on requires FEAT_VHE, and the
default vhe=auto keeps the current behaviour, so no compat property
is needed.  Setting on or off without virtualization=on is rejected.

The EL2 mode is a property of the virtual machine for HVF, which has
to know it before the vCPUs are created, so it is a machine option
like virtualization rather than a user-visible CPU property.

Signed-off-by: Haseeb Ashraf <haseeb.ashraf@siemens.com>
---
v4:
 - The machine option is now a tristate, default auto (Mohamed).
 - Document that auto does not detect what the guest needs.
 - on/off without virtualization=on is rejected instead of ignored.
 - Accelerator checks moved to the CPU (previous patch).

 docs/system/arm/virt.rst | 21 +++++++++++++++++++
 hw/arm/virt.c            | 44 ++++++++++++++++++++++++++++++++++++++++
 include/hw/arm/virt.h    |  1 +
 3 files changed, 66 insertions(+)

diff --git a/docs/system/arm/virt.rst b/docs/system/arm/virt.rst
index 5f6dd1797862..c3672dd729f1 100644
--- a/docs/system/arm/virt.rst
+++ b/docs/system/arm/virt.rst
@@ -116,6 +116,27 @@ virtualization
   Set ``on``/``off`` to enable/disable emulating a guest CPU which implements the
   Arm Virtualization Extensions. The default is ``off``.
 
+vhe
+  Select whether a guest hypervisor can use the Arm Virtualization Host
+  Extensions (``FEAT_VHE``) when ``virtualization`` is ``on``. Valid values are:
+
+  ``auto``
+    Use whatever EL2 the CPU model and accelerator provide by default. This is
+    the default. QEMU does not detect which mode the guest hypervisor needs:
+
+    - with KVM, EL2 is VHE-only, so guest hypervisors which only support nVHE,
+      such as Xen, do not boot; use ``vhe=off`` for them
+    - with TCG, it depends on the CPU model; with ``-cpu max`` the guest can
+      use either mode
+    - with HVF, EL2 is currently nVHE-only
+  ``off``
+    Hide ``FEAT_VHE`` so that EL2 is nVHE-only (``HCR_EL2.E2H`` is RES0). With
+    KVM this requires a host kernel which supports ``KVM_CAP_ARM_EL2_E2H0``.
+    Requires ``virtualization`` to be ``on``.
+  ``on``
+    Require ``FEAT_VHE``, and fail if the CPU model or accelerator does not
+    provide it. Requires ``virtualization`` to be ``on``.
+
 mte
   Set ``on``/``off`` to enable/disable emulating a guest CPU which implements the
   Arm Memory Tagging Extensions. The default is ``off``.
diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328cd..0a159f4d59c0 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -3025,6 +3025,12 @@ static void machvirt_init(MachineState *machine)
         exit(1);
     }
 
+    if (vms->vhe != ON_OFF_AUTO_AUTO && !vms->virt) {
+        error_report("mach-virt: vhe=%s requires virtualization=on",
+                     OnOffAuto_str(vms->vhe));
+        exit(1);
+    }
+
     if (vms->mte && hvf_enabled()) {
         error_report("mach-virt: %s does not support providing "
                      "MTE to the guest CPU",
@@ -3069,6 +3075,16 @@ static void machvirt_init(MachineState *machine)
             object_property_set_bool(cpuobj, "has_el2", false, NULL);
         }
 
+        if (vms->vhe != ON_OFF_AUTO_AUTO) {
+            if (!object_property_find(cpuobj, "x-vhe")) {
+                error_report("mach-virt: CPU type %s does not support vhe=%s",
+                             machine->cpu_type, OnOffAuto_str(vms->vhe));
+                exit(1);
+            }
+            object_property_set_str(cpuobj, "x-vhe", OnOffAuto_str(vms->vhe),
+                                    &error_abort);
+        }
+
         if (vmc->no_kvm_steal_time &&
             object_property_find(cpuobj, "kvm-steal-time")) {
             object_property_set_bool(cpuobj, "kvm-steal-time", false, NULL);
@@ -3592,6 +3608,20 @@ static void virt_set_acpi(Object *obj, int value, Error **errp)
     vms->acpi = value;
 }
 
+static int virt_get_vhe(Object *obj, Error **errp)
+{
+    VirtMachineState *vms = VIRT_MACHINE(obj);
+
+    return vms->vhe;
+}
+
+static void virt_set_vhe(Object *obj, int value, Error **errp)
+{
+    VirtMachineState *vms = VIRT_MACHINE(obj);
+
+    vms->vhe = value;
+}
+
 static bool virt_get_ras(Object *obj, Error **errp)
 {
     VirtMachineState *vms = VIRT_MACHINE(obj);
@@ -4235,6 +4265,17 @@ static void virt_machine_class_init(ObjectClass *oc, const void *data)
                                           "guest CPU which implements the ARM "
                                           "Virtualization Extensions");
 
+    object_class_property_add_enum(oc, "vhe", "OnOffAuto",
+                                   &OnOffAuto_type_info, virt_get_vhe,
+                                   virt_set_vhe);
+    object_class_property_set_description(oc, "vhe",
+                                          "Set on/off to require/hide the "
+                                          "ARM Virtualization Host Extensions "
+                                          "for a guest hypervisor (requires "
+                                          "virtualization=on), or auto for the "
+                                          "CPU model and accelerator default "
+                                          "(the guest is not checked)");
+
     object_class_property_add_bool(oc, "highmem", virt_get_highmem,
                                    virt_set_highmem);
     object_class_property_set_description(oc, "highmem",
@@ -4375,6 +4416,9 @@ static void virt_instance_init(Object *obj)
     /* EL2 is also disabled by default, for similar reasons */
     vms->virt = false;
 
+    /* Keep the VHE default of the CPU model and accelerator */
+    vms->vhe = ON_OFF_AUTO_AUTO;
+
     /* High memory is enabled by default */
     vms->highmem = true;
     vms->highmem_compact = !vmc->no_highmem_compact;
diff --git a/include/hw/arm/virt.h b/include/hw/arm/virt.h
index 22e66d1a113c..e8c0d9ec2194 100644
--- a/include/hw/arm/virt.h
+++ b/include/hw/arm/virt.h
@@ -174,6 +174,7 @@ struct VirtMachineState {
     bool highmem_redists;
     bool tcg_its;
     bool virt;
+    OnOffAuto vhe;
     bool ras;
     bool mte;
     bool dtb_randomness;
-- 
2.47.3


