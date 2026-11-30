Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A1F606A327
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 16:11:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ExYGMa8n;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hI5Lz+Ct
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY3yL-0004tC-TI; Mon, 30 Nov 2026 11:11:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3yF-0004pG-De
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:11:17 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3yA-0006dI-8G
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:11:15 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjrxX3116122
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 16:11:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 CaaNw/+/GiMfM0ftH3rGUwTGaTF8nTqqySjNXVzNwYw=; b=ExYGMa8nyFdi0Sr/
 D6Ao+0HDwWcpQJsIWU2REfrGylrzTHW3uuJHNFm1JwV1vKmjs/XOtwcuzSdqlj1t
 wzzNq+6gSZQb4KKUESlhmc5XYUaDeG9Z3jqNR7z1eq6tJcDsCh4C3hOYTA09SfiN
 4dBZpW7dUtjqJ18Oc5AOkWVVigUNv5yeA/qc7nzUc+ScfmEV5lsKC1t7LuzzXqzx
 ToWmv8KIO4ZnNYWwOnue2o0RwaQZWu3hWXJf/PEfJkfswdvq8z6IfuK+LOMJHJbv
 nrYs8i9aoj8JHt9HX26qCnuOHFcKZ7lN7O2jXRd98q9HWDsPbECN8j5DFkBu6Djf
 IEuPDw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j95ndsv91-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 16:11:04 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b50256700cso150879247b3.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 08:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796055063; x=1796659863; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=CaaNw/+/GiMfM0ftH3rGUwTGaTF8nTqqySjNXVzNwYw=;
 b=hI5Lz+Ctb0kPJD3uQvWFFBcWjBOeL3+fw5tGnBHooC7tlmdSaoBiHvKi+zIl7Qs2Hz
 mgfYhskEmNfaEDwNvBy4mCP7+yeVILn4sMYxU2TtJz/S1nx4ePjVgbdRsww+wRUYRNaa
 XetHkZdTL6svB9GkjPtAEsmC+NFcv33Yannxtku1xpWnPKk3Le33OldUKfmZ6MLGTHWk
 UMjmF036Vu51A1EhxBbitaapqTbJu1CL6QBc5X4ma2A1S3ztfqvSEAX2TPd0EadvOcLy
 tDcp1l6fjK/k145W5MkfuMEnE7DAFJ/QtgMOFMJcR7yih65cib6GtXWWx9wnmoGHpGEU
 g2iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796055063; x=1796659863;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=CaaNw/+/GiMfM0ftH3rGUwTGaTF8nTqqySjNXVzNwYw=;
 b=pDfBBA3CZ9dVY54V1rlYbBtz5bAQs8sFL1cl3F6xeUayeXtIiNtOni2ngHzqd7IzCQ
 cdqBE3qKEDaXenNiGcYRl0qU901g6+H3y/yxVTFEbVkCHjOWwpMwmF0AOlSx3OHWC2c9
 LMPIwEVE3mtWGYR9+cglIPLqZqqz7KSv0UHpSIPcCLA5iRXFGzVA8MNfLikLG2lv1f9u
 yHd5owxqkjcmgVhQnOtZAxtkXytzvpn1svm3ksjam76UOvh4C+FT1v4AHm4i4Jv1JM9h
 gvpY3H7YUXrG9pQ0MsCX49w6GI7wnUwyowWZdkhQven1E9T6cRtilp0qx+ldC97dTlLe
 dp/g==
X-Forwarded-Encrypted: i=1;
 AL+hErEm5VsASb38Ftun/gUJwTN2deU/veqQtHJrNr2B7THRdzO9C78Yrj+yndMfreH07TFfhdH10xkkfQ==@nongnu.org
X-Gm-Message-State: APuU4Z/076B9i9tdM1F61oPR5mp6IvUtMzq41Sy9FbahhGTDRJWfShiJ
 PhhkmLwTiDEcz3Y6O+Sv3WVzzDd9FXjCtUM9P38tjQG8WYELKKXlwuaqKzKmBQ/8yJxP9aAxRZw
 1UVB2ygSygQouC4jt0swPWJwLBrr3VQco6/wqmho6Yem9YH2oCCnWrcQ=
