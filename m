Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD664606A31F
	for <qemu-arm@archiver.kernel.org>; Sun,  6 Dec 2026 11:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bkdTmJOQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fjNCQQC6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaAq1-0000X8-Rg; Sun, 06 Dec 2026 06:55:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaApz-0000RZ-3l
 for qemu-arm@nongnu.org; Sun, 06 Dec 2026 06:55:28 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaApx-000343-Jq
 for qemu-arm@nongnu.org; Sun, 06 Dec 2026 06:55:26 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B6AKtC02512456
 for <qemu-arm@nongnu.org>; Sun, 6 Dec 2026 11:55:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 2Z/qFAYpFpKoSOOufOUI0sGspmTe2ZHyjHNNpwdDETo=; b=bkdTmJOQBrB6JKqT
 PB7yb/pSdUAGuUdQii2Fv7Pr+KNBHw63gf7f4rp9n1Z1JlJFbXhKNvJuIaET9p6f
 LidigKLecII2OYXjS41Tjy/aI9+a1YVq5tMiCC5V66xvo17WF+jCR/PGTfWGK5Ss
 Omv8Q1iC9PHjLy2Croe7QiHIL3B1X6msAPYDZaMPD1mo7/+jFtt/3eaGWTKg2n6p
 aofC9Zgqti1cfqiAZRFE1WJhd6kjEkksN8IESpBBFv3UslHsdEoAar50oZMP/l/q
 hWnZMa2ZnHov08+t24CULCwmnO6UdbisTis0YWHZMRUOWyo8M5A8RHf4YS6NbrDm
 6oGlgw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnvufd0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Sun, 06 Dec 2026 11:55:23 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-93cb7f9bb86so468977285a.2
 for <qemu-arm@nongnu.org>; Sun, 06 Dec 2026 03:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796558123; x=1797162923; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=2Z/qFAYpFpKoSOOufOUI0sGspmTe2ZHyjHNNpwdDETo=;
 b=fjNCQQC6/6+LU7NTeLxksqnlj255Qq4Evsgbbo3uIAdkRumvln6F8HikkNWYG05USj
 QCXCj+1i0WClbx+3Xi/AoBIo5htz6Ky3SWMff+ph7fTe8z7vLVxLeXLeCmx/xP/1LbAd
 Ux4jiGQUAaZWQFnTfoqmEIkzWDAR97lvfuSwwkkk44eDUxSn6QbrkeFCpvKyScJsgR4r
 h3e9XvVSaXPbmKCmzxQW9++RWTdrmJFx0Jdpb9IKYA0btmIphDvmOC9zQ/ZCUts01jwF
 Hpymi7PyyacOq0lustOftVrVBT0XEvIkDHwhGuBsPgMA4gICD27yPCmkHjOh9TanVPYa
 e/dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796558123; x=1797162923;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=2Z/qFAYpFpKoSOOufOUI0sGspmTe2ZHyjHNNpwdDETo=;
 b=0Y2Y4guOz8QiHaaP4V3jUHTyhInmr0VjyKZjshnJ1eiFzH+frWGD0zMmpk92I+cozc
 ldk7lsoBwzBH1JZEVzzjz+C95YV7w1CR1g3to+maDujThHy3KK2tGhvKDoy8kuywn8K2
 gy1acGn1VxmUfU0iNrTblvKadzHKo2BxFx+FYoxJQyTPz02F654fw5UUvq/mTx6ciXOf
 X+3b3Uv1T4nudxlwqoHQr5ipv3SzpL2XTjbJesEZionkWYujpOP/M+kcSxVnxM8mgoJ+
 hez70TJR2fR4S1W3Rbn4esvK0qXIrDPIX9OpeqwI2+Jx6UiYvKwnbkH1rk+bOK2gXXYB
 r9pw==
X-Forwarded-Encrypted: i=1;
 AL+hErEQMIdLscq4aCY/TnluoWJFIMFeKA1NcqM8YV5+NvKdYypb2KFHNixjbnTzsDAyFMnuzLmqrf0c5w==@nongnu.org
X-Gm-Message-State: APuU4Z90hSFpP1yUtlRa9uA8eciddav2fqWo5O4UR7gawA6W2ujm20QB
 6BSOzu3cWbmr4RI0Bcr+7jyuqNqsGdHIBiOSLY2hvUYXdd4ueeT9Hp2J23YSmGsKGWpLbWoTcJT
 RRPAxy6L1EbE/4gebrDaZvvyQiWHs3rMbGZ2hHWft/cqV+o9AGEs1xOo=
