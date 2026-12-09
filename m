Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1FD606A325
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 17:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W4oxhU9D;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g4w4+g98
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbLq2-0004Nc-BI; Wed, 09 Dec 2026 12:52:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbLq0-0004N8-5J
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 12:52:20 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbLpw-0007Sn-Ev
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 12:52:19 -0500
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9G1c3l3088611
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 17:52:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 09D+ZTZnkKNF+LEcoekX/NaMVfeBhgpGxageFG4kL9c=; b=W4oxhU9DUgzRRMB1
 znu8cwgaMYggIOBOoWmaXAX9iO3wqiFcMcZX3X1486d4NcNeOyucYpShFlQRw5q3
 1PPLLWqvHlauggf8GHoppUSoaGyYvhOu2KsDPnDGLLnWvA83KcvtkBNd2Rszkmgg
 ch0GNC/fgcBncx8DWD4ySQaOHSQFAf1H2s+G9yWICL4xPvKSUoxYN8G4581wjtHE
 yM2gwmg0U+d3AVyww759aux9gyYsfGpBinDb8+UtTnrSI5xym80k0Ga0QCGxJXmR
 wBRioHV01WXmfrovx01HFyEp7RYTXv6MF7gSNv6N4tMce0s5ZeofLTPXeYpeSIxx
 bDgIMQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173u3af-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 17:52:13 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id
 a92af1059eb24-1b5fdc87860so1710226c88.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 09:52:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796838732; x=1797443532; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=09D+ZTZnkKNF+LEcoekX/NaMVfeBhgpGxageFG4kL9c=;
 b=g4w4+g98wUr4Y0X0nuhfe7tngwsf4vneGUECykafwazuquCmQMKKlDs5ZW9b8oJzOO
 XgUgv6jhUThoNFD8xHxLLuy6CRMnY95NFgHmnffjSUlMkcoGtVCARnc+OAdtJiKP9aaq
 xuk7AOOJIA2K1IEEiBwm5p/U2ZAGd8N+AW86SNUuDo+W+7eE/mu78xCOJLiSJFHYLv7g
 TE/MFm9LzEbT6aFNzvw5t3FtLlFjJXjR7hm+p9FVA79U8FSTRazHnsLkqF4qMYobF+QU
 Nyf6jNDakl0+vG03X2Y3mh+BbuHO7MLGyAcqdyazk6sZmU4uIGskx+L18bAJ1gJzSeLo
 99Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796838732; x=1797443532;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=09D+ZTZnkKNF+LEcoekX/NaMVfeBhgpGxageFG4kL9c=;
 b=1vRoBxUahdUA3gedvb5O73IvelZgL188q1e7E32syPnHQhCuH9bQhV6+A7LIV2ooJf
 ja3GJrkY68qr1jIqWK6Wcs09DdAwK9jMvbb7Islq/tBspIHHhYteO/DUBz++auFRlXTZ
 IQ+3XIDkO5R1LDDpVUWH5zqTcwAcYpa45ljts/ODD5dr5R5uF+cRlmdI9BC9oRENmtHF
 J7UtBKHgSlVsTktdUrvpVYPwhsvc06/9wHyLdfvn96K27mPWCXeRLEZxzzapgcmGU6Ap
 xeYmUBlM1cAYEm02utkppAft2TEKaNoqHeZfLxYSk0gQjSc25LHY5nXJ+hFoPyp6I6VC
 x+WQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFcmeXBMubVckX87KpoCSrU+ss5BBfrcPXGGnOipk18CpvLr1eioa+xxuTg1O1qCNdqrhLBzyQhcg==@nongnu.org
X-Gm-Message-State: APuU4Z+azI6BwhjWQz9iGyi2B0Y/oJhCoMtCyHQGiBBHGkXyAskKIcV0
 zzaEYESRmzkOuVuKGAMrrnoicoskg2y3p4BEc60F7sePtzaCpWK7foC9YEHolNnIaApvGzM02R7
 HGkzPnctxgfnN1QerIYhEOFAOmPr/xgk8CGHocMux2i4HmnCACsDR19o=