X-Gm-Gg: AZFdTZeArnfWAW/GNUFLtWg41zEZCM0endKl4uTFtitqF08KNJVOHBUR9TEiJbSKLTn
 KU43pFwFKOYAlghLNX2tXFO6ZXN8YgGgB+CUw5wKLF2laR1pbpFilAYXY1bW1g1H66hmweTRi9F
 7O676/1aeOcwMhGt0yWjAMYmzLAo3kZeN/Wxxm5GMHvoiDe+JC5qXcvQ7lry6UQ3l6BQJP7AnO3
 /Veojv9WDA9tmA2/eZG3vi5VXg8mkJIjRD9FIRZt1h/kYjIf6qiOs6k1aIFElac12W6+duGg77z
 XcexODFfZJpGxGFxU2loxX9zRK4CybetwUknwYtatvLJSxE33mzrMSgoQ/dhLpJjs7AAUCGIC8q
 uZZ3cLZY/1Bb4MgGQi/Hd4LeeGo/v++WyS2ijiOeqqETrpd3/KBAWG04vgC6zd3g7pU8oVzJS4T
 6Vj6MsznXPR+T+tx0uvFJLIkUdNxHNXLI=
X-Received: by 2002:a05:690c:450c:b0:8b4:dc54:1d2d with SMTP id
 00721157ae682-8b52031aee1mr111473417b3.1.1796055063137; 
 Mon, 30 Nov 2026 08:11:03 -0800 (PST)
X-Received: by 2002:a05:690c:450c:b0:8b4:dc54:1d2d with SMTP id
 00721157ae682-8b52031aee1mr111472987b3.1.1796055062656; 
 Mon, 30 Nov 2026 08:11:02 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab658e2d60sm66394808f8f.3.2026.11.30.08.11.01
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:11:01 -0800 (PST)
Message-ID: <d8d94b77-011f-4722-aab5-34c863c493d7@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:11:00 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 06/17] hw/usb/hcd-ohci: Replace deprecated sprintf()
 with snprintf()
Content-Language: en-US
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-arm@nongnu.org, qemu-ppc@nongnu.org
References: <20261105125203.40320-1-philmd@oss.qualcomm.com>
 <20261105125203.40320-7-philmd@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261105125203.40320-7-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=BPgmP1QG c=1 sm=1 tr=0 ts=6b0da018 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=R-6oIgqtTm9mYedTzdsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: zO3Pu2ie5iVBL7Ih98GiwJtxhBt__sb-
X-Proofpoint-ORIG-GUID: zO3Pu2ie5iVBL7Ih98GiwJtxhBt__sb-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfXxA6ZA3Fr96A6
 MfkI0PkQSH39YfdetShkElbFoSJW+kOIEvUusnKcs5k3LQB3Kxa0xlz93fFEKbYFU6fjxjpAnwU
 N/4/ETPL9AZe8AHKFDBuhbp/Iu/rcwQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX33Q/iHwqSRcu
 tpG8zkG18CbI91OIMd5/5v4WjTZKUUMvtzuyo+Z4z8gRgIFDVDUzPgqQiqYLyvA9iIzcT/bkaDt
 v9Fx22NqfIFrk0BvAo/TpY0yhmxz0cTyJyQLS0Kf9cWnGrG8m4bmY2wu4UBx/UqFwA0b0817TSI
 EP+uLUaKBCCr5ETYK0ZZb1beQly0GCN41S/8R5P9pfyMQMUzq4eldGB+Rq+1RFTOVDVoPSvh3JP
 tDPqy10yJKXwDkGgJXTwt7+UDimhSmEkyqV3s1flLlIOsYBpeQBiH9TT3MmAec0ZrFTwqaLGqqD
 2RS2jwPTEUtT6aGilO25ZcKFp9DZvDymijgiC7G3+TfX7/AMRJFdHlkMZxlSoDLcDeYJ8qgCN1j
 JilOszzOL0lE8fQOqg4dmQ72TEM6Fo2pyxsOiiIv8DL8fkELBlZA70XQbq/AjPeN/4m4W/RTCPO
 MFUBxTNRTbdVstzYqtg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 suspectscore=0
 phishscore=0 clxscore=1015 impostorscore=0 bulkscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300064
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 5/11/26 13:51, Philippe Mathieu-DaudÃ© wrote:
> Replace sprintf() by safer snprintf() to avoid when using
> Apple clang 17.0.0 on macOS ARM64:
> 
>    ../hw/usb/hcd-ohci.c:875:14: warning: 'sprintf' is deprecated [-Wdeprecated-declarations]
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   hw/usb/hcd-ohci.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/usb/hcd-ohci.c b/hw/usb/hcd-ohci.c
> index 4d38150a8458..d9fcee6c0b4b 100644
> --- a/hw/usb/hcd-ohci.c
> +++ b/hw/usb/hcd-ohci.c
> @@ -872,7 +872,7 @@ static void ohci_td_pkt(const char *msg, const uint8_t *buf, size_t len)
>               break;
>           }
>   
> -        p += sprintf(p, " %.2x", buf[i]);
> +        p += snprintf(p, tmp + sizeof(tmp) - p, " %.2x", buf[i]);
>       }
>   }
>   

ping?

