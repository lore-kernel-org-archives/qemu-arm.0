Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D59606A31D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 18:13:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eqv8QgiJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V1U+0KJP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbMAH-0001Bc-CU; Wed, 09 Dec 2026 13:13:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbMA7-00019i-DV
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:13:08 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbMA5-0003c3-9d
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 13:13:06 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9EMGjg2019486
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 18:13:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 OaFxZWaI5x/gcmoAQmOevJBYiYR+z06x6QZepLAvQbA=; b=eqv8QgiJd+j4e9pZ
 xIkABZ1WtpuITQ9+iSGtQkRf3GgCUHCLgLTubKssPglW14nAYf4o+me4pipnAm3r
 oxO27FA1ohkb2YKDxno3uq8l43xJOYvX0HC04jsjo4wXjQBf+CEue1rfXmvG3RYa
 1DEQVk73Yp8u+BYdKdsOXnkDti91g52TI0oTXJe72gEmdgbsIh5riNf5loceX2Yl
 5C3LRKyfS7+SttBXCeC0enqb0E5G1ywn/kJb0XPVtojfLJan7oxjHnowIek02Sxr
 gL/xjQb6koHeGBO2z+Ie0VV4ASt2F1Nd/Ubke69hZdueq3KfcYFb9wg7bJ57I1p0
 QcLD5w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn99u3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 18:13:03 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso1591526eec.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 10:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796839983; x=1797444783; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=OaFxZWaI5x/gcmoAQmOevJBYiYR+z06x6QZepLAvQbA=;
 b=V1U+0KJPrympEfH+FgjMILXuA9CHVje8RmckKzLPrwscJfK9ey8k8g2L5dJ+LH3RXp
 aC9QoaJaGRfQLt8yTZgkmPeJg4tr2Elwk16lnj+MgaTJ2qrjS8gi9Sz6JvVpEtTtlsJD
 yzNtEqBLpNasugX7xCQQ/rSwJWjPNooy+YRizzqRB+9OoDmMLp8uI0lapxZyMAam6yIx
 lEJSOSRktZmqSt6iynEPdz9iOt2YCJCt3bhYWo55rn8ayKQVLaaoHlWmUsZ28wjC8d4W
 XamGyxB6IzstT2851pF2Tv4Z/9xn5vYpJ61Za45EQlfdMqfXGaHaRkshdG2CM+mKpNfo
 wvJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796839983; x=1797444783;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=OaFxZWaI5x/gcmoAQmOevJBYiYR+z06x6QZepLAvQbA=;
 b=SDacqHIAWB1IvBiVj7UWImAbtlmph/J4kkYVgftVMf0a+FFeb9kYEkuJqYe4gNWuy4
 yYqtxNxDiiXe6/91a45a5gemf4JIVqMhakpB2C8N4VNydNqu9xPNGuztl9xFq+Yc2eOS
 Z0s3jvkcGaKl6Vw3UHWxf6jAhoOBTcs9hZ/S/SDHeAr+EYcNUgRBsYGEPdoz6DLznjLL
 ANaqfOJNr2dvxf41z+cjVslw9KtU4BwbZPFrWFC9g3cZnrzbrYNBaWeChbxIIvppkXxE
 psGad7zB5WbU2/NEVQhVegLjjlfkQCcrOIzWnr8SSw5DHYbjSFVpyimU98FXcQgWtPnu
 OqZg==
X-Forwarded-Encrypted: i=1;
 AL+hErFXkkE2AfZTc7nSV86W85rHbt5sKWenghO9uUvkAGVUOK2GMgnagjrLmEbyDNOGRTiExWaq+as/dA==@nongnu.org
X-Gm-Message-State: AB4q+uEuog6YdT9Aqa9Kt4sccRokwTGJhiCJoj4kjoR7w541iNjOE6zg
 ggMXJBzVGM/pKlJZ7Mfw1VD6Wr+5rX6XlS5mWYUnIpuyd5Rz0+vDhg4iBRCj4zvdctCfa8N0nyL
 zHtizm0sLVcy8FIf63VtaPuYsP0gpdxwperlmdLXIClFta3bmyVsxjRs=
