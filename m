Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3961F606A32D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 07:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LDrtEPjA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mgj2nerO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbCDM-0003WT-BR; Wed, 09 Dec 2026 02:35:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbCDL-0003WA-55
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 02:35:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xbCDJ-0005Zj-3Q
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 02:35:46 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B94BsuE026523
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 07:35:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 4FifFEaR7NOt8P7LR0f3G2uJkBCW3AadMbUDC3LeC0s=; b=LDrtEPjAGsk14eIL
 YXhctW6szQixi6Qf38cfm5JxhlOEikBWQXr7UQoGsoLJMB49J04zsa5NU2wAqzCL
 DGBg4C3WFFuYB3wgfEX5rXZQAJBAq+nFvTtK4KrMAJzDPP9UI7Kts1oY245XsYWj
 53QrNDF1alS8xrP473JPbUTOf7ytbw3LY47pljY12Hg+JQ0cbZBvmUgOvC6ryjLN
 YqK2RMcZZ3O41UITmT1+McIYesxLjvUjPNkdpBujkfCM/YjpIuc355K5tT2576QM
 cTZO0DyrCrVLuZt0f5fjgVfPkbatcS2e6gjL+z1f014EwYO6GQG6RvIHDG8+8ULu
 Kcv5sg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerera89q-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 07:35:42 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-55daa76673aso14988101cf.3
 for <qemu-arm@nongnu.org>; Tue, 08 Dec 2026 23:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796801741; x=1797406541; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=4FifFEaR7NOt8P7LR0f3G2uJkBCW3AadMbUDC3LeC0s=;
 b=Mgj2nerOJUvzo0hT142ZTKNRPnjGq4LiaFlVxBxQkdx4BhmD258Mv7mGEOscmy2NG0
 yQ5xRwRSkNO+RJ2mOku0si5yn6Asi4rifKirJpbVbtiW+Xch2jjvBZpyUBzP/QRxbEJ4
 O33f7kDDNb6FBNSbi1OvsgsOKxUxB+CS7SQARr1sLZbv55obzFk9qHAchJtL4Ex2Pya9
 kao5bv/t45dLLOV3oxjLjG8vCH4Y9fiYA4Y2xdOGZx0+rdBAjzcNOA24eJaiOaL7whTq
 7ocHjl4GR+p/mPo3drAExIWBsjYvhDa/KKWjKQtMIDc0dgZuzIpRWbnQ37i395jK+bK5
 RvaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796801741; x=1797406541;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4FifFEaR7NOt8P7LR0f3G2uJkBCW3AadMbUDC3LeC0s=;
 b=Ib+1Uahq7XaMUd2YDrtCI5sTKjRNjYjg6s86UoZWpXGc+wmb2sqfxeY7LetddurbUs
 IY09XPNVzeM/fT+V1fJ97nfVgljy287LDdGf5g5buw51IJDzWnnEx45ymXflRNmdpsTN
 R8HPfjuAaXwXeO4n6sU3qpyYpHv8otPyK4NrMtTvs4ia0mWTB9Pi/e4Na1Y27UEsAEa3
 muCTxxqT3BNou9zrWNx7u90wzbafJMw6LjH3edpzJV6s2UuvURpZvov3pyKpF1pgCmh1
 Y34t4EeVCThjcsXqqvBN+PAqacwS4CJ504iv38oiwQzY5QGDxJe7zYrW4ZNoPFkks7eE
 qTXg==
X-Gm-Message-State: APuU4Z9NRJHZcQM7lfaDr5Jq34YWZSEsu/jz6kTYJOUDWejVAtfOHHtX
 KMg1KkVGmJsHMTeCYxPwV/KPHsCYXeMf0v8EfMH+LSz+UDsj/NZOqBSuxipcARmd82eQfB/3XHu
 QuNb7CcvJoYO7mzlVDp3pKYyy5tSXyYJIqXnyy1OA+0D71S0PyV/jYKo=
