Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48640606A333
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 08:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YguzxWPS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZOaf-0000fI-W8; Fri, 04 Dec 2026 03:24:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZOae-0000ew-E1
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 03:24:24 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xZOac-0005j7-II
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 03:24:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796372661;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=daG7wWeDRVNi2Z4Jn1lk+bmuQle95p/gfh5vZc8Tj9Q=;
 b=YguzxWPSjMY9IdjSejN5C7HKOpYJBe+Uol5pleojr1+yDARtXeINLtQCnrL0x+lam2cgM7
 wQ5wupZmZPGdDXHxCzlewTiRICd+JZdI8zX6Zc4qtyvhCDVAUz2Vya9eirjrJkMzPIK0gw
 owuARnFNkwx5Z3uoR6drwqeBiQt5qJU=
X-MC-Rep: binary re single
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-590-VqPpKDbfPzaZiV0yvQglVQ-1; Fri, 4 Dec 2026 08:24:20 +0000
X-MC-Unique: VqPpKDbfPzaZiV0yvQglVQ-1
X-Mimecast-MFC-AGG-ID: VqPpKDbfPzaZiV0yvQglVQ_1796372659
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-48e0ef019a4so500602f8f.3
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 00:24:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796372659; x=1796977459;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=daG7wWeDRVNi2Z4Jn1lk+bmuQle95p/gfh5vZc8Tj9Q=;
 b=K0uJ3zgD474tS2jlhWbeVipLzbM9d83rZaeAe3nUcPB8QXIkpzJX8zglQ+WRJ3MIwY
 ZHA3UShUaVwemLpKmgkNqmwrRWihTdj98ezIlVw52Y/pbYpCXwHUyTGN0TjYG2hjOaYA
 4JBTd/PLMHQtkJ7XczbHUJ9rJdHODEuSphUpP8XFGpMn6iXAim3x/aZbCtiPM2xEFMNO
 x35oe9fD22TYu90VYMOHJXTrBLaigDZlsOfHSdHJDKYhA0EgWih+iein39hlX5CifhSW
 zn1kXNry77uig8blkRTMmqxBMckLixSA+HILgGFFQLs3kWPfvASnIz6ba8GmjOx0K7Ab
 O8cg==
X-Forwarded-Encrypted: i=1;
 AL+hErHS6jlm2oyVUGpAgzPq2TN+SihFrBDnIbN14lFBr7sJsTE7VtScoCNH0ljfjMTX/O88khVFuxlgFw==@nongnu.org
X-Gm-Message-State: APuU4Z/cdD5zSsK5dM4vnAP4ovCX/XhodwKvrEQ0GIhtEwMNLlbbMEDl
 j7nHKvrsivyJY3Z0KRc67b7BnKwNC4UBwT1wVyPO9s01UdKIMHA9WLn/a1ktp362wjZRDJ449B7
 D4Xn2dh+yCdoY/IKJyGxT+6wGYPZEsG2728DjR7vp6oodyeT6UxVE0iPl8oeJPQ==
X-Gm-Gg: AZFdTZebL/06MXl6ioMCmmvnp5LfsSCa72fanKdaWsjdolFuucar3t+m337+1/oHaXh
 Boxh/S7mlGg5Da5BzLUQ5q0w16UPqK0rWyELH23LeMmEcq15gAo1SWwfKYFXzM5l/TrN271SKbv
 yQd8OeF3/mW2Y9IqVZAHBBbomfSbOjuV9Jmw+WYoxJHacBlSWAbaEjbwmWQhcZuYwrRXNFkt3d8
 0kgw1iplkYX9fGvBTX07G6xC3GC7byIamYuHpTutwrR8b79mbvzmFeq0q8s7Ilxj2NVXXWDWSAA
 w+u+Liy3ZjZj5IdAMQ67KGfDb2gNMDo6mTYr+TaKXjHMVYQB+lLl1zhsgfs9O7rweWSN4mpbTkv
 mwBMPtZj5uM55nTcqAztzbRhFepGJWnntSxLPkMS6aKPldq+ZP6ZAl+DomY9pYgWy21JIP4eq8A
 ydLD1TZzUkvcR61G8=
