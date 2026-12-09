Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC4AB606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:05:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d2AlxnwU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnPSBA4A
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbM2N-0007A8-Hf; Wed, 09 Dec 2026 13:05:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbM1x-00077D-3S
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:04:42 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbM1t-0001oM-Ow
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:04:40 -0500
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9Gg2nf1062773
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 18:04:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 Fkz8cGvQ2VNq9HJ8gJKth2F9J8GrYVaufOoPRO/5UC8=; b=d2AlxnwUJ1pZsKkt
 QfScV16SHCeE4s3bwRX1zhhXZ+4qhIdS2lYk7SRaY49HlyXebzvb0aDdHpnD33K7
 2da/m3FWpiY8T6gcCmaVMZSw6px8Y41CLq5l7hoC5msRYGYhShb+fthQzUNpD7pr
 8vbTySr4YMcqr1JV3N06YBTeua5mWi3H/3XFLH4v/Ur5fsx/TUDdy/69Cu2iC8zA
 YetR0EBPfTERnD5PrDnZH3bQDSipP0vW4rlq/D77AvOaxK95ZaI3lwzY8dWyd1Fy
 2VoE4CuaK1PwOkg+vh47FEs5Im/blGPVm1i9efj9FIRvNeIRXboI09jeP6WBO9Ga
 mWTU8w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqt2p3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 18:04:34 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38531c1a566so3133630eec.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:04:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796839473; x=1797444273; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Fkz8cGvQ2VNq9HJ8gJKth2F9J8GrYVaufOoPRO/5UC8=;
 b=gnPSBA4APjL48SKGkqRs4MegkCkdCIJQ+7+GaBtwvKUCXn1UJFXds38wU7sbShX+U6
 qAdeBi82uq+Atz8ExCzWsFUOVJIZ39Ew9zLFy5QzeUgk5KFYSs9i6hWg6NPaNrAiZMh8
 aQNOaFsP4+gaqeq11SUt0bdPUkNlulOjck8CFs3Z4juel1suMCp5UtoXruX2Jw7WGlNg
 vAFpd0rWQdYxGClDONfCJEb3vxpS199+zG2WO5SEC42Iw0azwnxJQNou+S7enHwACBk+
 VykNi+/SCVsnsPrHDLXhG3QMmQoh8AZ+0PHM2l0xn4o1VkeLHWZv99MNehWIQ0gj6gtP
 TdJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796839473; x=1797444273;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Fkz8cGvQ2VNq9HJ8gJKth2F9J8GrYVaufOoPRO/5UC8=;
 b=PRkw0C4t9pbNjmFSWhUULoC5kWcj/lOhMA5Iu/Wrw9FRDX/Veu35fDq0xBTuJqTJb9
 IXOCdoPQIl8luyz/Dl9Lx2mw2kfWeJSs23BXiAgZ9WAnByFZZicF3HmCNRKC+ZmXlWvq
 dg/gAhQEN6eJ5KHS5har/OnfTch/SETP7jKLuxV8YjzdmFVYhqSOnEm+JulRls4kV7nU
 Oow2/5W/XnLLplh0DHP2wlWdw0r8ZVjUI8z5wUc+uFQRzQE1SueT5iN0l9dKlkbh1NIN
 5lGGiLEZcfI7UzyuAvn5L3B11Hza+kB++WHFVfsmbt1LyOzbtKbk+Ax9i9DsSRFolk4S
 ZUKw==
X-Forwarded-Encrypted: i=1;
 AL+hErGE9ylQ/s4dk5U/JLlgBcmGQzVWQ+gYF7SdR0mj+GMqqufM8a/ujkpDhiF35JjrdYszb2ZuYuG2Tw==@nongnu.org
X-Gm-Message-State: AB4q+uHOVuYA1oiHDUYZfzuOovTVVR30y/jEYHK3jqiJL+lbTJcpwsRQ
 Pn8V6HZYlKJhg5IV82woTmsO8b8DEvf728tgZlmaAlQD5Aem+8uTl6Q9+LvgoSPKStHmLWdvBZk
 qYn6jRnOjljW6eLu++nJCz2gnqAPVQKAmU9QuPpk9jD5ewsuSEm/+fu0=