X-Gm-Gg: AZFdTZfSRJ8mCsahSkv82HuwpyvwxkIz6aysMQZmdgnm/cpm15A81SPyPMXnpNcmjin
 yopnRtwrgktp/tc8hCHmLYIHFh4x0GRL6/lH92behSRnXNrZ+LrKxQUWbUro7kkSUPrPDsO6c6K
 J5Nl24hfCi5yacK0f1/Tdu7OqPV1weZBQUqxvAykcrENRvSNn6xEvvphViA0dpInNKfUZHua/MK
 DcrE2KUHbSn+4xMuJwNIO64EEHFTBsdgM19kSLmo5qJu1RJIdxZBUnf9BsmiuVOf2EeXjm8F1BC
 OQqBO/qATRCOui4FLq1f4hFPSUJ+TAWYLnr67ZB/JcBJZT3do1Aclh9FfPj4uumqlfaDIXSNQPd
 hqbZriGiZJ5Ro9f/WWxJgHQrhTrx1ki8Ymqme/TQMMYxRnDyIG3SUo4kqQpXq+BKZvK86qil0sC
 /2+fbNaa1mBNrkb4PkhV/K
X-Received: by 2002:a05:620a:688c:b0:94a:7e2d:e0bb with SMTP id
 af79cd13be357-94a82de2861mr1013061985a.40.1796558123283; 
 Sun, 06 Dec 2026 03:55:23 -0800 (PST)
X-Received: by 2002:a05:620a:688c:b0:94a:7e2d:e0bb with SMTP id
 af79cd13be357-94a82de2861mr1013060485a.40.1796558122875; 
 Sun, 06 Dec 2026 03:55:22 -0800 (PST)
Received: from [10.60.206.224] (38.169.128.77.rev.sfr.net. [77.128.169.38])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf168fc52sm52627395e9.0.2026.12.06.03.55.20
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 06 Dec 2026 03:55:22 -0800 (PST)
Message-ID: <beb79081-dcbc-4684-a10c-0ec8d21a9fbc@oss.qualcomm.com>
Date: Sun, 6 Dec 2026 12:55:19 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] hw/net: cadence: Fix queue count for interrupt
 register masks
Content-Language: en-US
To: Bin Meng <bin.meng@processmission.com>, QEMU <qemu-devel@nongnu.org>
Cc: qemu-stable@nongnu.org, Alistair Francis <alistair@alistair23.me>,
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>,
 Jason Wang <jasowangio@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org
References: <20261205174729.193108-1-bin.meng@processmission.com>
 <20261205174729.193108-2-bin.meng@processmission.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261205174729.193108-2-bin.meng@processmission.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: rJObq_khgeAzPzh-HJjtNKx2EuvbvVIx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfXzL1fbmFf4bmc
 1WT9s9RJuMVPD/8d1KcIf6njaA+ihWnOrNGQjUA7KyV2j85/41i30KDxmWpycHPYlCCU/ciyuol
 RL6NiDOY+MsWckZ7/dXV0M1JeUOw9ZBUTVQv/bK2K55fb2ZQUf0y+EagwYqUIbeqx/CeMUDRt/F
 0Aq0nPkvAF2Ttf3s+2wBWBnDIDesxywO9/Y6V0WQuxauLn0eUOZ+nqHQAES607B71vPKgmvf7PX
 Rmfpc0trTK09URK/MTPZOjs6TjiklSk3KjNw0SkXAkXvRHcVLJgOxeT3LSRoLmJgtADgusAejZ2
 VhF/SHski/k0/jvATgi7v4MMLBygYUgh/hKq95xl1p6YZk+/blAPulnPXjWvIq1iWR8rSXHo1ui
 +eRkffLQdwG2NjK9s31QtoPuc4+tIMHd0o2syqYSNHAFucHtTf2J8nnu8uI5qouEm/MP4FfdBEZ
 Fn54Q22ICxNuelohZZA==
X-Authority-Analysis: v=2.4 cv=N5e8hG9B c=1 sm=1 tr=0 ts=6b154d2b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=S3RjK/zWY7z53hai04+spw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=69wJf7TsAAAA:8 a=FRSEYCzRAAAA:8 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=Fg1AiH1G6rFz08G2ETeA:22 a=H4N_Y-AU75W7NKDNhZlT:22
X-Proofpoint-ORIG-GUID: rJObq_khgeAzPzh-HJjtNKx2EuvbvVIx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX0GXMqz+WLyB5
 O9nji3p7zUzQxpiL7RBwGzfdFzsxfwZDwZVh25x42GAYQOcd4cpJv0Oco+b45JbnMGNKhSP8L0m
 a6kXbKTsuf3W9remSO4yBR2AFBVRBpU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 spamscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060038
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 5/12/26 18:47, Bin Meng wrote:
> Queue 0 uses the main interrupt registers and is included in the
> configured queue count. The mask loops start at the Q1 registers but
> iterate over the full count.
> 
> Initialize masks for only the additional queues.
> 
> Cc: qemu-stable@nongnu.org
> Fixes: 4c70e32f05fc ("net: cadence_gem: Define access permission for interrupt registers")
> Signed-off-by: Bin Meng <bin.meng@processmission.com>
> ---
> 
>   hw/net/cadence_gem.c | 8 +++++---
>   1 file changed, 5 insertions(+), 3 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>


