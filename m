Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1125A606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 16:13:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BhjtZ0T3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RxhgVxMP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY408-0006Bx-6o; Mon, 30 Nov 2026 11:13:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3zI-0005gN-5x
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:12:28 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3zD-0006kX-Qm
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:12:18 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjuNA2556644
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 16:12:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 HhjXLz90HJkwJYGD/7oXgI7ay79x+QoE+09Rxnm4RHM=; b=BhjtZ0T3RjNpgQqA
 HyGToo9pzQxK5u4YFNwQAIXr67AeSTlstAcqRyz/jC0GMs2nRkG3Tqu66/pHdDhr
 RD4MRMCRuQN80mPbCTVE/8LTHb4yoZDA0OHc11U1j/BJbFtToNbUEMK0zXEosfqS
 K8nocUFOuHNTu5XQ4K9f9C/u3FFx2UFwb5wT43BCU7Rfodqc1Odtpa5CSBSE0uJD
 qQx4tWKAuY7/l6zoIBVY4es1sN1oD71Xz2b2XpOZMm4r6iqHsstCRHx8/qRaWdAD
 FrmRQ4Rjbz6hagJl3LnzIEW0dsF9USETDg0ZI2kRPWxa+JAB4H99GubPv2+D9wla
 cZPdSQ==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com
 [209.85.167.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wft3me-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 16:12:12 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id
 5614622812f47-57289376805so9384499b6e.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 08:12:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796055132; x=1796659932; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=HhjXLz90HJkwJYGD/7oXgI7ay79x+QoE+09Rxnm4RHM=;
 b=RxhgVxMPZdfYTl77GPXFzjMU7P6yJXe8jLVDIkzvuxV6Oq4E9ULYFtozJKz9A88p6S
 tSsXcQ98oBfAEZU6yyS1gU06naotwWBGRFis00g464v17dF96ktiFhpCqUgjs5ptwAqR
 IJK4gN2vsL1afbD0UzabFRfTo8qpi6W97wmYGAe+dgrT66nB6Ax1dJYN8Wf074Bnxg0B
 y9wm9IUeSUz4dx52q09PmMAfHK3/07/QvoXaBWp5G1uda3s+9TTrJpWGCXdcRKorSNTz
 uovHV+kXdiCeIDohNG0LkP0pHyA7NAxkqdkW+YLLaygaZR951Gh8NvtS1TKrQImHSi/v
 YiIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796055132; x=1796659932;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HhjXLz90HJkwJYGD/7oXgI7ay79x+QoE+09Rxnm4RHM=;
 b=NYYeR5I673o3TTcbXmMdhkB7QKE+wVNq5DwxOA1me+YV5e9E9H1Pv3BKBPbh9QBWp2
 +/SciVVyNikWLbRkk+7s1JpSiEFU/Gm4HMnDQzzejFASEpfJfQQ8+0G7nWifF8BuXIVv
 QC6xolg6fzGVCf1X8mPwCZV4QuW7NjcA1DCBaljRl5/IXvMwiIsoMcUPv1qhZlsTrttX
 IB7HO3w70n7HahVnmEW74EV7Xy3TaNTZOeyg385HTELmbhubEYI4ODztMv9lZIhcpOVd
 pCdlauBR8Ihrgx1PJS4O8diVunDjyvM0ApoEM88flCouvY+uKse9QWa5fiPc7wMMhTul
 pj+Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHR50eP2q7tya/D6iahL2IvninPjpCyMRqQv5X4hYI94nMzyyyasCYPaKK1BEyrW0k2aHI2FN+nWA==@nongnu.org
X-Gm-Message-State: APuU4Z8QZVxLef6rPWb5lg/8dnRqsi3dhw2up6a+9TV9d+fGw/wjFHpv
 KDL48niMU763NhP7PCKR50y3mRT0HwPaMdSSZEFL4uHxptCZCLxwlNXkvXS3c1aRgyIVloyd+AI
 6a1nLTeEAGujyqpb0qRMDWh4iupExSTBb5oJpEu70mnRwEvwGJiIkiqg=
X-Gm-Gg: AZFdTZeRFluwQy8ZIlRVju/mqFrEdbGayA59xMeurTRSrSWGVvpHrFEwK1LUC2a12i/
 ZuVmrPwNdS/KFOhcvcvc+74ArCW+pPv+m3CMhS9a4lloNfBdJBPRJstLpWCfUYpJY0c748PGNEh
 FZHKcSpoDOVkN9GbKNgYvzn0Xnf85mFbmdihSbZEFiOZjnA85O9RiCyULSTPfpgLCwHljG8yWVS
 QfusXzXKUX1kKCMq9L5wsNkxTN+KFQuKL/pq78RuiU1w1LyHBzrJ6eeS++cE2JsywCUhfuHFiw8
 n7Nc1erfMgEBNRqNrcZ3u7+EZFmCzzZInfJKSUVGVwC8J79u2Aj2QOd2DAeOYnR3EYQFx6Do/6Q
 +jqIOf3MBRAkZxwVFCxXLYSb9vMXlCghbvAZcaJVpQIbfhSRp4CBo+twMEnpmmICgpyzqeG+NH6
 zD3Q//vKbUup+CuvS2yrHLr75cfO3pFzg=
X-Received: by 2002:a05:6808:178c:b0:53a:2f73:29ff with SMTP id
 5614622812f47-57a0771527dmr35361218b6e.6.1796055131943; 
 Mon, 30 Nov 2026 08:12:11 -0800 (PST)
X-Received: by 2002:a05:6808:178c:b0:53a:2f73:29ff with SMTP id
 5614622812f47-57a0771527dmr35361179b6e.6.1796055131582; 
 Mon, 30 Nov 2026 08:12:11 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb895f7bc1sm372039965e9.3.2026.11.30.08.12.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 08:12:10 -0800 (PST)
Message-ID: <20b350da-2391-4adb-b66f-33779af11343@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:12:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 12/17] hw/scsi: Replace deprecated sprintf() with
 snprintf()
