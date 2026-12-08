Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06887606A32D
	for <qemu-arm@archiver.kernel.org>; Tue,  8 Dec 2026 17:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=LA4Tk4YS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaypj-0004X2-60; Tue, 08 Dec 2026 12:18:31 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xaypa-0004WQ-0A
 for qemu-arm@nongnu.org; Tue, 08 Dec 2026 12:18:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xaypW-0008Ja-Nf
 for qemu-arm@nongnu.org; Tue, 08 Dec 2026 12:18:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796750297;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=T0hzILD87+vRq/FYWJ/0RTV8RnsN3NeDnx3UgcVDlzI=;
 b=LA4Tk4YSGXbg4BfylrCAXH2bm6IYIqYZv0upQ435D6Bzma0H7T1W4A0TjMtTzEX+hyX0Bq
 eEtBUCbzhGi0LHmu6QNfs4XvhqficKw5zvDkG9wWX7gVYncTeIhjG5QRpgjr9N+3JoYDQY
 YxOoGhZH1Zch8oSfe3bEJAGE175In3E=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-497-NLCOAQ7-OXCHOYc-nD0bsw-1; Tue, 8 Dec 2026 17:18:15 +0000
X-MC-Unique: NLCOAQ7-OXCHOYc-nD0bsw-1
X-Mimecast-MFC-AGG-ID: NLCOAQ7-OXCHOYc-nD0bsw_1796750294
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4cdb04d7ecaso67515f8f.1
 for <qemu-arm@nongnu.org>; Tue, 08 Dec 2026 09:18:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796750294; x=1797355094;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T0hzILD87+vRq/FYWJ/0RTV8RnsN3NeDnx3UgcVDlzI=;
 b=en03ZxfdY+WppoZDbIzOiFuo/ZmtuuO9DHfUwC/t3TwlHtw4qlkmquL51Dw3VqUy+O
 ww89tdFRQM1H2aa2lfVnj5D4znsYW+WD9cgwIHmPNXZwhwQAlf61rb7O4VO1YtJrCBnw
 2Y90ZYQ6auISslFy9ghA2VJpn6Mn62AMWuZ/3OBKoYLPs1O8y4ns8ep5G+zCOawh0Ccm
 8HU/iNUa9BTpfTMLNgOtNW9BrM4XxaZaEUZ8orOFJfG7p0w7PZubW9aTLX+gObeeHwv+
 GdLMSoq0TZcaByq+rKYmI9AHEioFBgIiu2Z04F4y/o6p8Tm1DvWOBT0qQbVI74ZbNdwb
 w0Tw==
X-Forwarded-Encrypted: i=1;
 AL+hErG06OBJ7AULx1hLZZlxmoln0dMqd57HXej+VCjpu2dKM+4BrX2GDa+rD6VRKResKIn67/L+Cquhtw==@nongnu.org
X-Gm-Message-State: APuU4Z9yjKmbwdulZKQN+QE5zZ47FEOXvkbqk83FD7oURdfzQOVAJlS0
 xAx1BxdYp1d7uqxKIQSLYF221/sgv16F0qv8uNIuTu4jCEXLI8shy2oezGnb25sw6Q4EAZ5ufFU
 7oo1xezpl2wWhHVwa7wEOMlM6PKt181GMku9ePGvCKrCo+D6nD8ieNQ==
X-Gm-Gg: AZFdTZdq0QT78VEr2JPdxaR/vcAMas2FhaiCMfRxl3ph7DyOjcQ4JhV78ZsuoX3b/mE
 kmMdlwkQspr3BrUy1uzqf/ZbX5Kmx4xixQCh7R+gTuYa94Y1KxGX12OfjBF83jcMALIufQVPYMP
 TXeQD3qCUbT4E1pGotufPDyKEXXGxnrsGk4A1GF1wNlK2oZyXUlrw/TpJf+RQTzyWRQa4MH9qbw
 Eqrrwv4bLfA0s26wn0cD4GvpNjdo9oRHg56Me14gRLXC7mbc1LC66RZm8fg1va0WqBercgbFXgs
 9oVLEJHOcGMtWGYDSntjTgWxV9tX2U6HIF+jVTsB7kaMiTJuSWeRX7FHbRxZNTCxajS7Rj6FCkA
 h3YNgxW016cSG6bYA+RJXJEtoyOaY9s2Qwo/qPp+5YuDHryR7VUVsaYnh/4RhArI12JbNbYTdra
 hEbjU1ORts9b5dymI=
X-Received: by 2002:a05:600c:630a:b0:4a2:133:45e1 with SMTP id
 5b1f17b1804b1-4bbeb8b91d1mr294225475e9.24.1796750294035; 
 Tue, 08 Dec 2026 09:18:14 -0800 (PST)
X-Received: by 2002:a05:600c:630a:b0:4a2:133:45e1 with SMTP id
 5b1f17b1804b1-4bbeb8b91d1mr294224865e9.24.1796750293622; 
 Tue, 08 Dec 2026 09:18:13 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c3b1easm95130925e9.10.2026.12.08.09.18.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 09:18:13 -0800 (PST)
