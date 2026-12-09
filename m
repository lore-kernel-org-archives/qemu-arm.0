Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10AD606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZmVtlyHX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Aqf8iOvg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMEK-0002OS-6T; Wed, 09 Dec 2026 13:17:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbMEB-0002K9-Jv
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:17:25 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbME6-00067e-Gs
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:17:17 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9H5rm92749077
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 18:17:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MNQJqV+D331E6pIRk67fvPM6wLCz2bBZJRM6TBXJL8k=; b=ZmVtlyHXgoW6/4hD
 Nz1PB4QQP0lwwoVD7QnHOgLR8WngR0Rolo5ENvZ8gb3yqdqI+6X73taEYYmHdCTL
 HcgyvRl3JLIHvGG12YAy76hf1aULGgxWUCn6XiaOUgNxSBqaTXI1etiqYMed0zk+
 YMjtTITIdnuHfwDag9LSoURTsjc7bcP6nnf5UR+BkefB8mZ1RZGItXAS55lxP4bk
 xaPFV9DzZ8yaQsrhszbxIr63Gzanyvvgq74vSkFQCZJL8CBqMP3fYhAsbzeeLwWB
 7r/zZZphLWIEc0cahSGiFn544wCoEYzqokZUeAZhRjWV+oOxH19y137JLPjNAB6H
 JkXVeg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3b8f14-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 18:17:10 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-ce0f6cf2a01so721219a12.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796840230; x=1797445030; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=MNQJqV+D331E6pIRk67fvPM6wLCz2bBZJRM6TBXJL8k=;
 b=Aqf8iOvgwJlsBUBZflSRW20gJtUJZPpm/blikP4Ar89LbDUKcySkvPyC1nQXRthpIn
 Eku+TpTvmiuKYBP2PGr6N5Jd/sZvu3Q1+kqYNvhOLXCgvI6arrNCmIoSXN6aNDcDl/Nz
 cs8xVTO9zYKzs9e/c2hdKjhUCkkgzVLzV6WTYZjbxE6NlE/pBv9IQSa+1EJfeef40VyY
 AMTQcoOFTbaG8pIXJmHGARBzaD5nZm7tyiY43DinApdKwTUxPrWZR+ggwWTYrc7Ugoz8
 9MvGDQ7NSWOuTiVSDtAFwMMrzTHx+Okk0rob6HicmCWvgpPrM+Yb8sM1EO/fOv9McekA
 wUUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796840230; x=1797445030;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=MNQJqV+D331E6pIRk67fvPM6wLCz2bBZJRM6TBXJL8k=;
 b=14mSzQ0tRCPx6wLLtwFTkUcNRKg3245Qfyl+eQqYE7AvtPmb46KZzVnEqg74E3QWTg
 H5edMbJvRPtbjtwSU2WVuTmXsc7dU6gsC0q0LifRpBWw4N5WzRo5SAaqnG8Hx63P5kgw
 vGD5YKcgBPUOrrUfqKGia5GRotS+3ePKYt8cmQj6Z03jueKHrs35lAAgFjzJKBFX5D+D
 jtjYcL7lKogoXDmVhNrimctMhMxXOpD1OKibHCkNVTsMscpYi3hIU1zvx/pWxiz3VlXc
 DaDNWvpFwzC0Y3S1DyW7r2QZ2g1Dh9vWAR1XoFlOkzn7N2J24kAXvf7BF1dwfkes3H8a
 NYWQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFf98w3/QjFImgcsuqrBNxTQH+Hnm/fwT/ii+4xj/qzwTIoN+Os+uv5Rok7vT8H71ryx/JERA394A==@nongnu.org
X-Gm-Message-State: APuU4Z8nbsN2oUK54/IdIRRDxbiqGaBWdXGa/loJAvpps9NStlPmNuNS
 EK9aafHAp+2g6ue4lpe4fe5Tc/MMNB/k//j9VULsUF7wUOGtw9qMWfWvCplxMXQ49L2XRVYYNCN
 n4DS+3TSQIjTG/qhEkDJHl8OnJCkU36Pc2CBgCNmrakIkk71P0a1jQ54=
