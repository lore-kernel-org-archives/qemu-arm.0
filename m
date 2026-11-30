Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6994B606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UV4zDSqH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DDF7PSL1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY86g-00030S-E2; Mon, 30 Nov 2026 15:36:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY867-0002d3-LX
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:35:39 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY865-0005ln-IV
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:35:39 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQOUT2820474
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 20:35:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 xk+Ud5+OrnqfO6F8XRYi4vYGJO+CuV0UuArV4UAgR7Q=; b=UV4zDSqH9v8Nn7Fi
 ezs7aE0IZhH3dIFXnedUd/YUlXFpWhwag0HoKQWggJO6fM2q9I6IfVCiVgSAzXMP
 Z8GhJ8KDB2c0oO66T+wlsQuXq8lWy5mmJ3uy1F84X/OZEjm929gcYUQc/jc0zuJ7
 qladNTQheeD+i7t4kKTvQiVz59e4q7Xxs/KEkQFoXrXM6Q5ibZHLNsugDDOBQdfc
 fqWIBsc8grgJPn5qeoBKi9sI2ER9iEz7rzKuZrl7wgQtwZYt3+G12TCyr8VUitq3
 jOUYZ66/nEdwtg8yuOmcGa6yrgKKILf8niXWUscEiQxcOlM6HNAF+sxQUPZApDB9
 qF8LsQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com
 [74.125.82.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972dthr6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 20:35:36 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id
 5a478bee46e88-386a65fca25so10495185eec.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070935; x=1796675735; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xk+Ud5+OrnqfO6F8XRYi4vYGJO+CuV0UuArV4UAgR7Q=;
 b=DDF7PSL1touinERMdIIiLZvZCpCLMlSdJ8dKeK3MDxwAc/tDe1MYPuoSqiVykD1AVA
 iXZLV+RRnEAH6Ry/KnyRfl5qvfuRxtztEUNqGg0s7GqvQTZPJ1TRwhVnFcj6NqPOCVkU
 Jqlk29v5G5ly9+1PU/c1CfSytGPDH1hrkgGW9C/E6vyDdBMaJeFFIQgy44L2U1pM5sgL
 akQhvfFGzQLWb8Hdz0zmEkZfnoSeMwN9GQJi16O3GA833Lb2jbQWnzJmuSpoXh7F/6WR
 mqEhK+7Dt8RZQOs0kfn8vuWPTEhlzpYbuoiS7m81gfmnmWGSeSlA8qLdim/9uCkGZyW9
 TCaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070935; x=1796675735;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xk+Ud5+OrnqfO6F8XRYi4vYGJO+CuV0UuArV4UAgR7Q=;
 b=BOJrKQMojwp6Qoi9Nl1dZ2iYU92CETxmli/ROXwJt+QHFr8TMXZYLaWMqe30uDuKrJ
 UnrTVh+rsfsCT+Qqy0UbWJYzULQshB18NYjjVtmwqp6DTbAb0e7ANxggACa3GB79LZkB
 b0FY7sc61hcVm+Fuj6qfRhNXVdufszVU8y0UTABC8qyvc5ng3AWrGHaXu+UmxVEtLDl5
 bgcfoXdly+1RFL+yJZaRbI2Fd2TzuPEVd2fFUZN9xnk62vdTpC5dM9bxjwE1Xh18RooI
 CplIN3rCKEohh7t+uLatjIbrJeax2msDi+PRgEmvbftpk1/OeuKrwADpeaioNRK8VPbv
 TMNw==
X-Forwarded-Encrypted: i=1;
 AL+hErHMvrPeyQ9QUA3cfFLyGb+P7vV6ar1bsyP9Krtd8El0zzMrIsECMuZiItvEU2x557GDgrub+YurtA==@nongnu.org
X-Gm-Message-State: APuU4Z/ucYlBH9SrMl3piQKrV2dn3RHl9BuAsvNCiBDLBHn9PU9YNGGF
 i6XHzrqe8/egxWBjzYK4t3L3GXZYVjP8rRAPtTVPu7AV0GVq8gKWhvWr1IqkJhrrjPemM+uOapW
 kfKjculkgTVaWk78e1TimKquSE2+qscrfhUgX+a9Sh7aPugDSsR2hg3Y=
X-Gm-Gg: AZFdTZe3o32BJ+yTTqzv/k1HpHkV4hsugMB0patHVaDIRHAMdH2SYfo2keynsDYogBH
 xHbLcu1jVopm42wPPFc7//uCTYNS12knUY7GXBE3/JwIq0o7ecxoMTZHPJ7vIkcFe373nf+BEtj
 E+uDYjjbAUqsADCHl5gm8OAK5ydYWKgx6oGpKFRDFYeW3ZBd/7+I0zXbdKdcaogLoLYoXJk+P4L
 t1ZzpqlsrAEFkSWAHPPpcvtz2bHWITMbcDn7YhVOh65QU14m+15S/4TJwySWa+dkGpPPy//+hfS
 Saaz6p3jTpjk3Qhhc1m+byHukea1oUb4TS+0HpQ1luOsArJjh0MRY0+dtV5D2r1s2HxgCCSbMYg
 KwCpo8d34uPvKNC0KxGkEmuj8L4bu05g1GGbfTA3vUG7ODTcXDyr0QADS1prZ/rMPp9vYgtuEVD
 jitFWHToSobq9o9th/2UZ7qkSee8F0+F2js4Vkz+NTWzM=
X-Received: by 2002:a05:7301:714:b0:379:730d:db52 with SMTP id
 5a478bee46e88-3857045098amr32096868eec.32.1796070935369; 
 Mon, 30 Nov 2026 12:35:35 -0800 (PST)
X-Received: by 2002:a05:7301:714:b0:379:730d:db52 with SMTP id
 5a478bee46e88-3857045098amr32096843eec.32.1796070934884; 
 Mon, 30 Nov 2026 12:35:34 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm128368387eec.11.2026.11.30.12.35.32
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:35:34 -0800 (PST)
Message-ID: <ebc418ee-ce35-4e58-b3ef-91c1cd328876@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:35:32 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/4] fpu/softfloat: gate hardfloat on working fmaf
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
 <20261130201623.159433-5-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-5-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: _NDPtVRpoqJoBBK758DMyKGrwcD_NRzw