Message-ID: <a34bd8b6-d8c0-46e6-a39a-3dcfb5b5c0d1@redhat.com>
Date: Tue, 8 Dec 2026 18:18:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 23/35] hw/arm/smmuv3: Guard stream table register writes
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161930.3647973-1-tangtao1634@phytium.com.cn>
 <axHMiqD3cE-bAFf7@google.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axHMiqD3cE-bAFf7@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 0QIUWcNvdm2_wNkWgW0uMN_Fw87wo3r9_VR07DgSEbU_1796750294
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
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 9:09 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:19:30AM +0800, Tao Tang wrote:
>> STRTAB_BASE and STRTAB_BASE_CFG can currently be modified while the SMMU
>> is enabled. Ignore their writes until SMMUEN is clear. The model updates
>> CR0ACK synchronously with CR0, so no separate transition check is needed.
> 
> According to the spec,
> In SMMUv3.1 and earlier, a write while SMMU_CR0.SMMUEN == 1 is CONSTRAINED UNPREDICTABLE and
> has one of the following behaviors:
> - The register takes on any value, which might cause STEs to be fetched from an UNPREDICTABLE address.
> - The write is ignored.
> - A read following such a write will return an UNKNOWN value.
> 
> So the current behaviour is OK also.
> 
> I am fine with that change but I think it should be sent separately as
> this series is already too large, and same for the next 2 patches, so
> it may be sent a long the previous ones also a fixes.
+1
Also highlight you implement SMMUv3.2 onwards mandated behavior which is not strictly mandated in currently advertised 3.1 version.
> 
>>
>> Mask reserved bits in STRTAB_BASE for both 64-bit writes and writes to
>> its 32-bit halves. Shift the mask when handling the high half.
>>
>> Fixes: fae4be38b35d ("hw/arm/smmuv3: Implement MMIO write operations")
so this is not strictly needed>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
>> ---
>>  hw/arm/smmuv3.c | 35 ++++++++++++++++++++++++++++++++++-
>>  1 file changed, 34 insertions(+), 1 deletion(-)
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index bd680375b1b..127be4ac8e9 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -1421,6 +1421,12 @@ smmu_cmdq_stage2_supported(SMMUv3State *s, SMMUSecSID sec_sid)
>>      return true;
>>  }
>>  
>> +/* Check if STRTAB_BASE register is writable */
>> +static bool smmu_strtab_base_writable(SMMUv3State *s, SMMUSecSID sec_sid)
>> +{
>> +    return !smmu_enabled(s, sec_sid);
>> +}
> 
> 
> This condition never changes, you can just inline it.
I would rather directly use !smmu_enabled() directly in the MMIO handlers.
> 
> Thanks,
> Mostafa
> 
>> +
>>  static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>  {
>>      SMMUState *bs = ARM_SMMU(s);
>> @@ -1746,7 +1752,14 @@ static MemTxResult smmu_writell(SMMUv3State *s, hwaddr offset,
>>      case A_GERROR_IRQ_CFG0:
>>          return MEMTX_OK;
>>      case A_STRTAB_BASE:
>> -        bank->strtab_base = data;
>> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
>> +            qemu_log_mask(LOG_GUEST_ERROR,
>> +                          "STRTAB_BASE write ignored: register is RO\n");
>> +            return MEMTX_OK;
>> +        }
>> +
>> +        /* Clear reserved bits according to spec */
>> +        bank->strtab_base = data & SMMU_STRTAB_BASE_RESERVED;
>>          return MEMTX_OK;
>>      case A_CMDQ_BASE:
>>          bank->cmdq.base = data;
>> @@ -1830,12 +1843,32 @@ static MemTxResult smmu_writel(SMMUv3State *s, hwaddr offset,
>>          }
>>          break;
>>      case A_STRTAB_BASE: /* 64b */
>> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
>> +            qemu_log_mask(LOG_GUEST_ERROR,
>> +                          "STRTAB_BASE write ignored: register is RO\n");
>> +            return MEMTX_OK;
>> +        }
>> +
>> +        data &= SMMU_STRTAB_BASE_RESERVED;
>>          bank->strtab_base = deposit64(bank->strtab_base, 0, 32, data);
>>          break;
>>      case A_STRTAB_BASE + 4:
>> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
>> +            qemu_log_mask(LOG_GUEST_ERROR,
>> +                          "STRTAB_BASE + 4 write ignored: register is RO\n");
>> +            return MEMTX_OK;
>> +        }
>> +
>> +        data &= SMMU_STRTAB_BASE_RESERVED >> 32;
>>          bank->strtab_base = deposit64(bank->strtab_base, 32, 32, data);
>>          break;
>>      case A_STRTAB_BASE_CFG:
>> +        if (!smmu_strtab_base_writable(s, reg_sec_sid)) {
>> +            qemu_log_mask(LOG_GUEST_ERROR,
>> +                          "STRTAB_BASE_CFG write ignored: register is RO\n");
>> +            return MEMTX_OK;
>> +        }
>> +
>>          bank->strtab_base_cfg = data;
>>          if (FIELD_EX32(data, STRTAB_BASE_CFG, FMT) == 1) {
>>              bank->sid_split = FIELD_EX32(data, STRTAB_BASE_CFG, SPLIT);
>> -- 
>> 2.34.1
>>
> 
with this taken into account

Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric




