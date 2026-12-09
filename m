Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F226606A323
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rU9dhPiN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO5o-0005Gr-7d; Wed, 09 Dec 2026 15:16:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5c-0005EF-K9
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:38 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5Z-0001eY-9F
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:35 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f045b921caso9041195ad.3
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847390; x=1797452190; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=L3WpY6pPPdLHN1lwuiXEt54qpt4myQUqiOH0lHnBY/Q=;
 b=rU9dhPiNe7IM6kuxeDiYzoDSPW6wdXjdQT3AjOkjS43ztBPwRNqykIJE8v+P/DltKV
 nKHyDFLoKRqaSOI4EJmgWJB+cl1zZSM/uRzN93+nxc26tscL8wV6KgF+RoZuGXL+M8U4
 hkvYlgNVBa5OAIcP3qEBd9cmbyCYxw1tMlJyTYDVX4EYQdIp4NwWIC+baXG2Uqe5zK+A
 3uZrCUL9NXRwOiU8j2YK523M8xIw7li+IuX2E/OI4VcUMVxp1z9QTkw4fKLJPZRHaWcQ
 OecSO6HXrTuKllH1/2ZMWTVcnxl1rdRkywM12FS5DOhCfTLOEuyuSL2zvZCVyHxth5w1
 OS2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847390; x=1797452190;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=L3WpY6pPPdLHN1lwuiXEt54qpt4myQUqiOH0lHnBY/Q=;
 b=yYm4zp1bfdnsbo0YpFpwBrAREZBGlFgUQAO47oUXij2b04UXtjkP1A5+aVJPzYKc+4
 vBX1Ul8/KfwQnhKjehQFpm7+gn5dGOXL/Ihdte0Wq35tIRwNzjeL4TVrit7foT/aAYDm
 nFNrhXwiYTVFOHEFHNTjmfWKEJr3xEPDeBEK+L+RUG7LYI9c6prXr/qV3083Wu2IgnGs
 a6PXufe01gVecZ3N9xj4kLb1RzVnv3uJTj9VPCR0LnshUPz70LRXkQeKYAOVw3t/c965
 Bvw/XFtLUUbbvO3UEurGaaMV6gokbogF9zVmbX0sQkmDH6REtSaDTEriKjvxDGbuDjYi
 SKkA==
X-Forwarded-Encrypted: i=1;
 AL+hErGjkYrgS0RuFr/MC4dIuH4DFvUOp1oH4y75K1WAQU+O0W+1ti5iP3sQXh8yHM5kVD02IrD7tfNSPg==@nongnu.org
X-Gm-Message-State: AB4q+uFuUwaD/1NfbjzP6PQgRTqQlOTClnGAnghLWPgxhKdahgvy2Boo
 GwiOBWvxtxR61UfEB07h0QtYo2vn1zjRloEjsrxIRupahTQAMQWzeY3BYmt/6xXuBrc=
X-Gm-Gg: AZFdTZdV0g1trClV7dWLuTL91JPmpgJBXei/jPglYnGv6537YGdiBZ1GY+g7wZDCMmH
 jjUrf9qsVxztt4IJ8HUh6X7iqXIF7J12T2BVm5CufoHIQxCXx999ML+R64UYJfjVo7s+Cxsp/Zg
 JEIPXm2I6Bjh7ydGpMv8iplPvnan4W7DGsINROGvXL56Whs/kYGR+wagxuIIdRfXkbpy+YiFDGg
 Hy1cRZS8cjRZq7UL03WUMqYkKxyrd1CBPrsrDON4PlCMIk/AxXBR5d2zUBY440ReOu8RMufZjDq
 gQTarUpQYZAbuXBVQbtUEPAb86sx47tuNGyQQyw1TAerJdKd0g7qnTNzkmovjQx4MyZ7LJuxwH4
 HbR235i2rDT/NpJRuPYGFvpRrF529cFon74vd/IaVRjw/KAGXcvRD4S1Yb/+OJUFn0rCRzS79ZJ
 rd69yiPHoPmP5+tUhk0cdtLSmYFYmPCHGbfSSHZjpYWDbAQH/ajvfBv1P0/mbOKWpmQwyHcnq44
 XAK9NYVS+y5bsaLtadHtt373vsGje6zDtSR6ejjX5fpT+dt2qNMOyr3OSWqmN95T+Z+J6qDjtKb
 Cdp8b4WTDyF8I8CdY9lpe7xRkYxL2BI6/Pb/QBlCA5rU+83dsOp5Ocw=
X-Received: by 2002:a17:902:fc43:b0:2ef:dd60:39c0 with SMTP id
 d9443c01a7336-2f42c559133mr40992725ad.9.1796847389861; 
 Wed, 09 Dec 2026 12:16:29 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:29 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 00/24] Add Realm support to QEMU-VMM
Date: Wed,  9 Dec 2026 14:16:03 -0600
Message-ID: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62d.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patchset provides minimal functionality to start a Realm VM
from an Arm RME capable host using the following command line:

qemu-system-aarch64 \
 -M confidential-guest-support=rme0,memory-backend=ram0 \
 -object rme-guest,id=rme0 \
 -object memory-backend-memfd,id=ram0,size=1G,share=on \
 -cpu host -M virt -enable-kvm -M gic-version=3,its=on -nodefaults ..

