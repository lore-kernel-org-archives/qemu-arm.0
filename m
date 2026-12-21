Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E6DB606AB1D
	for <qemu-arm@archiver.kernel.org>; Mon, 21 Dec 2026 19:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AWniZJ9z;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BWCyM5G5
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xficS-0003zQ-LL; Mon, 21 Dec 2026 14:00:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xficM-0003wn-PJ
 for qemu-arm@nongnu.org; Mon, 21 Dec 2026 14:00:22 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xficK-0004lG-5b
 for qemu-arm@nongnu.org; Mon, 21 Dec 2026 14:00:18 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BLFQkbX626071
 for <qemu-arm@nongnu.org>; Mon, 21 Dec 2026 19:00:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 57o48MSZwBn5Q47I39naT9d35R06TIT+zHL/3ur+8Zs=; b=AWniZJ9zlt0pCEBP
 07l8+5j1YnRpL3CUJLHKAa5C7oT80t34Ekh7T1UOXzP1YCrTjIM61UOU73tbTZAO
 yQKK8AYgickae4dq7dKFGGQnaFfaVptWBWt//pFgvIRmkaH2adVIGaVnHn0Gy+FA
 PlEUs+i+hZ4uRdvxkINFVo54hwe2HT7zalSz0yO6TUT5m39mT0TvJ+jtKNY5vxcq
 W3M2WYcMrm2s0JHqtCeTPJA8k2Tk9swVqRA60HhB75qbqaIbgsv6XnG/+rlIWLK8
 dult7Wjqfr+VRvLzyZBHVy8fHaRTWTmUpco8BwiyiviVXSIYjKBU5VvCA9W330Wi
 7JKQTw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy2ajnya-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 21 Dec 2026 19:00:14 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-341eff9e381so50737eec.1
 for <qemu-arm@nongnu.org>; Mon, 21 Dec 2026 11:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797879613; x=1798484413; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=57o48MSZwBn5Q47I39naT9d35R06TIT+zHL/3ur+8Zs=;
 b=BWCyM5G5DgWnAzBlk2du0jh70Ppd9PQXduXLRFwB12wRfnrN5rGzJ7z46aRhei97OP
 U5p4zwXwAUVoTidLD4cperqK1R2H/n7icFG8HZGQdRTqu9i2yQwEhCtOJY5c+eKrLhls
 znYMTkmZHFa+ggTIBad80pizm+muntqeb3IhUMwMSWf1FZOcxEnmoVrESwGsynEwXJj3
 OfLnMlwL0ttmcZDi3rjJ4W0l9a3BSbn31r24VRWTJijoTcq4qGdUl2egASr/0fRseicf
 JqY04iyZPOYkcZlzt0iUH0yJiZXihE27mIpUsRRc+t5OX6rxjFSH7ssKmosBzl8QxCUv
 G5fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797879613; x=1798484413;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=57o48MSZwBn5Q47I39naT9d35R06TIT+zHL/3ur+8Zs=;
 b=OvsaYpS0I44Ajog5u90NCfHbYQVqz+U+fUAoohq0KUByIHkKqPOcU3dbnrG04sSXU6
 urcdtiUGeRp9iOIWWzG7mQ+5N3QzR/cDvhpn75Qal+aezko3n7frDNNx1ss8xJw34XRT
 VOsSBDnlBZ6o1HRUgeaIQziQOq3J4mazL458i/HjUbgjBZ2fZkBug4B4gVvC2Vty6UeY
 3pF3VCL5EkVV8Ax35F+Z2qaT157TpvyQMmXD5ghj8P0ohxdOggXcIP9lwVoLQ5S1VT4y
 tkWfW61Dvj/bqIdi8jO+HL6T7NCuERu+DXW4XnJsHXq7TnlVplQlmB3ydiSVDzBp33Ym
 0H9A==
X-Forwarded-Encrypted: i=1;
 AL+hErHRdXOsOPmhQAyoNED/Ccl8lAbE4qsXirog+2qAQ8Ncg9Q4psHH850Jd6Imd3bg+oRZDQVF9CfzsQ==@nongnu.org
X-Gm-Message-State: AB4q+uHMRMeHpBJq/xFov4hpIhBx4CcPtU3VeyzPDA529TcPD+zzbw1m
 SyLczy7caHiMMsM31gxlX/w9TqmyXj8GXLuWZG99ZYEVAOYa2d4H7U+phgKB52wMJzdOIP92Svd
 5KjWlwWGhFbimL8BRbXHoNcq41AMfdHfeg+l3jZ+nCXfSH9t31TEGNGU=
