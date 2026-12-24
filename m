Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6241D606A31A
	for <qemu-arm@archiver.kernel.org>; Thu, 24 Dec 2026 11:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ra0fZEpH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xghMM-0006FC-FQ; Thu, 24 Dec 2026 06:51:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xghMJ-0006Ek-8i
 for qemu-arm@nongnu.org; Thu, 24 Dec 2026 06:51:47 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xghMG-0002U7-M8
 for qemu-arm@nongnu.org; Thu, 24 Dec 2026 06:51:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798113103;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=YySaaaGdQ18mUzoNZGWSoz1qrz1YSsmjdG2pIU/QvGQ=;
 b=Ra0fZEpHpfUtIDvqsKIbxtEPTG591GU3XIXlypRQ8DJvfhynLMgC/9zR+YfCpzGFscppkw
 4JbMaBYAaq3NsJ8DYnzWc5mI+NzeADhkI4wGHrJPsn2bUShucw34ZnPP+R7sEsr4ULiN/9
 xuiRsa9Y0MaiIlFZwy9pbLlrkiEiLrw=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-6-MPUu4eIpNEudzJ-zhyaEPg-1; Thu, 24 Dec 2026 11:51:41 +0000
X-MC-Unique: MPUu4eIpNEudzJ-zhyaEPg-1
X-Mimecast-MFC-AGG-ID: MPUu4eIpNEudzJ-zhyaEPg_1798113100
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4a1f03f2e8aso23689035e9.1
 for <qemu-arm@nongnu.org>; Thu, 24 Dec 2026 03:51:41 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798113100; x=1798717900;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=YySaaaGdQ18mUzoNZGWSoz1qrz1YSsmjdG2pIU/QvGQ=;
 b=PKn7UT5Vjwye6ZVTbKvpxv0GXhcUkfsaapeZFGDetBhPT87pqIQMV66ATxdXP5q/Pa
 UzZiG4bbg63AbaX4FMkKzVQlufLfn3JjhCmOYmWBqo13oKEEXL3MvdcFzR7E3hI4Zqgx
 ixaOUxFaC+jAjjqUXdLXhAG5u5VDqJfv2A/BpXamu4dVNP+0Bv93baQorddnJYrIYqJF
 on3Hrxj8BVhoC40+XMk+GyWMhhA+dVrzhReaOigD9o9TZxZL/6mc2zkaioglRPElgEr6
 MKAmMm6E7f8x68jgyi1YpQH9nyZPszt6Ax9EBpXCcs2//qfM5DlqmG1e5GAEsossy2A7
 XCLg==
X-Forwarded-Encrypted: i=1;
 AL+hErFMDqGtmfVrzqY3LBbU1W/3SDBDYXhQHCXsMsn+ZElrSiVyCGZKdA4YJB7U+EnS8C1SWabW7F7/6w==@nongnu.org
X-Gm-Message-State: AB4q+uEzZpe9WjYOF6Ww/jPwJcbsvh5X65WRMa/FLyEogehYK9e17onc
 qowiqpK2qcTv/YZ0OhYduwLMYpspDdifaRNKEVp2QfLvg3pF0B3+YHs8tRCAl2uchkTMceEZb7V
 uilxdeM0Q+eHo6ubmTrgvNODcUz7l6gacDpyg+E0hsu99aUbQtyXwTX6RX/xkZg==
X-Gm-Gg: AZFdTZe6A1uvQAr7YMHS62zYLVJgw6q3uugDBk/TLE3DkMNLWz36UEeSEK/YunkU4Iu
 ncXs0fnONo3w88OUiMQ9QbQAOY7v/J/P4loxM/INRRMfbohch1bo9ZF/8sIlQ3GeC//OGalNZVY
 C3QGO/RYRIAcVfb8mBjAiSbN9xkD6M/HpIaq/N+dOoV83cT/4dLsUk7VFiaGCgw30fTRxRW676t
 HEOmkzV+nEXlN1dtP68RXHEQ1egE5BVfU9tIDzaaWuzGyAv3AnXpgPNCLSwpvTgLzDva7KY7CLc
 79wwfmPqyjKnV/u70PhE/lI2nWIwe0UTv0V3s9BnjOvqXfiTXMyw1+4GCZAZbxvKnGQV5B4wgbP
 +pmM3HpdO5ugru7wgsr/weHPrCFcK9q+v8pESYsa2Xp8AZzMOvGdz3MHOlLIsvqu7TmX8uH6AiP
 FhSV/hpyWvngcV9pTbiZWjwm63Xw==
