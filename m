Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BDF606A31A
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jugemzWZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ev2ZNjst
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY85Y-0001fI-H0; Mon, 30 Nov 2026 15:35:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85X-0001cc-Kf
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:35:03 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xY85V-0005W1-My
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:35:03 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUKQNPF3186545
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 20:34:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 vZHL3YBDyIn1j1shvSkpi6KOypEqlceBx3styvQ5tPA=; b=jugemzWZygG/mavu
 QQ9eLjlLQQH/OiJONbga0l2kRq0p5WKByO40yy3f/Fw9iYZDvTWkerfwnrCGhS9K
 BWR3Lq4dcIru0ktxSXlOKinfPwjPnphXQfcQBePrqYiNMTPOMam6lNIg/wMj/m8J
 liGLLBDjHwBR3I7b1x1na+ytZ8tGr5x6ZziB4vRJD7wkKI9IZvxt1eqRS/Md4FAK
 fnk+6Fl67uYbi6NpSM58rqkY5FayPByUpug0IUl05NdkzSpORGIVCCJA/sBvmCAN
 jBhOgoF4ib2mEgIpCMdp7Kq3POXico3stYxJAjwVVdHveVrF95YWVrR+Ogucr7vz
 oUvd9A==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfu502-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 20:34:50 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-3854627c1c8so14083815eec.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796070889; x=1796675689; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=vZHL3YBDyIn1j1shvSkpi6KOypEqlceBx3styvQ5tPA=;
 b=Ev2ZNjst/Ikb5ecyUak+SIIIpdArSJ1y9rjhPPEMON9fjJRfz28mt0eOjP6/N4uBfs
 l3IlP0PVzmKyKmXb+fLs/2Yxjk+Kwd9WhE++IqCfXRJQTkq8R8Tby1MW37iTkXNrkRCY
 8fPRInQgLgZTWoJO7WgJvt9yZQUIgp2NyMM4NCBHt/txNKKcdzvq9cau0heuoT72vnjk
 DDQS3C0v9GPoW82J6EIZZfkWpR4uUzJPHWDB8iBzeNEIh8hayfL6UsKvhbgPPebqiY9+
 gexEPRlz9jC5g6wzAvoAxL97tGNg9cwrGCsHHGx7JnPIho9jT6CWBZoMvCZ7nJJYsZB3
 +ukA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796070889; x=1796675689;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vZHL3YBDyIn1j1shvSkpi6KOypEqlceBx3styvQ5tPA=;
 b=AdravEhgb3fAg5xUbTOoDTMaf7d75BjY/7oWPQaPoVwj/ZBVr8OiOjmkY1oPWGQHD8
 AUsZIp5KhZUrtVvKM2Wh2jX5kUp9YRg+CPQj6Ji2vYGhkpC72X3JsmPqpC78GGlObagE
 Mv97vH+Jv8wDapVuUASt/T23LHw6TbPY/ZMsrLzdoa3rvEKNw+4C16ypXj3R3MCXalBQ
 7RGe838cmzMjVXB41x4Srklu+65PV1Lp+fJ2GjGB94h+tRLkHLFZdVNanDodTLyIc+yl
 SNbeSGmovU/WA6WYOtQ6CDvq8an23/Fd9aEtveZvUuYfJxmJpXtgibmxJLxvaPqn7OMj
 vFWw==
X-Forwarded-Encrypted: i=1;
 AL+hErGHFNEtPjxDwwf4fqgw9Y4ZJJEeOB7m2CNRipKOymnAcBvG9hsen8v0pAzxkf8USQ9LnERlp42eSw==@nongnu.org
X-Gm-Message-State: APuU4Z+cQ0v+QuH5SSebHMI3AYUy9UGVjPYXZPY0KPiIF6+KvT+OxbCz
 C/hX1yZ+YDLxFX9JI8YzIQod/gFfrUWep2n/ePGfkJruX2/VHL4VcyoGY67BQB94u61eh2Kw7cW
 Tz1Txi/d0s1CpQGbYFEra3FQWArlO2olpVWB1Vs6fGPMPzZvW41mVSDk=
