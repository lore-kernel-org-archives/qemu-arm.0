Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE0F606A31D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 06:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l9gsVr7m;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kGv6m5An
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbBd3-0007NZ-Vi; Wed, 09 Dec 2026 01:58:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbBct-0007ME-Ni
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 01:58:10 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbBcq-000140-Az
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 01:58:05 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B91xocY3945367
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 06:58:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 //t2k+RDnEbd9pOkIRL5XX43UWy8uBWhHrt4IQ31dwU=; b=l9gsVr7mCoADjZ+8
 4dKFj8Lbx5zbxFDig8UoEfqpxxp7TUfTpBdMyXSWRDFQv6WNNimn8ZekjQhyPzhV
 RBlda+vJhTXNiZ/nOensBs82K/xa/1vjqKqDCTXQO7VCpLUgzhMQgB3CcSwfrY3P
 1xqcSRF0/EttNbYVNmhVhT/vqV2Is1ESCqefIRatPufOAYM2LXxwN+UgSU9mbWnJ
 ypfaWkfNBtwTj/FYN9ozyzs+bNRnvnanT7eVgSWk4+ad6IaWebVfcmnYR7aWEHgl
 rMEFYPTkP3Emnc8de+rU33t4QypfYupW9hlXjZE9w8wyeAE6zRZiQnXIWwcEW3KH
 FQDGiw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtmrxcf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 06:58:01 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55c5caceee8so10082871cf.1
 for <qemu-arm@nongnu.org>; Tue, 08 Dec 2026 22:58:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796799480; x=1797404280; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=//t2k+RDnEbd9pOkIRL5XX43UWy8uBWhHrt4IQ31dwU=;
 b=kGv6m5AnjvWBCjvyAzmhdZ7PHYSfu56hZ3yGeH1lftVA7mc/sV87dQ9rKJ2PQYNlc/
 Agt37p7jTha0We3sH3eHqg+VFb9LAwFIvFfJnWfY6CkQuw3RE8JHpP1Bd57SofFKaGaZ
 ieXHMQk5QKmAoc2mRtSNL8PU642p74T+1JWVZdkqzrof65KVt41BOK8R4RgoK+VuIN93
 J1KrvxuBjdcJ96h9aKfL9pnmeCEjuTKbFhbUujp9fofC75ABobynUkfm7skENeZA2DW6
 HY9YUlqKjP6m2+2l6tW2IpL6wVo0usQiYv77WhPUG3be6kwZODdgGdsVYQBvueI1EVk8
 gRYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796799480; x=1797404280;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=//t2k+RDnEbd9pOkIRL5XX43UWy8uBWhHrt4IQ31dwU=;
 b=CpZ+ib0RSbbjYsMta2ln+Jz7sY7SKM30omYv2WO+OWCeATxGTCAIjz6jPinzRNCe7u
 wPOi04c5V8VfO6EC6LTqD3lbeDzK9RXG4dT8PSjOo8ONGGsd8SDp8yNbCywFgisIkITg
 EwXl7Tm8l+izoa4lK8eSnivuDxvjiRyQVhvKMDj5PbcXE6XWlVQ6l0asGrEC0Y2vJ+oj
 VYuaOMybqr0ClgOjeXyTA+7JvRIcC1ZYesPCXW7ilCYiOQ6i78WTXcRHj5L9NzXJkLLP
 q1yAFv9qEcIw6i33EE1wFYBQERPZng2EuEXBF8QYSz1MssxAvnAwFAVmuh+92cadz4tW
 WgfQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGo7fuXvbTdDqrxh6HQc33MOlLQc1iZRuXM7y+EA9FAK17yhWG0ffOObpS2hfON9yu8OAS6jX+cow==@nongnu.org
X-Gm-Message-State: APuU4Z8vLjEGKLojgjLXFOE+spBziNFRoo/lMOIMk+e6LSVfUZ/2SltT
 jFToTZNiahijGYI63c85D+N/0pR0qF0Z+g5thYC8RmKb/1VEX6tFskho5nR1iFv+xXUx0I09zWK
 58ljzgn9ReLWPEX9nV2GQaSxj48rtp12KboWVSwS2FBesbNidu6CcRng=
X-Gm-Gg: AZFdTZdTXecC5E8rNNExtHCKi11NNGaCObsqxG9cumYFPiiaXbnnpwxI3m+9XQLK2QV
 2f/B4lhMtNWsD2Gw2s6K6Cmi8RZ4WYtLywp/xmy8hswdCy/zK9aQs15wAloMXQ4ymxMoZD83Enj
 t/3U4QEQH3tCeJXgznTsUhsN2qx7Qv6+PTLFxvQOelG45ZsghyR7YjejkryN+0wHgrHh4brDKYV
 sbo4XwZLa3t7nInzL3y3Cb9uMm6zCG7icN/BaKaI2lkTsxRQWEe5glT2kHuBCXF38ucfC5c4Haq
 afSUN3r5qqYPm2+zgYMcURGl0Vq31QS7VRwqNQKV89K+u2Go42MTdiaE/SKQwxZuUFnnny8g5OQ
 MqeD44vWO73iQt5+E2X5b+9EaaRvK8UgZdbwXywcUPUQL+ppoZWfnJ9bSQeu0R8nR4fy+o7vdvO
 DrsqT2dQ==
X-Received: by 2002:a05:622a:580d:b0:55d:330f:e2d5 with SMTP id
 d75a77b69052e-55e7da59c90mr21243451cf.35.1796799480391; 
 Tue, 08 Dec 2026 22:58:00 -0800 (PST)
X-Received: by 2002:a05:622a:580d:b0:55d:330f:e2d5 with SMTP id
 d75a77b69052e-55e7da59c90mr21243171cf.35.1796799479926; 
 Tue, 08 Dec 2026 22:57:59 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc0f2468cfsm28806905e9.5.2026.12.08.22.57.58
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 22:57:59 -0800 (PST)
Message-ID: <b08040bb-5f9e-4add-aef8-41045b7b00ad@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 07:57:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 00/12] hw/block: m25p80: Fix program and erase
 boundaries
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: Alistair Francis <alistair@alistair23.me>, =?UTF-8?Q?C=C3=A9dric_Le_Goat?=
 =?UTF-8?Q?er?= <clg@kaod.org>,
 Fabiano Rosas <farosas@suse.de>, Hanna Reitz <hreitz@redhat.com>,
 Jamin Lin <jamin_lin@aspeedtech.com>,
 Kane Chen <kane_chen@aspeedtech.com>, Kevin Wolf <kwolf@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-block@nongnu.org
References: <20261209005639.2765223-1-bin.meng@processmission.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261209005639.2765223-1-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=EvZHPicA c=1 sm=1 tr=0 ts=6b18fbfa cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=kTyJalQNDPByhiBcYdcA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: acn1sL4c9TfpYptF3kA4JaOxvbwZJYDO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX9hwET+JvnFrH
 20+vFhUa98H0lz338ssJ1XmSXFxooqgk3Ek7RWSWn4da0XrmxPYqmPRLJJaoIXSjVDatM6ZPkmY
 UsqWByrTWXv0YqKG2F9wL5o0zH1VXsM=
X-Proofpoint-GUID: acn1sL4c9TfpYptF3kA4JaOxvbwZJYDO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNCBTYWx0ZWRfX69yt0TcRMoxo
 K5JRGgEKqiz2mv7Valy96H/8hyXgoD5jQ2ferBYcd3+sAibc2wJmO/yNZp2Ke4kTBYIFqCIodc5
 Rv/Ietr9QoORYXEErtK8OB95bddqCFwyurR5aLjDPe033MiNzmaLEKZVaZ04Hmdwuh4tdB/eQvK
 MYuhicYTgxkF1+kHK++CfSexjyCKHJMew5RnKLiEi1d6eKZWefCNz+yPvha8vOgS6ixNBFmI7vZ
 Y65z8eOyaBxoh3thh90oMHT1D6SGYTcyXXMHh3HnWRLl/U8L/cJHpvWGj39Rlu4IAKHZC/eudTC
 wTq/d88fzA0CrFsg28r8udggBESEdmRlYtyfyRslvl0XX2EvQhcmRVT9g9Q0WQbb0R+9fM6xb8c
 T493YNdcYLiFRo6zE0XKNOMT/2ZlRGRDHNr1anC4Sga7i9715ML2ri2FNMp4UAUtX7KzW+wzCC0
 MUmeY6RnPZnXZapcSNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015
 lowpriorityscore=0 adultscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090024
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 9/12/26 01:56, Bin Meng wrote:
> 
> This series clears WEL after programming and erasing, corrects fixed
> and configurable programming sizes, wraps page-program writes within
> the selected page, and aligns erase addresses to the containing unit.


> Anirudh Srinivasan (2):
>    tests/qtest/aspeed_smc: Send WREN before each page program
>    m25p80: Clear write_enable after page program and flash erase
>      operation
> 
> Bin Meng (10):
>    hw/block: m25p80: Use 512-byte pages for fixed-page Spansion parts
>    hw/block: m25p80: Correct AT25 EEPROM page sizes
>    hw/block: m25p80: Limit Byte Program commands to one byte
>    hw/block: m25p80: Derive FS-S page sizes from reset configuration
>    tests/qtest: Cover m25p80 programming geometries
>    tests/qtest: Cover SST AAI word programming
>    hw/block: m25p80: Wrap page program writes within the page
>    tests/qtest: Exercise flash page-program wrapping
>    hw/block: m25p80: Align erase addresses to the erase unit
>    tests/qtest: Check unaligned flash sector erases

Series queued, thanks!

