Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ECD606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 17:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jc2hSMQr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YpEyzoeH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY5Dh-0008S8-UI; Mon, 30 Nov 2026 12:31:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY5DI-0008Nj-Tb
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 12:31:03 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY5DH-0000Gc-8i
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 12:30:52 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFkEgP3209203
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 17:30:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 JA7qHPfdBLtFS2qBBQt0mfgrbzI4rGMOPXZMZ2AcLk4=; b=Jc2hSMQrpVe8IC1I
 cwZjnVViMy2607Xm6DcqgbEJ75g+vzgLtFOgEOsOaYpVDjMR3Q//L9L7jtE/QpKv
 JFssJmjXFEaPvxXsq8eQr2u8XC+NZfdcTrHgcQHD34Qnz0NYN/3E4soffEld+snS
 aTGv9QtiEvnt0qAA/jt7tg+hovQzjT52GzQpZRt7jzCHCa/HHtjyL3XGBw58Q4Zy
 nzu59VghgzjGfL5CVT9ylsX714NPXmDnylApuKF50LlJmbWioly+b/M5VeexJVD9
 6h6fjSvtgZteEpdDqikf+bUKCkXyDEXNg5heVeZ+tOKpH8cWflCr6nClP+liBt4r
 7Nc3wA==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0t09t-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 17:30:48 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id
 00721157ae682-8b0f1c06332so156229167b3.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 09:30:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796059848; x=1796664648; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JA7qHPfdBLtFS2qBBQt0mfgrbzI4rGMOPXZMZ2AcLk4=;
 b=YpEyzoeHC6Xme23VfWyNTihox5xq9aVS3DOp8tsf9YfXKx2Za1LDAWBoxAwZ8bSyh+
 gEyUdVuBwIFiBIC1UJywFp+FKcsuWcvc1o2X5wORXuNaWX0LtLKaOdI7sJi1aTP0Go9P
 CyYvYpq7i5C7sapAUo86FVLcSMAJg13xpbly5M4V9Ch1bkOPz6/zsxRR92U/KjmTBH2m
 c3Nnlhseo41M0Lvb7FXoCoc0+CBtRChxTBvFFso3F4uPSJH9zynaT8SCGBDyo/GomUWg
 h+XAGMiks5X8G9o9S18vjOs8ktL7rwKKRyKPEhjmw0JwlRvFU/EV5IgKUEg8yqY8Vtdl
 JwnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796059848; x=1796664648;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JA7qHPfdBLtFS2qBBQt0mfgrbzI4rGMOPXZMZ2AcLk4=;
 b=1/SQtRJNrPRXfDu3OgA29b7D2/WcjKaQ+XuxH88AX9p44EJj0A1c7wpr4L7ShnTWZ5
 laSBrYHKNB6oYg4GpEJZi/SHzTdVa1Jv/cBCVw2WF/LrW5sWrGu6/gd9rFQBNjagh83k
 I68YKcjZ36cjcjCfc8S9ymNIakNtVJoHTZKdtU1l3+MrYnPvfVIi8/ljeKUfGnM64w21
 LK2sC9f0fgY6RsBb+qc0xopb5+GXhi5IbFGsNxC31Rq9fW/z6oRr9cnin+GOqSJYDBoj
 0qFCNOhj6fSzRfJFc4O9UpMbAkKKtAQtzDpO3lQmiCzbGpS+tyuh7Ir+MbY4smlvpGS2
 7FXw==
X-Forwarded-Encrypted: i=1;
 AL+hErG570UV1E1nzMFtgDGuS2HmaUTPF7T3MmTO1XJHz0MlbPNA8msqiyt/TwSfLGB6cEK0CmFphV85Gw==@nongnu.org
X-Gm-Message-State: APuU4Z9BGrpN+88EkVlb23LmeUFltDQkF8W8ytSBXWmD8ZaAku2zMtAc
 tFkT62o9PAN8COAM8alBimN+UQHU2i3kLjosASGE3bsYIvuoLvfse8RkkmUxBRr2dld/Bz+DHln
 3EBf/YpoqhgNw0tLLa7zLKAmqYOfKrF1qB0HG9J9YSzmh0JxN9DpC54o=
X-Gm-Gg: AZFdTZc95rpFmP3u/3Q+cxIz2VCy0gwmoIAYl8lhRHCxoH5loYC6F2/KED0WBTpbtck
 LIjlH23YOQtMg+v6yoVz/FwhhWtkCQwRp34G0q8LTE1e3pLwpWy1Jss8xGs/jqNkjE/EE0an6i5
 xWh9e6g6YEgmC1PGKd5Xpi5Eu7+NHH0yfRc3FQafRb9/GwsxrKjnft+N8kdOkPoVr2syxcO0DHT
 cfRf/xris8aJdbBic0n0Axxc/LxEAPtFpOEeDoasm1LO521P2ZtDAMydql+ELBH/cP38T3Ti6Al
 e8Gyu0dqzsqs+j2bIwkhhLeDdJl4UyEZ0Nm7G8CzTfMs6/UW6MFo3AuVmCyeiZp+ng8PWJMaOYf
 //T6h2s24lE+pg7RceWwkcOZ93iTvFIPwh7lpCdndamhX08rDP3VtdfmLmwkac3fWZYs5tfFusx
 neUmUasremrl5NxhIFh+TYACfUKSuLovxm7XJM
