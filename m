Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C438B606A6B6
	for <qemu-arm@archiver.kernel.org>; Mon, 21 Dec 2026 19:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k9yaM3V1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DN1YReuu
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfij7-0007Hn-Ie; Mon, 21 Dec 2026 14:07:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xfij6-0007HY-TO
 for qemu-arm@nongnu.org; Mon, 21 Dec 2026 14:07:16 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xfij4-0002Pp-Vl
 for qemu-arm@nongnu.org; Mon, 21 Dec 2026 14:07:16 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQRs7875773
 for <qemu-arm@nongnu.org>; Mon, 21 Dec 2026 19:07:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 13A/aX8U4lMqN8ctN1AEZ5VX/vt5oEswUAsA3fHsGrI=; b=k9yaM3V1NyBpGseA
 wvsgcJQBPFDnHA2kqVPIiEWrDjjeXlajkRip8WbxBysQB0Bgoq1s5rxrOraMADEd
 kZvZRmgs4Z2gwh70U2pLwxaBYPNTTNc9QlsD8dgeZtN0d68xSyKwcFxiJ8qV9Vbd
 q/83n6wYFXRnZ7r+wYmZlZFsXIkcBYfW8dNw1CPDbU3qvzS3nrdaHixEk7f9sACQ
 TTljhei4CmYN9ix9gsEKoVo1ItOxoOhYYOA3xeJP0dFG2ITbCnVlonRQB+PPieNs
 Mx4UkFJm3SUgmVGx21yv4n4tpNNAaDc6Y0+/EiIDLgLiF6DoDefFNeTeExlDCO0r
 rToqWA==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu1svw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 21 Dec 2026 19:07:12 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-33c35f5ca6cso47356eec.1
 for <qemu-arm@nongnu.org>; Mon, 21 Dec 2026 11:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797880032; x=1798484832; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=13A/aX8U4lMqN8ctN1AEZ5VX/vt5oEswUAsA3fHsGrI=;
 b=DN1YReuuxF3ETzgouiseWEj65fiDblKWRc2+fWkSOorawl6Z4LJkwD+MWo5JI3sRsR
 L6EUPQse7pJsbKd208O/f98o+GHsqCWxHj6A3gopNKWBhIQlWGF/KIEzskAV4EyBXu9q
 KFSs/SkohtGIPoA2hx5ctNgMg2wx3o9EnfQmdXe028ORUkCFUkYwQIy0ig8sLE4OYUEk
 sHItiXJI6mlG2mtgkyWmZK0KlZPhyzlXHrdKL6+qcTgTurl/HiKVBoesGoPImv9lWGZc
 Uqp6ztxAmg/Odt75wTfq2J2m//Uzu0tnfY3AtHocyGlEmuOgb5MHECeXEJkUE+SJ5OvS
 2Kcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797880032; x=1798484832;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=13A/aX8U4lMqN8ctN1AEZ5VX/vt5oEswUAsA3fHsGrI=;
 b=ggvErt7ThH/HLF4ZZeTUM90OugfKuh1+eNP4wGrfiZ2cHTcj7x0gZ/wD6Ssl9/wj8q
 CThAKA+CXP4zJbhReKrdQorkMNo6bzH7ZWS8f/3UGHBmtTSTvj3mhATLfJiDzAiJFmLd
 qBomD+7wfRTgH3anv2vORU/8hbrV6nzjUbBFnRYvSXCZOrVYx1/E3gXyZkzX32n4S0W1
 UWj6pt7vomaUmMJ111ud6+PDw+zWIwh8xwd8IxHVpFlU/37LnKJSdsRuOwKScPEfs0m/
 dI9As9eMZmreObvEGBJqz8hd+Q1UmD2oio0GxEU8sUEobjG+eVCUBfCadZOLqz0scx9V
 U6Yw==
X-Forwarded-Encrypted: i=1;
 AL+hErFcqExIDiw0sOvecF8/6IsLVwe7Sb0R/sAiSoE6+6ZxEqdBfkZEkruFnhZ+OlOCjNKKDZBGkbN8kw==@nongnu.org
X-Gm-Message-State: AB4q+uGjnfMxfEBIUN8t6o47+CYrhv0gTFn54eDDR43e4pcKk9x8OfWG
 2tdNMUv4JJJgZSjabRXDWycKIThDOWBoYll0RbLQPsm9vWhmTMnOM7vRNQQWaPMS68cIlTN8BEh
 FSauVvOK6RMKqWzBmBztZCvaUDB/4ANN7Ly0lDxNKpoWVNpjYOBzsgss=
