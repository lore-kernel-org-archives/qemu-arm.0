Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEFA606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 09:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=b9DxT91w
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ3GV-0002M4-6n; Thu, 03 Dec 2026 04:38:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZ3GS-0002IV-5w
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 04:38:08 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZ3GQ-0007l1-AO
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 04:38:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796290684;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Yr0+lXEIbEC8K3gYk6KEHQhTM5gP/OpnuYjuXPWPWuY=;
 b=b9DxT91wHmLWf+XpMYfFvBTfDHGxgngcJHfutlBGpSQVBN4+GQqRJmhvoDaCNL7IIcMbbl
 a3RaRr57CWIeT4lrdCKU7NZwm0Ryd1bwdzDnxZxRW9Q1GkbqSWizf8BbYuKLusq1xsbSjI
 aS+7iJ/oSWQd1jd0zhStFdwnJM1V4wg=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-394-sdE4j4gbOE623H4jTk6HiA-1; Thu, 3 Dec 2026 09:38:03 +0000
X-MC-Unique: sdE4j4gbOE623H4jTk6HiA-1
X-Mimecast-MFC-AGG-ID: sdE4j4gbOE623H4jTk6HiA_1796290682
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-48e0fc747a7so9094486f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 01:38:03 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796290682; x=1796895482;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Yr0+lXEIbEC8K3gYk6KEHQhTM5gP/OpnuYjuXPWPWuY=;
 b=wHAYESfIMK8Cw1VljBT6d/VpFbV1SkV4FLIXygJ3Ycos4DTveB1D8HxQAsGBqyScH4
 RzzHbDU7k/6BPUfbZwde6fsx9dOsN1Etiy/2CR1Tpko2vaUhNx3G7P910QNx3emlGdbR
 Gw2mzGVnvFK9t7sVgETPKI8/rpkcBXvXGHqUCeEMhzrIZ5cZhiFsulk8V9NtFZjDzeUa
 IPn3+pZgLvJKXXx/0n/pvYls0wHuMk2tHnzRGVzr+ZmKRbVUjBRJ7udiXoNE8HcpnYsi
 37thMdn1B1VjPQ1Omt5xsiG0fFF5CegNPcKQpav+1Su6H9Q85s+5+qGGeQyIEz3ME9GP
 b4lw==
X-Forwarded-Encrypted: i=1;
 AL+hErEy8W43ZrvltY8PyaAC0jzC6y4GOHOIXJFpxp7fL/kZGX0Uti0S1JxS0tg413NdjKVMKX36086xYg==@nongnu.org
X-Gm-Message-State: APuU4Z8aNknFAbAl9xTI7JYYbiUTRi1+EjI+8O+KQjvPBXwES4FpLKAg
 H9XwKaHmCf9+7C+vvAJqeq5AdUoGlVF647stek60nHyUGO4rFPgmSggnHzaNOjMHgwRJhtIJuo/
 4i1MIor8tvZjHI32ISEoy44ZUmYQZ3Bg/Xr08yrZ+737BtaJ1xgOAMg==
X-Gm-Gg: AZFdTZcCixCjAm4gwl2dxTRPr7PtGGK65rjn414LSAKZg9DLjWLa2SMAPe368Sioblr
 0dPS5eD9wsfpu85aW3xkGI5PDorJn5J3sqI93nFLCPF8IX4zkDPMuzqzVRlDtzZlZXTAKKCO7FE
 ifCqHKAU3ipmMdhzTEO7Jbi98qiJ0GMu7htgdC3trCZQFpSkxcex7q7L3+NhlSr+AXqg/oMP93B
 +YO8U3dwddZud0DE6RX1uh/+gl/HUZ/NzI0PJ85lSFdA+gjYUz9vuchRyaZAFF3FRxsrWLxjs2C
 V7d7BVcvr77j0PBI5Dd8x+fYQaqcEO0910C4/02/eRldQfV8KAcKk+FIgISKvU8KchAW95q6Fj1
 sE94/qq2cAyeNk+vrAvtD5s5Pl1XWf3k1ubgDeBHxBOxX7i7/ZHqN4q9zVaJ222S7sTJTeNjKuQ
 P09xKYZ2G4S2dKpmY=
X-Received: by 2002:a05:600c:4e45:b0:4bb:e633:e0f0 with SMTP id
 5b1f17b1804b1-4bbe633e2c7mr4939565e9.29.1796290682008; 
 Thu, 03 Dec 2026 01:38:02 -0800 (PST)
