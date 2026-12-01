Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08722606A332
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 17:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SrikMd3e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VkHTOBwA
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYRTC-00082F-FI; Tue, 01 Dec 2026 12:16:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYRTB-00081w-1b
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 12:16:45 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYRT8-0007ba-6v
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 12:16:43 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1F6fWH2347371
 for <qemu-arm@nongnu.org>; Tue, 1 Dec 2026 17:16:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QOR3Ij/24HXk95LnDn+y3YtoUUk//24kil6FzYEbuAU=; b=SrikMd3e3jdY3iCR
 urSh5DSz3+35YNnNui6VrnDMFSBYRq+YRgIDGw1PJs8xQspASsUIxL2MJQkU1D6f
 SjdlMqBBaVHu6huoNhtfYOcHLknMnnauuqxrfzSdXpUz7K3C+qAm7NEFfBQM+Z5y
 g42q3Qpk1LXsTZThyNEy8ZBAQ49YERfO4HZzeWELuX2JgE3/Ls6EGVGnuNizstdV
 UXQ0j/35jMueywFfAEn1EsT92jfKvWP/qLynRbjWOPGrdWLDpRkmBRDXaX8/WIbZ
 RuFqfAdHTz7UCQMeu8XXCO/DXRmQa+ZsPzq2Zo6yK2zhylnYzWSBvUMN0SEdrHNf
 EtW5DQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadjnq7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 17:16:37 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b501e92b97so118958687b3.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 09:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796145397; x=1796750197; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=QOR3Ij/24HXk95LnDn+y3YtoUUk//24kil6FzYEbuAU=;
 b=VkHTOBwAC3w5hqeeVKsUwAWlw+k7VyfgCOFfqei0qexaU1X6uSfQePAxk5IBjW1Ejm
 CbEjE5XSMLOWf6qrhMGJGaMtCf1U/WwwCOSjtN+hhIOrQXXrBKeP9eGaHvN2pgKe/yEt
 j2xNTP/qJseFXHyBBKahU3++0P1Z9VSFfLIFyaptoRb7zlRrUK7DeAj/GSwOzNoT3S9Y
 L4sToiKNBKB9gGUGHIxo+b9sTDAy359eauhn6c10PYDUF978IX1s5M2P99bbDc4vAHrF
 JxXC/Y9yl0Hct1hX2vQxJUNjuSbgJBl8UpWuIZoNwnQpUBXpik00RCOMcELa975HUVtE
 6s7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796145397; x=1796750197;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=QOR3Ij/24HXk95LnDn+y3YtoUUk//24kil6FzYEbuAU=;
 b=endGh3q4jp/BhEmPN1Iq9yyYCxiyh8lbOCsdXSgNc+RbliNMn3qKeB/pdTJV7LFZHF
 0TDYvQAyHuNVXtKJcaD5KIHbgPdHvqdVIfAyJEOGhrtXPkHQ4ZCZbi1XDVC6ANT2SvkH
 IMNUKfFz0yG1C65+1fRv2neGL7om/Xsdas6Sdf6VxZT5FVzL3mEl/x2LwN3AJeQLC4jk
 6gx7R+O/YlvPLmTDNkhYDMagkz2N4KRKl2TTLiiyh4sBYs5+ciBpdo/dGRBc69pUSqJg
 ZeQq9IBzIvukn4uXMkZSsSkP2inpvtNnhG7pg9VnkKcPBByzYyzuZASRwrlNhCCcXSrF
 M0EQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH11p1Nz2BKtJeKD3HFpVhFTq2ZWDiwJ8x5Vs5QxUUjPODNdfghfO8EErBlF0+x5F+tmC96cDVvUw==@nongnu.org
X-Gm-Message-State: APuU4Z+usF6v/qelwV9drNzxj5rhtPpeB1NTkxTbq7uJtF/iv7LHyXr+
 gkeqSAqfG3e0fYkKWTV6fFlymELh81SB8/OwaYHMUcR0FDRwMPaWs31Qq4v/JT4ev1eL8QOm5m5
 VCIFntBZVpYY905jEc3Qo1Xr6O1bbRvcel7hZgb9qAsaukc9SiapaCLM=
