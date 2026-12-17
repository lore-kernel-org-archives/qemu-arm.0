Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09DF0606A323
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:52:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zFYvMif6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKKj-00070w-Ai; Thu, 17 Dec 2026 17:52:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAw-0001q7-T4
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:21 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJAr-0000Tv-6k
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:08 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-ce15b24ec2fso488892a12.3
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543480; x=1798148280; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7v+mvtw7sgz+IJWlQXB8LNZwB+CzmnmW108BLvbr2BI=;
 b=zFYvMif6sROQbWC6RStIV1tBgs52oJM8JywBoO69adWQv/2x7IcyyAFraReb4AYMZC
 BsVuzam8knc+4SGikl+CrVBDffjKs2sHER7BNk0RGu0+CnHDHTwbs9rq0LVF5SvU7N1M
 M9Joe9QUfvtSeHW171XcGpiAHeFNf9VZk2NWDYyXFKQWUrfpOYV4gBUEiXYaHNWQDas8
 fkh+3kpWN/7N0YzJm/4kN1n34fq9ddsEiOmTddHerKeUwvmJeQNRHfZhFH/3+Ak3fOre
 rkcEpeXLtcl0cmBljAtq2ocmjBIJNEKeWzq9iu2Ecpr5R/e7XIklM1ggq2+3ukCsHUul
 Yy8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543480; x=1798148280;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=7v+mvtw7sgz+IJWlQXB8LNZwB+CzmnmW108BLvbr2BI=;
 b=2eFiKGtvYhKAI/WYOGSBeBudgcr4k80lvcyxlPFPip5c7JYwkxEVEmO8G0A2svpurg
 9n4Bx7AvM8YDQwy9nHSgsE9AQVz7i/SexcBvVAlq/74TobPk7UP1qYjSP3PoNmEBIT46
 DpLaMC9l8Hi7eX+M15KF4BTc21n4bHySVXH5DnLV0QD2QyzoxBPWiVWjrJlagXf0/Qml
 4H1IxDaG2xYwrDlYPf3nshNrwRrkmXxduW0A1SA3aZWcQCQvYuymflBpP/u4x9HRqCJF
 1RCZA6F7CdTInI0t8AXTzdKrpPDOsKQBcaRBah8K7f9T6t5VKbQ4lLrvxo9U08GaNx79
 VkAg==
X-Forwarded-Encrypted: i=1;
 AL+hErGP8BIbfY57Owi83Fyja8zvEST9oY4N/lR1PlqzcST6m8WfMh+yft4s/VsaHuuOb/jBiCTAeCMDUA==@nongnu.org
X-Gm-Message-State: AB4q+uHa1pd7JfJF6pkmYhPqZVbzCUa7C4GDGmKhVfkHwEvIQcq5lq1S
 ez97K0H/7L4KXHA6NntuhbxGZ3yYpRDid7spRDDuJgsZPvM9vAyS/bXVCm76LS1fkY4=
X-Gm-Gg: AZFdTZfLzeRfCuDlRSdW/XJVOnrpV0sPzQTXICu4ZdAQ7Vz9h2GsGPCTGLYF0sCFdTl
 mdxS/kZ83T3BRStLhrk+T+yknNoUiLJUlr22N6a+Jk1AzCCp+pYiD/cHZnFK4kEczlW/H2li4Hi
 1Yb1Byh79S+U0Gxsqdy1sjdBVWDj36mqvUYyyi70uyJ1kU3kuQyxXUe5bqrSOC4kPV81u4krU4R
 PNDEmD95plYwHZe8AiLePMnHwYMbHxFv7Zfy7aBy0GlvXdwZ5RV/BA93mlsL385+oTQ6nyf/VFG
 18CCrBmu7E7eq2wsCs06HweKyLRL+hznom145rI8gVGNEuxL1RYqPMSED3PRNme3vbqR3Znth2P
 03YTOB5YkFcVWpj1lit8FaIJ+DoaAOFpSWohZjlnBnEpbtK67LJgqNpwVHutsQTqKAJdC9dX8Ot
 3v9Lmmp5lOBP2juGc2fpfYeIll/SVwRCbvwRkSqNVNoHcI6jwXHgrvWRWqxojDVBrvX5uSs51X0
 y9nnSvOjLyGemEyWkGkRUBFUIikpXTV7S/3KwJe0VteFhFAiQMWMvExdiG9VqxJ0UlFceeBeZ6O
 mVBZcAfPXV8z0+rrVpcehdep+OCTs7g7VxWIVoiSqWWktyVlA3V4vhax+qAFjCIpwV0ZjpYjjJW
 3
X-Received: by 2002:a17:90b:224c:b0:3b5:728d:2d30 with SMTP id
 98e67ed59e1d1-3b970299905mr2470280a91.40.1797543479570; 
 Thu, 17 Dec 2026 13:37:59 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.37.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:37:59 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 00/24] Add Realm support to QEMU-VMM 
Date: Thu, 17 Dec 2026 15:37:33 -0600
Message-ID: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pg1-x52e.google.com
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

[1]. https://lore.kernel.org/kvm/20261216161749.161009-1-steven.price@arm.com/ 
[2]. https://lore.kernel.org/kvm/20261007134323.1606088-1-michael.roth@amd.com/
[3]. https://gitlab.com/Linaro/cca-public/qemu/-/tree/upstream-v8?ref_type=heads
[4]. https://gitlab.com/Linaro/cca-public/tf-a/trusted-firmware-a/-/tree/cca/v13?ref_type=heads
[5]. https://gitlab.com/Linaro/cca-public/rmm/-/tree/cca/v20?ref_type=heads
[6]. https://gitlab.com/Linaro/cca-public/linux/-/tree/upstream-v7?ref_type=heads
[7]. https://gitlab.com/Linaro/cca-public/build-instructions
[8]. https://lore.kernel.org/kvm/20260903193611.1058589-1-mathieu.poirier@linaro.org/T/#ma596f1f403f045262a39cbddd796349eb7d02e63

v7: https://lore.kernel.org/kvm/20261209201627.358877-1-mathieu.poirier@linaro.org/
v6: https://lore.kernel.org/kvm/20261109223110.1619504-1-mathieu.poirier@linaro.org/
v5: https://lore.kernel.org/kvm/20261002202026.1204110-1-mathieu.poirier@linaro.org/
v4: https://lore.kernel.org/kvm/20260903193611.1058589-1-mathieu.poirier@linaro.org/
v3: https://lore.kernel.org/kvm/20260825220101.3443954-1-mathieu.poirier@linaro.org/
v2: https://lore.kernel.org/kvm/20260728192630.240375-1-mathieu.poirier@linaro.org/
v1: https://lists.gnu.org/archive/html/qemu-devel/2026-07/msg02307.html

Changes for V8:
- Added a missing `return` statement to patch 14/24 (Kohei)
- Fix compilation failure when CONFIG_USER_ONLY is set in 13/24 (Markus) 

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
 target/arm/cpu.c                           |   7 +
 target/arm/cpu.h                           |   7 +
 target/arm/cpu64.c                         | 135 +++++++
 target/arm/kvm-rme.c                       | 395 +++++++++++++++++++++
 target/arm/kvm-stub.c                      |   4 +
 target/arm/kvm.c                           | 223 +++++++++++-
 target/arm/kvm_arm.h                       |  10 +
 target/arm/meson.build                     |   5 +-
 20 files changed, 1030 insertions(+), 52 deletions(-)
 create mode 100644 target/arm/kvm-rme.c

-- 
2.53.0