Content-Language: en-US
To: qemu-devel@nongnu.org
Cc: qemu-riscv@nongnu.org, qemu-arm@nongnu.org, qemu-ppc@nongnu.org,
 Paolo Bonzini <pbonzini@redhat.com>, Fam Zheng <fam@euphon.net>
References: <20261105125203.40320-1-philmd@oss.qualcomm.com>
 <20261105125203.40320-13-philmd@oss.qualcomm.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261105125203.40320-13-philmd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX1G8cyftAVkQy
 4K5J2RnvAhS3hVuT/18ufO11E6pBK0ma5z12cMPAINmdJAALhxN0IsbNmhYkjtx/bHR5Z/vKPwh
 MFd+wcwBcExIzGYZtax20r2Gpsj3Hm4=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0da05c cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=R-6oIgqtTm9mYedTzdsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22
X-Proofpoint-ORIG-GUID: ZQtxzJjvVIAWq_QMsRlGXkHF3QCxcj96
X-Proofpoint-GUID: ZQtxzJjvVIAWq_QMsRlGXkHF3QCxcj96
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2NCBTYWx0ZWRfX6ptLFV4t/Se0
 50tIoWT00gnDEw8fg2oW7RUbq6PRDml42boP5RsJ2a6QA8J8UPa9LAR9LX/awICKCCCIjMCAUMQ
 T0m/6/REF/TI0sTSzk/wG2pfQscyoV01ZugDEa8wJyN0LP3zUPBL9XznULf1kcaiIjp4bxbtfQJ
 BkkJ3JgwCBXI4SGfjuKbfnJ1UNkx3Kyz7qP20Kcc81heszsQ727vRris8TJaVdSDS33XLVwifSH
 kq5kRl1NgJ3K4QaAztCA2ffLaZo1mMLyIDaK1lvBiXzD0YB/kZDdw0zB5M/wxA847JhTunpA8q4
 qIrjqj5bHdjuohTdHv/b2zujdpr77QZ1a/eHYsbkz2f7kgOeAzmFvt+IlOx7u8SOHOjGvts1FIx
 wmbh2qWkPkAu3NgkjvYEDp+9jMqt2Q2l0ClFXmUV8dFTXHMu5b6CVEQRCs1zf0zhuOWrXVQTwuv
 QSdeJNaJAoYyBRdO1cA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300064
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 5/11/26 13:51, Philippe Mathieu-DaudÃ© wrote:
> Replace sprintf() by safer snprintf() to format command
> trace, silencing -Wdeprecated-declarations produced by
> Apple clang 17.0.0.
> 
> Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
> ---
>   hw/scsi/scsi-generic.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/hw/scsi/scsi-generic.c b/hw/scsi/scsi-generic.c
> index e48fcb926f1d..61d9de30dfa0 100644
> --- a/hw/scsi/scsi-generic.c
> +++ b/hw/scsi/scsi-generic.c
> @@ -863,7 +863,7 @@ static void scsi_generic_command_dump(uint8_t *cmd, int len)
>       line_buffer = g_malloc(len * 5 + 1);
>   
>       for (i = 0, p = line_buffer; i < len; i++) {
> -        p += sprintf(p, " 0x%02x", cmd[i]);
> +        p += snprintf(p, (len - i) * 5 + 1, " 0x%02x", cmd[i]);
>       }
>       trace_scsi_generic_send_command(line_buffer);
>   

ping?

