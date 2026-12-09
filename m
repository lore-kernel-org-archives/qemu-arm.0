Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E09606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nLO3lLWY;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ACJyatXh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMNb-0002LI-Lm; Wed, 09 Dec 2026 13:27:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbMNX-0002KG-E2
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:27:01 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbMNV-0007eH-GS
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:26:59 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9EMG0K2019511
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 18:26:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 /d6uXejjg+vEDk5PoZm1/dTKQBo8UxscO2kBb1WRuyU=; b=nLO3lLWYLfB6emPB
 n3b0obR7yC5l/S3AVne8QvRsAjT0q5wsdwhld8iqz3WLv6lX0US9Y6VCSeU84Px9
 Q37Qs1p/h6bhwjk7yKbjw924Un+ggDkz5iLRvMu5vwf6A4koouTgVGUR3qXu6iuz
 oB3oWKVbAkhBqRhiNeBK0XlxZwwqtJ/iVsEYO4j6CfqJAng1ivKyPBdXHnXhkzV8
 /e5oYDU7jGCCOAZbjYjGnWimGRhU85nq4PiZ/MLPCFfQH51vWyULnv0H3eJA4p5s
 ygK7GetufzV4pE3J5p06L8Cof7uLTtiZM7lzTMbpFVOeCV28lN6nh7Jp+3DQh9gv
 n38P+g==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn9byw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 18:26:55 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-383ec96a7deso2251686eec.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796840815; x=1797445615; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=/d6uXejjg+vEDk5PoZm1/dTKQBo8UxscO2kBb1WRuyU=;
 b=ACJyatXhSH0SEd0NwMGw5F496FA98eZAZJ3MG8FiqypklYlGnAaUVJrDqdHf+rANAC
 5ZXSFpFSaZz84DRxrGL9frhBOy94lw4IccQe3fsAjgs8ATZhvHlRDpsRStdZbngca7KO
 95Tugzq6EaW5aYXT2eGKvJAUkpDYobPBZ7r5mXU1ArGDXO1k5wTfrC8qvIiKjJsUZjH2
 SL5LP4XXLIJlRjUoOf6AHezlJF3HMz1ye+aFkHl91gC9Krv0sa04Wucz8EyEUSp+sHOl
 mfc1QdBtXw0Ga5c1GWDtiIbmpG0u7JoplscB6N6g4Ajsd1zHgl4O43FUl4jbuHfXwtDL
 oTqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840815; x=1797445615;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=/d6uXejjg+vEDk5PoZm1/dTKQBo8UxscO2kBb1WRuyU=;
 b=pd3hWAChzaQibh27ZjPRkZh8lz69QJ5SCCkvxG/NJhItW6f/bHsm109XDt/9GWbNqv
 Af+De8k8LjEV78reDWRMMioN07RcoCVQufXr5+LKZMWZB1KskLkD1N0gP2laSbHiQAaE
 spX+LKAJ2c0lRqHP25eUNqSjHlmiwYo2+8ZRAO7yWs5ixQhmuVtfN80ati1grXd/JAY/
 eibRgYKSU/qQXZ3AiSEnpNlPFroEyIW7KFwf3dcQXKH2dx4NnCG0DCfPW5u0uXQ6zt7K
 AsM9C46CpYIZ3pyVK02oVxBvmSSJ/Tvj5SIRPi5eLEOv995kFKoUUShgQPD8zAo4P5tS
 fe0A==
X-Forwarded-Encrypted: i=1;
 AL+hErHZAo4ZSwbvssj0z//J/QL83RAvQh3kxrpQmoyD9bJjVhuufS9YhCHFhWqxLGTOzmybu3BmMoIZHA==@nongnu.org
X-Gm-Message-State: APuU4Z9jYyTpCupuHeyNRIxtq4xXNorstQwkA5auZPeupg+EwJciVhlv
 bfiLRt7w0gQBvpGJHi1Kj9NhcPagoUw3Gapo6KhzE1iGrEOAdsEgnJ3ql7jdcmuQJLSGrhVRAYM
 q1a+jpYFpqmfhmXhe3/mnih6We52Dq4bMko7aXh3Ra/x2kxXJgNLFBXs=