X-Gm-Gg: AZFdTZfU73yQQAE5PnkvJ19zM+hdws70BtGaFCcOi9peEB3FZh0yS3IkvDx5Qv7ciCt
 2ctz4nr5i4rm3Rg++NCN5SOoMLvGunFEukenFcqEdGPc8TW6y5YAWnbp/7AmrQuk+eW7d2xpZcN
 GShUvnPlWfl2yHvq8K/iz5LYYU17GnVrpNb/6HWGscfNHRd4dOgWb1DMBxkXIa//xIc61Gi6SGF
 Rs9eNPp77K8rjOVvvhIssndpwmVavQ4wx6dEx7FoEPUs0ITfn4R3t5cD5F4afrLmxzvx+znMeWX
 Cqqnvx2gtkPbpIYnYgSGaFXx+UCYPcnUEiggRM6oa0I/qWnzByf3SHgzP8Tc0GX8tiVkDhf5hHk
 m3qrZwZN8LySnS5yCj2LcCs043QyMeJ2Ely8iQPz6tn6O/rizpL71cU1XB4jRijy64iVRLPoROb
 x5Inp3sFXfN3MuEWxC7eHM9fJx+zYrOp9pR5JesTr6FWU=
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id
 5a478bee46e88-3856fd57eb1mr34778814eec.22.1796070889492; 
 Mon, 30 Nov 2026 12:34:49 -0800 (PST)
X-Received: by 2002:a05:693c:2181:b0:36c:b7b4:407e with SMTP id
 5a478bee46e88-3856fd57eb1mr34778749eec.22.1796070888791; 
 Mon, 30 Nov 2026 12:34:48 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386ffc4ab65sm17648588eec.22.2026.11.30.12.34.46
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 12:34:48 -0800 (PST)
Message-ID: <ff2a1a4e-2cfc-4552-94bc-6659d3ed0a2f@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:34:46 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] meson: expose MESON_SOURCE_ROOT to scripts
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
 <20261130201623.159433-2-alex.bennee@linaro.org>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261130201623.159433-2-alex.bennee@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX/Tk236m5/pv6
 6cQsf0EnApm71XmgF6jZ6UBoxWfXiqUbRNzoeeSp092qAzynR2RKPETzjMGbrJIo1voL+fhLMFw
 TS5RPm0IEMUX/ORwIRghCHougRdTdQE=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0dddea cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=cI6YmQam_xyZuYowR48A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: xQum3DfVGZZbBCMKI3T2ZMJyRubOP0aj
X-Proofpoint-GUID: xQum3DfVGZZbBCMKI3T2ZMJyRubOP0aj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4MSBTYWx0ZWRfX48Pors+4S7sq
 YJLAgo9Q/p4F2S/NsDOjC9D7M/dfofTFgn2dwp8bVWyBUvH7cNwR3QqS7Kn7MLB4j6EMopNgN3S
 U39nmrkGu9IZ0yLa9izkyZY7eHRHn28folbfn1wz/St5rW/QbyAtlICA5dIFf3IksfLTfARoC8b
 WRUVnoMzyMzn6zcm89XH66OGoaVKH7UY1Rx4pnJSCiABxb21oFCu0XKCrLRLZSt9FRCHwSmaQF7
 nVgX4HlyJQJQnnQBb05gZO+ACmHrbwdpguzcXZKXHeHYLaDs3kdisbB2Jdgvglq7LHJpckZggBf
 Ed1YnpmFXiYiKqZ0nZ+FwUZ/o2SKQnCyaS5zDFuaNjS/7+K9C4olRM1ZPhIbKZOvcsn+aUW+Kwx
 NX8h+pRWwBWionnBTh19IuRRXZ1zH1X0i2GR5DPT1Gc6XDG1+8DsLQbWrwJusuKkeAHTd1IDx4B
 LjzUdQv3T6VhcceBUtQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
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
> If we are mandating using the ./run wrapper when calling scripts we
> should also expose the source root to save scripts having to jump
> hoops to find it.
> 
> Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
> ---
>  meson.build | 1 +
>  1 file changed, 1 insertion(+)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