X-Gm-Gg: AZFdTZenT8CYzbCVQ2l6JrVPXu15AcYHlJDJw7AodpK3DbN4oT+PkFZEJJ3abuno50z
 8eOtQR7146AeCL7t+z2jGXKYQcPU+wCWSIpLEISEjx+jEe9av3C3GhMt6O3sg/VySwOXtVPDdib
 66sw3PJnMiOu857uq/mOoT8RfRgLu5/tdpK9EZmb1Z8q7rpiribn4qY91R3JRVhhYa9PzKEaohU
 A0xdcjegKFQwaPcEqz7nIoIRExyWoI3EGLpLGnFwr8NCAGnNN0+w3Q+U2KgkmJCpeP35gL5P3oR
 R8sEnLGOl0WbjNxOIAO0UrDILd9Fuweh4lL1RcLQFw3eqBGXHPFiacNoQzaA7Aqd2bQBfwNHKTr
 l1b80tC5W99k+lFdlBDjHcVQVNIPB7EW20Mjb5PQ/YBwxmDlntbwC3gteB1uzz1ceToLwWn2q5u
 y7Y4oKQemW0Y0=
X-Received: by 2002:a05:7300:4307:b0:38a:c0ac:7432 with SMTP id
 5a478bee46e88-38ac0ac7606mr5113395eec.19.1797880031964; 
 Mon, 21 Dec 2026 11:07:11 -0800 (PST)
X-Received: by 2002:a05:7300:4307:b0:38a:c0ac:7432 with SMTP id
 5a478bee46e88-38ac0ac7606mr5113334eec.19.1797880031336; 
 Mon, 21 Dec 2026 11:07:11 -0800 (PST)
Received: from localhost ([84.67.163.104]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a300527sm28580281eec.6.2026.12.21.11.07.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:07:11 -0800 (PST)
Date: Mon, 21 Dec 2026 11:07:02 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>
Subject: Re: [PATCH v3 25/31] hw/arm/mpam: Emulate MBWU bandwidth monitoring
Message-ID: <20261221110702.00000915@oss.qualcomm.com>
In-Reply-To: <20261216072917.1129052-26-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-26-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0NCBTYWx0ZWRfX3KfE1hNDnbHf
 21YxT3tc+xtw0OOT8Am+fzm/HXA2TldXuupwDRJNIVDmUP6rHiOoB7pIy1VN3HTBiwXP1iAsKBJ
 q8IsifihKSUKQWn5/7QH6mQptVt3IiEX6ixnvBnB+s/q4SyNo+Io6WLUnqEwvjjvY8fV/Yr3j1R
 okGjfIfajagUViVBJcr+cMTKsBakUpMfDjxiuPnGIgMP8SYYmtVdC7phrp4+pGW4Q+Begcs+B9x
 rzJsl+nU5PD+o3OdmFVakz+ZVqy7ipBPzBCQhFcRzTO6JsbqFCFnhWakVxCSdpXlDyexZK8wsbf
 uTL+QcemrBEsxm6Gp/zH08N50+CDFbioocHFlBBjBLxJy/SpdgWpX1BaoLW2faZgd08C+wtmItv
 xOXszRNw9o6fkJB1+/X/8xKu7UJj5mOBNmYh0psnZua9QMgEup8n9A0WPhRs59EbvI9lu/dQpmP
 RABzwGC+PR4/3/Zlk8Q==
X-Proofpoint-ORIG-GUID: amjUXcCdu43DIXIxgEbB8xwN1Td0ITC0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0NCBTYWx0ZWRfX2cKCOR17pwx/
 nq8ooGX2fBddQ2psLm61tew/n5NvSAoGmyZV8BmKH2N1gcQS4rkAGbkmV5qEZIsMKSWzg65uALU
 dDmcuJk8XqBnhOWuVAFsPMGr0DXtmsc=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b2978e0 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=dUrjJ/DJsSuunfmKqw4J+A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=PI7l63qUtJGNnN9QJ38A:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: amjUXcCdu43DIXIxgEbB8xwN1Td0ITC0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210044
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 16 Dec 2026 15:29:11 +0800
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
> Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
> ---

Change log seems to have gotten lost for this one.

I guess it was just the thing I called out on that my tests had
thrown up on v2.

> +/*
> + * Fraction of full bandwidth for one PARTID.  Only features the MSC
> + * advertises are used: PBM grants bandwidth, MBW_MAX caps it when
> + * HARDLIM is set, and the more restrictive wins.  With neither
> + * implemented the PARTID gets full bandwidth.
> + */
> +static void mpam_mbw_fraction(Mpamf *mf, MpamfPerNrwId *cfg,
> +                              uint64_t *num, uint64_t *den)
> +{
> +    uint32_t max = cfg->cfg_mbw_max & R_MPAMCFG_MBW_MAX_MAX_MASK;
> +
> +    *num = *den = UINT16_MAX;
> +
> +    if (FIELD_EX32(mf->mbw_idr, MPAMF_MBW_IDR, HAS_PBM)) {
This is what I was asking for on v2, so lgtm.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

> +        *num = ctpop32(cfg->cfg_mbw_pbm[0] & MAKE_64BIT_MASK(0, MPAM_MBW_PART));
> +        *den = MPAM_MBW_PART;
> +    }
> +
> +    if (FIELD_EX32(mf->mbw_idr, MPAMF_MBW_IDR, HAS_MAX) &&
> +        FIELD_EX32(cfg->cfg_mbw_max, MPAMCFG_MBW_MAX, HARDLIM) &&
> +        max * *den < *num * UINT16_MAX) {
> +        *num = max;
> +        *den = UINT16_MAX;
> +    }
> +}