X-Received: by 2002:a05:600d:8:b0:4bd:cc44:b2c5 with SMTP id
 5b1f17b1804b1-4bdcf8aae8cmr115219785e9.16.1798113100236; 
 Thu, 24 Dec 2026 03:51:40 -0800 (PST)
X-Received: by 2002:a05:600d:8:b0:4bd:cc44:b2c5 with SMTP id
 5b1f17b1804b1-4bdcf8aae8cmr115219465e9.16.1798113099881; 
 Thu, 24 Dec 2026 03:51:39 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdb734a072sm356827275e9.8.2026.12.24.03.51.38
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 03:51:39 -0800 (PST)
Message-ID: <83573d33-946f-4e68-93b6-8592d1f6b863@redhat.com>
Date: Thu, 24 Dec 2026 12:51:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 00/28] hw/arm/smmuv3: Support Secure state for SMMUv3
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger
 <eric.auger@redhat.com>, "Michael S . Tsirkin" <mst@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: bhZXjQQpMrlOLKjC7QVEi2JF-CP3M_Ht9NR_JNDLOKE_1798113100
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tao, 

On 12/15/26 10:55 AM, Tao Tang wrote:
> Hi all,
> 
> Thanks to everyone who reviewed v6 [1].
> 
> I've sent the CMD_ATC_INV and register access changes from v6
> (patches 20-25) as a separate series [2]. Please apply these 28
> patches on top of that series.
> 
> Based-on: <20261215034315.2845346-1-tangtao1634@phytium.com.cn>
> 
> This series adds the Secure programming interface and Secure Stage 1
> translation to the SMMUv3 model. Secure Stage 2 is not implemented.
> Secure STEs that enable Stage 2 are rejected with C_BAD_STE.
> 
> I'd appreciate feedback from the PCI maintainers on the sec-sid
> property (patch 21) and on how to validate devices registered before
> an IOMMU is attached (patch 22).

We are getting closer! Please have a look at my comments/questions on IOTLB invalidation and patches related to the pci integration.

Thanks

