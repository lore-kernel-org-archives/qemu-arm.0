Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AA2606A33A
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:54:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F6A9Ov2U
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKLT-0004Av-SL; Thu, 17 Dec 2026 17:53:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBL-00023f-5b
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:47 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBH-0004wb-Nc
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:34 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so781444a91.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543508; x=1798148308; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
 b=F6A9Ov2UUqbcxVTAsJinBE19vzBMeAj/ZIzJv/Oo3O7EiRDGoA66KliBKFqhAwsI+P
 h15s0ARwpnVQH5EAqIM2/nvfZfG8E6RBKOX21LmYTNsUfNTVF3zpxRV+CxPjme9eBfR5
 5ofT/k3r3yKeewjaRvHIRl76SaAXQl58HIly07My8GE6WaCJtfoxKVxnagdkGCe8NeHB
 JlZt3uleXLD2CWUHa9ZWmflBtXBGrQ3DD1WdcCkhnUoesairgj4NMoPCUYe/F5n7utyD
 co6d50YDlQC9G9QBZoB1L3UQBbXpfZoOm//DFdQs3zRJ7x3ARA+fdmcUKtjsTwdXqqQ4
 LaiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543508; x=1798148308;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
 b=LNWc9Y5j0/fP0oeo2GNQ3EaFgu9itAAxd39AZDuRRgEBXIYkBDNL+CD7Hs+ns4SwjJ
 jmsNRP/+U7zDfN2duhA1Y7rG/+8UknbkPSBO4meQTa2vfui2xNSC10G5bVZHn3PaGTW4
 prwfdI4aEO+ylSgCUozuICq4ZjsHeXFwmciKwNSbIivB8M/6EnQTjqOvAZf87omU3Uyz
 ZFGa77/nFph1PwSUI5VshH/7jn9kDgso1Clzw8bdRBpHuEB25cuWOy8IcctJFGC6A68s
 Eo9tTrjz4adEFNLimUYjQXYpKTR29JZgdlBkt96/eiVcyYeYqHpeLQgz52eHrqZEeO+U
 GiGw==
X-Forwarded-Encrypted: i=1;
 AL+hErE+6X2k+J9K0iuaPzYX6T5oNTIDwL4ghE0XQZZEqEI5P3LNIZfEq0vrXwwHDs4mAa2/oM5TxRMF/A==@nongnu.org
X-Gm-Message-State: AB4q+uH34DLYwy28ynX6I8DDQYroU5M4YCd2/0k3+LxQKUr2bDlMM3dN
 BEc3QgPw7dFU19d0zQeZigM6F8cZ0Cm6sn+yQ6dCvHABgvTakSE02JI0loXcNtd5MkQ=
X-Gm-Gg: AZFdTZeiY/Yl8jg66VRf8sA9DedFnj9KfC+K09oTGPuSxpcjR0DY4drdXn0kC7LdjYm
 oQHKEKwdsupM9hf61Ur5wwdcuRb2HoEydJmy0aKm4KnHkzD2Ik6yv5PnKcgDHsYaSqoaEOZqTud
 7KLzMagvNZV2J5bPmqsmeEepmLyV7IZcVh3ahbqR6RrrFu8QiGCromMlN18ISx/cG3VYW++Kc71
 YsQCBoHdAsiaREAb7UYUl28UPL0Z7eh9Pkk9FUSS1NBb5SLoFTAt5o8XvcQ5fvrQsLbHJeMBYH1
 p0ncio1Qb2sUQGkAsvcjRbtmuorMwpPT/MVO4qdmLhCezV8a0i5P01puZcEDHCwojkZd7hzEFMw
 qXiAgvKPNXzaR9WI75jJP3WsJHNVfseYo8n4CvABUBkb8sNCG+RWM6ZYiDG6c3rn9JhLZV7aCEI
 IGZ36bjh2dtcvCzo1j6lMM7qyht0y1nseJcUxIIXlQlFge4edHgc7eYiZWIANb2yRXAz4LeTu+/
 aGSeC2FMTSymIMscLN3+IxVEc7T0syvZKoyz//zG/dB/WDUd9xUFZj4+t/QH+4qeKsZdH3MtI6F
 4g/vBK/8HypI3/aQGvqGprZs1Pssykty8p7EXalxAngrjsZn4DNksLtbGcGksN2nzT+ciYN0RjY
 Z
X-Received: by 2002:a17:90b:4d09:b0:3b3:c4dd:5437 with SMTP id
 98e67ed59e1d1-3b96f55b2a7mr2603659a91.5.1797543508217; 
 Thu, 17 Dec 2026 13:38:28 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:27 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 16/24] hw/arm/virt: Embed Realm VM type with IPA address
 space
Date: Thu, 17 Dec 2026 15:37:49 -0600
Message-ID: <20261217213757.2945959-17-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pj1-x102d.google.com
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

Set the Ream VM bit in the IPA address space size when needed.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0ed6df4b9b9e..349257f53f2d 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -95,6 +95,8 @@
 #include "qemu/guest-random.h"
 #include "hw/watchdog/sbsa_gwdt.h"
 
+#include <linux/kvm.h>
+
 static GlobalProperty arm_virt_compat_defaults[] = {
     { TYPE_VIRTIO_IOMMU_PCI, "aw-bits", "48" },
 };
@@ -4058,6 +4060,7 @@ virt_machine_get_hotplug_handler(MachineState *machine, DeviceState *dev)
 static int virt_kvm_type(MachineState *ms, const char *type_str)
 {
     VirtMachineState *vms = VIRT_MACHINE(ms);
+    int vm_type = ms->cgs ? KVM_VM_TYPE_ARM_REALM : KVM_VM_TYPE_ARM_NORMAL;
     int max_vm_pa_size, requested_pa_size;
     bool fixed_ipa;
 
@@ -4087,7 +4090,11 @@ static int virt_kvm_type(MachineState *ms, const char *type_str)
      * the implicit legacy 40b IPA setting, in which case the kvm_type
      * must be 0.
      */
-    return fixed_ipa ? 0 : requested_pa_size;
+    if (fixed_ipa) {
+        return 0;
+    }
+
+    return requested_pa_size | vm_type;
 }
 
 static int virt_get_physical_address_range(MachineState *ms,
-- 
2.53.0


