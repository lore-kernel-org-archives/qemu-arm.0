Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D6B9606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 02:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wiz8nwD6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmXmdORq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYDWM-0002yI-1q; Mon, 30 Nov 2026 21:23:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYDWK-0002wu-L8
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 21:23:04 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xYDWI-0008Er-97
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 21:23:04 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B12KxLC2580276
 for <qemu-arm@nongnu.org>; Tue, 1 Dec 2026 02:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 KgES7stjCStHq7uzssoSmcS7FGkb1+AuaMkKx+YWwnk=; b=Wiz8nwD6a1qr5eb1
 dGnM+s/2Or/k6Eiw7k7ePDQkeCWI9TX3Nnbij//O2syXM60sPOLsWLAS+V0y/WPm
 EgmzGw0ItVSbhB1Kxa+dOPmH4ALBLXum1c0QiF3J9d2/muFqJZk9g30oescTqjNs
 sOTbaEfDv6oi8YU62TV3nJWmTCzYUJqPSyoVZPbALdXzLy/UBhTH6KkbrOz3B5ZE
 ma0dhdtJsw+zFgFXRFcs0yQ24QQs8KmuEfzXjosXCJ5uBhkjhAtqVzpUQB0Z/qfv
 Pp71E58rmvMqP0nFjaUgDKk5YD27tjBIWQ8XPD1+4HM5Q5TjX+G94h5wqzj6B3va
 Edpv0w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cd3j5a4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 02:23:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55d2f5f1e1dso151471571cf.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 18:23:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796091780; x=1796696580; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=KgES7stjCStHq7uzssoSmcS7FGkb1+AuaMkKx+YWwnk=;
 b=hmXmdORq/IdC5+lPagEhDI0yUK8jFUy/LTs/eDOLiV+cu0gJ2r0pEcUFxen59o7R8m
 CUOf7eY5LCicB4MQxjfttf2z3DDBD7CufHmgCQL3ICgsba2DRs6JvRRAGDaec145VsKR
 uKQqFQqEZFGl01gjx2Q9XCQ116zpKJC6Y603Rc6LNq+lHKWK8Gb9If8w8iK2v0sFzglc
 Vck78+dalfC2AVOBRdakvBga3ETxhHTD7pOuIjZYiA4M3S5Z/2XSlqsmLAROj3zn4c5N
 MZouuQwYhTWSx1Q0vbssWjGjJh6N+3/6NrWbNBSzuNqb+GRN7UbVg9SOaFfIaHYNgw69
 3fKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796091780; x=1796696580;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=KgES7stjCStHq7uzssoSmcS7FGkb1+AuaMkKx+YWwnk=;
 b=SdshV/y/gcvj/7FOJyiDyIHTsaR7mnQ4sLrnzsrwTvoaGp8wuE0xgMsX29MQNhmIcv
 R6SxSdoBXdp6BJr9CGc2tkuBWFPzMU9MQdaFUy/XBHGpp88FWpgeMkA7cTO/2KzQR/PF
 recr8t1gEBedsXrA1X8Fs/WborUc0/k9w5nokeg1aUKaBB2YfvCgw6qGABhE+Jvr4iJ7
 pPIs2hdwC5KYZo8QQW+dGD29SkUTpJxVAGw7GnabTITz4Q/oQiJELOW2a3tOAZCPZA0q
 l8MyDSn27HW3MmtLPcy17+RPSeVG1Xb3Y6fbUYaqyJeQGWqvL3bQj2mZVD33SZTHnniW
 AewA==
X-Forwarded-Encrypted: i=1;
 AL+hErGHnL03gLKvjJtvarGZiF64nKJ7OKbHtg7deDRfIc8sqjyXDlk/NL1sBztbozej6fD3tjZZbVngEQ==@nongnu.org
X-Gm-Message-State: APuU4Z+5+zETJFQbZOh4Du0FZ+UfdVVEmGdeoCYBJgr/3YbuXP9hKbYY
 iR1M9c2/oAgp69TVm+uV7mUVb3lKHHyIR3F5QQCOKxrzj9VqUfDUhWjDJsBNdW3syBfBsvY9hFi
 WzS9xQIGQYsQEpyPAS/8GQhN2IH3fGVIZbNbcfDpcO95vEQ4IztdAVZo=