X-Gm-Gg: AZFdTZeZywRg3d1lVJj6ZWjar4vz2RGbeL7pT6g3FvGHiV0mPa0dM9KfP3ued8svE1e
 wRoR92xJZ8BvhgYWkKZsZhRU8wSvbXSGoYh0fD7Ydr0gSOJrD91VSLtQIxh9et1wmeTHgo9JKwu
 8/sBNbOS5h368MYcZ787kAlWUQRpYZG2WK3LJU+/YgVrS13EOxHTsg+3PEWw3zxmw5jP2vwTahy
 GcYewJcSdG+DjC4A366YhQ3l26LRj1Ia41oLFrxtRfsd9ZKN6Nix1YyF8frdyVGHQDBUenDSK0a
 p1/6p7new2sZYbSDJf8gUSAi1UqvVfrl0pg/g4Wpi+YlxPZuhwODnJY29HqNkSwjJnopeSRa2uV
 kSs5KjT+XGqQOi+RnRLT4LYpl33v1IiIIAKnOMuU0Vmha5WfDEvBeCxDgV8yEijEr/fKLXFcL
X-Received: by 2002:a05:701b:4292:10b0:143:26cf:8615 with SMTP id
 a92af1059eb24-1b5fe8a67edmr2811691c88.25.1796840814546; 
 Wed, 09 Dec 2026 10:26:54 -0800 (PST)
X-Received: by 2002:a05:701b:4292:10b0:143:26cf:8615 with SMTP id
 a92af1059eb24-1b5fe8a67edmr2811654c88.25.1796840813937; 
 Wed, 09 Dec 2026 10:26:53 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe5a16ccsm11123991c88.2.2026.12.09.10.26.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:26:53 -0800 (PST)
Date: Wed, 9 Dec 2026 10:26:50 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 27/29] hw/arm/mpam: Drive the error and overflow
 interrupt outputs
Message-ID: <20261209102650.00007492@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-28-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-28-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Ymrp4tI_4WM4pfsRroh_KBRQihsgJ3X3
X-Proofpoint-ORIG-GUID: Ymrp4tI_4WM4pfsRroh_KBRQihsgJ3X3
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b199d6f cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=yGQjDxBGIBd21VwP0YAA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfX+RwtqNKXEtUY
 9yYeWx1PT/5wNLxGdHc0kySfh60F4KQBohDIXqnntql8eeMyRau9x0lOnFQ5pLAXD/57Hfp97+b
 Lm4i52g9ycD+whZruBJ/Ie44DEF3pmk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OSBTYWx0ZWRfXwOj8wH3HBnAl
 xjtWdVQKOc1UzuDvi9rartEYzFoxCbkoIJsDJ76OVqYQILKRJMFGVveALGlVu2hatVhe/I8YhGL
 ePiFrzxCuhtRk4O5k4UxADsRzw+m/0kRbzg1yZ6y3xkb6qoWS2yu+RFdxTByVXILOEZBNvIXb4B
 hwXQibHPiy/EMxdJhIuWid8OgVdtOWPtImukk+xaHHbUfrT4KBXEthY1jQ8sNOjYCBkxAL/L0Xn
 Zv506Fw3bp8dBYbm6e+CTW43UngYJxf7Zjxj8OB/QRbToUxekk6c7Yo+5fgFDAxvdm9W9TVNXqW
 c5IaKJnOqb4c1/TLN8DnHt4V7V02ocmZmwZacvySUTFluK8+TKwDhF041tpiCIsV9jiUQB3wnO4
 gAANP/uL4hdGJIdpc02rHFrIast7X2pmye/2BDWUcOBWCcTxfHJXTjs7/LY2ngwhC/UHUSpHA4R
 aqksUTHgRwMtsJoVXSg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090069
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:58:11 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Give the two sysbus irq outputs their IHI 0099 level semantics: the
> error line is active while MPAMF_ESR.ERR_CODE is non-zero and
> MPAMF_ECR.INTEN is set (8.2), deasserted by writing ERRCODE zero;
> the overflow line is signalled while any MBWU monitor has latched
> OFLOW_STATUS with OFLOW_INTR, or OFLOW_STATUS_L with OFLOW_INTR_L,
> set (8.3), deasserted by the write-zero-to-clear of every overflowed
> monitor.  Each wrap latches the corresponding status bit until
> software clears it; device reset deasserts both lines.
> 
> The MBWU counters advance on register access.  A per-MSC virtual
> timer also advances the enabled monitors on a 1 ms tick, so the
> status latches and the overflow line asserts at the bandwidth-implied
> time even if the guest never reads the counter.  The timer only runs
> while at least one monitor is enabled, and the enable transition
> refreshes t0 so the disabled interval is not charged.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

