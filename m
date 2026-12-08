Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B7A606A31D
	for <qemu-arm@archiver.kernel.org>; Tue,  8 Dec 2026 16:34:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=B/py8Myd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xay8k-0003aj-HX; Tue, 08 Dec 2026 11:34:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xay8i-0003aM-Pr
 for qemu-arm@nongnu.org; Tue, 08 Dec 2026 11:34:04 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xay8e-0001kA-QD
 for qemu-arm@nongnu.org; Tue, 08 Dec 2026 11:34:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796747639;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=9YbKQCdfb68IlLq+a3gboqxwXE2LBcoPU3BtB+xcIIU=;
 b=B/py8Myd0ZT2SuXsiKEmwymuX+VH8uhHH7szQFaqZqjHoL4CP9ssv08Axvqpf2K3RdAF4+
 j+Pi900EbbnDCF5hTdNqhwevhiqnzUKF4lqWt9UuacfMoTOgzE/3fMfT4uXz/z35ualLO3
 As80kwzMlQlO4YwiauWDCffbzBhu100=
X-MC-Rep: binary re single
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-78-ieU2gKKRMAep0TtdBsadgw-1; Tue, 8 Dec 2026 16:33:57 +0000
X-MC-Unique: ieU2gKKRMAep0TtdBsadgw-1
X-Mimecast-MFC-AGG-ID: ieU2gKKRMAep0TtdBsadgw_1796747636
Received: by mail-wm1-f71.google.com with SMTP id
 5b1f17b1804b1-4bbb2a62535so33001855e9.2
 for <qemu-arm@nongnu.org>; Tue, 08 Dec 2026 08:33:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796747636; x=1797352436;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9YbKQCdfb68IlLq+a3gboqxwXE2LBcoPU3BtB+xcIIU=;
 b=Bqm9ZWflBq4SMBy1JLKXzOLd69K3AKq7xeSVOjCmrDFUCetDvEWrHtTXN9M6+EVQ0n
 cQhj8iF12cm7QGRjmgVuX/jluoYkBPAfSYtlxUyWEVcJNxT0vTpt5KYaV4aUgIanQ57x
 4ue7pBPFJwrkf6/eo/Obwf5jp1HkIJgnL/d6nz6zFwnuLXVst3rqqa3ewnaGzBWapZoh
 gRJ2ci//o5rAcFPDka7te44egNJbAxuEF/axZcIsYKr4gKNbf0VgAB/Ew1/7VkM/mq4S
 GDC0M7KnoCFIzc+tXYuzR+Cu5RLhAyOQCLGwcps79/R1I3GcUrP88Nj96n9DbX/kFDB7
 r7Rg==
X-Forwarded-Encrypted: i=1;
 AL+hErGl39IkshrbEu0cu788qR1GHREMp8RNmBc2ktFGdj+JRuMa1nB8KVTT0mJO48lfiRGne/nc2u0jAw==@nongnu.org
X-Gm-Message-State: APuU4Z+LNUw4Aga0TxEQgTqaATCSgCnT1B/Z4JWca01Ik3DKiUu6/Sfr
 a/uK044qG/CJl5hgJf3iNZ4R+eTQiHCGgpa7bdeV3bcRdiZWXA4bYw0wZ9QWmou7ePM7b4yIHqo
 NvFmDUhWoPUwqGZPkC1zncAOBKFFkk1JuPXH8wdVF8duZjwFDc6aCdg==
