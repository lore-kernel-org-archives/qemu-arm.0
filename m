Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C865606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 08:20:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iGInydja
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZOX1-000883-1o; Fri, 04 Dec 2026 03:20:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZOWz-00086S-7Z
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 03:20:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZOWx-0002T0-3k
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 03:20:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796372433;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/yxQry6T9TolfPOoqWKTeHglbnEg8MsPZN479rIoE4Q=;
 b=iGInydjaMYP0E31sFP0IBMIGUmcVEBineIleANv124EFgljd33BWmvKgT7TUG11SHnMuxF
 H7wZ/1WmuyrCEy5Opvw08q8Y6VwmnIHxEJgFa67Vl7kuGIL5jFgdgsk+NbauhKz85XvWqL
 CgGVjLf+SGsiLEK1OyvPixALbwCPwKY=
X-MC-Rep: binary re single
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-62-9c-_5TzDNk6krUbAeDPUvg-1; Fri, 4 Dec 2026 08:20:31 +0000
X-MC-Unique: 9c-_5TzDNk6krUbAeDPUvg-1
X-Mimecast-MFC-AGG-ID: 9c-_5TzDNk6krUbAeDPUvg_1796372430
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4d0ef152962so500616f8f.2
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 00:20:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796372430; x=1796977230;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/yxQry6T9TolfPOoqWKTeHglbnEg8MsPZN479rIoE4Q=;
 b=Dv9tmwVsujmUX+2ZRIvGFiXHr2LFYgwPSAPSej4lZBOLo7zfAAI4ngDvKMuc6rzioB
 vhXEZ/ZXuDg9AxTPlj5s6q/q7z3vcxFMbsIy4PqPG+DQw860F5cYLu7Wd75hOub0D2Vx
 SlfOPDirAG2vrRZniFQKhZA/Rr+Kgbskt3+jA2omRY616aIcZnaVngzcb9rMClY0L27z
 OJMmsDzGYwFoJuvwQ2GRDShhuW//iHesfBpFMe9zWB9lsj03G5GqwYFqXZsS8RmZgHFv
 fxOmwB7F5ocD+BapkqoAk78uRzIqv/OuCdrWN6NxKDdRn62GUb1X3Qnw4pLpblkDAGBs
 6NIw==
X-Forwarded-Encrypted: i=1;
 AL+hErHboJTd7f+Z3PzSEkDWEFaDpsD7bRI4xTJTVCkGvjR2Vwd6ndmEbZSyC+AdLzIgj9n76VjuxpwzcA==@nongnu.org
X-Gm-Message-State: APuU4Z8Z9Sh7ePfbDd4EhP993IvYEzM4PxXpa+81t5EY++pu/9lgc2XM
 7EcR7LqtXPI++JkOeSfamjFYJGFnEgeIlhsrJ6FI9DUHNHTwfPPCq8I50UDgZVmmG8yUmSAMDaE
 GBUiVtYeWH1amoMAIB1oRxFrE/cAUlu6ya92GQMUeD0KPmYVuJ6YH+g==
X-Gm-Gg: AZFdTZc4lEanGfZbJTaYr61ro4dc7pRLSpOtN2tKwpLwvnGQAU4b9qwP3Z1OO/5vSO8
 UYrQ0MjZgRIJRbLonVjXghH4QR609+YhPYNrrQwQNWlNdonMGQO4TC1Hhw6qtOppjmb1HAvTogh
 eggDt5wOtPPmnS3j5jbEX2Z9bavF8HryNtU4qGmDq/yvq+/p6XlfKYQeXCgOrCKENnbyEqIvWWd
 +vmoCnuNG46yhzaq5b6jFdSzBWqSjYESMG09TTe8YKl2dsVD5PwAzGIFG0RghTqm8G+16UPOYvc
 loKvVptEI3AD7JOBtirKwPHLwDqaiBjRSzghtfyjtPB1KAgyshVpFs+ADAgwvUMmrAqpYYatuvI
 I43b1IKP1QuwNexYA/8I2gsX9arddjxBw8e5dIgawl0EIfyoXjuR1jkhHDMXDy0pdC4Yt6hXF1t
 a4JZLHsJdAqbH0a78=
X-Received: by 2002:a05:6000:490b:b0:48c:7143:610c with SMTP id
 ffacd0b85a97d-4d1ea1d6087mr2372179f8f.36.1796372430312; 
 Fri, 04 Dec 2026 00:20:30 -0800 (PST)
X-Received: by 2002:a05:6000:490b:b0:48c:7143:610c with SMTP id
 ffacd0b85a97d-4d1ea1d6087mr2372142f8f.36.1796372429930; 
 Fri, 04 Dec 2026 00:20:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d17302b0f6sm3067768f8f.31.2026.12.04.00.20.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 00:20:29 -0800 (PST)
