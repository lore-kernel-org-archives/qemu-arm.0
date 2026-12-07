Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36C76606A681
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 10:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bk93YQQZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hMb6yu2S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaWLA-0000f0-0Y; Mon, 07 Dec 2026 05:53:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWKu-0000dn-1x
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:52:53 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWKr-0002fn-Uj
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:52:47 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7APqpl1527210
 for <qemu-arm@nongnu.org>; Mon, 7 Dec 2026 10:52:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 nBJ432RmryiIZcoAyyXp8UdJw6dDl5rSYLahRhCIhXc=; b=Bk93YQQZzRSPePy6
 RRF6VBRINyYuJHpinWjPsH8/TgXxSxNKFCIdGwCpYJQLPu8MnGtFrTtIEZAVFb+O
 vkRdL7H6a/MqqUHqMV0w+0ZwsiGxihXjfbjLXDFY5rOxPtmTnUEJ06NxpJGlrKum
 QggG3cOqd9ArlXpDQNntQvgaXhSLs+h4WZWiM9h7NV1nzZfWNOrExUWs+U2fc/Ei
 w/tobg9q8q2YmVuQYC23IMHxrF8i3fXBBzqQ7cbEbxwQUAI7jT9W72rUg9rBAU+o
 MEcH2nfY0ZTFYGBE5Wyutj2S7CS4XxnRegLemVRS2XcU56nPJD/HTJyQxPdUnFCJ
 dEfmJQ==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com
 [209.85.222.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsg5gt-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 10:52:43 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id
 a1e0cc1a2514c-990aa76e3daso714454241.1
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 02:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796640762; x=1797245562; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nBJ432RmryiIZcoAyyXp8UdJw6dDl5rSYLahRhCIhXc=;
 b=hMb6yu2Sa0UlYPMx/wzh/YtxhmyXpsMyx9hDk4c9xqdgsxcPwlwX22oA/psn9p98ks
 eXlcTbT0weLrU3FnuEsDb70kJpIDh1/0XT1hw4BOgfZRTB6lYD5X1x7jpXCQgbEMlRvf
 WO5WQifI0DPuHyJqdn116j9P1dcvSE1bJcK2JVy4qTCtWiiFQTHQg7NZn7HRegB9fEMS
 lXjH8LsaAPthUc26oniYrwxWxhg2yiHtOckEL3/kyFN/JQBoNHDcDA8+ycvPCDS6KoQG
 AS177NYzN0sYbTx+xfYgK+e8+77kkJbd7UOmf479vikqSwZptZWiQjkJGpThPJoRzWEZ
 9OBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796640762; x=1797245562;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nBJ432RmryiIZcoAyyXp8UdJw6dDl5rSYLahRhCIhXc=;
 b=jEYC0uNCsZ5EST5FyYbL8clFHKylf90jmMuz8MeOadpDF/LBWKFlXVoDy6Tqd/eMh/
 7Q9tFJHj84jE3Cava09yxuu3KHmK03GpHo9zPz98HQF4V5TPM4/O8x8lmLzSY90nSbWI
 tpl+1EaIWxHKWFFWn+4f98EYdriwIhI0oPbJH3vl5O4N6a9MRxFaAK5Olv2MlmfIirTL
 CvKMbeAhxMsWFCmwIMI7XjtjQYBauJR0ztEAOIesJ0fuchcopzqL3Timd7TnpC0/FhPV
 kQe1zwnliruFjdGZ1a2P0QZTdQO1E2m/Mu8bkiQiWi85d/zGM+UAbZaujOaIdcMLu5gl
 5NbQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFKtKALMhbAeVT5ydHbcXgswiTxy5Ieuu9rAZ2EVuUmKXnEaWNYhkZNUfsiv6XTfspkg/kd6sePpQ==@nongnu.org
X-Gm-Message-State: AB4q+uGgEwa/7gPhaHg6U1GRF81c8VDqi7++C0tsZkT7zDxwHhJBGFko
 nDS5jGT1lSlRlACWO1y4z1IWsiZeFdDEA7iDHvSgwTvPykyqaB1uPZjK5I/MGMats8jbrEDTbHA
 9ILNmFNTPnSPZoZfwb2X/haCXBy2IDUpPc2ZkmLdMo6IB+BKUA//8ATc=
X-Gm-Gg: AZFdTZcA9rH2SPOnVJ819h5EdM9gzYOcQsKMIywVv+8QJTYS/9QqfpSZkM4HPZg+PSY
 Krs1C3aMcISbgZ9mnwQDRVuj9go9xrmQogGPWWqFvHErlZabh1xbKLPwb/60Yt3fhZYAb/OQjNO
 Sh20JZLJ3wlwN1PawQTxqb99w07tc+cuhw5AyvLndEZOVOrPlUa9WLnWT1/UWbNMVr4V4Vy8/8G
 TyQN91JcmRQ1Ku4h0+VKAftSNDsVPuN+qWUX+wVXgebhFUUxSyn5ofXd1XJBeG5q3oMprmdCfry
 qXJh85LdqG5qIn18ko8rjnQhDVSb0axD7d9Cw2v7aHbDFDmmQVdee5GPPV/1FGcdIr5fD9nozKC
 wYqdeIc9Dw/xVFYHNlMXHHA6QoLudoqf/1xAvlvSFUGvIDgvvq4PuWGgFE1kPFFX2beECaXJxFO
 QztPnREA==
X-Received: by 2002:a05:6102:5107:b0:7d2:76af:fcce with SMTP id
 ada2fe7eead31-7daec78376emr8173432137.9.1796640762005; 
 Mon, 07 Dec 2026 02:52:42 -0800 (PST)
X-Received: by 2002:a05:6102:5107:b0:7d2:76af:fcce with SMTP id
 ada2fe7eead31-7daec78376emr8173409137.9.1796640761516; 
 Mon, 07 Dec 2026 02:52:41 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1723b8ab8sm22979765f8f.20.2026.12.07.02.52.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 02:52:40 -0800 (PST)
Message-ID: <ea03ee71-2c32-4184-837a-6e0fe3549c06@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:52:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] hw/block/m25p80: fix erase past the end of the flash
 device