X-Gm-Gg: AZFdTZcnhT4bAmxSmN4WhuasnPGSbRwBmYjQACJJgiW6oEsV2X5UAaMDEU2yCfU5Azm
 j/BNixNhD2ztBKAxMTj99/ncl1zHQV8ohOnoLxeCyDGzo2rRYHHm94PRy7p4SU1qqUz8KvdXDoI
 6OO93hyBDDuztlAX86XJHBOjowTCNnni03raDoPwb88T3bF2ioP7Js5FAjsq9D6mskUBp8dvFQ0
 8UTHrYYcXYXOnXG75sYe/R2R3Wun2I3HkO89stq3WkfY+lCL4/HsYl6KFopx9eEklSPaSQyXiYW
 aQidG/x99QDP0xZTAmGXjSGXvP/ARNEvUEIomO6fUu89Hu+z3TpLolD3sAGnSs/6MAnpEZzMnMJ
 Qx/3jUkdUYioPbGPMAjw6LrXDNQZJ9Mv6qhlNy6Chhdrb1JV0TYZJaVk7XqEW47vV2XxcUWIjEN
 vfAdhRgw==
X-Received: by 2002:a05:622a:7915:10b0:536:9464:6a0a with SMTP id
 d75a77b69052e-55e80776ea7mr10900381cf.52.1796801741044; 
 Tue, 08 Dec 2026 23:35:41 -0800 (PST)
X-Received: by 2002:a05:622a:7915:10b0:536:9464:6a0a with SMTP id
 d75a77b69052e-55e80776ea7mr10900221cf.52.1796801740570; 
 Tue, 08 Dec 2026 23:35:40 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc11cda50asm17139025e9.5.2026.12.08.23.35.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 08 Dec 2026 23:35:39 -0800 (PST)
Message-ID: <4c4e8180-0709-4709-a3ed-843d00ea8c92@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 08:35:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [Qemu-devel] [PATCH v3 06/20] hw/intc/arm_gicv3: Add state
 information
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>, qemu-devel@nongnu.org
Cc: qemu-arm <qemu-arm@nongnu.org>, Markus Armbruster <armbru@redhat.com>
References: <1465915112-29272-1-git-send-email-peter.maydell@linaro.org>
 <1465915112-29272-7-git-send-email-peter.maydell@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <1465915112-29272-7-git-send-email-peter.maydell@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyNiBTYWx0ZWRfXz+M1cN0Jwjfb
 JuBgwx8InbZFpaZTTdqEVtp0pwizatOVGD5B/93hOOT4ajGFhg6sTTloYlHs27zzhZLlA3h7q+6
 o/wx4jaE1P9Od5ynwGzLQrNsO//wNhzHo/orrZubeDinM1ZdCcC5qwiG+eWMON/0Q+eViw4BTfJ
 i2Eeu8t02Q5rVFO68F6I3z4s78VhbdCP2jbiRR7jrvK+gDpnbTkxdKcqs8pks2g6Gfa+xFwJA5+
 0z/Xm80UIKGSfWBnFCQ17r2PcnQ5QkmA8BtXGJ1eGhzczMhxf5CfJvJU7YSRfFFzIisLPgT9D87
 4iPg3M1/jrSVU3T4E3XPKZCNomAMs6HaEbDRNMjOaGiTOWVdihyKP4QEhd+Evoi4/vm58T/LL2X
 CJw+w2IvKp4B9R2pIlYwCBrw6zV0at8j6CCmBQYO/53Akmi/8iZSPhlufN4yApsGmtRZ/fviN9o
 KJgu9+H1PvADZjtMqTw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyNiBTYWx0ZWRfX2ZAYUZQsOPdl
 sftQNBxILu6XYB/skqEpeSzQ/gvj69Y4i/CVJxWZMnYOCH+pIiJO6HLxPrYplVvli0SHyXuo71w
 kEpBaCILD35YanY6lBes8VSKR0ZTI/A=
X-Proofpoint-ORIG-GUID: VT-RJge_FqLQIMUovQUJjI9uBXWsEAzE
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b1904ce cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=hD80L64hAAAA:8 a=KKAkSRfTAAAA:8 a=9xt2IT8eFEGeEfpXQpwA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: VT-RJge_FqLQIMUovQUJjI9uBXWsEAzE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090026
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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

(commit 07e2034d0817b8006ae4eff07d9d67169d52855a, old)

