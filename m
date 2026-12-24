Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D38606A32A
	for <qemu-arm@archiver.kernel.org>; Thu, 24 Dec 2026 11:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C0Ws7G/f
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xghJY-0005bI-Tj; Thu, 24 Dec 2026 06:48:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xghJT-0005ah-HW
 for qemu-arm@nongnu.org; Thu, 24 Dec 2026 06:48:51 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xghJO-0001yK-0E
 for qemu-arm@nongnu.org; Thu, 24 Dec 2026 06:48:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798112924;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=eogA+oys7N3vCPcqYbE+SpzfcUJiUdRQoUgnZ+hLcas=;
 b=C0Ws7G/fsgh8x5kbQoJKHRDZLvT0oIBVc1FyU0fnY6idBCxgATROpVYsiwNAjHIl2gKlMs
 +JC/gKOkDtwYarjLE99ntFrZkzzf9S8IFgLc0CDuWe6UUsuPMGoKytdeHKUXmqeQaU5ok4
 s+uuWhBav+/XNDgoOSKK5QngQPqhWsM=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-25-vkaYLrZ3Peqnz2ur_g8z4g-1; Thu, 24 Dec 2026 11:48:42 +0000
X-MC-Unique: vkaYLrZ3Peqnz2ur_g8z4g-1
X-Mimecast-MFC-AGG-ID: vkaYLrZ3Peqnz2ur_g8z4g_1798112921
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bc1c59895aso21086145e9.1
 for <qemu-arm@nongnu.org>; Thu, 24 Dec 2026 03:48:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798112921; x=1798717721;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=eogA+oys7N3vCPcqYbE+SpzfcUJiUdRQoUgnZ+hLcas=;
 b=t6p2Jx7eniOWfqkXgrVJmou1FtbaQ0A733acZIrpZ17dtCmTtKEjlTq2BprRxTqvDA
 EsDHZ8SqV31zRwnfUBpREjkJhAgpg4LWq53rmm3y3O7yS1OYNAoSOtxcUoGqEFXcRFaj
 rk0zkg30TEJvwgbSB8tPHJh9slkdlEo30G/BIWSw2t7GYc0I3V84E6NpR54QdJYW2anj
 W77/5zrzSPSaN/q3LcPQFFVNngekxARzpVy9kAWYE7EJ9O0LxfB6WtFgsuFV/yOP42FL
 H3YdRKXHfnm0qfL9om9a49E5HN6s6YMN7GK8KFOC7tqlhpBNd7H6FAgdHrx9GvwHFeYq
 WgHA==
X-Forwarded-Encrypted: i=1;
 AL+hErGqav1sjQiWoRtR1NeUXspZz3cZ57jppHJH1r57OfeBmjpf4zBok51Hj8VEkhUYUdwMeTEdMsPFjg==@nongnu.org
X-Gm-Message-State: AB4q+uHVBgYR95gVo7dUxy5RqzZinTeeOUga7Ptx/j4nSdOalqtq8KAC
 y2VbC6SQyNwoggn6Ay1uAxRw/KMr45alOz9UBa/o362r+HJ6IBJkTt3wQx0ZWVDTwWaxsbwm/f7
 OdBtH+RTmOmwHVMI08czax1/uhBB2690e7yoyiRg1rtegmi3p17w0Tw==
X-Gm-Gg: AZFdTZd2um/zCe7xjmJudjjq/PSmWKNqJWSCGwPhDLR9GIflTfIbpmngYj6t7jOuDrs
 Xtbkf8fXfQNa8Szbpi1oZDS5Yr7izUOzvBGw3qphh6T5HL4aFOXg22pKrWmtXSg8v25KqkD0vNi
 dpZC2Bxo6KwlQ4zHpvP8HWGtLbkjyyqMysi39ca79uvQ8SUgbaVIN4JRbkPpZ/NkyNiTwoXLvR9
 KX/o7Sf84USw9tK+Us0HiysfatBR3IzhfcuaczpFM403t2u5nWpGIvs5hVRCqwNUU1btgvX1xYa
 D6Ay2EexkBuAUu4+yrWJKSipxu8TK2uTI94wEE2mEVWO/gWmUVJtHHrX9mSHiqLsHLGOQ+eBqGk
 BbYBvuUrrntQr4o2XlR9IhfjF71/ncgVDzybZCNcHYroDIqUd+XVhA1rJE5I2FudwyUk40UGeoM
 hwzwDIWhwJdBclyTa23N406i+YpA==
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bdcf8bd431mr136204095e9.9.1798112921336; 
 Thu, 24 Dec 2026 03:48:41 -0800 (PST)
X-Received: by 2002:a05:600c:4f4e:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bdcf8bd431mr136203855e9.9.1798112921004; 
 Thu, 24 Dec 2026 03:48:41 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdccbcc642sm191827255e9.0.2026.12.24.03.48.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 03:48:40 -0800 (PST)
