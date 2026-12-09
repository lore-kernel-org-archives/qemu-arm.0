Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D51AF606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GMNqCysc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPR3F0D7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbM7w-0000Rt-7B; Wed, 09 Dec 2026 13:10:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbM7o-0000Qf-PH
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:10:48 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbM7i-0006Kv-Pv
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:10:40 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9H5rga2749085
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 18:10:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 1Ir2VGvfllHUegmDcJDJ+bd0RkyH96y/xs/etaEgyPk=; b=GMNqCyscxUUG3K3r
 jwkVpIhhkREGfcM8BS9vvBvWciG474cNhrJVS5l9OZ1ltzdWrkVsCPl2eDaB+25n
 S1PNk3n/zC/1NdS/IDnG+E92TXYK2HcqY7p2ehI9tMaSxkS+sy4LVsce1IS1DCfe
 GyjpvJvIJWVbZth6yMFduZB89OmXq4+ACJxwRmpZGt5Iwxmr3D41e83XRGo+bYYR
 ++liFASLeOZih/y86JU/sCYcFLhW4uWylI4PKqzzQ0cH+mRCkblJd8ttIHbHRKN8
 gPRB8tVG5W6R4J5pjRlX9G0+PbWB9fC//mQoob7I6byy2l4UHdbSk2Fj44coTZCO
 MS0bLg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b8dh0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 18:10:36 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b59530b9beso1126419a91.3
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796839836; x=1797444636; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=1Ir2VGvfllHUegmDcJDJ+bd0RkyH96y/xs/etaEgyPk=;
 b=QPR3F0D7oGyORqFv9ki9EhUY+vR1s8zhsdBszO+z5zgHDqm/ymVUqIWA2n+O1M1bFn
 0kYIF6vo0mdgCS46y5LM7ZO6M1pTkdXWPaUZGsBAi5l7CqRMe+PQsp33XTaF+F4nyz6W
 4q82UOTlAMDFfHrV0PuRhk7xAFCQ1AvHDTr+e7dfCr6MTKLgv6C6PC06TTS36xbH90Tm
 BPykUroB9OtqyRhmuveb30dqPisQ2PfVptDC31LCXGZhrub5d74ZyGvaRLJqzujnIVKN
 iHcKx0YAodk2+wHbutQ8O81Otv7uURMlOO0660KbHLWjq4E6hBXEjZscIfAI2x6rHfgv
 5PmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796839836; x=1797444636;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1Ir2VGvfllHUegmDcJDJ+bd0RkyH96y/xs/etaEgyPk=;
 b=pC4fuUPOQLsc2J2cJJOTOFjP9sK9xBNWSlXaygrZkWGAXWUri763GYhOstoFEUI8Bs
 L7vdoHIXhvXonCUyP2QcZqGH7pyJ0tu28nn470pGzNM6peLpNu+kTn3VpGpM6Bxb3fRO
 SMo6g/ARo3xhLHa0qh9e6ll5BCPRhE9/+ekOBRwldt1BfwQhdWDtn57/ve/b5hIOuyht
 8Rt0JBFxlySpwNLBxc6Ouc2EQQVBDuhn8OElKf/80uLuFLceqdP+r+NS8wL07gDOsZ3V
 PV2zVXs4evWXj+BnguAlfUc8J4UKBPVHp5KMTf2OdU6Zjy8YNtt9mkHaeYRGJgE61sRA
 MYSw==
X-Forwarded-Encrypted: i=1;
 AL+hErF6hR8JBv9O7MwGmQRke2SkwnA4SnS4aVSCHsDgGKlUEv212EeEGGK9ct6eoq/9R0klUj16kJzndQ==@nongnu.org
X-Gm-Message-State: AB4q+uFu3DRu+8kfgmnlReN4pzpnbUshL2Vb5ZbpFXK4dmSuW3HGwXbY
 pVqkFG+5OAqlytqHvkF+12TfBENL+c289fw1a5aWFBQ2xY3H2r1qyUJs6GA/8D0IeGzl3R6d2nn
 d+AH0C+hBQICBMY7IjKUnI8u0B6AlREJWGSBTKRnt5eyErHDSFkkROj4=
