Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9A5D606A323
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BNSIs4T2
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKFt-0005kN-RL; Thu, 17 Dec 2026 17:47:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAw-0001q5-SV
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:21 -0500
Received: from mail-pf1-x42e.google.com ([2607:f8b0:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAr-0000gZ-6r
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:06 -0500
Received: by mail-pf1-x42e.google.com with SMTP id
 d2e1a72fcca58-8e647b688a3so969548b3a.0
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543481; x=1798148281; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
 b=BNSIs4T26os+lor1DnMmqzsDO6tzgv6Jbv1SDc/8cP3NZ+Lq22PJk3DFiiXNTnacg+
 sZjyYF56/1gecRzMtoLypTKRu+8XoHP37gNBBn/nKr2ZSbV3S+bfYIV3DJw6b5b143ew
 dTkXpd5fjHmqcCLnmuzPjJXmNDnHZk5w6qyE4PP+4m7B7VMNHsCtWwKbLTpLEpeJCDG9
 mChy9+ji8hWOp8NbW7nkDWf/OPQLIGUUzp9At/O3rs1E9qXrsiWZQcOFUJfReqbCwCpI
 b3lxCZ5qr/UQBXlQJy11BTzsU7EXZ+6nkQ7vNnm99WwULipTyYpu7T49WdsWJXUBte5s
 2Qog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543481; x=1798148281;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=+xgS/5jGpPMPPTrDvm4re8WWZpblsiEqi8yKxKF/m60=;
 b=SEfxnfT1x8dYGYXooJ/Mt2KmY0g7cmt9zExgFHgB536oGJ40YP38kwVmpGLIz/QlVI
 eBIOSbw3OOpK3/WPOVVwdd4zj7IcuPLSF/zmF/fz+vE67MTC5m6e1xj3sy6c0EEs7y8/
 pLtJibJ0EQmvHyMQQ4cvbMDni0p8j/9alrxCCtxrE8xpAcR2R0i0M/VZocqUYVGkFFA/
 FO3jmYtUKv9HjT4aKoxbVfPi50Y6+HmgX0ETYts9xpKWSSjq6Non5k8fBhQjX71zYY0g
 5g4OkjZ49HWWUtPhUzkJ4RUUJYTRwaOSpRaj87V859L+lGUQvA5VcFeSdE60xz+E1yWN
 rhlQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFZ+PU2YAk2vkI5+wphV2dQkb+0G9XkmyQoBB/2j9243ql8qwGMvTsD3ZoWmWMhx4yLGIeP7XHPYA==@nongnu.org
X-Gm-Message-State: AB4q+uEnxRCm2ZwQ0edlJF+RNZEbtd33WxktO6xmwcehcrF6dqUsClOb
 t7QhkllvMYHgjE2dKVnyzPFAz2Jb37I7ilnicYFtwznE3UbIe5r8HGQHVF5vy4WmQGA=
X-Gm-Gg: AZFdTZdWkqaEZ+O7pnf8O43WRjeKFNWSCx0kSj29rGE5Me8ZQqCnX5fKhR9tdN1gP8Q
 AMM63fmo53aikxzOi39GMnI73o7rZ6vWE7UQQGZN5oPfhDc6+qnk0d7uLnTcgvqkFJ+hq+9gU9x
 sg1hJLlGSY2CuweGSOYXHyxD9EA225kHUWvg6pesajq48ST59hICe5Yfkr9ihGTc2DBi6twOqAw
 SE1CzhZm7X7tPWnRkPjZ8toeNjJC7z/2pNsIjI01zFMFGsTol/VQYFnXdmzqBGpeNeLJhzVxta6
 x2JEH3VKup4SCsgos/YyTxZC+5Lk8mwpxaygCAPHxbo0M57yqplSBsaEOWqaA1FSGamwDys6gcu
 tC2/6Cow1jdrKKUCJg/GHQcVcp0AmMCU0d6bHlt5bA6RjOvJk3MP9O988LHS+LExjclRjDYu2nT
 t2psRR4f6vUMuJyWTRszh0kWeapt8aDuEKAOadZlwocc6uJchWyPgANumGFy3iOCAIUtgdv1cSm
 V1OwRr9ESZqR0hVFyTeDb2ZsV5z7IG6hCFSvxh47qqWoA/TmywNBS0rp1X+R84HiWLZVaTa4OSr
 UNUSabw16eAm+y+jAw3n7C8Pc8aSwK1LZH4YDnQuKoOP+Pvhpb+KjuGk4xlIpA4qthymhl5nRWD
 1
X-Received: by 2002:a17:90b:2f07:b0:3a0:e568:ed63 with SMTP id
 98e67ed59e1d1-3b9700071a7mr1563323a91.8.1797543480940; 
 Thu, 17 Dec 2026 13:38:00 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.37.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:00 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 01/24] [NOT-FOR-MERGE] linux-headers: Add RME related
 definitions
Date: Thu, 17 Dec 2026 15:37:34 -0600
Message-ID: <20261217213757.2945959-2-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::42e;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x42e.google.com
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