On 14/6/16 16:38, Peter Maydell wrote:
> From: Pavel Fedin <p.fedin@samsung.com>
> 
> Add state information to GICv3 object structure and implement
> arm_gicv3_common_reset().
> 
> This commit includes accessor functions for the fields which are
> stored as bitmaps in uint32_t arrays.
> 
> Signed-off-by: Pavel Fedin <p.fedin@samsung.com>
> [PMM: significantly overhauled:
>   * Add missing qom/cpu.h include
>   * Remove legacy-only state fields (we can add them later if/when we add
>     legacy emulation)
>   * Use arrays of uint32_t to store the various distributor bitmaps,
>     and provide accessor functions for the various set/test/etc operations
>   * Add various missing register offset #defines
>   * Accessor macros which combine distributor and redistributor behaviour
>     removed
>   * Fields in state structures renamed to match architectural register names
>   * Corrected the reset value for GICR_IENABLER0 since we don't support
>     legacy mode
>   * Added ARM_LINUX_BOOT_IF interface for "we are directly booting a kernel in
>     non-secure" so that we can fake up the firmware-mandated reconfiguration
>     only when we need it
> ]
> Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
> Reviewed-by: Shannon Zhao <shannon.zhao@linaro.org>
> ---
>   hw/intc/arm_gicv3_common.c         | 159 +++++++++++++++++++++++++++++-
>   hw/intc/gicv3_internal.h           | 172 +++++++++++++++++++++++++++++++++
>   include/hw/intc/arm_gicv3_common.h | 192 ++++++++++++++++++++++++++++++++++++-
>   3 files changed, 518 insertions(+), 5 deletions(-)
>   create mode 100644 hw/intc/gicv3_internal.h
> 
> diff --git a/hw/intc/arm_gicv3_common.c b/hw/intc/arm_gicv3_common.c
> index b9d3824..bf6949f 100644
> --- a/hw/intc/arm_gicv3_common.c
> +++ b/hw/intc/arm_gicv3_common.c
[...]

> @@ -90,6 +94,7 @@ void gicv3_init_irqs_and_mmio(GICv3State *s, qemu_irq_handler handler,
>   static void arm_gicv3_common_realize(DeviceState *dev, Error **errp)
>   {
[...]

> +    s->cpu = g_new0(GICv3CPUState, s->num_cpu);
> +
> +    for (i = 0; i < s->num_cpu; i++) {
> +        CPUState *cpu = qemu_get_cpu(i);
> +        uint64_t cpu_affid;
> +        int last;
> +
> +        s->cpu[i].cpu = cpu;
> +        s->cpu[i].gic = s;
> +
> +        /* Pre-construct the GICR_TYPER:
> +         * For our implementation:
> +         *  Top 32 bits are the affinity value of the associated CPU
> +         *  CommonLPIAff == 01 (redistributors with same Aff3 share LPI table)
> +         *  Processor_Number == CPU index starting from 0
> +         *  DPGS == 0 (GICR_CTLR.DPG* not supported)
> +         *  Last == 1 if this is the last redistributor in a series of
> +         *            contiguous redistributor pages
> +         *  DirectLPI == 0 (direct injection of LPIs not supported)
> +         *  VLPIS == 0 (virtual LPIs not supported)
> +         *  PLPIS == 0 (physical LPIs not supported)
> +         */
> +        cpu_affid = object_property_get_int(OBJECT(cpu), "mp-affinity", NULL);

Design question, do we really need to access this field with QOM
getter? It is initialized as ARM64_AFFINITY_MASK = 0xFF00FFFFFF or
set externally. What do we gain in parsing it (besides discarding
error with errp=NULL)?
Is it not safe to directly access the field instead?:

            cpu_affid = ARM_CPU(cs)->mp_affinity;

> +        last = (i == s->num_cpu - 1);
> +
> +        /* The CPU mp-affinity property is in MPIDR register format; squash
> +         * the affinity bytes into 32 bits as the GICR_TYPER has them.
> +         */
> +        cpu_affid = (cpu_affid & 0xFF00000000ULL >> 8) | (cpu_affid & 0xFFFFFF);
> +        s->cpu[i].gicr_typer = (cpu_affid << 32) |
> +            (1 << 24) |
> +            (i << 8) |
> +            (last << 4);
> +    }
>   }


