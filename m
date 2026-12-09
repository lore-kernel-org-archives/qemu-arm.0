Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B4D606A31D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 10:58:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XvI44zHj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbFNe-0003zZ-WE; Wed, 09 Dec 2026 05:58:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbFNe-0003z9-12
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 05:58:38 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbFNb-00066S-TG
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 05:58:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796813915;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=unkZ0A9rzlgfqqNit2YSq5tVDPXJFaGS2dORbG7eQ8k=;
 b=XvI44zHjhvgc360oXvCjyd31QF6FPa5G6XJCbwGXwgaCSGyiAnn7vpOpglM2ra9lAqlXeQ
 YLdSnFJymduoSQ8rCm0A7oW+NVgYDMYfCzkWtB8wo/KuNOYNVhq15SmsGPtv9Tl2c4K0q+
 J1ML6gB1tuyVa0WFsOZAjoVXjBQWdio=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-456--Zuodz2QODmPrCt5VyLgzw-1; Wed, 9 Dec 2026 10:58:32 +0000
X-MC-Unique: -Zuodz2QODmPrCt5VyLgzw-1
X-Mimecast-MFC-AGG-ID: -Zuodz2QODmPrCt5VyLgzw_1796813912
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4db89ee9994so517621f8f.2
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 02:58:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796813912; x=1797418712;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=unkZ0A9rzlgfqqNit2YSq5tVDPXJFaGS2dORbG7eQ8k=;
 b=b+BBq2SpUkPRnp34x3Guz4Z2Mq1vIFlK2pH52RW+VzxaJpSqKaCMA6BAvdn+lOu6uD
 PaaXuy6Kv2b/OVKZPMHWWhKCdrxnEQNVVkv9RlFuPr8/6NCR8o/kbq7OL1p2uf1eB4HL
 NxSaUGepVbZz2TXTkupV6RowLIFghrSGbOhb8l2hw0FEUtwz2hD/zJs19VgDY0wMoxHX
 JMs7lhWSoY34jjTzaPJ8q8mi96Y4/YwAdMUPMIReW0JSyi3Wzn5o+vRVj9/u5hUKw+mP
 nIO5bYZMKosOb7F1gMcLcIpueO2GevnTVL+ouXwvu4FW5Bo6nEJ+cTcdDFG8bOPzRZav
 dlEA==
X-Forwarded-Encrypted: i=1;
 AL+hErG7b1/uXGd//NCzp3wElNRLPq698H3xrKFq9Yzyg680EIzzJeIAJgzfmhgEGwd9LmQPYQGDUzW3+A==@nongnu.org
X-Gm-Message-State: AB4q+uFajc+B/kMM7QiIVtCtJROF3z8l5dRv33D9xscY2aOsD9cpp1Aq
 Gy8YWc8S8vpxsNsuPTpb5DUrPuajzBdlUm8CREX3aq/IKDrhqiX+Dfoq1z0FAQVTxfTsKZnQDWz
 LQou4veTjRKpJwBtDfdCxWS/xsLHuB1cl3jXMgKSXiWpiIW+bbEO4mw==
X-Gm-Gg: AZFdTZf1HmqhCG+zTSEFlCz1e5t8ckxi+vXWG0LnwgVjVhWtXYrrEAfJgWQYOlibxdg
 +Ccz0Lar3mQAQOsIQTA6n3qFO3lnSZuvystY7IsOoTz1jl3cNGf+EBlsWewu0JoCwIOf9ix2COb
 LaljL2g/XuoFZDjNI1IHNbLfx+YmZhgjyvTJMSdIizqgSyENrn8MbkjtFR9NWHw0SsD9U7XzKWX
 kMvVhnKxctMQzyKOF8I3IsViCT3qttNPG1XqDOWmNIF1KTwMZDEBRGBGtIpGVMZGTun7ypAu0ZB
 wDY6MKV4tBehu+omGWy9N7sm00NAEOdof3FEbd2p/a8Sme2lwfY02PK4wW/Xg9Lphpwdau0L5vZ
 GCNDmhebPL1e8vWSb7oDvX4a9deNvrVguIh4HV/VQht42fnriMlP08vfu6WR/CWluh5vLjKoV54
 t9wFFpQGyFiUtW1pA=