X-Gm-Gg: AZFdTZcPK4ZQ5OFJrm8e9vfcq2I9DZXV4itI19diVQbkRZjvDHHGXUyrBzRiDH8UWrx
 ZJeujypwCumCt0jYVFdsq6Zjd93VaEV4eZWIEG3IWc1keGCqO0Ke5YfXrDsCJJV66whFMtwrn14
 ZTTcqX/PksJ4LMvy3JywmhdXVzzCEYP5bQ0+hD3GdH1V4YT2pu1MA4QB4edkNfHsHxtAUouRdPZ
 U8apFDC9t132IOAm1UduWDBTheHIs8Lbtt/rh5TdZHIyQf7rO8/K0nvP996c4GSOUpaE/AbE1UK
 rAhKKiDbd6cQSY6xj+NPu+VuRErIghUTenkog2IewopEF1H7/9vMbJiyUC0oioYyD27Bqx3CrDS
 6XbiX8mU0OixYqODCp657cIG8Yf/q3ju4YuXbArEzAp5KtutWH/sD+EC+/uJYtqrRI5EVtSxP
X-Received: by 2002:a05:7301:2402:b0:382:48a5:cd53 with SMTP id
 5a478bee46e88-389bc5c202fmr3404370eec.31.1796839473281; 
 Wed, 09 Dec 2026 10:04:33 -0800 (PST)
X-Received: by 2002:a05:7301:2402:b0:382:48a5:cd53 with SMTP id
 5a478bee46e88-389bc5c202fmr3404330eec.31.1796839472740; 
 Wed, 09 Dec 2026 10:04:32 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389becad15fsm10974540eec.2.2026.12.09.10.04.31
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:04:32 -0800 (PST)
Date: Wed, 9 Dec 2026 10:04:29 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 18/29] hw/arm/mpam: Implement PARTID narrowing
Message-ID: <20261209100429.0000699c@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-19-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-19-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b199832 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=NLiCwHATAAAA:8 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=jgLHWdvdctox675nF0YA:9
 a=CjuIK1q_8ugA:10 a=bBxd6f-gb0O0v-kibOvt:22 a=F9tHCgz3TLBaZgltkx5D:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX2Wm7Ij27wrHV
 GdSq3Yh+uYGvg5HtUgDgTQOwPfDMV6s0QVkUEWvqeIFokUoYe5LRHuRvdCyXCP0BRXuCjJepdYe
 kpAt+27x8U3NHyO4mzF33bHqZhPfun4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX04CqWJsMnIam
 sXyKPfp3t7OApFWOL3tRxAcOWpkmSTefhXyPxdgHu1xZ0++G3V2F4I31kT+t9lKeQMwr8+YQkSR
 j1jYYH9DfAb4TIAwkzTdMhG/Z5W3oerQQmH5aHGSyLfIka1ju5JyKhNjzHNFNUdowB2YmOKX2HK
 WmpNQwSussTkyJcC04CqNcM7NX7EH2f78r5ZpYj4B2T4a/+0XgORY1GAEBRubOkR6OAR9Nx8sHH
 zlHuN9hG+lIr8XzSJyO0iewMPqCf0DkD4+17dpSo7C/iHHk8WjR3S+HZby6pi4iBXnZbfR/48+B
 cRj3OP7EYq6n/KaZGCiNR2TRhxok/T2qN7Tabs4iUZUthT/JBBDrsWTWasRy90IgBVkkQg5sVjo
 8/pAOuMPHSl1aLnplEbSEp+TjSkabeeJ1wPQfhvW+bZDGg6Gt7gn0D1OFEC85JBnvXWpB4XebzS
 +845O2rLITwtzaL4m0g==