X-Gm-Gg: AZFdTZdcxnkzfa4O1swKDafwaaZSW6eVOh2wASvHSzm6NSdwHsefYVFDRiqGEaQZHzE
 zIlMc0Ml/TLX5s/KCma5zQ1Mdrn9c5Q39sv5tII8q8xSxbRkeDpNMqF/FuKGs/yD8Q7AXmuDG+j
 Gro8sPueWYP6pNmr8ONQYvyBfVJ+0/StB94y0cqcBclPh7L2Pb/uGikLNNfMz1RYRgoyYr2SUCs
 H2HRRX08VPutnnG/+hR1F84I0KWBjgnUkqAx0kCkRnvN0ZXhH/GxA7IoNlKxatcC2d39xYx4Z6s
 4pm4kFD9u4tXaExiXdBA8NDKx2IHC7vHFKJ0LGsmmYJahAEriUrAl85Edh9gC1ThAM0gBT1oQ6O
 Dh2fvncW7Yd0rY9j116g3VEyQoAyA8Uh/rDRkINqdqVQMV4SumkQ8zhVhE/i70LaGPkWENjD5
X-Received: by 2002:a17:90a:1208:b0:3ab:de4:7fa5 with SMTP id
 98e67ed59e1d1-3b86f3873e9mr2798068a91.56.1796839835875; 
 Wed, 09 Dec 2026 10:10:35 -0800 (PST)
X-Received: by 2002:a17:90a:1208:b0:3ab:de4:7fa5 with SMTP id
 98e67ed59e1d1-3b86f3873e9mr2798045a91.56.1796839835375; 
 Wed, 09 Dec 2026 10:10:35 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89ce38e68sm368701a91.0.2026.12.09.10.10.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:10:35 -0800 (PST)
Date: Wed, 9 Dec 2026 10:10:30 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 22/29] hw/acpi: Add the MPAM ACPI table
Message-ID: <20261209101030.00000921@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-23-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-23-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfXww1jnxhG/lqj
 +YMM7oS68wkh7d6rjrmlHvP3YCXPT4ErIaPdmKL9Ypzx+v6Yt9lRJvwNX5xuBPOtfek/ePt0oqO
 OOyjwH0ulyc/N8Q0O77lfWVm3PHizmI=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b19999c cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=i0EeH86SAAAA:8 a=0OtKieSldoatC9SYcNAA:9 a=CjuIK1q_8ugA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: NRQtyRqJJ264Q1-l9DjN0SdkCELG0AB6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX5n7Vs3D0NZp4
 BClPL26XrW3PJzQ7NyBMSPSpGe+BGV4N8EFvi4HahSCaXUjtRyueD6fUxapOgIkSpPZcDs0dk4R
 6sd+Q8cPzmUSjfYl5HRGfKFiAo7L0+qe44RJbdpqKl5gTmfGuOLHo74rcFKGLbIMqzEE0t1a20v
 SpN8R4m8FTZhMm1bRJlmlLAk+RAi9xzyAi4IV/CX58AWzExdMuliTvtm/x8h7ntK9v4hemVPMDB
 BF4U2pk/134JIRJ6gJLoVXyLbjPGLLjx5GzX/jfsvSU2BX7uiNlVcIhiT3Ho7bEC5RdmrauLR7J
 Fbd2bzXZo371Bcv/pEMyF1LNFe8cFThbZIimh2R4PWTgzVCBZfYxu431geA0AGe7qsntNYRWGKB
 GDW/COU02Ub8U2h7g2Ysj8BGobD04SkxU7a25mk2BAg0+GnAGaSehkCGpQl/ANiJ7sbnMB6qdKF
 F47agn5bawpbPeGgfqg==
X-Proofpoint-ORIG-GUID: NRQtyRqJJ264Q1-l9DjN0SdkCELG0AB6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090068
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:58:06 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> 
> Add the DEN0065 MSC node builders and assemble the table when
> vms->mpam is set.
> 
> Each node has a fixed 72-byte header plus one 24-byte resource node
> per RIS, with MAX_NRDY_USEC 100.  Interrupt entries use flags 0
> (wired, level; GSIV 0 means not present).  Memory-controller nodes
> locate their MSC by proximity domain, cache-controller nodes by PPTT
> cache id.
> 
> Walk the QOM tree for the board-created MSCs and emit each as a
> memory-controller or cache-controller node with its MMIO base, wired
> interrupt GSIVs and per-RIS locators.  Per-node instances scope their
> locator to their own NUMA node, single-MSC instances span every memory
> node, and cache nodes carry the PPTT-referencing cache id.
> 
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
I'd like to see a bios-table-test.c entry + example tables for this.

Those tests are a bit annoying sometimes but they do catch accidental
regressions so I think we need it.

> ---
> v2:
> - Set the author to Jonathan Cameron, as the patch is split and
>   reworked from his RFC; drop his Reviewed-by accordingly.

Thanks! Hopefully they'll never find me and any follow up pain
is all yours ;)

J

