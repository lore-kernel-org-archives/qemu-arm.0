Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF1F606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:20:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JqpUwMJc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO6j-0005uL-US; Wed, 09 Dec 2026 15:17:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5y-0005NQ-Qz
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:59 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5v-0001l9-Sw
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:58 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f02ee04378so12450625ad.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847415; x=1797452215; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
 b=JqpUwMJcqeBOrOqAz85MxbBwV4eAHs80QVXVgeJrXcm1vNhXMAkrSaDbRgzgB0vb+i
 rWOYiLqYtajRvcJD9n5dPWUpKFhFyCuLf8CyaUo8BCWEyWqw+dhGuNlcyYbQVhKdEBvi
 QCG01I0n76x8SlaLgGdxu3sdNkUMrukdHF8QC7KOqumeuO8aWNjjdSnXvAeFB2bjtpBs
 9FWXuRZyKh75z+S1KRnRZes2TiU7C5Z70cmMXaGhu1mUFVEACbyMZ9yCUWZinbjJgGby
 8RtUj6guLrTbsKvXP50fcQ0m30mx0Oj5cpx0iMyOJ60ON1eyJ+5P0YRmowiPVyfqfO1P
 nYKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847415; x=1797452215;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kH8pQhkREIU74SHtQ57ILotvinGHdRLLkwynIXqi/JI=;
 b=TC2RueNSywlaMJhaZbsytL80h3T/Ggazkv/TL3ECHmBEF2OaTsMFpw9KUpOKcsW/8v
 HL5Wqn+4D+V0CPgLpUedVXSabrVlcDPZlluo3EZEMMEmvr9NdtTtHtdLvIB1ouUzUdAJ
 fD1Q7388Bjhi8GxqACnjn7OzUrdOA5LBAIyUQIXJ4FU1HjcK+uDQmcASrtRE67CD38E/
 rBi0lwxYyCYpsoHyk2q01tKFGc0KW/lrCGXl1P/nQTKIl0e1cCLVEiGgNKnWFr52G13q
 56ayDlXZPzyGTT/9JMdHfqDKBXjrEueYe3Liiv2cH9ZK0omZ5Qt3fufMKVJ8KDaGdWj+
 Kkag==
X-Forwarded-Encrypted: i=1;
 AL+hErF5gm3OvBpqjh0SU028X49Ni7TJG4n9szEO8EmCYxzxdCN/PIOZIzJRG7hMn2owZPJ53ASPR5wGvQ==@nongnu.org
X-Gm-Message-State: AB4q+uGRXXuNe7IxBrmvqPJ+5+v2orRdX5x84DS6QAbqKTXTErDcFiND
 RmFmB7aN9uBdflfLjMdg0Ep5LKzKpXc+s37FjyHe1iLqDrsYd1TCdDLQkFBIyg99nPo=
X-Gm-Gg: AZFdTZcaPytBGb6PF1SMszPXFXgi2cwX8jzpHsfdK3b/XuNv6eAe0Hh8GFa97C356TR
 iuOsDDrKSX0ErtUr4CFVfhkB0Ux98CSvud7kR4WCuQ7NUIE7UC/VN/VLUWcUvqxBhEq8xFWnMhA
 KS+GMFwsuSJxFBCnF8sU8Y3TVDu8yGKb0ZlEani9qrPSYYSZgTdbs/m9xZMmHboRjgPlwDSu2Qo
 La6dMkkvY+JZt+9Wp8QUHw6ZkXgi8qKt5FdgwXAH+1C1+DepksrcV4rq5fDyrNd2MrvJhJ2sTdR
 8Rga/2iSWw5UrBRn1nEmHC19cad/2s2ms248L60hrf1BPMAVfpIyEVZLsfjwnk/o8oe4VDyL/c5
 2z8IICh1tnCK16hIsGKDl2hUBU51h/LTbYa7d9vs+PJxGGPK4neWlBOQ4StgcKxry7p6x7rGjUa
 NRjgvkN8PslKcQCguxmAc9TezKDSm3BhY4nzXuyorEcGq9AIA670cb+kh4ZZ1PM/CLTDpFWEtRC
 KhQUEGuMNRkFOhbtq/jR5KAL44HJiXCbhQsK68VzWa8xscZbgBPf1VfDEJJcJQXCRZJVGgS2zBP
 dJJmWX2ZP4nMYnJVyyAzPOZb2WjL7J9d49I3PzwgR+9ZyYxMlbZFOSA=
X-Received: by 2002:a17:902:f64d:b0:2e9:4175:3079 with SMTP id
 d9443c01a7336-2f42c3f95a8mr39718135ad.21.1796847414622; 
 Wed, 09 Dec 2026 12:16:54 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:54 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 17/24] hw/arm/virt: Reserve one bit of guest physical
 address for RME
Date: Wed,  9 Dec 2026 14:16:20 -0600
Message-ID: <20261209201627.358877-18-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62d.google.com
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

When RME is enabled, the upper GPA bit is used to distinguish protected
from unprotected addresses. Reserve it when setting up the guest memory
map.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/virt.c | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 349257f53f2d..9dd89f39a044 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -4062,14 +4062,24 @@ static int virt_kvm_type(MachineState *ms, const char *type_str)
     VirtMachineState *vms = VIRT_MACHINE(ms);
     int vm_type = ms->cgs ? KVM_VM_TYPE_ARM_REALM : KVM_VM_TYPE_ARM_NORMAL;
     int max_vm_pa_size, requested_pa_size;
+    int rme_reserve_bit = 0;
     bool fixed_ipa;
 
-    max_vm_pa_size = kvm_arm_get_max_vm_ipa_size(ms, &fixed_ipa);
+    if (vm_type == KVM_VM_TYPE_ARM_REALM) {
+        /*
+         * With RME, the upper GPA bit differentiates Realm from NS memory.
+         * Reserve the upper bit to ensure that highmem devices will fit.
+         */
+        rme_reserve_bit = 1;
+    }
+
+    max_vm_pa_size = kvm_arm_get_max_vm_ipa_size(ms, &fixed_ipa) -
+                     rme_reserve_bit;
 
     /* we freeze the memory map to compute the highest gpa */
     virt_set_memmap(vms, max_vm_pa_size);
 
-    requested_pa_size = 64 - clz64(vms->highest_gpa);
+    requested_pa_size = 64 - clz64(vms->highest_gpa) + rme_reserve_bit;
 
     /*
      * KVM requires the IPA size to be at least 32 bits.
@@ -4078,11 +4088,11 @@ static int virt_kvm_type(MachineState *ms, const char *type_str)
         requested_pa_size = 32;
     }
 
-    if (requested_pa_size > max_vm_pa_size) {
+    if (requested_pa_size > max_vm_pa_size + rme_reserve_bit) {
         error_report("-m and ,maxmem option values "
                      "require an IPA range (%d bits) larger than "
                      "the one supported by the host (%d bits)",
-                     requested_pa_size, max_vm_pa_size);
+                     requested_pa_size, max_vm_pa_size + rme_reserve_bit);
         return -1;
     }
     /*
-- 
2.53.0