Eric
> 
> Commits layout:
> ---------------
> 1. (#21-22, hw/pci only) Add a PCIDevice "sec-sid" property and validate
>    existing devices when attaching an IOMMU.
> 2. (#1-2, #26-28) Register banks, secure-impl and migration.
> 3. (#3-8, #12, #23-25) Introduce SEC_SID through caches, notifiers,
>    and helpers.
> 4. (#9-11) Page table walk related updates (e.g. NSCFG/PTE helpers).
> 5. (#13-17) EVTQ/CMDQ handling and invalidation paths.
> 6. (#18-20) MMIO/register access checks, IRQ routing and S_INIT.
> 
> Changes since v6
> ----------------
> - Decode SSec only for commands that define it. Use the same Stage 2
>   capability check for VMID tagging and matching.
> - Require an explicit Secure transaction to access Secure registers.
>   Simplify IRQ routing and share the reset code between banks.
> - Mask reserved bits on CR0 writes in both banks. Non-secure CR0 now
>   reads back the same masked value as CR0ACK.
> - Validate sec-sid at PCI device realization and check existing devices
>   when attaching an IOMMU.
> 
> Testing
> -------
> All five iommu-testdev cases passed with the test extensions described
> in v6. I also verified that the Secure register state survived migration.
> 
> Hafnium accessed the Secure registers but stopped at the SEL2 check.
> It completed initialization with the temporary overrides from v5.
> 
> The patches also available at [3]. CI is all green [4].
> 
> Best regards,
> Tao
> 
> [1] https://lore.kernel.org/qemu-devel/20261114154623.3599750-1-tangtao1634@phytium.com.cn/
> [2] https://lore.kernel.org/qemu-devel/20261215034315.2845346-1-tangtao1634@phytium.com.cn/
> [3] https://gitlab.com/TaoTang/qemu/-/tree/series/secure-smmu-v7-2
> [4] https://gitlab.com/TaoTang/qemu/-/pipelines/3197207573
> 
> Tao Tang (28):
>   hw/arm/smmuv3: Introduce Secure registers
>   hw/arm/smmuv3: Introduce banked registers for SMMUv3 state
>   hw/arm/smmuv3: Thread SEC_SID through helper APIs
>   hw/arm/smmuv3: Track SEC_SID in configs and events
>   hw/arm/smmu-common: Add security-aware address space selector
>   hw/arm/smmuv3: Plumb transaction attributes into config helpers
>   hw/arm/smmuv3: Reject Secure STEs with stage-2 enabled
>   hw/arm/smmu-common: Key configuration cache on SMMUDevice and SEC_SID
>   hw/arm/smmu: Add PTE NS/NSTable helpers
>   hw/arm/smmuv3: Store CD NSCFG in TT info
>   hw/arm/smmu-common: Implement Secure state handling in ptw
>   hw/arm/smmuv3: Tag IOTLB cache keys with SEC_SID
>   hw/arm/smmuv3: Pass sec_sid into cmdq consume path
>   hw/arm/smmuv3: Make evtq producer use SEC_SID
>   hw/arm/smmuv3: Limit IOMMU notifications to Non-secure targets
>   hw/arm/smmuv3: Scope configuration invalidation by SEC_SID
>   hw/arm/smmuv3: Scope IOTLB invalidation and VMID tagging by SEC_SID
>   hw/arm/smmuv3: Select and validate register banks on MMIO accesses
>   hw/arm/smmuv3: Route IRQ and GERROR handling by SEC_SID
>   hw/arm/smmuv3: Implement SMMU_S_INIT register
>   hw/pci: Add sec-sid property to PCIDevice
>   hw/pci: Validate existing devices when attaching an IOMMU
>   hw/arm/smmuv3: Select sec-sid from PCI property and validate
>     SECURE_IMPL
>   hw/arm/smmuv3: Select the register bank and bypass address space
>   hw/arm/smmuv3: Reject IOMMU notifiers for non-NS devices
>   hw/arm/smmuv3: Initialize the Secure register bank
>   hw/arm/smmuv3: Add the secure-impl property
>   hw/arm/smmuv3: Migrate the Secure register bank
> 
>  docs/system/arm/virt.rst       |   11 +
>  hw/arm/smmu-internal.h         |   13 +
>  hw/arm/smmuv3-internal.h       |   39 +-
>  include/hw/arm/smmu-common.h   |   81 ++-
>  include/hw/arm/smmuv3-common.h |   68 ++-
>  include/hw/arm/smmuv3.h        |   57 +-
>  include/hw/arm/virt.h          |    1 +
>  include/hw/pci/pci.h           |   14 +
>  include/hw/pci/pci_device.h    |    3 +
>  hw/arm/sbsa-ref.c              |    8 +
>  hw/arm/smmu-common.c           |  359 +++++++++--
>  hw/arm/smmuv3-accel.c          |   77 +--
>  hw/arm/smmuv3.c                | 1012 ++++++++++++++++++++++----------
>  hw/arm/tegra241-cmdqv.c        |    6 +-
>  hw/arm/virt-acpi-build.c       |    3 +-
>  hw/arm/virt.c                  |    7 +
>  hw/core/machine.c              |    1 +
>  hw/pci/pci.c                   |   66 ++-
>  hw/arm/trace-events            |   36 +-
>  19 files changed, 1397 insertions(+), 465 deletions(-)
> 
> 
> base-commit: 20c0565dea3cafee2ac9f1e9e28b4ee2b1df7746
> prerequisite-patch-id: 5feb8f82ee3188f802319ea3653eea61eac7ee7f
> prerequisite-patch-id: dcfe041e68820f3776a4e4eac27c660b45bc975c
> prerequisite-patch-id: 464fcc53663dad6fc3032eb047c24d48e520c0e4
> prerequisite-patch-id: 9e96eaea6c0228c28878444c167cf36a0411a3b1
> prerequisite-patch-id: 45393729f1391e0883049dfc6b2af64d628e24c9
> prerequisite-patch-id: 8f84f0189019f9ca529bc097c74e77c886655bfb
> --
> 2.34.1