X-Gm-Gg: AZFdTZep+436Z23iofEpAQeCMC2bk81JN9tOqexsfVjfRKT7kSMSddegtczunymtYDR
 tGMwu72hc5NgaEjAI725+Buh9/Om7crQmJOJVYLwiz0D9o4MZ2eISk2rCKR+vjtHoqPgIKlYjVQ
 PhGzpVHPfw3um9TLmjR8Mm2KYW8xTVhoDbqjfx86DkKn2OaJ2LbhibLumBkB/7LaOjygkFZMdgz
 RF58TWv1QR01VZa3OJlJR4RoZBDuTE5NaPjrziMXrtkVzH2F3Kh/6XbEHFtymTw1nVNBtANL9BE
 dDKXB/UPAJ83QGvmakEQhJuwmYQZS2mubZIGPi7JXjZhSe6EGNMwQ5tCU3974g557F8nHlzSdsu
 VclwzSSJGWgvpETHFS4yT6hhg5S4IFFTJMkVA1zXsWm71FgopZTt4qE82cWFa9/5O85nJiiu2
X-Received: by 2002:a05:693c:6391:20b0:389:ad60:9c8e with SMTP id
 5a478bee46e88-389bc55f6dbmr2899186eec.9.1796839981930; 
 Wed, 09 Dec 2026 10:13:01 -0800 (PST)
X-Received: by 2002:a05:693c:6391:20b0:389:ad60:9c8e with SMTP id
 5a478bee46e88-389bc55f6dbmr2899164eec.9.1796839981298; 
 Wed, 09 Dec 2026 10:13:01 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389becacae2sm22334731eec.3.2026.12.09.10.12.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 10:13:01 -0800 (PST)
Date: Wed, 9 Dec 2026 10:12:57 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 24/29] hw/arm/mpam: Implement CMIN/CASSOC storage
Message-ID: <20261209101257.00000765@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-25-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-25-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: xLniZe0lxIX2l5UfBKcP5Gzx9emJU2PJ
X-Proofpoint-ORIG-GUID: xLniZe0lxIX2l5UfBKcP5Gzx9emJU2PJ
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b199a2f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=o4w07nd4FGW845W1FegA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfXxlI+2zEPfah5
 u4M86t3yHuqwozh/tsq6Dv406l/m3jxxzEKkFuvuS6L6EzwMCREU6DDIBy10EMBVHUrwiPw9By3
 Faf6sfCNbHeIPoXWTWWTh6Z/IfHbgjs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2OCBTYWx0ZWRfX7szKDrwrNRQ8
 genMSxSSjXHZ9QfmnIbDjtR16dZ7EFvDEkCR8yH/3D3mxTv1jUIIeYr+vvAxOODkrWy3oMQ+zDT
 ZV//XmilLQDC16sXoPEut2i3vIpRp7XHstssNiqFFbMEch+b8q8UjnaX46Un/DiGeoNtBXfINR5
 OlTWwe/xI8yOAJUWMcCJN4txqBb098j2II507oB/fMs03KiflU6Z7Qr3ZMU43coKG4kjoh0aBF2
 pB/1/cvKnjzC1imEag7kTRL7FK30usMYmbiwDGuLkjMrOv9D5WAhJxTaDJhTSfylgVELOs81HOJ
 VTN/Nj2VpRvGMcdO/lOWogSRTWRhEWO0JU+VKbWE2QO5ptbge5XAU0sWjiEW1Sy/wE4QV7Hbssy
 wFdK0PL1M5bwobZGb1PZUXj9smkR0uVPjBJjYTIUGXv6Gps5NJXd3wrcqkCjqE0UGzkDK1SlsIX
 A88D9xxu21lZ1OFJYSg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090068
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:58:08 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Add MPAMCFG_CMIN and MPAMCFG_CASSOC storage and read/write handling
> per internal PARTID, and advertise HAS_CMIN and HAS_CASSOC (with
> CASSOC_WD) now that the registers exist.  CMIN uses the CMAX width
> (IHI 0099 5.2.4), so both controls encode the same fraction format.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


