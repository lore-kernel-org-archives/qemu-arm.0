Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC0E606A32D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 16:55:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HWuQu0kB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f19cTKKq
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbKwo-0004mR-7l; Wed, 09 Dec 2026 11:55:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbKwn-0004m6-Be
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 11:55:17 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbKwl-0002ze-98
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 11:55:16 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9Fj3W8218857
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 16:55:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 b5bm47kgotHHQk3kbLNuUGWIrtGQ5EfjTjxbR8Z+xEk=; b=HWuQu0kB5BwagDJ1
 6QpPRnZqMLrGc1i/52mV8/7I0dHOQRvDGtnk6fYINPKYT9PY86xyjKlQ37tmBsvW
 iTrCKkPQP62cx6mYrdCZNPdSW6d9YudQVc9kyr/O6MOMYLn48xr614G1fzHDKWzu
 fE7dy5f6AywKHxgQUuNhy3r0yBBE3gkIfOgkGZ64GiLGBivKBMI4lOEDttXEIYAF
 lm4exIz11c2zfOV8DcWHLM8oZG6Qb9EcP7otnhwdmUvCUgycWphALfZBq7khH+u4
 a6xG7BwAjBPnbK0gQdnzUKBtsA8LlynrLtQRk475S9V1iceIDuA9TxO3saFyxo4L
 MdS9ng==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqgjvy-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 16:55:12 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-3875029077eso4064514eec.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 08:55:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796835312; x=1797440112; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=b5bm47kgotHHQk3kbLNuUGWIrtGQ5EfjTjxbR8Z+xEk=;
 b=f19cTKKqSRbyk1G2I6R+H1bL41l0EVw5FZbVxKNGQXzuhDbqo6pF4XBbRULzc8HZyQ
 Ov6mV53CzPP9CuCYZOS8iCbBxtRs44G/vhd/0YqbsSvUyeRXX5Dyxj29PMG5uC8WvYrt
 v7aYTInxyd/+3Tp3lYgjuXzm8/kjZ/wbWbegJcr9NQCp1QA4/rPJxW6mP/sLQkJ3EGyk
 nMDAbX4hhV9ctFOUoxhv29n4cFEyOnGi9y/Fax7RzdoOaBL7UL4urB8PAExbUs2QEqHu
 eXg4idyytzCEH7hqIqsvvqI9hQ72zlGyBckVhTtNWpM89tRcVmR2U3euAty3i71y8Dh/
 Ggpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796835312; x=1797440112;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b5bm47kgotHHQk3kbLNuUGWIrtGQ5EfjTjxbR8Z+xEk=;
 b=xo9KnnjkgwdL3knSHkqpHayQa89zvC79qfQjDZzlqvf6lLHJ8XvqQsHJl1H1njYh0j
 B4UgeirsbDsDBD5+70iBSOYUgLYC9t09fUL1PNs8688liczWqnAJ1TiYriz4KjDeVNK/
 0r38VOW+Kl2lCq4GI6l7YqBptQ6JXKdA1iQjMRECJ/mHqy2KYQxk8g2jZ13poCB8yXR1
 YhdlsRMvIedDEWrRQKFFgs176OOjDc00jzqJBh3qT1BG7xBwfVPGnFMIFIvjIJhHPoWR
 Oi6W685ieMvCUI+uD35lnTY7su+QWg0ufosPeY4ZwUtxJYQLmMXYswNBWVXJXMRfjbn1
 laaw==
X-Forwarded-Encrypted: i=1;
 AL+hErHwXuOoUSjKLqBsngRVNotRjQGnFKP0+0R4e8G/b9tZmccaapGfV5mZiECiV/PEXUggJCzEdXVuUQ==@nongnu.org
X-Gm-Message-State: AB4q+uHT6EofhF7dpwhNaZNvoB74H9fJNQFwx6+kBL1qlBMBJYjB3bC0
 vnW2Xpl8Gwe0JOXQdw/xd9PSeYCHAazzOwvmnW3ZF8qQUfkW1wW++oUfEdSJir3KD5OnMJvM1lQ
 E/ZrX/akQxWb5Dtbw4CSUPKNT+3TOZUF5Vi/QLeU1/lD6Dh48Sm22njM=
X-Gm-Gg: AZFdTZd++gV1sKlx5aonAJRGoHFlJnMMKhHdi0zyiHbHQwSKKhX+80zEJm8Ha4AxE5J
 QinLtxxqTLD9kMCHVMvTVnrmYgeiACtqStR0zOJBougZtpQWC82Cbuggo8/ajn7SutUdpYCEmK3
 mP8xu8vCokN/ZqmusB7mpayW8MzMEE+mBwrEWmEFISVXWIBfT+3tv5wYpABodQkqvYYKJMny+P5
 gYFyLI1kw3iVng+nBFSWYSkhjIcBoflw+2w2CjAf/eCMJMc1gqUAkOiFTWNbwfeEDUf9IT7zuB1
 tEj+xAHWrbP9zVOGRwn+dXCS2UBki4NhM1pJOJIDbFMz1+7RicbJNgGm6zxwNWYc/vjhRXIOsDu
 IQCxb/aNQXZVgURFC7IAZwLHS4fK41bQuwSxRP1C9qYTSt1++ABoE3JBHsvmrapFaOhI8LvKI
X-Received: by 2002:a05:7300:b905:b0:387:6eb0:fc90 with SMTP id
 5a478bee46e88-389bc344427mr4509649eec.16.1796835311889; 
 Wed, 09 Dec 2026 08:55:11 -0800 (PST)