Message-ID: <8c3904df-de35-4208-8711-92e01e67b8ca@redhat.com>
Date: Fri, 4 Dec 2026 09:20:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 06/35] hw/arm/smmuv3: Plumb transaction attributes into
 config helpers
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161610.3642721-1-tangtao1634@phytium.com.cn>
 <axGO-KM3HkTsYh1_@google.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axGO-KM3HkTsYh1_@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3VRdFCK_zfhuVYwpVGlU_Y0_J9tgSZgLjU_-yyG_Uug_1796372430
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.24,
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tao,

On 12/3/26 4:47 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:16:10AM +0800, Tao Tang wrote:
>> Introduce helpers that derive MemTxAttrs and select an AddressSpace from
>> SEC_SID, then pass SEC_SID through the Stream Table and Context Descriptor
>> fetch paths. This makes reads of SMMU configuration structures use the
>> corresponding Non-secure or Secure memory context.
>>
>> To support these helpers, include hw/arm/arm-security.h from smmu-common.h,
>> making the Arm security-space definitions available to the common SMMU code.
>>
>> The accelerated path remains Non-secure-only and therefore passes
>> SMMU_SEC_SID_NS explicitly.
>>
>> For now, the configuration cache lookup key remains based solely on the
>> SMMUDevice pointer. It is extended with SEC_SID in a later commit. Other
>> SEC_SID-sensitive memory accesses that still use the Non-secure address
>> space are converted in follow-up commits.
>>
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>  hw/arm/smmuv3-internal.h     |  3 ++-
>>  include/hw/arm/smmu-common.h | 10 +++++++++
>>  hw/arm/smmu-common.c         | 27 ++++++++++++++++++++++
>>  hw/arm/smmuv3-accel.c        |  2 +-
>>  hw/arm/smmuv3.c              | 43 ++++++++++++++++++++++--------------
>>  5 files changed, 66 insertions(+), 19 deletions(-)
>>
>> diff --git a/hw/arm/smmuv3-internal.h b/hw/arm/smmuv3-internal.h
>> index 202cd533636..1f2f426da01 100644
>> --- a/hw/arm/smmuv3-internal.h
>> +++ b/hw/arm/smmuv3-internal.h
>> @@ -367,7 +367,8 @@ typedef struct SMMUEventInfo {
>>  
>>  void smmuv3_record_event(SMMUv3State *s, SMMUEventInfo *event);
>>  void smmuv3_propagate_event(SMMUv3State *s, Evt *evt, SMMUSecSID sec_sid);
>> -int smmu_find_ste(SMMUv3State *s, uint32_t sid, STE *ste, SMMUEventInfo *event);
>> +int smmu_find_ste(SMMUv3State *s, uint32_t sid, STE *ste, SMMUEventInfo *event,
>> +                  SMMUSecSID sec_sid);
>>  
>>  #define STE_SIZE 6
>>  #define L1STD_SIZE 3
>> diff --git a/include/hw/arm/smmu-common.h b/include/hw/arm/smmu-common.h
>> index 9d6e2d3038f..a31ffcf6e71 100644
>> --- a/include/hw/arm/smmu-common.h
>> +++ b/include/hw/arm/smmu-common.h
>> @@ -22,6 +22,7 @@
>>  #include "hw/core/sysbus.h"
>>  #include "hw/pci/pci.h"
>>  #include "qom/object.h"
>> +#include "hw/arm/arm-security.h"
>>  
>>  #define SMMU_PCI_BUS_MAX                    256
>>  #define SMMU_PCI_DEVFN_MAX                  256
>> @@ -47,6 +48,9 @@ typedef enum SMMUSecSID {
>>      SMMU_SEC_SID_NUM,
>>  } SMMUSecSID;
>>  
>> +MemTxAttrs smmu_get_txattrs(SMMUSecSID sec_sid);
>> +ARMSecuritySpace smmu_get_security_space(SMMUSecSID sec_sid);
> 
> This is only used by this file, it should be made static and the
> header declaration removed.
With this comment addressed,
Reviewed-by: Eric Auger <eric.auger@redhat.com>
Eric> 
>> +
>>  /*
>>   * Page table walk error types
>>   */
>> @@ -200,6 +204,12 @@ SMMUPciBus *smmu_get_sbus(SMMUState *s, PCIBus *bus);
>>  /* Initialize SMMUDevice handle associated to a SMMUPciBus */
>>  void smmu_init_sdev(SMMUState *s, SMMUDevice *sdev, PCIBus *bus, int devfn);
>>  
>> +
> 
> No need for double blank line.
> 
> Otherwise,
> Reviewed-by: Mostafa Saleh <smostafa@google.com>
> 
> Thanks,
> Mostafa