Message-ID: <743c9f4f-0ebc-4b3d-a780-73725a173b91@redhat.com>
Date: Thu, 24 Dec 2026 12:48:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 24/28] hw/arm/smmuv3: Select the register bank and
 bypass address space
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger <eric.auger@redhat.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261215095517.3401069-1-tangtao1634@phytium.com.cn>
 <20261215101407.3430702-1-tangtao1634@phytium.com.cn>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261215101407.3430702-1-tangtao1634@phytium.com.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: RDLyWQ1QKI-cl60TBbRrcX7ZaHOqTYy-52LfubadBzE_1798112921
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/15/26 11:14 AM, Tao Tang wrote:
> Use sdev->sec_sid in smmuv3_translate() to select the register bank.
> 
> Use the incoming transaction's IOMMU index to select the address space
> for global and STE bypass on Secure streams.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> ---
>  include/hw/arm/smmu-common.h |  2 ++
>  hw/arm/smmu-common.c         | 14 ++++++++++++++
>  hw/arm/smmuv3.c              | 24 +++++++++++++++++++++++-
>  3 files changed, 39 insertions(+), 1 deletion(-)
> 
> diff --git a/include/hw/arm/smmu-common.h b/include/hw/arm/smmu-common.h
> index e961472370d..c106b9e2674 100644
> --- a/include/hw/arm/smmu-common.h
> +++ b/include/hw/arm/smmu-common.h
> @@ -49,6 +49,8 @@ typedef enum SMMUSecSID {
>  } SMMUSecSID;
>  
>  MemTxAttrs smmu_get_txattrs(SMMUSecSID sec_sid);
> +int smmu_attrs_to_index(IOMMUMemoryRegion *iommu, MemTxAttrs attrs);
> +int smmu_num_indexes(IOMMUMemoryRegion *iommu);
>  
>  /*
>   * Page table walk error types
> diff --git a/hw/arm/smmu-common.c b/hw/arm/smmu-common.c
> index d7e5fa73fa4..646c98f8cf5 100644
> --- a/hw/arm/smmu-common.c
> +++ b/hw/arm/smmu-common.c
> @@ -92,6 +92,20 @@ AddressSpace *smmu_get_address_space(SMMUState *s, SMMUSecSID sec_sid)
>      g_assert_not_reached();
>  }
>  
> +/*
> + * The index describes the incoming transaction, independently of the
> + * device's SEC_SID. Use the SMMUSecSID encoding, not ARMSecuritySpace.
> + */
> +int smmu_attrs_to_index(IOMMUMemoryRegion *iommu, MemTxAttrs attrs)
> +{
> +    return smmu_attrs_is_secure(attrs) ? SMMU_SEC_SID_S : SMMU_SEC_SID_NS;
> +}
> +
> +int smmu_num_indexes(IOMMUMemoryRegion *iommu)
> +{
> +    return SMMU_SEC_SID_NUM;
> +}
> +
>  /* IOTLB Management */
>  
>  static guint smmu_iotlb_key_hash(gconstpointer v)
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index eda4b67105e..69f53d9a076 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -1161,6 +1161,24 @@ static void smmuv3_fixup_event(SMMUEventInfo *event, hwaddr iova)
>      }
>  }
>  
> +/*
> + * Global and STE bypass use the incoming NS attribute for Secure streams.
> + * Translated transactions get their target address space from the walk.
> + */
> +static AddressSpace *smmuv3_bypass_target_as(SMMUv3State *s,
> +                                             SMMUSecSID sec_sid,
> +                                             int iommu_idx)
> +{
> +    g_assert(iommu_idx >= SMMU_SEC_SID_NS &&
> +             iommu_idx < SMMU_SEC_SID_NUM);
> +
> +    if (smmu_sec_sid_is_secure(sec_sid) &&
> +        smmu_sec_sid_is_secure(iommu_idx)) {
> +        return smmu_get_address_space(&s->smmu_state, SMMU_SEC_SID_S);
> +    }
> +    return smmu_get_address_space(&s->smmu_state, SMMU_SEC_SID_NS);
> +}
> +
>  /* Entry point to SMMU, does everything. */
>  static IOMMUTLBEntry smmuv3_translate(IOMMUMemoryRegion *mr, hwaddr addr,
>                                        IOMMUAccessFlags flag, int iommu_idx)
> @@ -1168,7 +1186,7 @@ static IOMMUTLBEntry smmuv3_translate(IOMMUMemoryRegion *mr, hwaddr addr,
>      SMMUDevice *sdev = container_of(mr, SMMUDevice, iommu);
>      SMMUv3State *s = sdev->smmu;
>      uint32_t sid = smmu_get_sid(sdev);
> -    SMMUSecSID sec_sid = SMMU_SEC_SID_NS;
> +    SMMUSecSID sec_sid = sdev->sec_sid;
>      SMMUv3RegBank *bank = smmuv3_bank(s, sec_sid);
>      SMMUEventInfo event = {.type = SMMU_EVT_NONE,
>                             .sid = sid,
> @@ -1185,6 +1203,8 @@ static IOMMUTLBEntry smmuv3_translate(IOMMUMemoryRegion *mr, hwaddr addr,
>      };
>      SMMUTLBEntry *cached_entry = NULL;
>  
> +    entry.target_as = smmuv3_bypass_target_as(s, sec_sid, iommu_idx);
> +
>      qemu_mutex_lock(&s->mutex);
>  
>      if (!smmu_enabled(s, sec_sid)) {
> @@ -2633,6 +2653,8 @@ static void smmuv3_iommu_memory_region_class_init(ObjectClass *klass,
>  
>      imrc->translate = smmuv3_translate;
>      imrc->notify_flag_changed = smmuv3_notify_flag_changed;
> +    imrc->attrs_to_index = smmu_attrs_to_index;
> +    imrc->num_indexes = smmu_num_indexes;
>  }
>  
>  static const TypeInfo smmuv3_type_info = {


