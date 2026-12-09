Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82288606A338
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 10:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=F5gorlB+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbEyR-0008Up-Tm; Wed, 09 Dec 2026 05:32:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbEyM-0008UJ-AP
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 05:32:31 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbEyK-0002bF-Ke
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 05:32:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796812347;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=kLcyPXvOpkUJPjy+2lP8wFg/64G7LBvSP3XBKiKhdIo=;
 b=F5gorlB+kNu1id2Um2DBT4rTi9sGDdYiTrq1jekOIWQQcsYm3uKV5G0L7JE86zhg9dlmzV
 KUDWlECENye1X3JmBsyN/7HSvyMeH2mEe6pDD0aHyyN3HoU2nZ2BDETWW18h6s7seGgcHg
 DI2b2TDnmuTyGhlRQMMWlB1koZbDXo4=
X-MC-Rep: binary re single
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-195-UW7ZCAr3NUGinEPnt4mLvQ-1; Wed, 9 Dec 2026 10:32:25 +0000
X-MC-Unique: UW7ZCAr3NUGinEPnt4mLvQ-1
X-Mimecast-MFC-AGG-ID: UW7ZCAr3NUGinEPnt4mLvQ_1796812345
Received: by mail-wm1-f70.google.com with SMTP id
 5b1f17b1804b1-4bba5f21b85so5198415e9.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 02:32:25 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796812344; x=1797417144;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kLcyPXvOpkUJPjy+2lP8wFg/64G7LBvSP3XBKiKhdIo=;
 b=npMcNci+Wai+A5yR5Zw+HmeBqwGDBQIE1mwMBAkh7aW8vm4qphz0TbxQGR2G7uC0Yh
 s5t9C8Wt8qRKY/SB7tp60s9ZVQxBi58OKIeb3WETkEZ43zSzcQhlLspHd87D33vNjrAv
 Oo0OKK9ENzWKZDZ08SfNyNz4UQz8/dL+D4UbXW7KOhCUGf4RFwJ8hkgxm/924C49cIkr
 Y9NQSNLr8zeJnrUXhWKTz9P0jHdjDXLUK/z12y7PpBtXaerO8slEZPbE46XfGun8bB/C
 oIY9rL5MtVtg93j6uJYtcPysqPIpJwqMUZTrYIfIaK9RNSRVwltDVVo8MGN7zuW8ErzN
 1yrQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFAy9M1GDIf81MGxhbsN5jwXQqmrWExkOa8yRSCekLXF2gWUnXhpA55o1ShryQIxKLvwzB+dFqSBQ==@nongnu.org
X-Gm-Message-State: APuU4Z9EOZ6zPfeHCbxaaPOsyymo9LVQkfXJG2KYmqfK0LPrZVGA/3bx
 dpFmR0zpQFLmpY9vA5UZ4tAWjR3mCng4Ap5jyg2DOEPriMZQT/KaL4PK9vhkRiv6wPVEDbr4NPt
 rMFxsbYsif8e6oYToCXa54vOB0DF8cALWI1xZWZVR/AwaSMBsdkeERA==
X-Gm-Gg: AZFdTZftYLEivYMivI+f660KgvOCsoUqFLWZ2uXxuRketw23isSQqfHiFxm8kffcFwa
 RfHlYj7TBNs5oCaap2b1yFTXx+8UV/TCb5ngCRZ72D45mJTRNVwyXbdT4ouKLGYatOjC4eYbQ+s
 sw7My++RXY6EUa8jmeAbO3M/24IRBR4PJbwQhnKWCa4wCwhMDPLbna8RaATe4QnTiPB0dt66/L7
 lEzFU1uwB+zNSWYYdHvxaMMnmkNglqI36XN50CDwn0q36Uo7QkFOuDyh6Fl58MR6djWjrRRyVDC
 fBCihsumOV8jQCMv84V66Yy0dDBiDCzutZRzI43szbD+5cEvlTR6INUSciR0TjFnc3esAwQq96b
 Cuhw/WfY898Zj+PrVjM2DaCPMFkZOcV9WASh9ORmAbGbtzUHEUfgAmyfNc+7RAMRgMx6knpym/8
 7OPqOGlc6561ZuzXc=
X-Received: by 2002:a05:600c:8b77:b0:4bc:541:3765 with SMTP id
 5b1f17b1804b1-4bc0ed28040mr40160685e9.14.1796812344559; 
 Wed, 09 Dec 2026 02:32:24 -0800 (PST)
X-Received: by 2002:a05:600c:8b77:b0:4bc:541:3765 with SMTP id
 5b1f17b1804b1-4bc0ed28040mr40160405e9.14.1796812344224; 
 Wed, 09 Dec 2026 02:32:24 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11dacf82sm23178335e9.12.2026.12.09.02.32.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 09 Dec 2026 02:32:23 -0800 (PST)
