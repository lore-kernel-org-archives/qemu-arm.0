Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C461606B1F4
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lAeYDAr9
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4jE-0003t2-Sr; Thu, 03 Dec 2026 06:11:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0003Xy-Kr
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:31 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ig-0007OR-6z
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:26 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4a358881793so7614843f8f.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296280; x=1796901080; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=XtJNq5rifRJBFJsAXIUIkO+A2qtv+bTmHTHp+DoPvqE=;
 b=lAeYDAr9yLVI69a1ZuEKdU6eMjdqZEXlupNPAJ6IKjsEW5C7eso0vC5KlMQbRdvUNN
 OVBfVJ2d33w+CZb4RcdrvxSvxCV/i2iWrnpIKQ5X+3zF0hWaOCtzjAwWdAZQa0/iICgE
 5B3YvTR6nsizzotGtebbLi6xhyQ6u4Z+Zc0VE5XpbXkWP4SdQZ4V3ZQ772KRmtz5Uvhh
 FFJIzcLUYsK0sfYVvNDKN8N8rHxpPxJQ/ovxXeWAfUxw4rjIh3qq2GkfwflJSi8mwSrv
 K6aIxpFGS2+HJ/B7wzt9vuvYPkdoX6kGvE1Sanav1AyMULf2WGkXvtlXP4djH+/0UDfc
 XiqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296280; x=1796901080;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XtJNq5rifRJBFJsAXIUIkO+A2qtv+bTmHTHp+DoPvqE=;
 b=S+hQiQlfAzq3t1wbZl4pnJ+/7LcV8V+GDYPILRA/gFII5vPsa52DuO0OA9dHuA1hxG
 VwsvyoD60WBVeAaulbH93xd3gSvVFeaUNB9XrokgKXQgb8IYp6Xy3MWQ4liIIoYTWk26
 fGCyunxXm8DkzQ/Vu9vMc0wOvWcE3TrBVFE6Z0SXBOYxIac5KGMeKlOOEHyvE3z/S7D5
 6u/KjkwGL2/MogGnH7l6H56xhhXYUgTRxGUsibH2ZHaoEgRcAixmOvbGieUqvVbWJPtL
 IudTMt/zpGtT1+3AYYcGTginsivIrgfCs/aVmsYd0qUHgk3z0EtEI18G7Ok7b8BkPoCK
 7/lg==
X-Gm-Message-State: APuU4Z/zPB0H57jxOiwMVrDhPoH5i1NeW3jxPbxh30ZS0y+UoK21AsZM
 J1AtE+1XmNoHs4PRNUToNR8Oa+5c+KATY4Mt1tdrc8SjJvVhwczo7HpaHPU8xZsS487CAbuAcqP
 +wNDJ
X-Gm-Gg: AZFdTZdsXJGJR6M207fBeF/wt25VhY5/r6//MS89eY7HV8YDuR/1MoLA5Guu5KQqe7C
 LuW3az6NohrVWQewvIzVicTJzGSTK4Y1Mn9YvfREbOHwfEc8S2zPLcHQootyiiwkm3NYPF3hYKC
 P4L5lWI6ql8fnPWxgdVmWudvk+gms+Iec4adMoALTxMA+kT6wKMsqWBq5jL47lP7GnANA67Sz0v
 9X7iaqnx8t3Weu7z7emjD/XKXvLXCPxfeii3QPg6UX7/1hiMpqNN0K25eBckIOqtn1y9mOVjcei
 wPXf+UVwXeSFAKt7bbEwevi5tbu+6NSnT7EjzfVa6rpYV+R4HPCfGl2Gx6mppbHME3sW6Y9hYzQ
 9f1g0KXJGqGSB3MEzDT59ACUFF+PJS7MKPYBf7fhJNzzm3vmEzHdiZAtSVL5lm8QGPmGzs+ORuC
 RuCJ3nMSNfFHakQ6vgRAChrOWDfC31TlltfTlrZvmHcjO274IvzE0ByekExh6DgFEHDusVgjEBW
 U96Eo03VR6Gmu4RcCvyBiruGUsMMpW2BacqD19vxdAfkxiOcPI/KHl6xelVju8KI2DVhrLo3PfV
 QIg056YmCnGw4OjUaruWhacCJZfXgxm05vvep55pwj6AhDXaYM7kOMCOPG2lE9XIoQ6mUYGes7S
 TvoVMN92tJQT4RtD8tvxqIOfDZBVpG4oHgA==