X-Gm-Gg: AZFdTZeKYLuUeE6M1YXVQ7KvqhACF7N37yQv7x+sWSRnYJxLFh6xTZdaz1A7w7Q9GxI
 5o0LW3jmMVRijFsKtx4a/StIOSrDu2SMPqtUIWg1WR+Zn2S+tBWWgnjKDyg1HTWhyg3VaBswUf3
 rS6AB6GtdmVPIsLvCHRsYykXe+KpxnJHamN8SkV8BM5IjHdfX5VN0Rv/YN6MVgzxCfZGtufWvFL
 7OZkXeVcd3uFlxWOQ6S7Kgc1z97qm2SSSS8sGqDTH0gPL9ielaqR7J2PiMuXDkt0zcy6K0F+U9W
 9TEMzUm3goty8VyWDO6t5Zikus5sa9XNT5VPYOvbOpmPqhHASkafxHoaz76i5T4D9GtfNMJCWjO
 rovIfDrTQDqKACuwqfWVvc1uU1NQWOAXGyBUEy34dOFHw+4/AXFgUs5RLeMkgkhkvKf8GJP1Y
X-Received: by 2002:a05:6a21:7914:b0:3e2:3392:53f1 with SMTP id
 adf61e73a8af0-41c572baa8amr3496826637.5.1796840230031; 
 Wed, 09 Dec 2026 10:17:10 -0800 (PST)
X-Received: by 2002:a05:6a21:7914:b0:3e2:3392:53f1 with SMTP id
 adf61e73a8af0-41c572baa8amr3496797637.5.1796840229536; 
 Wed, 09 Dec 2026 10:17:09 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce17475a365sm1932598a12.28.2026.12.09.10.17.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:17:09 -0800 (PST)
Date: Wed, 9 Dec 2026 10:17:05 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 25/29] hw/arm/mpam: Emulate CSU cache-usage monitoring
Message-ID: <20261209101705.000027a0@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-26-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-26-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX/4B+C3BCLdTF
 9EMA/6a9Xyyc0JufiTaJXHZD/yxozwPMc+hf54aSz6OcObccndyOSE2kcWFyqapJq7WOn0s0IK4
 QkDQ6W9ODlm36YI8QYt5Bnl2NDoUq14=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b199b26 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=HMDmSN4WQHnu-iSahpgA:9 a=CjuIK1q_8ugA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: 5aRFm45inwG-uED5NcYhLKpBWnzTXEG0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX2W+4l5bIqQ/a
 5MAipXcokjL4/VIY3A3Dubk1B0okUCyhm0nuXcWykgNCZumpoL4J207PCYB1dbpM/0I0W575lr4
 24+Z/Jq6IfB5idg5jrJbcrzB9bJR9Eva+C73en8Lu3MN1Zn3cd+3Wk2zndeJ9OS6ze6w7G6pIGd
 uIb58MaGbNuScR4M8eq6ixy4KH6MgWyM/OvtkQA+Mhmn2qJ1IA0z7pWfBYtV4u1rAd4MVkXflZv
 CIvkSBtzUoX4SJsm1TjijxKPOLDviulmg1nkdaof3Lc2QQpHohezFI3MUhrQ2JJHqk8oqVEWYrD
 B31TAV1qXQC1glafb+i0d2aZKzL3IN7sxRNJ+JgDDhsply+D9sCx2MD1ZLOzRs7/fOhK3L7bMAk
 rI+9gAOsx9AcuC2GznfEMGy79ZcxZmrzuJImuTJobpu8SUAq8ZM/md3okyeRoORkEQ5NFdbYOTZ
 NZ036HMjsUP+bSmF9uA==
X-Proofpoint-ORIG-GUID: 5aRFm45inwG-uED5NcYhLKpBWnzTXEG0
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

On Tue, 8 Dec 2026 11:58:09 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Model cache storage usage as a snapshot: the cache MSC's capacity
> (sized per cache level from the board topology) scaled by the CPBM
> portion fraction of the filtered PARTID, so occupancy readings track
> the configured CBM.  MSMON_CSU is reported read-only (CSU_RO) with
> VALUE in bits [30:0]; the capture registers and CTL capture bits are
> not implemented (HAS_CAPTURE == 0).
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>