X-Proofpoint-ORIG-GUID: eWikIfKKoExnRRXcDhkksdMlqIRxZSHs
X-Proofpoint-GUID: eWikIfKKoExnRRXcDhkksdMlqIRxZSHs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090067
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
	SPF_PASS,USER_AGENT_SANE_2 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:58:02 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> The MPAMCFG_INTPARTID register (0x600) has been defined but not yet
> handled, so software could not program the request PARTID to internal
> PARTID
> mapping that PARTID narrowing is based on. Add read/write support:
> 
> - Writing MPAMCFG_INTPARTID stores the mapping for the request PARTID
>   selected by MPAMCFG_PART_SEL; reads return the stored mapping.
> - At reset, initialise the map to partid % num_int_partid so the
>   indirection is always in range before software programs it.
>   MBW_MAX also resets
>   to 0xffff (full bandwidth) for every internal PARTID, matching
>   hardware: an unprogrammed PARTID must not read as zero bandwidth.
> - Clamp the narrowing indirection lookup to num_int_partid, and wrap
>   MPAMCFG_PART_SEL writes into the supported PARTID space (the
>   narrowed space for INTERNAL selectors) so software cannot trigger
>   out-of-bounds accesses on the emulated arrays.
> 
> Software can now exercise PARTID narrowing: several request PARTIDs
> share one internal PARTID's configuration, and the mappings can be
> re-programmed at runtime.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Just a small style thing.


>      case A_MPAMCFG_CMAX:
>      {
>          uint32_t wd = FIELD_EX32(mpamf->ccap_idr, MPAMF_CCAP_IDR, CMAX_WD);
> @@ -766,6 +810,36 @@ static void mpam_msc_state_init(MPAMMSCState *s)
>  
>          memset(mpamf->per_nrw_id, 0, sizeof(MpamfPerNrwId) * s->num_int_partid);
>          memset(mpamf->cfg_intpartid, 0, sizeof(uint32_t) * s->num_partid);
> +        /*
> +         * Until software programs the map, wrap each request PARTID onto an
> +         * internal PARTID so the narrowing indirection is always in range.
> +         */
> +        for (int p = 0; p < s->num_partid; p++) {
> +            mpamf->cfg_intpartid[p] = p % s->num_int_partid;
> +        }
> +        /*
> +         * per_nrw_id is indexed by INTERNAL PARTID: it has num_int_partid
> +         * entries, not num_partid.
> +         */
> +        uint32_t cmax_wd = FIELD_EX32(mpamf->ccap_idr,
> +                                      MPAMF_CCAP_IDR, CMAX_WD);
The qemu code style https://qemu-project.gitlab.io/qemu/devel/style.html
section on Declarations says that generally mixing them in with code
isn't allowed.  I haven't really been looking for this but please check
all the patches. 

	uint32_t cmax_wd, cmax_mask;

at top of scope and just assign them here.

> +        uint32_t cmax_mask = cmax_wd ? mpam_fracwd_mask(cmax_wd) : 0;
> +
> +        for (int p = 0; p < s->num_int_partid; p++) {
> +            MpamfPerNrwId *cfg = &mpamf->per_nrw_id[p];
> +
> +            /*
> +             * IHI 0099 Table 3-8: the default PARTID must be able to
> +             * access all resources after reset.  Apply the same values
> +             * to every internal PARTID so the model is deterministic.
> +             */
> +            cfg->cfg_cpbm[0] = (uint32_t)MAKE_64BIT_MASK(0, MPAM_CACHE_PART);
> +            cfg->cfg_cmax = cmax_mask;
> +            cfg->cfg_mbw_pbm[0] = (uint32_t)MAKE_64BIT_MASK(0, MPAM_MBW_PART);
> +            /* MAX/MIN are full bandwidth; HARDLIM stays 0. */
> +            cfg->cfg_mbw_max = R_MPAMCFG_MBW_MAX_MAX_MASK;
> +            cfg->cfg_mbw_min = R_MPAMCFG_MBW_MIN_MIN_MASK;
> +        }
>      }
>  }
>  