X-Received: by 2002:a05:6000:420d:b0:4ac:7595:6f67 with SMTP id
 ffacd0b85a97d-4e04737c0cdmr4369326f8f.40.1796813911636; 
 Wed, 09 Dec 2026 02:58:31 -0800 (PST)
X-Received: by 2002:a05:6000:420d:b0:4ac:7595:6f67 with SMTP id
 ffacd0b85a97d-4e04737c0cdmr4369299f8f.40.1796813911180; 
 Wed, 09 Dec 2026 02:58:31 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671560sm5593565f8f.23.2026.12.09.02.58.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 02:58:30 -0800 (PST)
Message-ID: <b24a17aa-a4f9-4f63-baac-2cbc2cfc7a7b@redhat.com>
Date: Wed, 9 Dec 2026 11:58:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 34/35] hw/arm/smmuv3: Add the secure-impl property
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Zhao Liu <zhao1.liu@intel.com>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114160731.3629605-1-tangtao1634@phytium.com.cn>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114160731.3629605-1-tangtao1634@phytium.com.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: DTI_TX3BYxfVy-MK6aGXaxg8eCGjA1-BGwQyo_kQ1u8_1796813912
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.838,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/14/26 5:07 PM, Tao Tang wrote:
> Add the secure-impl property and advertise the resolved value through
> S_IDR1.SECURE_IMPL. The default auto mode follows the availability of
> the Secure memory address space, allowing the SMMU to follow the
> machine's Secure configuration without a separate global override.
> 
> Resolve auto and validate the result in smmu_validate_property(). Reject
> secure-impl=on without Secure memory or stage-1 translation support.
> Select the available IRQ outputs after resolving the property.
> 
> Document the relationship to virt Secure configuration and explicit
> arm-smmuv3 device creation.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> ---
>  docs/system/arm/virt.rst | 11 +++++++++++
>  include/hw/arm/smmuv3.h  |  2 ++
>  hw/arm/smmuv3.c          | 37 ++++++++++++++++++++++++++++++++++++-
>  hw/core/machine.c        |  1 +
>  4 files changed, 50 insertions(+), 1 deletion(-)
> 
> diff --git a/docs/system/arm/virt.rst b/docs/system/arm/virt.rst
> index 5f6dd179786..1876fb02e88 100644
> --- a/docs/system/arm/virt.rst
> +++ b/docs/system/arm/virt.rst
> @@ -289,6 +289,17 @@ User-creatable SMMUv3 devices
>        -device pxb-pcie,id=pcie.1,numa_node=1
>        -device arm-smmuv3,primary-bus=pcie.1,id=smmuv3.1
>  
> +  ``secure-impl`` accepts ``on``, ``off``, or the default ``auto``. In
> +  ``auto`` mode, the ``secure-memory`` link determines whether the Secure
> +  programming interface is enabled. On virt, this link is controlled by the
> +  machine's ``secure`` option. Secure support requires Secure memory and
> +  Stage 1 support. Secure Stage 2 is not supported.
> +
> +  This property also applies to user-created devices, for example::
> +
> +      -M virt,secure=on
> +      -device arm-smmuv3,primary-bus=pcie.0,secure-impl=on
> +
>    *Accelerated SMMUv3 (nested translation)*
>  
>    The ``accel=on`` option enables hardware-accelerated nested translation
> diff --git a/include/hw/arm/smmuv3.h b/include/hw/arm/smmuv3.h
> index cb05cb19e32..b7574107038 100644
> --- a/include/hw/arm/smmuv3.h
> +++ b/include/hw/arm/smmuv3.h
> @@ -89,6 +89,8 @@ struct SMMUv3State {
>      OnOffAuto ats;
>      OasMode oas;
>      SsidSizeMode ssidsize;
> +    OnOffAuto secure_impl;
> +
>      /* SMMU CMDQV extension */
>      OnOffAuto cmdqv;
>  
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index b37b388c75e..6a00f6b99fa 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -354,6 +354,8 @@ static void smmuv3_init_id_regs(SMMUv3State *s)
>  
>      sbank->idr[1] = FIELD_DP32(sbank->idr[1], S_IDR1, S_SIDSIZE,
>                                 SMMU_IDR1_SIDSIZE);
> +    sbank->idr[1] = FIELD_DP32(sbank->idr[1], S_IDR1, SECURE_IMPL,
> +                               s->secure_impl == ON_OFF_AUTO_ON);
>      smmuv3_accel_idr_override(s);
>  }
>  
> @@ -2409,7 +2411,7 @@ static const MemoryRegionOps smmu_mem_ops = {
>  
>  int smmuv3_get_num_irqs(SMMUv3State *s)
>  {
> -    return SMMU_IRQ_NUM;
> +    return s->secure_impl == ON_OFF_AUTO_ON ? SMMU_IRQ_NUM : SMMU_IRQ_NUM_NS;
>  }
>  
>  static void smmu_init_irq(SMMUv3State *s, SysBusDevice *dev)
> @@ -2442,6 +2444,32 @@ static void smmu_reset_exit(Object *obj, ResetType type)
>  
>  static bool smmu_validate_property(SMMUv3State *s, Error **errp)
>  {
> +    SMMUState *bs = ARM_SMMU(s);
> +    bool secure_as_available = bs->secure_memory != NULL;
> +
> +    if (s->secure_impl == ON_OFF_AUTO_AUTO) {
> +        s->secure_impl = secure_as_available ? ON_OFF_AUTO_ON
> +                                             : ON_OFF_AUTO_OFF;
> +    }
> +
else if to avoid redoing the check?> +    if (s->secure_impl == ON_OFF_AUTO_ON && !secure_as_available) {
> +        error_setg(errp,
> +                   "secure-impl=on requires a secure-memory address space");
> +        return false;
> +    }
> +
> +    /*
> +     * When SECURE_IMPL == 1, stage 1 must be supported according to
> +     * (IHI 0070G.b) 6.3.53 SMMU_S_IDR1, Page 442.
> +     */
> +    if (s->secure_impl == ON_OFF_AUTO_ON &&
> +        s->stage && !strcmp(s->stage, "2")) {
> +        error_setg(errp,
> +                    "secure-impl=on requires stage=1 or stage=nested");
> +        return false;
> +    }
> +
> +
>      if (s->oas != OAS_MODE_44 && s->oas != OAS_MODE_48 &&
>          s->oas != OAS_MODE_AUTO) {
>          error_setg(errp, "QEMU SMMUv3 model only implements auto, "
> @@ -2626,6 +2654,13 @@ static const Property smmuv3_properties[] = {
>      DEFINE_PROP_SSIDSIZE_MODE("ssidsize", SMMUv3State, ssidsize,
>                                SSID_SIZE_MODE_AUTO),
>      DEFINE_PROP_ON_OFF_AUTO("cmdqv", SMMUv3State, cmdqv, ON_OFF_AUTO_AUTO),
> +    /*
> +     * SECURE_IMPL field in S_IDR1 register.
> +     * Indicates whether Secure state is implemented.
> +     * Defaults to auto.
> +     */
> +    DEFINE_PROP_ON_OFF_AUTO("secure-impl", SMMUv3State, secure_impl,
> +                            ON_OFF_AUTO_AUTO),
>  };
>  
>  static void smmuv3_instance_init(Object *obj)
> diff --git a/hw/core/machine.c b/hw/core/machine.c
> index ed9bf8f5008..cd69f1d9159 100644
> --- a/hw/core/machine.c
> +++ b/hw/core/machine.c
> @@ -46,6 +46,7 @@ GlobalProperty hw_compat_11_1[] = {
>      { "pci-ehci-usb", "x-migrate-fetch-addr-64bit", "off" },
>      { "pcie-root-port", "speed", "16" },
>      { "virtio-blk-device", "fua", "off" },
> +    { TYPE_ARM_SMMUV3, "secure-impl", "off" },
>  };
>  const size_t hw_compat_11_1_len = G_N_ELEMENTS(hw_compat_11_1);
>  


Besides looks goot to me

Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric


