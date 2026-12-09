Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87821606A31D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 17:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RaBlkTDx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aCKeJ0BO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbL9P-0000n8-6Y; Wed, 09 Dec 2026 12:08:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbL9L-0000mj-6j
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 12:08:15 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbL9J-0008As-0V
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 12:08:14 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9FokSo3665739
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 17:08:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 5x4raPc+8RkMpIv9g1T2yBMRuCfvZNrVbw0Tfa3yZxk=; b=RaBlkTDxn7mbhQXG
 PQDm/V3Tq/upZy3+a0BW0wf8VsBYi/+3c4+Ulc+EPVNrbBlQh08IYP0DIlm4srPr
 WgqhjbeUexFNRI1Q15yoj0YLyTb+R0Qf9sRAnLr03e91cYRWAewFgFAlS53Tlxs9
 k6tbZxo5dw+/Rlwq2D3em+gmMVQ7tAC6BWkpzBS8DdM6vdJozgRs2vqd+J80f4dv
 6p3GKJiV9IXMNvp96xLIJ/UQiOgWtCRcL1+MUv37zGwB8M15L7ezh0dLzopV9ukD
 rshJDK9hYh15/VL+Z8E8Y8G5XPPsOI+wjXNGa7TKwAZTDzjiU43D+Mv1OoX63wr5
 IGf6lw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com
 [209.85.214.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jev9abw7s-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 17:08:10 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id
 d9443c01a7336-2f0651873abso11541445ad.2
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 09:08:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796836090; x=1797440890; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=5x4raPc+8RkMpIv9g1T2yBMRuCfvZNrVbw0Tfa3yZxk=;
 b=aCKeJ0BOytR4ggeaNiXfP4zvXrHfXTxqSq38ngcu/Fuhc6y6ZzX4L8DFQsx5gVQ+ys
 b+QMY4UiuCk9DPYwXviKbvpWrio66rz+EYzulcX0GuYtcSX1yVnznfadQpuKU0SRPpzY
 DjggBM8VN5ruzfTKa50eXdFKVYytengSXDd0OZre/LonYdZUe2dz5SlBRcK52OFZMbxU
 vswaXm7rwvAtfeg3Gkg3MqQNWV7mfP81NAjVC0RsdxmLsnPVuLwy+hHe0p0H44v0vRIR
 z4u93TL3YodR032SXaQNO9EeysL4PbDBkz3EJNyyubE+bwiw4dhM2LrMEvbBL0Dmx7hE
 DmOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796836090; x=1797440890;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5x4raPc+8RkMpIv9g1T2yBMRuCfvZNrVbw0Tfa3yZxk=;
 b=KXdZvv4klDaQ2qpCHIdjpxsEucEV2ORF+bckT23SI3yOM3F/VHRobLUt5OSU0ylax1
 vhecKl0L9Q/o6P15ifQSSUCZqf5qi9JD64J5GYPJb/lrzAKDH4hRS8CjZXRWHqle4if+
 z5tYb/1KGgGkkih1tJ00PUCX/jzMVVfVcdq+dx+HR2U7H8RH7YWXAgWzXXFvPOHLKjhx
 VJXqGvT6+g//s28XjfUe6nea8CTb1zqEeWeb9Hj9wz/sosLDeKpWMPzXdxOI5Ho4VaGd
 GQ882/C1FYX0JrC2zJA0iWb0IaHOKnDywjVr0yd4lwPXI8nNm1x3ghPv7UauavmFcSus
 LXpg==
X-Forwarded-Encrypted: i=1;
 AL+hErGl+Yhq179lxKYjfbCtJIHGo3FnLUuGCmae9bjuQ3J4fWNltn1nO66Mu31MyQfU9QRsZsD3ru5AbQ==@nongnu.org
X-Gm-Message-State: AB4q+uG8zzT2EtmjQw8mw2KSc18k5+2iQDfQKEBrcbHedwsxD17zOuQk
 VKC7kBil1mmpKbSc+fhuI56FoecMC+gQSKYN5Wgf1DU7VVPDyUFPffMSqr3RndD+JHLoVOTuzZ7
 FJAxs8dGoAwjHyqqY2GukBh/iONT1VmGLixCmYBIaS04Egza0G1Pu2NI=
X-Gm-Gg: AZFdTZenJGjlaPmO8xUf+0vPGsKBkHihtmVtOjx7PH3ztKf2X8gbSuqulFBSTOOG76V
 xjh2VCL3WgLDCQWC4BWL1lnsWDE5n+++WavC+zsqQ08Lzu0tc8uDtMr7qiDEhsr+rO+qqctfrAM
 hymirjcvSDB+9ZRglT9I2Y/Rtxe4uEX9+mGEGFn3EnpJqjcUkXOmT5JJ+uN8fcoWcRonn9dvASg
 yPd/5zjPbuEE9FzseUYfPC7i7MAFFjQTvn5j6g3gZRgElsihH0FQ4SEo99FCq8L8ENOgR9zr/RL
 SH04hESLX2FkfYW0HO1q7jBwo3JrU9zq62wO2/JlVsAl+6ATpoByLQ4Fr/Q6LR9R4vXY2UGg05U
 ait8pxuQVzZ3ViM0dpoQUIKxRbaOpqeZZ6aikvv+hR8nHN4bWxs2HrYIOq1CtQkoN7jLNd29z
X-Received: by 2002:a17:902:db0c:b0:2ed:4b23:c417 with SMTP id
 d9443c01a7336-2f42c427244mr34658915ad.11.1796836090004; 
 Wed, 09 Dec 2026 09:08:10 -0800 (PST)
X-Received: by 2002:a17:902:db0c:b0:2ed:4b23:c417 with SMTP id
 d9443c01a7336-2f42c427244mr34658545ad.11.1796836089459; 
 Wed, 09 Dec 2026 09:08:09 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm21088985ad.6.2026.12.09.09.08.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:08:08 -0800 (PST)
Date: Wed, 9 Dec 2026 09:08:05 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 04/29] tests/qtest: Allow PPTT table differences for
 MPAM
Message-ID: <20261209090805.00001ad3@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-5-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-5-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=aLVlOr9m c=1 sm=1 tr=0 ts=6b198afa cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=tGn9AX6YGmLSse9hXnUA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: pglHIMYOZ0CWsywzyoXft3rswlVd7RCy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfX2zo5WsGD8UsS
 eEtcn+J+0gp/JswBEqgR+niqBXmml1XNh91E5AyooFLdzIQ8+npguYVUR/oj4lbEKmDUGMm7kSh
 Z/CAE9SLeFgfTUZ7uYg7VfANvY05jq/LmUHdbRz9mrbHpxoct++7z04VcBKu35ZatilOtyyPNZZ
 u43tvV88/qp3JL7zDvYoUKB9R/cuLpebHVcLvp/5e7QZYJoZSO5ObM4rKWeaPbQBenrFgAVJsNM
 FJ10ktpcMQ9U01xS512+16Wwro+0J01SdSDsTfUbjAYHPrYb/ksRttEiYyWuDRmlqOSljzJSEMH
 QaXVDpWI13Q2RVQ/CTVQt+O5sKKXX9yiWSQwXK0gk6/jpDOtXq83/VeW/cN/mjwkxQQUFpBVDFQ
 zTD3xV939Kxam0cU2/d1mcjj9O4I480KTaBsn8VIqpaWRgWx/g+qTbyNMiDESnYEZcdvGy5XdBF
 CkHCUVtMmzCO1SV+zqw==
X-Proofpoint-GUID: pglHIMYOZ0CWsywzyoXft3rswlVd7RCy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NCBTYWx0ZWRfXzf8gtzwsTY1Q
 D21yj3ab56VU6AE2/qh+wkxI6OInFCYBnTYoaCFg8TKyU+ptJyrFdmVTAC+c1g9JuL66Gzbavrp
 +oz97GKtbbSLm5OwOOu8OuLI30Lljew=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 clxscore=1015 impostorscore=0 phishscore=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090064
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:57:48 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> bios-tables-test compares the generated ACPI tables byte for byte and
> fails on any difference, so a table update cannot land in one step:
> declare the affected tables in bios-tables-test-allowed-diff.h before
> changing the PPTT builder, and drop the entries once the reference
> blobs are regenerated.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>

Mostly for completeness given how trivial it is.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> ---
>  tests/qtest/bios-tables-test-allowed-diff.h | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/tests/qtest/bios-tables-test-allowed-diff.h b/tests/qtest/bios-tables-test-allowed-diff.h
> index dfb8523c8b..5c3ff47748 100644
> --- a/tests/qtest/bios-tables-test-allowed-diff.h
> +++ b/tests/qtest/bios-tables-test-allowed-diff.h
> @@ -1 +1,6 @@
>  /* List of comma-separated changed AML files to ignore */
> +"tests/data/acpi/aarch64/virt/PPTT",
> +"tests/data/acpi/aarch64/virt/PPTT.acpihmatvirt",
> +"tests/data/acpi/aarch64/virt/PPTT.topology",
> +"tests/data/acpi/loongarch64/virt/PPTT",
> +"tests/data/acpi/loongarch64/virt/PPTT.topology",


