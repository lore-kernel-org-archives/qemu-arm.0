Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAA0606A323
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iQ91erk0
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKKk-0007Ir-CG; Thu, 17 Dec 2026 17:52:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB7-0001uj-U5
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:34 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB5-0001vC-KN
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:21 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-ce1b586179dso16324a12.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543489; x=1798148289; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
 b=iQ91erk0qbfV3D/1XF9wvImfxEU1PROxlmhk5sD3MFbqacF0g16ZdLn/vwNMxT/1r0
 R42XV9H+t38KVtV9ocEQxwTWfCGB9X9esz9Bj/cVQTSfIng0VMRavhytSCAodq5zYfJt
 SZA9/fghy0ze0nR9YXLxOVds5oLVP5mIOU3jW+5KDf6NQg6IodhI7aU2uNB4xU1oS20I
 UAKSPldvjpn0sAwubIEEStQX0BSP2Ueo7dx0qpy8BOCyDPDTP/T3ltECknLuAZxFJt+V
 /q4Ik2mhqa3zX7wXAKfrj1xoisMa9djjOtvQw6N+tR0F7wIv8H837Dd9Is0wo5M7LrpE
 w70Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543489; x=1798148289;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
 b=tweS96UpW6tjJfLZBAMEnAAkfSKKGygRRF2r28QFarR8orGfzhbX5WD/QTpXQ/yDpQ
 e06ufN7SBvNs4eIIsSeUpU/SXwsqkFLb8RCqI4zIN1frW+KnqjQjYZbTKhQo3mfvtyaq
 YYJ0OzP5s/HysdP/8okDRL1CrFNbH5L2TwsiB7u8o3XGgxulgwq7SMTuDH837op+HdRF
 gOMDXxFThfESQMrTYzTMNllGYp193liE2WarXbFV20aiv7x8/7qSjMOEKM0VHffgtACM
 RjeVwZqsUXOL6jG1ehT46piJ2sxn7WrezLDBEnDdGTK8QXQ0c4kaP8oaM6hJxRTeJSIG
 kETA==
X-Forwarded-Encrypted: i=1;
 AL+hErE7DLmXvRRULVurH5KBxKKD1334L9kym4YKT9UxFle+m2CGw3l30Q7LzsSKrkEgG83YsXn6P+9ujQ==@nongnu.org
X-Gm-Message-State: AB4q+uFXcjYoPQgsxjPC5dBjgfPAs59RYRNuCkfgCiH00xL/ItJCM7gj
 MCs8/buvkwVmbdwBZU5c3k6OeJaxPTTqrEskYZSkMfzjVbr0avppq4WyVwfPzJKVS7I=
X-Gm-Gg: AZFdTZeLsiJMuRAJlMpyHvEoZyA09QZA+csv3HIllV68eAf3fxASQifBDT4dT2FLLaS
 Ab88w2LbFw4DnxhQW0Mbbrf17DVoOIabHJ+UtkmEWrJC6qcSEyADBRt2SdpR5ABbjqpCxq0ULzy
 MY4s8CRm8zhyjQ6Fgtdc3kjovF8KpfhAkQWFik4fuPPRdHVyLHmdFytVe1isVKU54XyOaAFonyA
 86KtTibXo7hF5PInPs6ET96OgyJRV2/b6jyo5Iair6lCbbCnfnX89Q1x8pPKkRM+o1fyzDEuKFB
 iQOVvuoydtPu4cu3xBTdTFXxJQSXtD9qyngLEd4Rlfm/HmfJHWBuiWT2gcLkz/APJwmgRbclAgo
 uKD+MZ4WjTi8zI6pjNluw/0VvXFoJ5tgxWhRhXrB7PMfQ34uon4DC0PXoLHTlSI4PcJEGC8ve8n
 nZ/PPkO3k2W8FcU/nXHv4N+gFzAuFZlyHXEwyCdedsN+GZTUp8d+oxLelF6VWSjOFUrJ1m5Ll74
 CTv7Ig2iBTlNTIulorHF3fhco1MQI5+iTDdUHeeBRbqqrcnPDcjtCsgUBxfCEcEOewvQVbM6PzI
 czQ0nyjCatV3d7f3oTylkd5UTs+OEphCijr51ikHvBgJwtVMdtI6QDL8+l2HyqOyj6QIyj6mhXG
 +
X-Received: by 2002:a17:90a:e70c:b0:3b1:bd6d:fcc2 with SMTP id
 98e67ed59e1d1-3b9701ad360mr1683957a91.40.1797543488982; 
 Thu, 17 Dec 2026 13:38:08 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:08 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 06/24] target/arm/kvm: Create scratch Realm VM when
 requested
Date: Thu, 17 Dec 2026 15:37:39 -0600
Message-ID: <20261217213757.2945959-7-mathieu.poirier@linaro.org>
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

When a Realm is requested, create a scratch Realm VM by setting bit 30
of the argument given to the KVM_CREATE_VM ioctl().  Bit 7-0 are reserved
for the guest PA size.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index 941951a9bc05..63a3e78efd53 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -110,6 +110,8 @@ bool kvm_arm_create_scratch_host_vcpu(int *fdarray,
                                       struct kvm_vcpu_init *init, Error **errp)
 {
     int ret = 0, kvmfd = -1, vmfd = -1, cpufd = -1;
+    MachineState *ms = MACHINE(qdev_get_machine());
+    int vm_type = ms->cgs ? KVM_VM_TYPE_ARM_REALM : KVM_VM_TYPE_ARM_NORMAL;
     int max_vm_pa_size;
 
     kvmfd = qemu_open_old("/dev/kvm", O_RDWR);
@@ -122,7 +124,7 @@ bool kvm_arm_create_scratch_host_vcpu(int *fdarray,
         max_vm_pa_size = 0;
     }
     do {
-        vmfd = ioctl(kvmfd, KVM_CREATE_VM, max_vm_pa_size);
+        vmfd = ioctl(kvmfd, KVM_CREATE_VM, max_vm_pa_size | vm_type);
     } while (vmfd == -1 && errno == EINTR);
     if (vmfd < 0) {
         error_setg_errno(errp, errno, "Failed to create the scratch VM");
-- 
2.53.0


