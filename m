Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE1E606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jYPwj1pZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO6O-0005WU-HZ; Wed, 09 Dec 2026 15:17:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5i-0005G8-Ii
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:46 -0500
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5g-0001gK-45
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:41 -0500
Received: by mail-pl1-x62b.google.com with SMTP id
 d9443c01a7336-2f037bc348dso11549765ad.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847399; x=1797452199; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
 b=jYPwj1pZe86ixcdaI4es3QG47kIvxtSo+a/Zc5IghxgToRKvAb384zvyWXUQcw8+wr
 9mfZogie4csLuK+0KNP1Z/jjaFvDLq+TTDLwieeC2jM0o8sWNEkPcV6LxvcVtavjMbMG
 m2dJx8hMZ6kZbTJtw2uN4Ikw6DECITw4sBuwn7fq9kgCwynbhlx7ugnDVOif2U/TZ1As
 YTkGt/H34v46Vwmz6wH0i//zPMcQZitB2bF3K09OITs2zd6eWvDYLG0DDlc52STXY77L
 cG27LWxR9gRYG9hpy1tZQJlosrXzA3/aI6cMShxYq1Fvix3A5zJTqzvuwvi29WNBdmQp
 dhoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847399; x=1797452199;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=e6cGpCW9ua2cMf+lJeF3kZN84gK1Yf677YZr+Kh5B/8=;
 b=yTKfEG+3xUv32hTL2dSRnGhijoMKvfJqPR6QqDzS2hiYTZJCux472ZRmYmJdjJvOxH
 yBEvpWsHXnd2ZmFNBEUZ1HTkPtiG8ZEY5DDhzVdYfBq2AHOb7q/MXXcs/e2dDKK4rr/Y
 LgFZ7alBOpSxzG9eJaPv+39XIYlrLyRWoOG3yt9E0Nc0WY3vgXn3aWJpWZoOo4jclBgO
 uByfDxz70qyoJuteylUC69ZknAV2uvRkcqtg2h4c/DJL+hZBBq2KOqVg/DWZh2J1hJB8
 nz6ZrsgbywekOUNfmyudN2WzKh/aki8ok95ZikA1dfSG1k+T0zbYr/8WUp7CUoyIcj4B
 MEWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHjFQiDAx3Vgris4XgR9HxfX38KrLTuuQSsHEzW1WRWG2dPCK2uYPHjOD55En7IFUrv4sWzElWkMg==@nongnu.org
X-Gm-Message-State: AB4q+uHTsI1PMQI2qpA2Qs/OMpJ55n9mTVr4csA4zTdrM9xYxHBA5Zra
 J6rGvVXuN/kF7vL04ocLWf45SfeBY+3bN/79S7HPOjOLvRKM/YjosR7MIZ3k2F+urL0=
X-Gm-Gg: AZFdTZdLjcjojhCSPlbiPrLl7MdcjKIaYboNATaRHVq0K+ZwOnMAUGtClAeZexPsHSM
 Kk+6A112fV+XRYtWvC2VsoyHaCbuTnK+s/AEP45F8xrsKMzE/sTFWk9cHF8gaKhCJnWnKEC7ywL
 4lsfX4cqQGBvuGyq79TNlYeGqzmJh3UsfIW1KgswpKBIRXZ18XrjLSCz9L/1QBNkh8s7x+Fgb0x
 +NE46OFaRedFLTY2cAtJzUBCHB9EAcBvoffVEo5E4ZSMI/sa1T4mAEnqf3Cp9hrdkRev6DRUKL2
 ONdtgEq+Iq844/Hf9H6kOsqXiuKE+6cu2pjMfXBIJJCLM6kqMU6DDcxQbAnht+VBQ/wjOiMgri0
 W8ESY43wEZ6pst+GD2MKHNx8HN/m07BbbFVmBtx1ZIhkwW43s8kB0j6kALMeiiKhFdHjLGHSl9p
 Xt02W7GOVs7+Op4prcoRIP0DOJFij9HG22/8qkJ15BSxdHJtH3AA+Uqg1XMf0aagX9lRU7uW929
 SGRLq+kidxJPboYbRcProh1RH2KkMvdMsp078Ntjv42FEMic96xIAuxgQ3HxWYnkvd1CYHuX5fz
 9DQX0hhpgfYp0brPwOfVzy6Kz8n14C6vlGzuhEFMsT/gGaZkf2Vbw44=
X-Received: by 2002:a17:902:da8d:b0:2dd:b795:9cb6 with SMTP id
 d9443c01a7336-2f42c42f517mr42308565ad.21.1796847398707; 
 Wed, 09 Dec 2026 12:16:38 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:38 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 06/24] target/arm/kvm: Create scratch Realm VM when
 requested
Date: Wed,  9 Dec 2026 14:16:09 -0600
Message-ID: <20261209201627.358877-7-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62b;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62b.google.com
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


