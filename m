Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63F6606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 21:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DNCaJup+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjkVNzg5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY99I-0003yL-IU; Mon, 30 Nov 2026 16:43:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY99D-0003vI-NF
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 16:42:55 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY99C-0001z3-4H
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 16:42:55 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQKsD3838646
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 21:42:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 lBtQPqa+z5XoStTqHRPcPJ5tBX6gqO4REBDXdOt0nX4=; b=DNCaJup+/6mSywFx
 0tWAnB6isF1Vr+nQxRXFV2MJ3CiiTAkzP+yiVbwv3ZSPFu07GCn/4O/Qtx9cONmt
 irnmweyBLr7/JQy1p5S6ThxwuHOEUAK+llZN6RQCqBMWTMMou8z6GGFY+tbqev+1
 7zvEloeWiPc7QfZmI+n8A1dC7OlOEyJMNx+R2SvCjwack5XkLo63SrkexeD1dHXW
 H2XwqSYOMu1M/H3ghfAZ4yQEEf+rk3sRDQkMdxcjbVZ5KgoiW4N7qcO96mMAfZkI
 pAlkzHz30QG80n6JjIt95+mc4TjCpk/uU4KPEInCDYMQbPT6beYroftTXmvyDlEH
 fI30eg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0txr7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 21:42:52 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-949b0d322fbso1478868585a.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 13:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796074972; x=1796679772; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=lBtQPqa+z5XoStTqHRPcPJ5tBX6gqO4REBDXdOt0nX4=;
 b=kjkVNzg5lfaW1ydooBHHmcXBsrYpF4fuNGllsLfrQ0T3LmL8y5qBpIDl/bB9Wnx2Nl
 EP9nfx99hFE7TzpcUccddvKMyzvl0gc505+YO4KoaLg18TygQiTDaq4zCD3LSOLvQEmY
 1Yg2OhDh74YSpvly/O1cyRSB4EYRaizfenrWWOi0RIMp6LeEMDV64cnFH+T4NbFjiKm1
 teANOIokXitD2RGeJ3nSg8XDPe1PZcR55oIFIn/JXIE66LVxRJH8Y0VS2KQ2t8Ie3uAu
 71S8rwaf4g7xedg24DBmod7LVni7cOAxJ7F0ZddHiIBP8UY5LXbFG84q30huZ8k4ptzN
 G7PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796074972; x=1796679772;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=lBtQPqa+z5XoStTqHRPcPJ5tBX6gqO4REBDXdOt0nX4=;
 b=OID193qlKM+g9+tdxfWIVUT0yg/Xqc/mqQFm2tyKGTQaj/qmaUHpcFQNlRTfaLi3cr
 hIqgqOA6omFsW0TgfZ3nbruxkwJxWY68kNcQiD5jy65aJvd1A6sYV770xSxqP6PomlNn
 J/qs6W0Qz6kDQz6ftrgEZ7Vw5urM95bfmZv2TCdw/K9JDN6pSk0qDkMzvxfmey/wTrTw
 OJyHueIwdqd7jDM4+MT5Fwm5nS8YvNAwexcT/zwBWjSIsCbD8S3t1X8RmHEw5wwSCpA/
 pds1iWhjjWWPIKSRzXrekjkNt2cIpy+iwCS83pJU0g5qk/VKY1kBckLZwDe9TIYUO/yx
 JE4g==
X-Gm-Message-State: APuU4Z+j1m0u2XIrnDXHG0qAH0ruruCdr5B9b8RnRNtvP/I1sRcDhgPw
 qqof55FZ77iB+gPvHtTcmdwtTXwtPVMKexvThX488jBzC/EAVGp6Qp714QVlnoezk7OGHJu3XCn
 MoeX0UhFSXDFJTIQ40Z090+rRH4mVF1U821sblbcBgxxOGArD58TAOec=
X-Gm-Gg: AZFdTZeFkTs1v/iDYjyvHqUlN6mh8A/GmTjKcDGlRoy6FaW3qLBIH43oTArmt/FQuCY
 6FTCuTXQXTX0u3YN34x/dHnTyGfHnG4YLg+Zr6U2GFQnlRFl+gFUzcAp8ppvONNyLfHKmhpS0Bf
 xNEG/drUqYLlPSByCzNj21eYgBVNN7BDT3l7SO4rFNT36EGYiSnBCmAAaLTzEcr6pBmgf6QUwCN
 1awuFlJihceZK91NAN7TMLwOOSsEWHRHsgiBIgh0jR53R23+gYygJJ3IjsBY5z8Nj9JQiyut3Vi
 wwYJs3O7LZjBzdbqwYIs1vSHL/VMrpXG/Mg/fKKyCz+IMBOojDeU8jFHwWUHJY+UeThnh8ACVCf
 wuE9s+nLiL4DTTeuhj9pSO7NcR9ig56OPM0Hi+i1C5Z2MgxC36GRjrn5gmDtkchz01+8SfWWHvR
 MaXwqQWO/ZZ84nBEIGCxqypa+kTz3a+Cs=
