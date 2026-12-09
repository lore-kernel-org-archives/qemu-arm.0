Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC71606A31D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 09:36:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=h2NCe0+n
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbE5V-0004ko-8n; Wed, 09 Dec 2026 04:35:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbE5J-0004jr-Vp
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 04:35:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbE5F-0000re-KW
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 04:35:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796808931;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=tZXLJNlpEpRlrSWv68/E91IfhAAxWBJhnDhc0rVYNpI=;
 b=h2NCe0+nX7bU9lyg9Z4OasLt1bQgkV7i6K7cVSrAnPknWz31u7cRluE1ZRZzWMIiMuTaSj
 s1nZOKOzWcqatd/0RBC3e6XpWlsdD0MBbCgt/okLw/SyLgftnrG1M2TDjTK3150MYjCkKY
 D5vLcgCCRrGubafi7/OhcZZmjjRVSU8=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-557-RZG3spRoMiis27F9-81LVw-1; Wed, 9 Dec 2026 09:35:29 +0000
X-MC-Unique: RZG3spRoMiis27F9-81LVw-1
X-Mimecast-MFC-AGG-ID: RZG3spRoMiis27F9-81LVw_1796808929
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4beee84c431so668239f8f.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 01:35:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796808928; x=1797413728;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tZXLJNlpEpRlrSWv68/E91IfhAAxWBJhnDhc0rVYNpI=;
 b=gKvYSev7cxqF4PFDaqgUCkfJzuqajy+C26mlM4+pErcZKeXZh0iuB0ClsYfcngl8wD
 jpAIvu2q2SC3HCcKBvnYJYEdPErWdaO8dpX0VmGFiZEBXNjg5AfW3wOmwbTEvsoS4iMZ
 +quydn+A7mzf8nUesUj+w0OpOSyADtQWZztcnCpupV5xL4S+OHr/YjwYhwUcCOXKCj6B
 odau2ouWRDaDaVOiwRyuHX3u6YtJupvSs0F2G1/t7HqY0tVEVcgL4FXJC6Nffi/AAA3M
 qnixOfpTKaAaK77hRGCBPRRdn+mZ1Dqqj3EiKd6KmOCYAcfepNtCy4EX1kUX4DgxCazp
 PMWw==
X-Forwarded-Encrypted: i=1;
 AL+hErG2LmsmJPEk/bJmb6mfkCSnOPonLL8J7mjI03Lpi9Yc6mJQtBcTeAi41xmffpbwCoOjfUD1IXMPFQ==@nongnu.org
X-Gm-Message-State: AB4q+uGjrcPxQQEQZ6d3Ee3ZXNAIsrr3bV43aDnDZPtH29gmqI3b2dEY
 h47ozUVs6o6cydqzRKhrT46sKM+/7hrbhSZJqkCTXMwcH2tU8usp+yocv9opZrxLXLjnnwx01Hk
 40SR7suTRoC7ikl/wRSRKIT5ScjeUDt7lxbnmKFXqaOFHtrJQ/DVvvA==
X-Gm-Gg: AZFdTZcynNlJH75fK9he5wBs/4kSCnDBV4cdD4OIGTYY0nrfONdV5npqxQm0RAE7BzF
 abQMaWLJA93XEtZJlpjQIkUW1VyfTebZJu75QX8w3qlmB8f5+1KbsZmBT3rYU55Iaes9heh+mec
 1LY5veKW5rMGbngohAqA0EFLFRmMZoAzbi+kcOSFFh3bYLVa+J5l5XBh06P4Y4xWnqOBPM7LRiL
 3gQYLu66qWekCoVcN73cmCZrXV1CuOTKmuL6idjmR0H3Uv5ICwX9/idjf7YP3g/1509tROL4tpJ
 djBBLJgiVU1dgvgzrsn/TxzU/WAv04b0mcdjlTBHnzAUlUTjpXK0RIH7GWjZpAyBWGP5uJYOj41
 A82jTFnK5Rw6ot0HgnPDI1tHNjCqoQdUDxOIqDfn+qtzzrMNYXCordx7Oqq3e7hBS/2oz7xpTgP
 uneZMCFBmq1dWWOLo=
X-Received: by 2002:a05:6000:2c0a:b0:4a9:6c58:1794 with SMTP id
 ffacd0b85a97d-4e046cc5227mr3946239f8f.10.1796808928448; 
 Wed, 09 Dec 2026 01:35:28 -0800 (PST)
X-Received: by 2002:a05:6000:2c0a:b0:4a9:6c58:1794 with SMTP id
 ffacd0b85a97d-4e046cc5227mr3946190f8f.10.1796808927992; 
 Wed, 09 Dec 2026 01:35:27 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e0298adfc2sm5000380f8f.48.2026.12.09.01.35.26
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 01:35:27 -0800 (PST)
Message-ID: <aec48a85-315f-4d61-9993-f8e3af214cb8@redhat.com>
Date: Wed, 9 Dec 2026 10:35:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 28/35] hw/arm/smmuv3: Implement SMMU_S_INIT register
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161944.3648321-1-tangtao1634@phytium.com.cn>
 <axHaBrROQp16-43y@google.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axHaBrROQp16-43y@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: xxRDOzrKL8Pll7AGG06eaun41wAn2tCN1zyN47JhEmc_1796808929
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 10:07 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:19:44AM +0800, Tao Tang wrote:
>> Implement read/write handlers for the SMMU_S_INIT Secure-only register.
>>
>> Writing INV_ALL provides a mechanism for software to perform a global
>> invalidation of ALL caches within the SMMU, including IOTLBs and
>> configuration caches across all security states.
>>
>> The MMIO dispatcher decodes the target register bank from the offset and
>> normalizes Secure-window offsets by subtracting SMMU_SECURE_REG_START
>> before switching on the bank-local offset. S_INIT is a Secure-only
>> register and its A_S_INIT constant is an absolute Secure-window offset,
>> so the handler matches it using A_S_INIT - SMMU_SECURE_REG_START and
>> rejects accesses through Non-secure banks.
>>
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
>> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
>> ---
>>  hw/arm/smmuv3.c     | 37 +++++++++++++++++++++++++++++++++++++
>>  hw/arm/trace-events |  1 +
>>  2 files changed, 38 insertions(+)
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index 97a8663349e..5c3d8b4bd98 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -402,6 +402,23 @@ static int smmu_get_ste(SMMUv3State *s, dma_addr_t addr, STE *buf,
>>  
>>  }
>>  
>> +static void smmuv3_invalidate_all_caches(SMMUv3State *s)
>> +{
>> +    SMMUState *bs = &s->smmu_state;
>> +    QEMU_LOCK_GUARD(&s->mutex);
>> +
>> +    trace_smmuv3_invalidate_all_caches();
>> +
>> +    /* Clear all cached configs including STE and CD */
>> +    if (bs->configs) {
>> +        g_hash_table_remove_all(bs->configs);
>> +    }
>> +
>> +    /* Invalidate all SMMU IOTLB entries */
>> +    smmu_inv_notifiers_all(&s->smmu_state);
>> +    smmu_iotlb_inv_all(bs);
>> +}
>> +
>>  static SMMUTranslationStatus smmuv3_do_translate(SMMUv3State *s, hwaddr addr,
>>                                                   SMMUTransCfg *cfg,
>>                                                   SMMUEventInfo *event,
>> @@ -2005,7 +2022,21 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>>      case A_EVENTQ_IRQ_CFG1:
>>      case A_EVENTQ_IRQ_CFG2:
>>          return MEMTX_OK;
>> +    case A_S_INIT - SMMU_SECURE_REG_START:
>> +        if (reg_sec_sid != SMMU_SEC_SID_S) {
>> +            goto unhandled;
>> +        }
> 
> Do we need these checks? Can't that be handled in smmuv3_reg_is_raz_wi()

Spec says: "This register is present only when SMMU_S_IDR1.SECURE_IMPL == 1. Otherwise, direct accesses to
SMMU_S_INIT are RES0."

so I don't think we need it at all

Besides
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric


> instead. Otherwise:
> Reviewed-by: Mostafa Saleh <smostafa@google.com>
> 
> Thanks,
> Mostafa
> 
>> +        if (data & R_S_INIT_INV_ALL_MASK) {
>> +            /*
>> +             * Complete synchronously, including when SMMUEN is set. Root
>> +             * and GPC are not implemented; GPCEN must gate this operation
>> +             * when that support is added.
>> +             */
>> +            smmuv3_invalidate_all_caches(s);
>> +        }
>> +        break;
>>      default:
>> +    unhandled:
>>          qemu_log_mask(LOG_UNIMP,
>>                        "%s Unexpected 32-bit access to 0x%"PRIx64" (WI)\n",
>>                        __func__, offset);
>> @@ -2186,6 +2217,12 @@ static MemTxResult smmu_readl(SMMUv3State *s, hwaddr offset,
>>      case A_EVENTQ_IRQ_CFG2:
>>          *data = 0;
>>          return MEMTX_OK;
>> +    case A_S_INIT - SMMU_SECURE_REG_START:
>> +        if (reg_sec_sid != SMMU_SEC_SID_S) {
>> +            goto unhandled;
>> +        }
>> +        *data = 0;
>> +        return MEMTX_OK;
>>      default:
>>      unhandled:
>>          *data = 0;
>> diff --git a/hw/arm/trace-events b/hw/arm/trace-events
>> index 4130d16fad5..143f91a03e2 100644
>> --- a/hw/arm/trace-events
>> +++ b/hw/arm/trace-events
>> @@ -67,6 +67,7 @@ smmuv3_cmdq_tlbi_s12_vmid(int vmid) "vmid=%d"
>>  smmuv3_notify_flag_add(const char *iommu) "ADD SMMUNotifier node for iommu mr=%s"
>>  smmuv3_notify_flag_del(const char *iommu) "DEL SMMUNotifier node for iommu mr=%s"
>>  smmuv3_inv_notifiers_iova(const char *name, int asid, int vmid, uint64_t iova, uint8_t tg, uint64_t num_pages, int stage) "iommu mr=%s asid=%d vmid=%d iova=0x%"PRIx64" tg=%d num_pages=0x%"PRIx64" stage=%d"
>> +smmuv3_invalidate_all_caches(void) "Invalidate all SMMU caches and TLBs"
>>  smmu_reset_exit(void) ""
>>  
>>  #smmuv3-accel.c
>> -- 
>> 2.34.1
>>
> 


