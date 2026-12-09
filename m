Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2562606A32A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:16:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=njvZmu0i
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO5h-0005Fm-77; Wed, 09 Dec 2026 15:16:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5c-0005EI-Mw
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:38 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5Z-0001eh-GD
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:36 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f0464dd6b6so8739085ad.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847391; x=1797452191; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
 b=njvZmu0ilWwuOYvO/Aiga/JQ1nyw2upO0UMBfc+Z3W+NSP3oQIDvoERDSvA3gezBKl
 ztk7wclgY6XJKRGc+fUy8C3XGaRzV4025E79Ik6C0CExeWplGaf+A8VEm2p68R3zZ0+a
 7AK99ukQ3ToyrMO0eW84X1526u4hyXPzjH+8FoLHKVl7zGeF7I/T1hMDfmAi0Esaxeq+
 KrOAOGJVGeiLxJe9jeA7+blmuYQTcQd1wFig4N+g2MBiS/sNnDCXitSu1tvPktcirV0u
 D08Dm0jBr1Zt80KIHHpoSPIbBl0IhWAxPVrAd3FnLu0RbTowVh7+QkcxPB+dOejXmk8H
 4geQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847391; x=1797452191;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
 b=NNhAtNPwye76AD+7IGMkIlUB7CVbX+fJ6JhQ6tW/j7oh+NuC64nNZnBSNuhOD6MBiT
 kKfmNK2CZF3PNIwCm9Ibu/uHyvdkt9TqPYDu2t2FGXxaA8vMQuEFENL5xXLtm0ZzLIqJ
 vDFpgiXfQ1uch6+odzP9QKb0xmhdSAbaCnMLe06d2wo0jOBczIi8We6cuhE7PoJFgMEv
 QfmO9WkrZav3Z/7A+gzC+b38HBS7Rsm4gsospzVDTtDSwlt4ln09+V1F8+3exCNJczad
 l6efaLql1K5k/LDjby4q4kFvr/83nxo5JxG1e+Ulf5ksGxPjou4g/2SyvlPVCeELV487
 ftBw==
X-Forwarded-Encrypted: i=1;
 AL+hErFiz6NeqfgirTvAungkjgtIfWcVk/WRc/eevcqCZfCxZjNTNBVs4a3cUtyBea6xDMewQkwnJPXPiQ==@nongnu.org
X-Gm-Message-State: AB4q+uHekhlL29nsTd6+HQOdLLoDh0HTnFATG0ngl+URp0B69yT+5put
 umFQyddLrJFH7ERJxvQkmQoj98at+CAS+iWpILmRFRObaJjhlt8HMGzQXTETh7QMGkI=
X-Gm-Gg: AZFdTZc36jSx9XGlRuXch7L1CNUbSz0R666HyuI2d4hZjdjBKnPbK7yLFred9JdLcek
 iF/oSGYDVanWeVGhWdafCbNCzMgSBR1AuaY0wyN8u6uFQMMN3B1zP6F8GWow8Bv6KfXbcuod+b3
 6cSF5zLAiLOCK1tewnbaPlC/h6JfAoXE9Ry0bG5akQYWRhDHHfMC7IGDvCJwEVGENZbj6TKiO13
 kUOG5oUCZPehMQC4M38y1gyMwJ0FoTvFMLvPBJbe0UskM+ioMRRbno1Q4/1X/4YoBDTjvCkl2hT
 GoPDop1eu/F2foRUadTJClq5lLjoAXgnN4gc/KetrSP/z0/MsreqVXUdsD89nqdQ1HaVmDLR7+1
 wLP/WqCddVV6HH8CXYSIHSFA9/5hwd3gVUKfwexeo80MM6AbGpDT26ExgvPjQmi4GdDQ+jrcqL3
 6ZxitcMCwWfbJ3t6F+cgOpyfIITVkNdDcZg5i9NN1ohrrArPshVRKXYZ8RhqPCFl+980qh1IqUt
 cTiiIHQ5MUg76TBYtKTwkMhGP1bTOo/kLXpG0R6/+Qdwf9EYc32XMjORXRvxAhRzLqf86hvQ0ES
 8+aePKb3V5DvfN5ke4fknTgR+bBlTwRTMG+q7eJZN+ttqAbF8QeBDRHla6zG41XranzcYJN/+06
 r
X-Received: by 2002:a17:902:d58d:b0:2ef:f312:b842 with SMTP id
 d9443c01a7336-2f42c58788emr37492375ad.46.1796847391473; 
 Wed, 09 Dec 2026 12:16:31 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:31 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 01/24] [NOT-FOR-MERGE] linux-headers: Add RME related
 definitions
Date: Wed,  9 Dec 2026 14:16:04 -0600
Message-ID: <20261209201627.358877-2-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x636.google.com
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

This is a temporary patch intended for testing purposes only. It provides
definitions related to supporting Realms by the QEMU-VMM.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 linux-headers/linux/kvm.h | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/linux-headers/linux/kvm.h b/linux-headers/linux/kvm.h
index 7850bd464222..686c199e2558 100644
--- a/linux-headers/linux/kvm.h
+++ b/linux-headers/linux/kvm.h
@@ -689,14 +689,19 @@ struct kvm_enable_cap {
  * address size for the VM. Bits[7-0] are reserved for the guest
  * PA size shift (i.e, log2(PA_Size)). For backward compatibility,
  * value 0 implies the default IPA size, 40bits.
+ *
+ * Bits[30-31] are reserved for the VM type
  */
 #define KVM_VM_TYPE_ARM_IPA_SIZE_MASK	0xffULL
 #define KVM_VM_TYPE_ARM_IPA_SIZE(x)		\
 	((x) & KVM_VM_TYPE_ARM_IPA_SIZE_MASK)
 
+#define KVM_VM_TYPE_ARM_NORMAL		0
+#define KVM_VM_TYPE_ARM_REALM		(1UL << 30)
 #define KVM_VM_TYPE_ARM_PROTECTED	(1UL << 31)
 #define KVM_VM_TYPE_ARM_MASK		(KVM_VM_TYPE_ARM_IPA_SIZE_MASK | \
-					 KVM_VM_TYPE_ARM_PROTECTED)
+					 KVM_VM_TYPE_ARM_PROTECTED | \
+					 KVM_VM_TYPE_ARM_REALM)
 
 /*
  * ioctls for /dev/kvm fds:
@@ -988,6 +993,7 @@ struct kvm_enable_cap {
 #define KVM_CAP_S390_HPAGE_2G 249
 #define KVM_CAP_PPC_COMPAT_CAPS 250
 #define KVM_CAP_GUEST_MEMFD_MEMORY_ATTRIBUTES 252
+#define KVM_CAP_ARM_RMI 253
 
 struct kvm_irq_routing_irqchip {
 	__u32 irqchip;
@@ -1674,4 +1680,14 @@ struct kvm_pre_fault_memory {
 	__u64 padding[5];
 };
 
+#define KVM_ARM_RMI_POPULATE	  _IOWR(KVMIO, 0xd7, struct kvm_arm_rmi_populate)
+#define KVM_ARM_RMI_POPULATE_FLAGS_MEASURE     (1 << 0)
+struct kvm_arm_rmi_populate {
+	__u64 base;
+	__u64 size;
+	__u64 source_uaddr;
+	__u32 flags;
+	__u32 reserved;
+};
+
 #endif /* __LINUX_KVM_H */
-- 
2.53.0