X-Received: by 2002:a05:620a:28c9:b0:93e:c12c:f128 with SMTP id
 af79cd13be357-949bab0bfd7mr6322121185a.67.1796074971665; 
 Mon, 30 Nov 2026 13:42:51 -0800 (PST)
X-Received: by 2002:a05:620a:28c9:b0:93e:c12c:f128 with SMTP id
 af79cd13be357-949bab0bfd7mr6322116485a.67.1796074971100; 
 Mon, 30 Nov 2026 13:42:51 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm379333595e9.3.2026.11.30.13.42.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 13:42:49 -0800 (PST)
Message-ID: <b4712d6c-7759-4a93-97b7-c0ec1984fc1d@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 22:42:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/intc: gicv2m: disable KVM integration when not using
 KVM
Content-Language: en-US
To: Mohamed Mediouni <mohamed@unpredictable.fr>, qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
References: <20261130204811.60370-1-mohamed@unpredictable.fr>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261130204811.60370-1-mohamed@unpredictable.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Kchxa9-eRQbjy9k18FdgvKpftXunzmgA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NyBTYWx0ZWRfXxe2wCt97e5/p
 3DC3D+8XdlAw+tA/vlLA1xFipJRdEEcIDtWL9spGralVqyxdXkwVjNvWJ2Nt7UPb/GAOC3nfHLy
 zwmPyoLrxMrr1h55LeZ7QxFgUIwxyo0=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0deddc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=p0WdMEafAAAA:8 a=VwQbUJbxAAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=LfsA7Cq2GQzuzbZ-N0YA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NyBTYWx0ZWRfXwu6X30nq2msj
 dtEwvavnwhbTntVPI9onACEzoeLF2R6X7CSzXksttRBpO+31znHhT9DiN3/H0mSz7AO0G8o6GpA
 uGroFD9PX0FQg4c1ejcUMYTjiFA0dDl//1+4RakyCBnZWGSY3EOvzZiqZs104drkzus3NklJyFi
 x7Wi0daahSLDC1I0iOocZaMH5SduLwxB1hhy6IOQUXnHUgei5E6OhQxvNySqdAQADKxOd1rMGs1
 GpHgGweco9Lnzs6NrBEneY8WOUCIuJVfj8ijnWQqmJEB//lgcokNijsIA5jKDVxmxHRkRu6Q5w+
 i8bTDCwMFdfeOnBhOAM8GEddsBNw1NCJ5CyNvrCPdMHIJVYnl7bP+eEqb/5S4G3xn0EoFm8rZfp
 0th0y6Qbk26g+SuxUPJYmU2bhpgB7AM1OCcfUMQInK7maaoF+P+ZJzNmJvWGXlD1cRkOLcWxymA
 qVFPRjYTt+LJDFkykfw==
X-Proofpoint-ORIG-GUID: Kchxa9-eRQbjy9k18FdgvKpftXunzmgA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300087
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -11
X-Spam_score: -1.2
X-Spam_bar: -
X-Spam_report: (-1.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUBJECT_DRUG_GAP_L=1.561 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-20.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,SUBJECT_DRUG_GAP_L,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/26 21:48, Mohamed Mediouni wrote:
> From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> 
> Fix an issue where KVM's irqfd code path used
> despite KVM being disabled.
> 
> Fixes: 9718e4ae3 ("arm_gicv2m: set kvm_gsi_direct_mapping and kvm_msi_via_irqfd_allowed")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5022
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>   hw/intc/arm_gicv2m.c | 6 ++++--
>   1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/intc/arm_gicv2m.c b/hw/intc/arm_gicv2m.c
> index b343e17ca5..c05ab7860a 100644
> --- a/hw/intc/arm_gicv2m.c
> +++ b/hw/intc/arm_gicv2m.c
> @@ -156,8 +156,10 @@ static void gicv2m_realize(DeviceState *dev, Error **errp)
>       }
>   
>       msi_nonbroken = true;
> -    kvm_gsi_direct_mapping = true;
> -    kvm_msi_via_irqfd_allowed = kvm_irqfds_enabled();
> +    if (kvm_enabled()) {
> +        kvm_gsi_direct_mapping = true;
> +        kvm_msi_via_irqfd_allowed = kvm_irqfds_enabled();
> +    }
>   }

https://lore.kernel.org/qemu-devel/20250308230917.18907-10-philmd@linaro.org/
but 4e365e7d2a212580e7c17ee5a784db792b9d752d was merged.

Discussed with Cédric during the year, kvm_irqfds_enabled()
should be accel_irqfds_enabled(). (Generally we shouldn't
have accel-specific calls in common code). Anyhow meanwhile:

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>