X-Received: by 2002:adf:e009:0:10b0:4a9:2728:fdfc with SMTP id
 ffacd0b85a97d-4abb4c7af34mr58881666f8f.28.1796296280016; 
 Thu, 03 Dec 2026 03:11:20 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:19 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 00/77] hw/intc/arm_gicv5: Implement virtualization support
Date: Thu,  3 Dec 2026 11:10:01 +0000
Message-ID: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x429.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This patchset adds virtualization support to our GICv5 model, and lets
the "virt" board use -machine gic-version=x-5,virtualization=on.

Virtualization in the GICv5 is more complicated than it is in GICv3.
This is because in GICv3 virtualization is mostly delegated to software,
and only the CPU interface has hardware virtualization support. In
GICv5 the hardware does a lot more of the work, so virtualization
support is needed in both the CPU interface and the IRS.

I've structured this patchset as:
 * initial preparatory and bug-fixing patches
 * add virt support to the cpu interface
 * add virt support to the IRS
 * remove the check in virt that stops the user enabling virt

The current spec for the GICv5 is at
https://support.arm.com/documentation/111701/latest

The kernel support for using GICv5 virtualization is not yet in
mainline, but it has landed in the kvmarm/next tree:
https://git.kernel.org/pub/scm/linux/kernel/git/kvmarm/kvmarm.git next
Similarly kvmtool support to run the inner guest is still work
in progress, but the tree at
https://gitlab.arm.com/linux-arm/kvmtool-sb.git gicv5_wip
will work with the kvmarm/next tree.

This series can pass the kernel's vgic_v5 selftest, and boot an
inner guest to userspace with kvmtool.

If you want a git branch of this I've pushed the patchset to
 https://gitlab.com/pm215/qemu.git gicv5-virt-2

Changes v1->v2: Nothing major. Patches 1-12 from v1 have been
upstreamed, patches 1, 2 and 3 here are new, and a handful of minor
cut-n-paste and similar mistakes have been fixed. Long summary:
 * 1, 2, 3: new patches (1 has been on list as a standalone)
 * 15, 16, 24: fixed s/VMPR/VPMR/ field name typo
 * 26: fixed use of & where ^ intended
 * 35: fixed wrong order of arguments to deposit64()
 * 35: fixed commit message typo
 * 36: in gic_ppi_vpend_to_ppend() clear correct bits for Secure case
 * 46: IRS_VMAP_L2_VMTR when L1 VMTE already valid is a no-op
 * 47, 53, 74: fix copy-paste errors in struct field name
 * 59: fixed wrong size argument to memset(s->res_vpe, ...) in irs_vmt_baser_write()
 * 69: fixed unreachable code due to misplaced 'return'

I agree with Philippe's comments on v1 that we should have a
functional test for this, but I haven't yet found time to put one
together (and I think the kernel and kvmtool changes either are or
will shortly be upstream there, which will be a better base for
putting a test together).  I wanted to put this v2 out as a cleanly
rebased set for review anyway.

thanks
-- PMM