X-Received: by 2002:a05:7300:b905:b0:387:6eb0:fc90 with SMTP id
 5a478bee46e88-389bc344427mr4509616eec.16.1796835311162; 
 Wed, 09 Dec 2026 08:55:11 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef6b06bsm10809369eec.12.2026.12.09.08.55.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 08:55:10 -0800 (PST)
Date: Wed, 9 Dec 2026 08:55:07 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 23/29] hw/arm/mpam: Emulate MBWU bandwidth monitoring
Message-ID: <20261209085507.00001854@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-24-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-24-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b1987f0 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=i0EeH86SAAAA:8 a=PI7l63qUtJGNnN9QJ38A:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: mn8vZCOXzlqUGEMffss6KHKOu_1H87rt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MyBTYWx0ZWRfX8M1rlYsjuoBt
 8WRZdfZ3i2494RdgUBKOt/WY2XJ4FmimXQ/fZg6f/pImJIv6YOxeFspQlsgLhvlaidUr1EQQaZ+
 Tx3IaCKL154jAngPmlLsezqRN7wajn8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MyBTYWx0ZWRfXwJfuB3WbOLN/
 Q2DVPdCBielqb0C3UsGDFaCzqZiUJYO3REqttAurmXBcrdqztR738zndN9bPOdnVT9N9tbRkIxN
 EzZY0FyfbR9mhBMUi+wLWExp5jiGP9DfZ2Lt6rqsGTvjUwNiKyOrDTYe0pE+Ezi160HKfPHIShS
 CM+TY1BGOekCe+ZOvoTuikwB3vwDDFE+0qzC3uqDTiNUfngqMQgEv6SLt/bXNxytl65+grRw5ny
 FXnicIAUFncvx/l9FlIqLliBWSlytJaLH4k9KhAvUU0AvyamXMmsUD7d9sjztAY+KdhoFfW66aS
 5jOf+0zTN4FQZJFecc5CpQNN4iRp7gClbOCMtkMorLtZHkSDjfrKx/aPMoykggzTMG9Vhzv0Xbt
 gTIXi7q08Dhgy5OuIXt54WZouwXL8SzlGYJ2NonLzaHRA7yP1aBD/kYbqxoILnnZj9a8ENE+tXb
 wuHymx0l1xBFFyXxFYg==
X-Proofpoint-ORIG-GUID: mn8vZCOXzlqUGEMffss6KHKOu_1H87rt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090063
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:58:07 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Add the monitor infrastructure: MSMON_CFG_MON_SEL selection, the
> monitoring-config registers (FLT/CTL) and MSMON_MBWU(_L), driven by
> QEMU_CLOCK_VIRTUAL so the counter tracks the configured bandwidth
> control (MBW_MAX / PBM via the linked memory-side MSC).
> 
> MSMON_MBWU.VALUE is bits [30:0] (bit 31 is NRDY, never set here) and
> MSMON_MBWU_L.VALUE is 44 bits when LWD == 0 and 63 bits when LWD == 1;
> each overflow latches its own CTL bit (OFLOW_STATUS / OFLOW_STATUS_L)
> at the next wrap boundary, so clearing the status does not re-latch
> until the counter wraps again.  OFLOW_FRZ freezes the value, and the
> OFLOW_INTR_L enable for the long view is defined here.
> MPAMF_MSMON_IDR.HAS_OFLOW_SR is advertised and backed by the read-only
> MSMON_OFLOW_SR summary.  The capture registers and CTL capture bits are
> not implemented (HAS_CAPTURE == 0) and read/write as reserved
> locations; HAS_RWBW is not advertised either, so MBWU_FLT only stores
> PARTID and PMG.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Another bit the LLM threw up in here.

This shook out a as a precursor to a patch I have parameterizing
the whole thing (sorry LLM generated and stuck in internal process
to even share :(



> ---
>  hw/arm/mpam.c | 446 +++++++++++++++++++++++++++++++++++++++++++++++++-
>  1 file changed, 444 insertions(+), 2 deletions(-)
> 
> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> index 0026f85db2..a2db0f9a1d 100644
> --- a/hw/arm/mpam.c
> +++ b/hw/arm/mpam.c
> +/*
> + * Fraction of full bandwidth for one PARTID.  The PBM bitmap grants
> + * bandwidth; MBW_MAX caps it when HARDLIM is set.  Use the more
> + * restrictive of the two.  The PBM resets to all ones.
> + */
> +static void mpam_mbw_fraction(MpamfPerNrwId *cfg,
> +                              uint64_t *num, uint64_t *den)
> +{
> +    uint32_t max = cfg->cfg_mbw_max & R_MPAMCFG_MBW_MAX_MAX_MASK;
> +

Hit a corner case. Not actually a bug but odd.

The emulation sets MSMON_MBWU = 1 for both memory and cache, but this
PBM bitmap is not really implemented for caches.

However, the bitmap is actually setup even without the feature as
part of the code that does init for partid narrowing in patch 18.

So it 'works' ok but kind of for the wrong reason.

Suggested fix is to gate this on the MBW_PART support and 
MBW_MAX so that we end up with full bandwidth if neither feature
is supported and only take one into account it not.

> +    *num = ctpop32(cfg->cfg_mbw_pbm[0] &
> +                   MAKE_64BIT_MASK(0, MPAM_MBW_PART));
> +    *den = MPAM_MBW_PART;
> +
> +    if (FIELD_EX32(cfg->cfg_mbw_max, MPAMCFG_MBW_MAX, HARDLIM) &&
> +        max * *den < *num * UINT16_MAX) {
> +        *num = max;
> +        *den = UINT16_MAX;
> +    }
> +}