Message-ID: <08b9d1e3-0802-4e17-8e88-9a833fdc2545@redhat.com>
Date: Wed, 9 Dec 2026 11:32:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 35/35] hw/arm/smmuv3: Migrate the Secure register bank
To: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>, Eric Auger
 <eric.auger@redhat.com>, =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?=
 <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>, Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114162010.3649075-1-tangtao1634@phytium.com.cn>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261114162010.3649075-1-tangtao1634@phytium.com.cn>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: uLmDX0ACUaqWkn5Lteyt0VkC3cXiWhFYW2bqzjRDRfA_1796812345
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/14/26 5:20 PM, Tao Tang wrote:
> Add the optional smmuv3/bank_s migration subsection when secure-impl is
> on. Serialize the Secure control, interrupt, error, stream table and
> queue state using dedicated register-bank and queue descriptions.
> 
> Leave the subsection absent when the Secure programming interface is
> disabled.
> 
> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>


Reviewed-by: Eric Auger <eric.auger@redhat.com>


> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> ---
>  hw/arm/smmuv3.c | 49 +++++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 49 insertions(+)
> 
> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> index 6a00f6b99fa..a461da8759f 100644
> --- a/hw/arm/smmuv3.c
> +++ b/hw/arm/smmuv3.c
> @@ -2568,6 +2568,54 @@ static const VMStateDescription vmstate_smmuv3_queue = {
>      },
>  };
>  
> +static const VMStateDescription vmstate_smmuv3_secure_bank = {
> +    .name = "smmuv3_secure_bank",
> +    .version_id = 1,
> +    .minimum_version_id = 1,
> +    .fields = (const VMStateField[]) {
> +        VMSTATE_UINT32(features, SMMUv3RegBank),
> +        VMSTATE_UINT8(sid_split, SMMUv3RegBank),
> +        VMSTATE_UINT32_ARRAY(cr, SMMUv3RegBank, 3),
> +        VMSTATE_UINT32(cr0ack, SMMUv3RegBank),
> +        VMSTATE_UINT32(gbpa, SMMUv3RegBank),
> +        VMSTATE_UINT32(irq_ctrl, SMMUv3RegBank),
> +        VMSTATE_UINT32(gerror, SMMUv3RegBank),
> +        VMSTATE_UINT32(gerrorn, SMMUv3RegBank),
> +        VMSTATE_UINT64(gerror_irq_cfg0, SMMUv3RegBank),
> +        VMSTATE_UINT32(gerror_irq_cfg1, SMMUv3RegBank),
> +        VMSTATE_UINT32(gerror_irq_cfg2, SMMUv3RegBank),
> +        VMSTATE_UINT64(strtab_base, SMMUv3RegBank),
> +        VMSTATE_UINT32(strtab_base_cfg, SMMUv3RegBank),
> +        VMSTATE_UINT64(eventq_irq_cfg0, SMMUv3RegBank),
> +        VMSTATE_UINT32(eventq_irq_cfg1, SMMUv3RegBank),
> +        VMSTATE_UINT32(eventq_irq_cfg2, SMMUv3RegBank),
> +        VMSTATE_STRUCT(cmdq, SMMUv3RegBank, 0,
> +                       vmstate_smmuv3_queue, SMMUQueue),
> +        VMSTATE_STRUCT(eventq, SMMUv3RegBank, 0,
> +                       vmstate_smmuv3_queue, SMMUQueue),
> +        VMSTATE_END_OF_LIST(),
> +    },
> +};
> +
> +static bool smmuv3_secure_bank_needed(void *opaque)
> +{
> +    SMMUv3State *s = opaque;
> +
> +    return s->secure_impl == ON_OFF_AUTO_ON;
> +}
> +
> +static const VMStateDescription vmstate_smmuv3_bank_s = {
> +    .name = "smmuv3/bank_s",
> +    .version_id = 1,
> +    .minimum_version_id = 1,
> +    .needed = smmuv3_secure_bank_needed,
> +    .fields = (const VMStateField[]) {
> +        VMSTATE_STRUCT(bank[SMMU_SEC_SID_S], SMMUv3State, 0,
> +                       vmstate_smmuv3_secure_bank, SMMUv3RegBank),
> +        VMSTATE_END_OF_LIST(),
> +    },
> +};
> +
>  static bool smmuv3_gbpa_needed(void *opaque)
>  {
>      SMMUv3State *s = opaque;
> @@ -2622,6 +2670,7 @@ static const VMStateDescription vmstate_smmuv3 = {
>      },
>      .subsections = (const VMStateDescription * const []) {
>          &vmstate_gbpa,
> +        &vmstate_smmuv3_bank_s,
>          NULL
>      }
>  };