X-Proofpoint-GUID: _NDPtVRpoqJoBBK758DMyKGrwcD_NRzw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX9Kij4Gd/EDXX
 wZ0vK+4jHP5GR5Ue3p+q8vaiJiupZPBrh6xrHzSvHkLqmzK1oh7Qq5TbwJBPYdqpYdys+8+DnmS
 tj7e6KbP3Wq9rl4N2YmaCRCzU8S0a/u6a/N7lnVFea9ng1Lt/m6W6bpUnacSTcDkfGlhtkY0/8u
 XXigIS8l+IxxU0uECrkIHXwtUFGKb9/q9NADBUsTkrkEwhGpLBHxZaySQ0LyL4lhWj9v9k/UiRB
 mMZHCnu4+Oy9eKdcJ9P1VP6KIPKRKDEscl+x/WQfPijDTlSUs3BJZRZHXasPHsD2IgKA9s0r21Y
 Sl4as4i82a488eXnIjtw/yR13uyIYrwchKDkbkLIj7c7hcRFMI//zw4LW8HC5QrUEBn10Zeg/jE
 QG6GlvVBimkwtMuDoXmQOu9UV0EMdcNvz65P7urUJuBOistzOkZMdYSXAfy+Z7d4k9fsaQO27Hq
 Ev0rqWx2aqGwkAiN8Lw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfXwhhwHnnmeweG
 bMqJpVhswnD+qxbO0CW3ZMtyj3v9/OyUZ07nE2Wiq7N3oVQdX0dRtuwMBmBLicjYeUH85v/Je7X
 f8DqUxhnhjgZGGFueTRNb86kd4It+nA=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0dde18 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=p0WdMEafAAAA:8 a=FP58Ms26AAAA:8 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8
 a=N4OGZTMSDflNM5m9YrsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=cvBusfyB2V15izCimMoJ:22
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/2026 12:16 PM, Alex Bennée wrote:
> We already had a test against fma to catch broken glibc's but
> apparently there are mingw64 cases that are broken for fmaf on
> Windows. Add a test to softfloat_init so we can disable if we detect
> the brokenness.
> 
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5023
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>  fpu/softfloat.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/fpu/softfloat.c b/fpu/softfloat.c
> index bc244a44ffb..4531de5e6cf 100644
> --- a/fpu/softfloat.c
> +++ b/fpu/softfloat.c
> @@ -5161,4 +5161,14 @@ static void __attribute__((constructor)) softfloat_init(void)
>      if (ur.s != 0x0020000000000001ULL) {
>          force_soft_fma = true;
>      }
> +
> +    /*
> +     * Test that the host's fmaf is not obviously broken. For example,
> +     * mingw-w64 can perform an incorrect fmaf on certain hosts; see
> +     *   https://gitlab.com/qemu-project/qemu/-/issues/5023
> +     *   https://sourceforge.net/p/mingw-w64/bugs/848/
> +     */
> +    if (fmaf(FLT_MAX, 2.0f, -FLT_MAX) != FLT_MAX) {
> +        force_soft_fma = true;
> +    }
>  }

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>