X-Received: by 2002:a05:600c:4e45:b0:4bb:e633:e0f0 with SMTP id
 5b1f17b1804b1-4bbe633e2c7mr4939135e9.29.1796290681617; 
 Thu, 03 Dec 2026 01:38:01 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bb989e3sm85140661f8f.52.2026.12.03.01.38.00
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 03 Dec 2026 01:38:00 -0800 (PST)
Message-ID: <dc6e381c-295a-40c0-acbb-da86d84bfe45@redhat.com>
Date: Thu, 3 Dec 2026 10:37:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 00/35] hw/arm/smmuv3: Support Secure state for SMMUv3
To: Jim MacArthur <jim.macarthur@linaro.org>,
 Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Leif Lindholm <leif.lindholm@oss.qualcomm.com>,
 Eric Auger <eric.auger@redhat.com>, "Michael S . Tsirkin" <mst@redhat.com>,
 Igor Mammedov <imammedo@redhat.com>, Ani Sinha <anisinha@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, Mostafa Saleh <smostafa@google.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi <chenbaozi@phytium.com.cn>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <axE1Yrvbwu8xmYQh@linaro.org>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axE1Yrvbwu8xmYQh@linaro.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: cwBlNaGvYqEkXyQ7jo5ACajUrw0ZxTzc4bYhwS1aNbs_1796290682
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jim, Tao,

On 12/3/26 10:24 AM, Jim MacArthur wrote:
> On Sat, Nov 14, 2026 at 11:46:23PM +0800, Tao Tang wrote:
>> Hi all,
>>
>> This is v6 of the Secure SMMUv3 series.
>>
>> Many thanks to everyone who reviewed the earlier versions. This version contains
>> 35 commits in total. Most of them are confined to the Arm SMMU model. But a few
>> commits also touch the PCI device model, and the virt machine model.
>>
>> Secure Stage 2 is not implemented. Secure STEs which enable Stage 2 are
>> rejected with C_BAD_STE. Realm and Root programming interfaces are outside the
>> scope of this series.
>>
>>
>> Commits layout:
>> ---------------
>> The commits are roughly grouped as follows:
>>
>> 1. (#30, hw/pci only) Add a PCIDevice "sec-sid" property so boards can mark a
>>    device's SEC_SID (system integration knob).
>> 2. (#1-2, #31-35) Core data-structure and plumbing refactors.
>> 3. (#3-8) Introduce SEC_SID through caches, notifiers, and helpers.
>> 4. (#9-12) Page table walk related updates (e.g. NSCFG/PTE helpers).
>> 5. (#13-20) EVTQ/CMDQ handling and invalidation paths.
>> 6. (#21-29) MMIO/register access checks and architectural corner cases.
>>
>>
>> Changes since v5:
>> ----------------
>> - Split the invalidation and register-check patches, separate secure-impl
>>   from migration, and move S2 walker changes into the page-table walk patch.
>> - Add fixes for Secure S1 VMID tagging (#18) and ATC_INV checks (#20).
>> - Validate sec-sid in the PCI setter, reject incompatible devices through
>>   the PCI IOMMU check, and refresh SEC_SID on device reuse.
>> - Wire Secure IRQs on virt and sbsa-ref, and update CMDQV IRQ indexing.
>> - Document secure-impl and preserve the previous default for older
>>   machine types.
>> - Drop the temporary [NOT-MERGE] Hafnium bring-up patch.
>>
>>
>> Testing notes:
>> --------------
>> - Testing MMIO accesses
>> I also tested Secure-bank register reads and writes using Hafnium
>> firmware as described in [1].
>>
>> - Testing DMA translation
>> I integrated this series with the latest RFCing QTest memory-attribute
>> extensions from [2]. The test integration also includes the iommu-testdev DMA
>> readback fix and the SMMUv3 security-space tests. It is available in [3].
>>
>> All five SMMUv3 test cases passed:
>> -- Non-secure Stage 1.
>> -- Non-secure Stage 2.
>> -- Non-secure nested translation.
>> -- Secure Stage 1.
>> -- Secure Stage 2 rejection with C_BAD_STE.
>>
>> The first three cases has upstreamed. For the last two cases:
>>
>>     QTEST_QEMU_BINARY=./build/qemu-system-aarch64 \
>>       ./build/tests/qtest/iommu-smmuv3-test --tap -k \
>>       -p /aarch64/iommu-testdev/translation/secure-s1-only
>>
>>     QTEST_QEMU_BINARY=./build/qemu-system-aarch64 \
>>       ./build/tests/qtest/iommu-smmuv3-test --tap -k \
>>       -p /aarch64/iommu-testdev/translation/secure-s2-only-bad-ste
>>
>>
>> The patches also available at [4]. The CI [5] passed with warnings from two jobs,
>> which also occured in upstream CI.
>>
>> Best regards,
>> Tao
> 
> Thanks Tao. As far as I can see all patches in this series have been reviewed
> now. If those with previous comments on V5 could take another look, that would
> be very useful to us, as this underpins work we're trying to add for Realm and
> Root support in SMMUv3.

Yes I will do it asap

Thanks

Eric


> 
> Jim