X-Gm-Gg: AZFdTZeb/2y6B0MiHNj+09YnUGJywFqicvMWVYbBQZQWPlBU+TfVFnnONuSeirVJ+bD
 rwXkNCggB3XVCeACalbSWKQMci+55wDlB5JCOm+cKxVx1/sExePhW2om3OYskEweRoUKpb2NmLO
 kMRHHwixocBn7ZXxmdyZjJVpWhfGiQOq86ZXKwxzijZRl+d/Zggly489qg2BCMcg2N31RVQQd15
 d8LqcrjASVdEnPD9sQ8kWv1+PPrAxYVQfQ80R7K16IF1N+Dlr1cTa738KSan3uNwviOl+VbvPCj
 Jc+e/oERXnGFQGsl29woVIGM4+G0I05zT+3RQZFh+etxiuXd1+B2bWZgpN1uPac0V/MImnPYlub
 VjEHXRCG4BIP3j8ZHpkad8+dWwhnnoAjiEts0Lvgd0Fr76EFGU0c8FrQZtUKfpxuSgo43SjW9+b
 si+gBZgck9nAvkSAE=
X-Received: by 2002:a05:600c:19ca:b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc04a5e404mr97537275e9.1.1796747635900; 
 Tue, 08 Dec 2026 08:33:55 -0800 (PST)
X-Received: by 2002:a05:600c:19ca:b0:4bc:4a5:e2de with SMTP id
 5b1f17b1804b1-4bc04a5e404mr97536765e9.1.1796747635566; 
 Tue, 08 Dec 2026 08:33:55 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc07f60385sm110628225e9.4.2026.12.08.08.33.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 08:33:55 -0800 (PST)
Message-ID: <c6045431-ee21-42fc-9663-72fba4f6d573@redhat.com>
Date: Tue, 8 Dec 2026 17:33:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 20/35] hw/arm/smmuv3: Fix ATC invalidation command
 checks
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161915.3647430-1-tangtao1634@phytium.com.cn>
 <axGRiAswqP2DSflz@google.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axGRiAswqP2DSflz@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: mjc6QdB5LuQRxwjN_mFWHycyt0sqAwXrBvrfmOh8wjo_1796747636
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/3/26 4:58 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:19:15AM +0800, Tao Tang wrote:
>> Report CERROR_ILL for CMD_ATC_INV when SMMU_IDR0.ATS is zero, before
>> checking the target SID or whether the issuing interface is enabled.
>>
>> When ATS is advertised, ignore the command if SMMUEN is clear in the
>> issuing command queue's register bank, as required by IHI 0070G.b,
>> section 4.5.1. Use the queue's sec_sid for this check while retaining
>> the Non-secure target for both Non-secure and Secure command queues.
>>
>> Fixes: dadd1a0809b1 ("hw/arm/smmuv3: Queue helpers")
>> Fixes: f7f5013a55a3 ("hw/arm/smmuv3-accel: Add support for ATS")
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> 
> I think this kind of pre-existing issues should be sent separately t
> make the series smaller and also ATS is not advertised with TCG, but no strong
> opinion:
> 
> Reviewed-by: Mostafa Saleh <smostafa@google.com>

Yes if you like you can send it separately. Nevertheless

Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> 
> Thanks,
> Mostafa
> 
>> ---
>>  hw/arm/smmuv3.c | 15 +++++++++++++--
>>  1 file changed, 13 insertions(+), 2 deletions(-)
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index 98e45e33082..716520d5eb8 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -1669,9 +1669,20 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
>>              break;
>>          case SMMU_CMD_ATC_INV:
>>          {
>> -            SMMUDevice *sdev = smmu_find_sdev(bs, CMD_SID(&cmd));
>> +            SMMUDevice *sdev;
>>  
>> -            if (!sdev || !smmuv3_ats_enabled(s)) {
>> +            if (!smmuv3_ats_enabled(s)) {
>> +                cmd_error = SMMU_CERROR_ILL;
>> +                break;
>> +            }
>> +
>> +            /* Check SMMUEN for the issuing command queue's security state. */
>> +            if (!smmu_enabled(s, sec_sid)) {
>> +                break;
>> +            }
>> +
>> +            sdev = smmu_find_sdev(bs, CMD_SID(&cmd));
>> +            if (!sdev) {
>>                  trace_smmuv3_unhandled_cmd(type);
>>                  break;
>>              }
>> -- 
>> 2.34.1
>>
> 


