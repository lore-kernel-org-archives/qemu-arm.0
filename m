Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F16606A330
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GV5/xRUh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NEVULE1P
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY85J-0001Qh-8r; Mon, 30 Nov 2026 15:34:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85H-0001Oj-VW
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:34:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85F-0005Ue-I4
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:34:47 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQDK02820214
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 20:34:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 kIbghJlIF9IVGPJ7orDbMt+/VlVc6Z01P8tp3Nc2Ej0=; b=GV5/xRUhN49VDGlf
 rrYDBYPq7tDIU+K3Vxmig6sfjiEAeQzT5TpCCn2Pf9YuGmJCi4J8JXuPN7amlmn8
 jscneM9bO1zwiLEFBo95ThHeJT0Vo5j6/jJYTRDgANwhNIvV3wLS+E7LDGDLfWGZ
 ns1i7F7HPIb4cUfbV1RynMiToEFoB3pLp76lhQ3NVhlbh6zVkjpoXDKMnbfHye9b
 IYKggW5dgtFrmRg1gfaZZZaSUK0RuEnJiRKPpLbur2wvatxiSd9Ag/Enp4qkLGep
 WJvsc+dTltOWeXIqC5mzre3MwYPDQrDp/pUUcPUY4i1NnXVa40L2o+vPH8GwWOGR
 Z1//xQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dthmq-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 20:34:44 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso10805235eec.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070883; x=1796675683; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=kIbghJlIF9IVGPJ7orDbMt+/VlVc6Z01P8tp3Nc2Ej0=;
 b=NEVULE1PJp4woRDqoD1Aaw77raC5f+ez0oeq/oN/tY0z/EYsgHlUZM1WSdJBLI1EZE
 Q1u1Bxbmr+u6sb3FEKvjC76clgLjPTdNfIq95nuicxKDU/Vl1f2g704JyJmVbszZZcbO
 RzHdxOc2ccQu8eSYQKXDpD3AZh2ln2lJTK6ElAVbaTCfql97FOYTKe60eIxY5IA1joQw
 0o4KLvYHsdN3liwaZNnaeiKGwo94FLGu6CoUSVkhI8HJqtgu5RHWJL755huPaDeL5FdQ
 RaHi520Hn9mmsmI4Na8LCBNQqCAJVWgVHiCYPVxjzqnEBOdYD0AbMf9+OnAQzlR9KO69
 GI+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070883; x=1796675683;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kIbghJlIF9IVGPJ7orDbMt+/VlVc6Z01P8tp3Nc2Ej0=;
 b=TuoQzoX9AjZNgTEjssme9PSannCLqKHAosZ+h6VE55bfA6CBdszGA+suSTkmQC5+oR
 4rpWZaX/QkErXljMrlIuVE2sVGttRVTbm5VNnoBfXwug546ZOHhbDCzH2Ivj2IWLxpmF
 sqFvRLSJiaF2G7jArTfVIIdgpvjUpa03n3WNHsbPk5tD7QvpCp2uG3hiAKomyGhMP97v
 uLn9G/1qxTOASwUaW50FiCo2TENTIqTPAxzk3FKQ+dW09nfV805xeynAP+lzv14gS2R+
 RMLhvkgk7jftGgoUpGWkFF+SZ+Grbnne6BGE0L8t7y1pZ2pMKPKcwUMZQpaM6qGSziLg
 NqVA==
X-Forwarded-Encrypted: i=1;
 AL+hErEA2pj+J30Ra98HR0aJOvAXcJXdtCLZOHXGV8NxA0MtqDveyB/h88pCJA9SNebaKSCfQ4MjRyY26A==@nongnu.org
X-Gm-Message-State: APuU4Z/9vi4KPFFBIM8G+rDft2eqkGix6aj+S9Kc8Ig5gRJX8SuBTk4O
 RUDii3PPE4PIwwGa1c7hWE5gH7pZtH7cYLmKd02oYbGjDnVNw9aaJnoboXgYzmSPL4Ue82htdNn
 zk/KnU95Xnrdxoao8ZvyJIY+K9rsEuNIBWWLuZeWTZR0+k1lgIC9jhzY=
X-Gm-Gg: AZFdTZek57x4UPEjwjQo/b9dU4caIOYktajeeCCnIWxwtiE/LKJ7nUZ6+jAtCXk2XY/
 zIji372c8bqnG3qkFTF/dH9ma61tcuWoksnBOLkm3MpQXNgRmGKEREX9Hqo6mVhwR6Lre8Duo1i
 OkRTCKCkDSQmIBTYYOn354NH/05pwWTTeeKRgBe7hmAwdEYQ06xN4Qu8ERVz79ayiIBzZDiExhB
 qM2B50OLqLYSDW+6mgqd24JMBr64B+wciOvO70QaPsr5hqbtjV9qlOjGqPA5kTaTaVXkttZR0oh
 bKLD4DxkIqscCnXGPovH/lmrvtlbBz1Erby6zXuVL7zM6i6t18geSURw+96wzggPZOqpC3eomW3
 YkQl30Wb+zOVAn6kFw2jAL6elN5iky0m61UDMnyenVy4BnayhGlDJVGQJzyve38xlDZR7HgV2pl
 m74ZzBYDaHabTqvM7p7MmFNW62d6vxD3nlIfyhJzhMrkw=
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id
 5a478bee46e88-386b9500827mr23352149eec.38.1796070883455; 
 Mon, 30 Nov 2026 12:34:43 -0800 (PST)
X-Received: by 2002:a05:693c:41d0:10b0:386:b950:6ed with SMTP id
 5a478bee46e88-386b9500827mr23352115eec.38.1796070882883; 
 Mon, 30 Nov 2026 12:34:42 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386ffc4ab65sm17648588eec.22.2026.11.30.12.34.40
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:34:42 -0800 (PST)
Message-ID: <589294c6-35cc-4256-865b-d8427da10f17@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:40 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/4] tests/tcg: extend the float_madds test case
To: =?UTF-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>,
 qemu-devel@nongnu.org
Cc: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-s390x@nongnu.org,
 Aleksandar Rikalo <arikalo@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 Laurent Vivier <laurent@vivier.eu>, Song Gao <17746591750@163.com>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?Q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-riscv@nongnu.org,
 qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Helge Deller <deller@gmx.de>, Weiwei Li <liwei1518@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>, Chao Liu
 <chao.liu@processmission.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Stafford Horne <shorne@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Bibo Mao <maobibo@loongson.cn>
References: <20261130201623.159433-1-alex.bennee@linaro.org>
 <20261130201623.159433-4-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-4-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 4JRenV1Fjp92BViN4wTqs5CwMS_hN2Lj
X-Proofpoint-GUID: 4JRenV1Fjp92BViN4wTqs5CwMS_hN2Lj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX5rcn0VMTkJnj
 wl36VRxtxwzuf/37upgIwSOQ7ymcuFO/ZAKqmEWUyHLJeeqnGu4k6GPZ9rIjPOPwJD2fTN1NIJ+
 XyYhk8nuywuSABgw0rsuX2PAlCDzhgz5awssZEza9UZhrI0jBJx/uTpCEc3H2m0Z8BwwieJ87Pi
 zaLWNrx6k+aADSjPzsqlTbaQI8Y0W6glzPvl2U7lyDqEvUEcZbRY+B1tI1Evp4PezsbMX7W5pgw
 1/kR1WOhjyK1YWRoI9weg3FOz59NQlI1fNYg5F5c7Qhtt+XakJFlkkFKwxnOgilRLlQw9GIsjHx
 EvIsxr/NKN8N/dpkgk+vBKxplfzJYIDVG03zi2t1IIS7WNNH/atEwh9Airn7aDf2BlX6JKSI6Il
 Ka74RtpuzkNP/4S1xya8db1w43nqOdEUUoWVW1UDcZpj4UjC0XoDUmHXn4XpKhXeZJdkyCjI83B
 3K9UND0FS4F7AIo6+Ew==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX2RF1P8xA6by9
 ZfLwtL1VL+IBDTYPafPeALrNT3+YVfJqgSGDHCS1mO8eWyhuKQYW6AplKMLrhruPZAIDlNoTuap
 HOCqEWeJSAKGg47rumAZMvGGfFrFsAA=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0ddde4 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=FP58Ms26AAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=eXqsEr1UxoJRcNUaSaAA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300081
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 12:16 PM, Alex Bennée wrote:
> We have a bug report about a failing case when using a broken
> mingw-w64 and in the upstream bug there where some additional test
> cases added. Import them into our *-user test so we can verify the fix
> later.
> 
> I've regenerated the references with the new TCG helper script but I
> have verified they are correct for arm, aarch64, ppc64 and s390x.
> 
> BugLink: https://sourceforge.net/p/mingw-w64/bugs/848/
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>  tests/tcg/multiarch/float_madds.c     | 13 ++++++
>  tests/tcg/aarch64/float_madds.ref     | 64 +++++++++++++++++++++++++++
>  tests/tcg/alpha/float_madds.ref       | 64 +++++++++++++++++++++++++++
>  tests/tcg/arm/float_madds.ref         | 64 +++++++++++++++++++++++++++
>  tests/tcg/hexagon/float_madds.ref     | 64 +++++++++++++++++++++++++++
>  tests/tcg/hppa/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/i386/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/loongarch64/float_madds.ref | 64 +++++++++++++++++++++++++++
>  tests/tcg/m68k/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/mips/float_madds.ref        | 64 +++++++++++++++++++++++++++
>  tests/tcg/ppc64le/float_madds.ref     | 64 +++++++++++++++++++++++++++
>  tests/tcg/s390x/float_madds.ref       | 64 +++++++++++++++++++++++++++
>  tests/tcg/sh4/float_madds.ref         | 32 ++++++++++++++
>  tests/tcg/x86_64/float_madds.ref      | 64 +++++++++++++++++++++++++++
>  14 files changed, 813 insertions(+)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