X-Gm-Gg: AZFdTZfKbAJNiNunurT3SrjHUgPjm+FYoLiwJiACJP7sg5IEGLGf4QSl8tg0bkciM8N
 pX8MjaYEGPqMWCpzpjRWPwShT0g2f4BX0gFCtjDXSE1dcmpZY/j3NOm9BV48D8K/W5StiN0/ECH
 6hMTZ4nrvHE4LQqcDKEA9wvbTcgkLRPochbysiFG1Zrek32rnR9nWBqPjoAEss5GSwotC6xQM0U
 zmsxopHbS03pF8iG8CjB9j5hLPtLCmgCFcR6se2U82ePVsObtzIxc7EcY/+kkaHos+wjXq/HzNw
 oh5uHAoAzRrjzN3nw75ER0QypSiH8/tCswiGgaahk0aTx6HUCz3OGXwhO0c61Z7IJ4XtocIr2IN
 +f+KD5Swpv/OMVyUFt1R7q1NkrEGMyrC/4ba2TjJRcKybuY2m4m6+OtU2K9n+oc5IsGOYlP0JHV
 FosSr7jU8eYRHtADeDOa5oZFtpuUKtIA==
X-Received: by 2002:a05:690c:2a83:b0:8b3:5a91:61ce with SMTP id
 00721157ae682-8b52031b979mr145747987b3.13.1796145396840; 
 Tue, 01 Dec 2026 09:16:36 -0800 (PST)
X-Received: by 2002:a05:690c:2a83:b0:8b3:5a91:61ce with SMTP id
 00721157ae682-8b52031b979mr145747737b3.13.1796145396310; 
 Tue, 01 Dec 2026 09:16:36 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b10b2c9sm74487757f8f.31.2026.12.01.09.16.35
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 09:16:35 -0800 (PST)
Message-ID: <e7de7d64-7fcc-4228-8a34-363812a8e8bc@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 18:16:34 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/intc/arm_gicv5: Make lpi_cache hash value be L2 ISTE, 
 not pointer to it
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
References: <20261201113633.1083586-1-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261201113633.1083586-1-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 1fYA4TFtUObqCrWsyo8kc7_VaD1ruOlw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX1DGAKXFGQ+5O
 Dfhv/Jt6XOeTv4XL/9j9kASOKulBrraJvd/QYBcZCGLtD6znrTqtUfbYEv7vY1+/1+sIK0pErTs
 ma1SdaNP4IEIOsodgSeXCxtOGP1uyfjikHhRyo/xNZqtKD3gpx0kf0vexpS5RDz/EOElLljSMVk
 sx2FA2mwsh8G/1JwAFC3iN23e3x0orp/V35Dho+UWmMcmZB2L2WoNQIthkyxJc0YTG/beUPhePx
 NvQF9L7HvFaGTGFtzIy+XuZ6WUoCzZ0zS07pMrt5KfKbMMPvpsOfSUcBlC/01SrfQvJMs2X0y5h
 MZ5FRoDhTB5+NYixti3XYC4Vl2T+o1ueZ1Lqqs1lIx0Dkko1Za8NXBFsWElFIXt1lh+bunUj+30
 bgpi5SeKXpn7MTqHWCEFbcr9sfBl1dt5Rfw7Ft9sDYKfCH5kgo4Kz1jqaXZTECN01CN30J09S3S
 w22oRPV0yDo/19k9ZAA==
X-Proofpoint-ORIG-GUID: 1fYA4TFtUObqCrWsyo8kc7_VaD1ruOlw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OCBTYWx0ZWRfX6ySTcjFBqs8q
 8N2qMMZRyRbg3LRpJ7akMTzVavraFejoNEOLUVK/kKcmi4/wEcRJoYCqFr3PgxtGTvrCPmrpCE4
 nEupGdFfpr9XipzN0gIkxZ6KhzWjTNE=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0f00f5 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=ey6N4KfJh6ME9jKyWf0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010068
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/12/26 12:36, Peter Maydell wrote:
> The GICv5 model uses a hashtable to cache the L2 ISTE words for
> interrupts which are currently pending.  For this hashtable, the keys
> are GINT_TO_POINTER of the interrupt ID, and the values are pointers
> to allocated memory containing the L2 ISTE value.
> 
> Because the L2 ISTE value is only 32 bits, we can avoid the memory
> allocations by having the values be GINT_TO_POINTER of the L2 ISTE.
> 
> If we ever wanted to use the architecturally permitted option to
> store implementation-specific metadata in guest memory in an L2 ISTE
> (which makes L2 ISTEs bigger than 32 bits) then we would need to
> return to having hash values be pointers to allocated memory, but it
> is unlikely that QEMU's implementation will ever need to do that.
> 
> Suggested-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> ---
> This for-12.0 patch cleans something up that Philippe pointed
> out during code review of a GICv5 bugfix patch.
> ---
>   hw/intc/arm_gicv5.c | 67 ++++++++++++++++++++-------------------------
>   1 file changed, 30 insertions(+), 37 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

Thanks!