It is a refactoring of Jean-Philippe Brucker's initial work dating from a while
back.  It is based on Steven Price's latest work [1] and the integration branch
that comes with it.  It is also compatible with Michael Roth's third revision of
his work on guest-memfd convert-in-place [2], rebased to QEMU master.

It was tested on the QEMU SBSA machine.

For convenience a repository is hosted here [3], along with the TF-A [4],
RMM [5] and kernel [6].  Instructions to compile and run the entire stack are
here [7].

Of all the issues raised by Gavin in this post [8], only the last one, i.e (5),
has yet to be addressed.  The other ones have either been fixed or commented on.

[1]. https://lore.kernel.org/kvm/axLnQQFSSNMOM03U@FCCLS0092175.localdomain/T/#m5d3adf264c838d59a8a90750be171ffda90635db  
[2]. https://lore.kernel.org/kvm/20261007134323.1606088-1-michael.roth@amd.com/
[3]. https://gitlab.com/Linaro/cca-public/qemu/-/tree/upstream-v7?ref_type=heads 
[4]. https://gitlab.com/Linaro/cca-public/tf-a/trusted-firmware-a/-/tree/cca/v13?ref_type=heads
[5]. https://gitlab.com/Linaro/cca-public/rmm/-/tree/cca/v20?ref_type=heads
[6]. https://gitlab.com/Linaro/cca-public/linux/-/tree/upstream-v7?ref_type=heads 
[7]. https://gitlab.com/Linaro/cca-public/build-instructions 
[8]. https://lore.kernel.org/kvm/20260903193611.1058589-1-mathieu.poirier@linaro.org/T/#ma596f1f403f045262a39cbddd796349eb7d02e63


RFC v6: https://lore.kernel.org/kvm/20261109223110.1619504-1-mathieu.poirier@linaro.org/
RFC v5: https://lore.kernel.org/kvm/20261002202026.1204110-1-mathieu.poirier@linaro.org/
RFC v4: https://lore.kernel.org/kvm/20260903193611.1058589-1-mathieu.poirier@linaro.org/
RFC v3: https://lore.kernel.org/kvm/20260825220101.3443954-1-mathieu.poirier@linaro.org/
RFC v2: https://lore.kernel.org/kvm/20260728192630.240375-1-mathieu.poirier@linaro.org/
RFC v1: https://lists.gnu.org/archive/html/qemu-devel/2026-07/msg02307.html

Changes for V7:
- Patch [14/24] is new, preventing the VMM from setting the virtual counter
  register. 
 
Jean-Philippe Brucker (20):
  [NOT-FOR-MERGE] linux-headers: Add RME related definitions
  target/arm: Add confidential guest support
  target/arm/kvm: Split kvm_arch_get/put_registers
  target/arm/kvm-rme: Initialize vCPU
  target/arm/kvm: Create scratch Realm VM when requested
  target/arm/kvm: Use kvm_vm_check_extension() where necessary
  target/arm/kvm-rme: Keep track of images loaded in Realm memory
  target/arm/cpu: Set number of breakpoints and watchpoints in KVM
  target/arm/cpu: Set number of PMU counters in KVM
  target/arm/cpu: Don't read Realm registers
  hw/arm/virt: Set proper conduit method for Realms
  hw/arm/virt: Embed Realm VM type with IPA address space
  hw/arm/virt: Reserve one bit of guest physical address for RME
  hw/arm/virt: Disable DTB randomness for confidential VMs
  hw/arm/virt: Move virt_flash_create() to machvirt_init()
  hw/arm/virt: Use RAM instead of flash for confidential guest firmware
  target/arm/kvm-rme: Add DMA remapping for the shared memory region
  docs/interop/firmware.json: Add arm-rme firmware feature
  hw/arm/boot: Load DTB as is for confidential VMs
  hw/arm/boot: Skip bootloader for confidential guests

Lorenzo Pieralisi (1):
  target/arm/kvm: Add support for PSCI 0.2 to 'features' flag

Mathieu Poirier (3):
  target/arm/kvm-rme: Add mechanic to initialize realms
  target/arm/kvm-rme: Populate Realm with runtime images
  target/arm/cpu: Don't adjust virtual counter for Realms

 docs/interop/firmware.json                 |   5 +-
 docs/system/arm/virt.rst                   |   9 +-
 docs/system/confidential-guest-support.rst |   1 +
 hw/arm/boot.c                              |  70 +++-
 hw/arm/virt.c                              | 142 ++++++--
 hw/core/loader.c                           |  24 ++
 include/hw/arm/boot.h                      |   9 +
 include/hw/arm/virt.h                      |   2 +-
 include/hw/core/loader.h                   |  14 +
 linux-headers/linux/kvm.h                  |  18 +-
 qapi/qom.json                              |   1 +
 target/arm/arm-qmp-cmds.c                  |   1 +
 target/arm/cpu.c                           |   5 +
 target/arm/cpu.h                           |   7 +
 target/arm/cpu64.c                         | 135 +++++++
 target/arm/kvm-rme.c                       | 395 +++++++++++++++++++++
 target/arm/kvm-stub.c                      |   4 +
 target/arm/kvm.c                           | 222 +++++++++++-
 target/arm/kvm_arm.h                       |  10 +
 target/arm/meson.build                     |   5 +-
 20 files changed, 1027 insertions(+), 52 deletions(-)
 create mode 100644 target/arm/kvm-rme.c

-- 
2.53.0