X-Gm-Gg: AZFdTZfUes6xT3UkjFdGLRDVu25DNyhRbw5TmFI7c2uACSDzrHDKR7YY29o0Y0bXIIv
 wmUPj0g6A/x6ASTsg5Idw5f7gYG7HJTCL0SX7Xngj+jA0BAK4W5GCMXI5C+SL9E8pKNXvbX9BuS
 pLx90BfjSuno50qhvEWnSY+vwiijGMp2V/Kbwb1TxBHkaWoowrSk5rwA5sO1KGzGpxRS+1cpaqP
 Wd1D3okG1UCUEqbjLa0X3kPBAOWsDfmYUaKozos/UDECg9gaHWX1R1OVNusf9lYzytWgViCdueE
 Wo9NQbjnxcR/PdfPCX+yghFZC0aLAlq5NJ4Meem5sKZSsHeUBCFKM4bN8iMD8RrRWJGLtXpW6wq
 NLD1zPfbUP2npITxXgNYoDG4iX+wOMGgCDj+QGboLnuKDcZi5/n1Paobq765D5CNd9rTwgz8d9K
 CMtt9TDfOrM+cUsZDFWMmofqQo8VBkyiuP4CgYORODeYeZcbaAZVIP
X-Received: by 2002:ac8:5a0a:0:b0:55c:9c77:deab with SMTP id
 d75a77b69052e-55d76aa3550mr699933081cf.75.1796091779710; 
 Mon, 30 Nov 2026 18:22:59 -0800 (PST)
X-Received: by 2002:ac8:5a0a:0:b0:55c:9c77:deab with SMTP id
 d75a77b69052e-55d76aa3550mr699932801cf.75.1796091779285; 
 Mon, 30 Nov 2026 18:22:59 -0800 (PST)
Received: from [192.168.1.199] (104-54-226-75.lightspeed.austtx.sbcglobal.net.
 [104.54.226.75]) by smtp.gmail.com with ESMTPSA id
 d75a77b69052e-55d78812968sm298401091cf.9.2026.11.30.18.22.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 18:22:58 -0800 (PST)
Message-ID: <e2b44ad1-a7d7-4dba-9e12-a1fe7cd18d45@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 20:22:56 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/24] target/hexagon: Use 64-bit TB flags
To: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org
Cc: Richard Henderson <richard.henderson@linaro.org>, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, qemu-arm@nongnu.org, qemu-ppc@nongnu.org,
 Anton Johansson <anjo@rev.ng>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
References: <20261126233604.67722-1-philmd@oss.qualcomm.com>
 <20261126233604.67722-8-philmd@oss.qualcomm.com>
Content-Language: en-US
From: Brian Cain <brian.cain@oss.qualcomm.com>
In-Reply-To: <20261126233604.67722-8-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: Bg3DFFC6WSS82Js9Y-X_7Zml93q5UFA5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwOSBTYWx0ZWRfX2QnJTmsNI0nR
 XdnftzcSc8No/2+cvJH5UmIwF73xXA96K2tC3rcGuPy+XoioTGIjz4opWM6KWW2nbASTg8l/0l1
 kPdf85/AR5soZGQU+KvjUb0Mos88JqNQyCCAJ05khOvBey3a/d7cmNjgd6TGt04j3fd8NVRZ7Mo
 y43KyHEip1Xjq51ypw/J4v+uyBXAbifyz5uXs+vzg7xzC8ptBhsHN58M8rG6dykM4Urv0ItO2AV
 ULKC7mS89Xq0eOoIXQr06tNVqJ7Bmsa7u/VdjlNSiqJz4TgpDDIV5srtV62oN3RZwB1YCsgkuqE
 ZiO3+SfxVG6EWbz6roRim3IysmG9IJnLdpDwQhl58KqzQhVy9cpbMkACBTL47FzRerLsWZDrq0n
 iguB/FQ2fo72idCeJicAv6nWwWaJPssZPcdrAZucjNUPNrpAnzfXY3Fti8ix/Dhj16y3ppKUnI/
 iXoS0CldXlDQegWoT9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwOSBTYWx0ZWRfX2GfN/gH3uyDy
 rgVG3n2VEh9gxpUkOTT5uQw9XtxIl4DN3HSbOTKeLF8Zl8sFji+q8qJhRLRMl5IsTydDhHB9g+H
 ByNilGk1IkSCMOqc9fyheTKfP0AH/aE=
X-Proofpoint-GUID: Bg3DFFC6WSS82Js9Y-X_7Zml93q5UFA5
X-Authority-Analysis: v=2.4 cv=HIhWhYtv c=1 sm=1 tr=0 ts=6b0e2f84 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=x6rl1zRT+JsLSO7OGbGBKQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=UZhefMT0_0haQvO7-pQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010009
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/26/2026 5:35 PM, Philippe Mathieu-Daudé wrote:
> TranslationBlock::flags and TCGTBCPUState::flags are now
> 64-bit, use matching types for the values derived from them.
>
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   target/hexagon/cpu.c       | 16 ++++++++--------
>   target/hexagon/translate.c | 14 +++++++-------
>   2 files changed, 15 insertions(+), 15 deletions(-)

Reviewed-by: Brian Cain <brian.cain@oss.qualcomm.com>