X-Gm-Gg: AZFdTZfDHIVMb441RL9DnFZkOmkDvl5kbUeOg7EDmQ0L0NywcioZc2+//h7dsMb/ZQ6
 DIok/H9yNf8sOI91p41D4kq1UeBbla+gb61rcXu0ahocYQnJNYOw8MDnBebvejGDa9WP3DY1XsE
 3HJ4PqtlPdgGgWz8/j8U4zknE3OhvLq0gqf72PomVSXCE/sr9655ZeGKaoFuAGDvKiXKw4m0etG
 VfRLafyJqwMzWmaLXQ7O0HujCgQ+8UdCiaiEF7T2GwB23DoFTbuPKPhigEPGmcMDIgir2Jb0Ud5
 2konhp1n8Ox4YVm2yvcyMK+42z0Vw3MU9aI9UlGXy1qy0tfg9lsMbMymyk8SvxGe0p7sYyUJk0G
 R3QQZp7EQk0XMKIQkJqA5nEkfH24qQ9ZOfe2hYeG/dhtP2RzZf00sneLOWrbDgt9qt4eVoXK1Wy
 /eVM8jMUUAyQI=
X-Received: by 2002:a05:701a:815b:20b0:187:c940:21b9 with SMTP id
 a92af1059eb24-1c1c3fb70a4mr7146316c88.30.1797879613183; 
 Mon, 21 Dec 2026 11:00:13 -0800 (PST)
X-Received: by 2002:a05:701a:815b:20b0:187:c940:21b9 with SMTP id
 a92af1059eb24-1c1c3fb70a4mr7146281c88.30.1797879612540; 
 Mon, 21 Dec 2026 11:00:12 -0800 (PST)
Received: from localhost ([84.67.163.104]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1c15eb472absm29230571c88.8.2026.12.21.11.00.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 11:00:12 -0800 (PST)
Date: Mon, 21 Dec 2026 11:00:04 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>
Subject: Re: [PATCH v3 23/31] tests/data/acpi: Add MPAM expected tables
Message-ID: <20261221110004.00005b56@oss.qualcomm.com>
In-Reply-To: <20261216072917.1129052-24-ruanjinjie@huawei.com>
References: <20261216072917.1129052-1-ruanjinjie@huawei.com>
 <20261216072917.1129052-24-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX15UbVLHysOam
 zaFOXosK3xEcq+WRHSo8blxR9xG3COcyrm68IhJHPoDeO3HfrGPPT56OCsHtjzl/ABXDDgiK+6U
 isQtxg9BtbgDnK31X9+s1ir0tGH2k8Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA0MyBTYWx0ZWRfX+9VArvV3jo7w
 5iWavbP6v7b9DpxjSHcVKy5+YzYYkKikVHsoMADLKaUxpkel6Bn0Jgwfb0X1r1Oj0hAN1PG5Ecd
 f9vou2X0DpM1Cp9WJInBvfozTbpP+vs6J5MO9Ze+1vPHisyzcbvViA0JiOsm5H6a8Gynb5QA7zj
 vnA91TFTLO8DvS70LplxYwAbdNp6pGZ3ouxCMCZyBlAuvQ5D1iB24h/JSAAw9nxVussSO7Rnt51
 45xcJOsXAN8XGFYX3yh6AZbX7hfFLlWPbkMxYYQ2uJuRNJ+nl0RsRcXLo2TowmsAiOOMURD1PQm
 BMDwwiw1BxC4gn5c5B4dwaxoVwmjWPJ0+USx4wB9e8kVyk1RxLv2sBzgGlgFWikw8rIQftxS6m8
 ATafomjs84OqbZRm8Y3p5JEs48DfKOn78tRipcI/9LIXhDPAiP7YYZeqJeKYhbs8cvQG6NK3NRF
 fyd6It4nKAssYulFhdA==
X-Authority-Analysis: v=2.4 cv=RLkmjIi+ c=1 sm=1 tr=0 ts=6b29773e cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=dUrjJ/DJsSuunfmKqw4J+A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=-AOe1_N9-h0Cy5IirfIA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: HFRYek3uuzgQrr-YWpDVEgg72LeGSPI7
X-Proofpoint-ORIG-GUID: HFRYek3uuzgQrr-YWpDVEgg72LeGSPI7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210043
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

On Wed, 16 Dec 2026 15:29:09 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Add the expected MPAM and PPTT tables for the aarch64 virt machine
> with MPAM enabled.  The MPAM table covers the memory-side MSC and the
> L2/L3 cache MSCs using the default MPAM cache topology.
> 
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
I thought the dance for adding a new table for the first time was
to still add the entrees to the ignore list then add the test the
have this patch.  So kind of the same as a normal update.
That seems to be how Igor did GTDT recently.

So this is fine, but wants to be a after the next patch and there
is a missing precursor patch.

So for this on
Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

Thanks,