Peter Maydell (77):
  hw/intc/arm_gicv5: Make lpi_cache hash value be L2 ISTE, not pointer
    to it
  hw/intc/arm_gicv5: Fix type of "id" in hashtable foreach fns
  hw/intc/arm_gicv5: Fix various errors in register definitions
  target/arm: GICv5 cpuif: Implement ICH_APR_EL2
  target/arm: GICv5 cpuif: Implement ICH_PPI_{ENABLE,PEND,ACTIVE} regs
  target/arm: GICv5 cpuif: Implement ICH_PPI_PRIORITYR<n>_EL2
  target/arm: GICv5 cpuif: Implement ICH_PPI_DVIR<n>_EL2
  target/arm: GICv5 cpuif: Implement ICH_VCTLR_EL2 and ICH_VCMR_EL2
  target/arm: GICv5 cpuif: Implement GIC fine-grained trap registers
  target/arm: GICv5 cpuif: Mark GIC registers for fine-grained traps
  target/arm: GICv5 cpuif: Mark GIC insns for fine-grained traps
  target/arm: GICv5 cpuif: Implement ICC_SRE_ELx
  target/arm: GICv5 cpuif: Implement ICH_PPI_HVIR<n>_EL2
  target/arm: GICv5 cpuif: Implement ICV_APR_EL1
  target/arm: GICv5 cpuif: Implement ICV_CR0_EL1
  target/arm: GICv5 cpuif: Implement ICV_PCR_EL1
  target/arm: GICv5 cpuif: Implement ICV_PPI_ENABLER<n>_EL1
  target/arm: GICv5 cpuif: Implement ICV_PPI_PRIORITYR<n>_EL1
  target/arm: GICv5 cpuif: Add comment about ICV_PPI_HMR<n>_EL1
  target/arm: GICv5 cpuif: Implement ICV_PPI_CACTIVER<n>_EL1,
    ICV_PPI_SACTIVER<n>_EL1
  target/arm: GICv5 cpuif: Implement ICV_PPI_CPENDR<n>_EL1,
    ICV_PPI_SPENDR<n>_EL1
  target/arm: GICv5 cpuif: Calculate current virtual PPI HPPI
  target/arm: GICv5 cpuif: Add virtual support to IRS/cpuif HPPI APIs
  target/arm: GICv5 cpuif: Implement ICV_HPPIR_EL1
  target/arm: GICv5 cpuif: Implement gicv5_update_virq_vfiq()
  target/arm: GICv5 cpuif: Implement ICH_CONTEXTR_EL2
  target/arm: GICv5 cpuif: ask the GIC for the virtual HPPI
  target/arm: GICv5 cpuif: Handle LD/VD insns when setting
    domain/virtual args
  target/arm: GICv5 cpuif: Handle virtual interrupts for GIC CDEOI
  target/arm: GICv5 cpuif: Handle virtual interrupts for GIC CDDI
  target/arm: GICv5 cpuif: Handle virtual interrupts for GICR CDIA,
    CDNMIA
  target/arm: GICv5 cpuif: Handle GIC VDPEND VM argument
  target/arm: GICv5 cpuif: Implement GIC VDnnn insns
  target/arm: GICv5 cpuif: Implement GIC LDnnn insns
  target/arm: GICv5 cpuif: Handle PPI injection in vPPI pending reads
  target/arm: GICv5 cpuif: Handle PPI injection in vPPI pending writes
  target/arm: GICv5 cpuif: Handle injected PPIs in GICR CDIA
  target/arm: GICv5 cpuif: Update on HCR_EL2.{NV,NV1} and SCR_EL3.NS
    changes
  target/arm: GICv5 cpuif: Update VFIQ/VIRQ when direct-injected PPIs
    change
  hw/intc: Move GICv5 register and data definitions into a header
  hw/intc/arm_gicv5: Correct offset for IRS_VMT_STATUSR
  hw/intc/arm_gicv5: Ask CPUs whether IRS needs virtualization support
  hw/intc/arm_gicv5: Indicate virtualization in ID registers
  hw/intc/arm_gicv5: Implement IRS_VMT_BASER and IRS_VMT_STATUSR
  hw/intc/arm_gicv5: IMplement IRS_VMT_CFGR
  hw/intc/arm_gicv5: Implement IRS_VMAP_L2_VMTR
  hw/intc/arm_gicv5: Implement IRS_VMAP_VMR
  hw/intc/arm_gicv5: Factor out code to fill in a GICv5ISTConfig
  hw/intc/arm_gicv5: Cache info about valid VMs in a hashtable
  hw/intc/arm_gicv5: Populate VM cache when VM table becomes valid
  hw/intc/arm_gicv5: Implement IRS_VMAP_VISTR
  hw/intc/arm_gicv5: Factor out "make an L2 IST valid" function
  hw/intc/arm_gicv5: Implement IRS_VMAP_L2_VISTR
  hw/intc/arm_gicv5: Cache VPE table information
  hw/intc/arm_gicv5: Implement IRS_VMAP_VPER
  hw/intc/arm_gicv5: Implement IRS_VPE_SELR and IRS_VPE_STATUSR
  hw/intc/arm_gicv5: Implement IRS_VPE_DBR
  hw/intc/arm_gicv5: Implement IRS_VPE_CR0
  hw/intc/arm_gicv5: Implement gicv5_set_resident()
  hw/intc/arm_gicv5: Take cpuidx for stream commands on virtual
    interrupts
  hw/intc/arm_gicv5: Handle virtual=true in gicv5_set_priority()
  hw/intc/arm_gicv5: Handle virtual=true for setting enabled, pending,
    handling
  hw/intc/arm_gicv5: Handle virtual=true for setting pending
  hw/intc/arm_gicv5: Handle virtual=true in gicv5_set_target()
  hw/intc/arm_gicv5: Handle virtual=true in gicv5_deactivate()
  hw/intc/arm_gicv5: Handle activation of a virtual interrupt
  hw/intc/arm_gicv5: Handle virtual=true in gicv5_request_config()
  hw/intc/arm_gicv5: Implement irs_recalc_vhppi()
  hw/intc/arm_gicv5: Recalculate vHPPIs on VIST and VPE mapping
  hw/intc/arm_gicv5: Add virtual support to gicv5_get_hppi()
  hw/intc/arm_gicv5: Implement IRS_VPE_HPPIR
  hw/intc/arm_gicv5: Implement ringing doorbells for VPEs
  hw/intc/arm_gicv5: Handle vHPPIs when IRS_CR0.IRSEN is toggled
  hw/intc/arm_gicv5: Implement saving virtual interrupt state to guest
    memory
  hw/intc/arm_gicv5: Implement reporting of Quiesced state
  hw/intc/arm_gicv5: Implement no-passthrough IRS_SPI_VMR
  hw/arm/virt: allow virtualization=on with gicv5

 include/hw/intc/arm_gicv5.h        |   17 +
 include/hw/intc/arm_gicv5_common.h |   38 +
 include/hw/intc/arm_gicv5_regs.h   |  325 ++++
 include/hw/intc/arm_gicv5_stream.h |   77 +-
 target/arm/cpregs.h                |   85 +-
 target/arm/cpu.h                   |   23 +-
 target/arm/internals.h             |    9 +
 hw/arm/virt.c                      |    5 +-
 hw/intc/arm_gicv5.c                | 2606 +++++++++++++++++++++++-----
 hw/intc/arm_gicv5_common.c         |   27 +-
 target/arm/cpu.c                   |   17 +-
 target/arm/gicv5-stubs.c           |    8 +
 target/arm/helper.c                |   23 +-
 target/arm/tcg/gicv5-cpuif.c       | 1370 ++++++++++++++-
 hw/intc/trace-events               |   19 +-
 target/arm/tcg/trace-events        |   10 +-
 16 files changed, 4050 insertions(+), 609 deletions(-)
 create mode 100644 include/hw/intc/arm_gicv5_regs.h

-- 
2.43.0


