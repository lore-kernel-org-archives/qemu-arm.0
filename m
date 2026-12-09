Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5509606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:19:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xit5Gtdv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO6j-0005sb-83; Wed, 09 Dec 2026 15:17:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5w-0005Lc-83
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:56 -0500
Received: from mail-pl1-x62f.google.com ([2607:f8b0:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5u-0001kU-Jp
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:55 -0500
Received: by mail-pl1-x62f.google.com with SMTP id
 d9443c01a7336-2f03eeda984so8547565ad.2
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847413; x=1797452213; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
 b=xit5GtdvapxML1qUeDsd+saIJ3lZyAgszyfVLZwpuzkQ0h1LDwKObqehyn8tYvrKKP
 P5EMxvYr0OaTEFbhUjEuHbhguviQFoSW7U1qM8UyBzSpo/ErUFMzpoqqaf4BeiF9rsg7
 T9tiAKz+qBd1nJYvqKGIfO+02nADoDY3rjXKxzEo0TshB3W5o2MpNYclyo0HvcU1J+zt
 aP4ldl5u/pYn2b366zjZCvtNB6/dernLYLycavLjt0mI0CWxU2pmgh7tC/G73YRjFk95
 HjPb3qtkLiZPsCjNBgM2bUL7E5EfcLFM/K19mlPyecojBD+A8Lm2x04r7hywmW9X4D4t
 DPpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847413; x=1797452213;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Gfp51PLlf67b5A5in6MUJzCYhyc5cgtldNZyxdvH6Ec=;
 b=zC05na5oTgDUmTs+gxsICal9qott1ZGZGN4rNz82Lb6M92mn8yyDhZ7lCmwS3WE0I+
 wOyP0wDSavphU+o+IOIQhzRrlvrGZtNLXJMLSeDXW9QgdNOwmZfAvEYOodpAWl9a3ep9
 1QvU9WPQoOAvtnVqiT0UpV7Wp1I5JAjeP1OgeLwKHEm4kCwnCFFETzZnXvr6q9r5JNUZ
 LZfUo9rOQPH5b+YJF8lBAcg6OnTzw7i/vR9JTaHZgYms+XIjfBwHw7me5yY1ZfluaBRA
 dfDEV+3s0RdadgfUNBSi8Tex01S1qFCmQyz6a6B03+j9SwL0nhFZ74fOXzWIWr2B36uO
 ySgA==
X-Forwarded-Encrypted: i=1;
 AL+hErHjS65HsHFohHc998TxCqnc56LsRWo2xDJki8Co3Uz+4TsWmf8vX2BFXt/O9D3xHu7HQVMETUEbxg==@nongnu.org
X-Gm-Message-State: AB4q+uHxJ1TmQzTTM70XF71KzCNJDS4SJ/4o8XuSHsnAgXu7JxNgILKo
 GmMqT1KeppjyhjZmvwCmrELJjhSx+3pntzX2I+hMcYAkE/j+02GvWggODX1iVGJN0xjQOMeUPpc
 TnsqI
X-Gm-Gg: AZFdTZdrRUGMUXH9IFwl3PwB+dr7UidFb2NZHBRcHnevZ1QvfComQdQdS0A4xBxBdRT
 MovdL4heN3ykRs716ReSrrFzzuHnqKOkv0fgfTUxvQXlirGGcycUmXLvj8BZxOyMjbpoyLjTLzt
 NAOpDCi/8DFwEJE+tD8Akht5evMYRauMyeu5jumfD10QW+iljr4RNaDjQZVwurm76qr+bNBZl11
 TW6RH6xhV3c5jZwPGUDg3AmA4TSQmFsM5uEN3gbybrycJhhUEtzcT/6mlRd7w6dl/r6Fxz3WRDm
 4kSx0JlF8nLEz2VKWUpYHxuO8oGuMoomGKQxSmkhWlg0fR5Phic1zxw+cA0zSmXA/zWsYaTk8zb
 s5UwFt0gICXH2vBJFIyJlnh73G8RZVOZo16NYcMWfjX3mFWjej/+ZJEt/sfK1wR755uMxnMvZER
 9rHt89VmDc6myZLgV+j8yP7hamZNZOM/BUmf8nGu5jXF3hs7V8NTjm1NgGGHjDNhwdL4hH9gQRP
 UDADuJgm8M+0KsiGVOGsAQ7G9EyQooU/zDkayVrjGxF+SQxZzfEz9NbRw4PcOgAF4ncvALyU4Fn
 7JIwLmQ1i9yOslVQVAdteZs+5jHi+TTKIiTqjDT9fYriXPf3XuewkEW2
X-Received: by 2002:a17:903:1b04:b0:2e8:7686:4d46 with SMTP id
 d9443c01a7336-2f42c53535emr40932125ad.34.1796847413339; 
 Wed, 09 Dec 2026 12:16:53 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:52 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 16/24] hw/arm/virt: Embed Realm VM type with IPA address
 space
Date: Wed,  9 Dec 2026 14:16:19 -0600
Message-ID: <20261209201627.358877-17-mathieu.poirier@linaro.org>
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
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