X-Gm-Gg: AZFdTZcDKFKA8PwM9NmOi3F3NldHlTHCqKQiNZYiRl3DC+Rcj0OpowMsXtqhhTH3HAw
 0nhF7OoYtSTmUfb+dWS5YerLTzAP+33ga/oFEOgz924dSoKhOWedvgao5EbS7hEk9kMIjEiis0y
 Mnbuau3JqaEj4Rnq6QtRLWNjjVpFSgM1kTrS16eC3hG6AETqlYojE0TuXojh0Ye4PVL0/hCPRKn
 U1pewxRwU4CteSRAJsbwwvAq+bEZeTijYTiA4iBwVwpHaJ6JJOu7qXlzoQE0nsQt0kNxqlyBd+t
 75zp0h4awtaLFGXf5WWDIIiJh5shYrSdAvHjASP3J14XodKPdsP8zcTi4QKh6SnJSrwFySM4/gA
 cmoZehP+AxL79/PS4Xq3rr72ADLOZ8JhETo2aHjEqd1AH6E7e40O/bTm7HebyW7FhAUfdvAxp
X-Received: by 2002:a05:7022:b143:20b0:1b5:c472:7e83 with SMTP id
 a92af1059eb24-1b5fe8085e0mr2512596c88.11.1796838732219; 
 Wed, 09 Dec 2026 09:52:12 -0800 (PST)
X-Received: by 2002:a05:7022:b143:20b0:1b5:c472:7e83 with SMTP id
 a92af1059eb24-1b5fe8085e0mr2512576c88.11.1796838731620; 
 Wed, 09 Dec 2026 09:52:11 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5fe66c8ffsm9495893c88.6.2026.12.09.09.52.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 09:52:11 -0800 (PST)
Date: Wed, 9 Dec 2026 09:52:08 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 07/29] hw/arm/mpam: Add MPAM MSC register map
Message-ID: <20261209095208.000042b9@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-8-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
 <20261208035813.3983305-8-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: c-c6qZb4CYI4K4Eg_Y7SVOBKAndjiVfZ
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b19954d cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=GaQpPoNlAAAA:8 a=i0EeH86SAAAA:8 a=T1QGqKIy6Hyzu0xceqMA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22 a=xF5q_uoM5gZT5J3czcBi:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX9qzcB95UOfJS
 JdBluFNZ6rJeCa+SiHSfv56mid8eYL2lmjL+25AFZFHDoYBBivrGOB88wgFetsvggcC/FLmB/5s
 QOkaRb46EdbYQtF0yq/EbLrKA80IvaM=
X-Proofpoint-ORIG-GUID: c-c6qZb4CYI4K4Eg_Y7SVOBKAndjiVfZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2NyBTYWx0ZWRfX5d0F46w/oQUW
 h74xa3Pyg1PJG87qbwdCcgw0CMW9M4unaXkmYGZm6CUsvFm8Dkj+UlQYFN7+5YblKq0rc/Y0Yx8
 guWzWTZ+Dh2/GcRDeUDY0gGIDgYDGE/+6mpVf0Tl4yLP0g+nt+x3jFDJMZM5aB1I/OreGVS41M7
 oXrPs0DWPL+ypRIa/UtR57qlBK8iQWysM2XiBKw5LZ4ydVG3gWpvLC4vK0EJoAeRUqNpQoojdpq
 77I1y3PNG2YuyfCJ/Qkq4OzFNplLUBaVYUL6EuHlTj6+PmfJ8eP48e85R0WiqK8QW/KEPn8ZJjz
 J8oBbt54ySHs+PFwKyrtNVvesdKsjwNn7YpYP5JI+RhjOGPigbFjP/LFqM1iyoE/GzzwnOymtQ/
 B8cnUE9TumaJFmNyB6yS8nfMGp4a8QDdhuv7JFVoc1oa1FEurMn/Hzk+WpRO4b65B3WCrGoFbsF
 7ggc9AMgQxDnhkY7u4g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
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
	SPF_PASS,USER_AGENT_SANE_2 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:57:51 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> From: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> 
> Declare the register layout of an MPAM 1.1 Memory System Component
> (IHI 0099 sections 4-6) with registerfields macros: the offsets, the
> field positions and the write masks for the fields software may
> program.  These are declarations only; the behaviour arrives with the
> patches that implement each register group.
> 
> Link: https://patchew.org/QEMU/20230808115713.2613-1-Jonathan.Cameron@huawei.com/
> Signed-off-by: Jonathan Cameron <Jonathan.Cameron@huawei.com>
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>

> diff --git a/hw/arm/mpam.c b/hw/arm/mpam.c
> new file mode 100644
> index 0000000000..6899f7f9c4
> --- /dev/null
> +++ b/hw/arm/mpam.c
> @@ -0,0 +1,214 @@
> +/*
> + * MPAM emulation
> + *
> + * Copyright (c) 2023 Huawei

Seems to me that 2023-2026 is definitely valid given your extensions and
revisions since then!

> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +#include "qemu/osdep.h"
> +#include "qapi/error.h"
> +#include "qemu/log.h"