X-Received: by 2002:a05:690c:dc5:b0:8b2:e86a:8f0a with SMTP id
 00721157ae682-8b5205197b8mr156099977b3.59.1796059847970; 
 Mon, 30 Nov 2026 09:30:47 -0800 (PST)
X-Received: by 2002:a05:690c:dc5:b0:8b2:e86a:8f0a with SMTP id
 00721157ae682-8b5205197b8mr156099687b3.59.1796059847471; 
 Mon, 30 Nov 2026 09:30:47 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b9add26sm66352924f8f.44.2026.11.30.09.30.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 09:30:46 -0800 (PST)
Message-ID: <69b696a1-4679-4d7c-ae72-cf3ec624f48e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 18:30:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH for-11.2] tests/functional: skip tests using deleted
 Armbian package
Content-Language: en-US
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Cc: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, =?UTF-8?Q?Daniel_P=2EBerrang=C3=A9?=
 <berrange@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>,
 Niek Linnenbank <nieklinnenbank@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Thomas Huth <thuth@redhat.com>
References: <20261130162700.3580719-1-brian.cain@oss.qualcomm.com>
 <47c3dbf6-22d7-48c1-aace-888d58558252@oss.qualcomm.com>
 <87tsky45s4.fsf@draig.linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <87tsky45s4.fsf@draig.linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: aoxtwiAt294wOCOXl5Ro27cUKkWGn0py
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2OSBTYWx0ZWRfX296S7nathWt1
 zEfvv15lCoJQZzQSj81oR14G3FA2BnQmzi7u2WKFaIgMRz3aJA4qdBqSXvl0njUT/tV6YNjM+db
 sqPlsHI6ImsrWgBxxjd3OQiugstPgZk=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0db2c8 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=20KFwNOVAAAA:8 a=ehYRL7wMAAAA:20 a=EUspDBNiAAAA:8
 a=2IIBheysc4N1s-WlEhcA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2OSBTYWx0ZWRfX98p4oKQV3vZy
 36CKE987Okscwfkq6jwr87DrK8tfwfaUe91sLsMGy250cOn7L52wd6Ysveilt0EBTGgFucazCwm
 WQNI7tPffJ+nfhJMofj+2mtgbXKT4Qw+6SlH6zE3LzNzn3gwT8T3nKMXkfCT8i0ahlL2McSJof4
 YWblKk64kHtw4h+lDHglf168ZIdTkbQOoPzHyfu/wv8OzZt+MR1YMO99gvntBG8AYQtJzRTSEbf
 WRWztsoaRQR5+k7UMEduVCAAmhGqCLg29f2DX/H6Y3JdWa1TpfCpERaV3CqIF3201aidSSi7rFr
 c7KrhNJEBEw+gtBOt2nzzFDPVrbAxGI9YTmCJRKai/8qDth2KZOdpofG0b1hIu6X9NNHlE6cYxe
 TMOwP7MglIBSetoGkQ6pwYrFGKLEuZ60alMtRJPm3/hmTdmmQ3mtySbnGRmiu8Ll4oB00rcVqqJ
 R1eLKaXta4Z0SV7iiJQ==
X-Proofpoint-ORIG-GUID: aoxtwiAt294wOCOXl5Ro27cUKkWGn0py
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300069
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 30/11/26 17:56, Alex BennÃ©e wrote:
> Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com> writes:
> 
>> On 11/30/2026 8:27 AM, Brian Cain wrote:
>>> Link: https://lore.kernel.org/qemu-devel/20261123170050.4166517-4-berrange@redhat.com/
>>> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
>>> ---
>>>   tests/functional/arm/test_bpim2u.py     | 22 ++++++++++++++--------
>>>   tests/functional/arm/test_cubieboard.py | 15 ++++++++++-----
>>>   tests/functional/arm/test_orangepi.py   | 19 ++++++++++++-------
>>>   tests/functional/arm/test_replay.py     | 10 +++++++---
>>>   4 files changed, 43 insertions(+), 23 deletions(-)


>> I cached the asset at:
>> https://github.com/p-b-o/qemu-tests-cache/releases/download/cache/
>> d960131bed01a8bf48882ff133a37826dfdce84138f9a82e0bea331ba795fe78.deb
>>
>> I'll let the tests folks see if they want to use it, or update to
>> another location.
> 
> We should either update the tests to use an available package or drop
> the tests completely. It looks like Armbian is still going so it would
> at least be worth trying their trixie images.

These cases are useful for my area of maintenance please do not
drop them, it is still cached and working for maintainers and
developers to run tests since some time. OK to mark it skipped
on gitlab or if no cache available. It isn't because nobody is
willing to serve the files on public places that tests has to be
removed. This has be discussed over the last 5 years and there is
no official decision taken by the community on how to handle that.