Content-Language: en-US
To: Alistair <alistair@alistair23.me>,
 Yifan Wang <w-yf22@mails.tsinghua.edu.cn>, qemu-devel@nongnu.org
Cc: qemu-block@nongnu.org, qemu-arm@nongnu.org, kwolf@redhat.com,
 hreitz@redhat.com, clg@kaod.org, peter.maydell@linaro.org,
 jamin_lin@aspeedtech.com, kane_chen@aspeedtech.com, farosas@suse.de,
 lvivier@redhat.com, pbonzini@redhat.com, bin.meng@processmission.com,
 tangtao1634@phytium.com.cn, Chao Liu <chao.liu@processmission.com>
References: <cover.1794558546.git.w-yf22@mails.tsinghua.edu.cn>
 <2b14e487c5719cb70f78515304293990c0abdccd.1794558546.git.w-yf22@mails.tsinghua.edu.cn>
 <c3b6b057d1ee4b070c36e43b46573749722dccd7.camel@alistair23.me>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <c3b6b057d1ee4b070c36e43b46573749722dccd7.camel@alistair23.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX33WqOJX/dALD
 gusJaz36TpnKUZ/BmeI88DV/F4W21hLMiPujYzIS3lww8iQOk/PlvZoUh00+FKCWHNa98oA7NDb
 n6fLxFcwAI+O5ZZBtroaXPcqnfwtdDY=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b168ffb cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=Qi5RYP-SFjrfaBUm:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=p0WdMEafAAAA:8 a=mDV3o1hIAAAA:8 a=VwQbUJbxAAAA:8
 a=FRSEYCzRAAAA:8 a=lbBxape1-c7QFs70gbkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-ORIG-GUID: Yt_YkCKuS3IFrxbJtxdNRxY36FONsmnB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXwQ3ttwDJMDPy
 7XZq6nz4lzBbBWT2foPgTy6+jrJXHCwEjZcxnL/qpz6Z4DCa4OdJjJpM6XhMO5HaWUkjs0wypd+
 yyDGbgu7iKATIU9bVGqDiBzTgx/PTnMi6/TkVmbVP59DNN51LxY/3jCMIajuSyndaFMkj6S9aXa
 zsBL5SARN8dLzshsgH4oEhLyPPEdWMyD6Gtk57v/WsMwuqczgn7HrKfPd9LrJ37WD/6DxAYVkKR
 7M4QIxEGBgfpFfYAB7LDffCGs8+Wc1sT/cgA05oIMNnM26mb/CdDoaFJa5NTi63qmz7dN3IZCFF
 bXkz/w8ZxHg9faCyLgrA1QnA8SnpWckPZmBiZbgvw4l1OlUw3pBs3m5HvDeuPH7Cnc9foWppbUp
 L0634X+Ui8yu1Gy0GeMHnu0q917LCG8pouEotdSMhcqWexNbV5kOf6lk85RA8f9Tn5CO7CD3hir
 Ksas4Yzo22JitjfcSDQ==