X-Received: by 2002:adf:e009:0:10b0:4aa:5396:a792 with SMTP id
 ffacd0b85a97d-4d1e974de7fmr1640290f8f.23.1796372659395; 
 Fri, 04 Dec 2026 00:24:19 -0800 (PST)
X-Received: by 2002:adf:e009:0:10b0:4aa:5396:a792 with SMTP id
 ffacd0b85a97d-4d1e974de7fmr1640253f8f.23.1796372658993; 
 Fri, 04 Dec 2026 00:24:18 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174d08a6fsm3984228f8f.56.2026.12.04.00.24.17
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 04 Dec 2026 00:24:18 -0800 (PST)
Message-ID: <ef51c6c9-c272-4b4b-a95e-1d3752c69221@redhat.com>
Date: Fri, 4 Dec 2026 09:24:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 07/35] hw/arm/smmuv3: Reject Secure STEs with stage-2
 enabled
To: Mostafa Saleh <smostafa@google.com>, Tao Tang <tangtao1634@phytium.com.cn>
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>, Chen Baozi
 <chenbaozi@phytium.com.cn>, Jim MacArthur <jim.macarthur@linaro.org>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161615.3642821-1-tangtao1634@phytium.com.cn>
 <axGPK7k0eDAIRkoz@google.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <axGPK7k0eDAIRkoz@google.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 2APnE1pFAW-xnkaK6aw2K98FbyHeaQIfkJLE6CT3z7U_1796372659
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



On 12/3/26 4:47 PM, Mostafa Saleh wrote:
> On Sun, Nov 15, 2026 at 12:16:15AM +0800, Tao Tang wrote:
>> Pass sec_sid into decode_ste() and treat a Secure STE that enables stage-2
>> translation as an illegal STE.
>>
>> The current model does not implement Secure stage-2 translation, so reject
>> Secure STE configurations that enable stage 2 and report BAD_STE. This
>> restriction can be relaxed when SEL2 and Secure stage-2 support are
>> implemented.
>>
>> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
>> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
>> ---
>>  hw/arm/smmuv3.c | 9 +++++++--
>>  1 file changed, 7 insertions(+), 2 deletions(-)
>>
>> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
>> index 06684f07242..a5210d845a3 100644
>> --- a/hw/arm/smmuv3.c
>> +++ b/hw/arm/smmuv3.c
>> @@ -596,7 +596,7 @@ static void decode_ste_config(SMMUTransCfg *cfg, uint32_t config)
>>  
>>  /* Returns < 0 in case of invalid STE, 0 otherwise */
>>  static int decode_ste(SMMUv3State *s, SMMUTransCfg *cfg,
>> -                      STE *ste, SMMUEventInfo *event)
>> +                      STE *ste, SMMUEventInfo *event, SMMUSecSID sec_sid)
>>  {
>>      uint32_t config;
>>      /* OAS field only presents on NS-IDR5 so we use hardcoded SMMU_SEC_SID_NS */
>> @@ -650,6 +650,11 @@ static int decode_ste(SMMUv3State *s, SMMUTransCfg *cfg,
>>          if (ret) {
>>              goto bad_ste;
>>          }
>> +
>> +        /* The model does not support Secure stage-2 translation. */
>> +        if (sec_sid == SMMU_SEC_SID_S) {
> Should that use the new function added in the last patch
> smmu_sec_sid_is_secure()?
> There are few of those and (sec_sid != SMMU_SEC_SID_NS) in the series
> so probably worth converting.
agreed.

With that taken into account
Reviewed-by: Eric Auger <eric.auger@redhat.com>

Eric> 
> Otherwise,
> Reviewed-by: Mostafa Saleh <smostafa@google.com>
> 
> Thanks,
> Mostafa