X-Proofpoint-GUID: Yt_YkCKuS3IFrxbJtxdNRxY36FONsmnB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070033
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7/12/26 06:51, Alistair wrote:
> On Fri, 2026-11-13 at 17:41 +0800, Yifan Wang wrote:
>> From: Chao Liu <chao.liu@processmission.com>
>>
>> Erase commands are addressed at the containing erase unit; the flash
>> ignores the low address bits, so an erase in the last erase unit of
>> the
>> device must not extend past the end of the backing store.
>>
>> Fixes: 82a2499011a7 ("m25p80: Initial implementation of SPI flash
>> device")
>> Signed-off-by: Chao Liu <chao.liu@processmission.com>
>> Signed-off-by: Yifan Wang <w-yf22@mails.tsinghua.edu.cn>
> 
> I think this fixes:
> https://gitlab.com/qemu-project/qemu/-/work_items/4049
> 
>> ---
>>   hw/block/m25p80.c | 13 +++++++++++++
>>   1 file changed, 13 insertions(+)
>>
>> diff --git a/hw/block/m25p80.c b/hw/block/m25p80.c
>> index baf798c6b5..2a882c392c 100644
>> --- a/hw/block/m25p80.c
>> +++ b/hw/block/m25p80.c
>> @@ -639,6 +639,19 @@ static void flash_erase(Flash *s, int offset,
>> FlashCMD cmd)
>>           abort();
>>       }
>>   
>> +    /*
>> +     * The flash ignores the low address bits of erase commands and
>> erases
>> +     * the containing erase unit. Reject requests whose erase unit
>> is not
>> +     * entirely within the device.
>> +     */
>> +    offset &= ~(len - 1);
>> +    if (offset + len > s->size) {
>> +        qemu_log_mask(LOG_GUEST_ERROR,
>> +                      "M25P80: erase at 0x%x for %u bytes is outside
>> the "
>> +                      "device (size 0x%x)\n", offset, len, s->size);
>> +        return;
>> +    }
> 
> This isn't the right approach though, see:
> 
> https://lists.gnu.org/archive/html/qemu-block/2026-07/msg00293.html

Likely now fixed by
https://lore.kernel.org/qemu-devel/20261205163305.1623319-10-bin.meng@processmission.com/

> 
> Alistair
> 
>> +
>>       trace_m25p80_flash_erase(s, offset, len);
>>   
>>       if ((s->pi->flags & capa_to_assert) != capa_to_assert) {
> 


