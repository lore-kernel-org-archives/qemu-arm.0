Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 830AE606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 11:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MHTUqnYq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PKd/K6JB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaWRL-0001rQ-J4; Mon, 07 Dec 2026 05:59:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWQl-0001ni-Cs
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:58:55 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWQj-0003g3-SD
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:58:51 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7APptv069096
 for <qemu-arm@nongnu.org>; Mon, 7 Dec 2026 10:58:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ZJzZ1dDfKq8sJeAdHPAOGjIs7U+cZECcIGRrNfvwBXw=; b=MHTUqnYqqYxJWRes
 UF1zqI2rob8KLPnj+3WpB/p/SyLiPWOv8S44uDUshULpdLUa31krhn0iMx48JzvU
 UCgyX87w3pwQUmo5kOeE5F/GuyRsMWyhfyMRq3knnolHbtygw7jaPDUs4vsdq/Iy
 /rtP8ExNxaA+gGKducF7QECtFHAXMk4OsAbC4tepeg1zp+RZSlwpRUU7b5ewex7L
 KP04SFdHv5Lh4AALNyePzekz3CgSYHStvS6dODoUTdI/cPyKShZWtUes9upJb0rK
 nA5K6Anh/8MnQ4f/jLrsCTpXQr1Y7Peuifnh/L8yi7nFzycTbPzU+Wj8AlYwEgWq
 9hDUNQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8gesb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 10:58:48 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-99076c676cbso616728241.3
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 02:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796641127; x=1797245927; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ZJzZ1dDfKq8sJeAdHPAOGjIs7U+cZECcIGRrNfvwBXw=;
 b=PKd/K6JBap6Tw4WkgvfJyes8xFSVA4INkDpOOFhLYXpyzt2EREdSjEYGSYmE2+smNI
 dHwtdAxcDDLsnTPk3120o3B1jX6++ejbu0mC7f32DKR7OoCXnvOmncLE4fSf2sZzhZx2
 r74qp7RlJ6z38N2jmB+YWj1iR+QnrCHKGtip/Y+FroqbzKKgjOlPbi02lmKwu+oTyhSM
 BzrZyWFTUO6FoGCx6gKcL8hmlYR7BZLiBG8/FPWXFuzkYGCxwySzHAvNPN2TNTiMuAuC
 ArQbbS0Lybjx8kC3iV+MiNKMq8App9Gk5FDJYw/ny3dF55r6vTe1p9VGZJQey9xylKhP
 GqSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641127; x=1797245927;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ZJzZ1dDfKq8sJeAdHPAOGjIs7U+cZECcIGRrNfvwBXw=;
 b=okTIgnhwAD+wr5ACi0e1q4wgIspIthJYOdT6BYLnW02TW4OHtlivQ8po1vGBGPfE7Q
 pRZsbavmg915MKmtHqKheSZG7gN4jVRXuvPI52LncLKzbWnXIw6X5xjf0+02m3nCwjcw
 3g1qY8oyQz7rMgdZEHb0Pp6uYbK6AJdy0IuPIC1ValH0nTUrZuIeit42rj8ZPSzmx2ne
 R7Y8JivDAq2QBcjJJAs8sraW7iYasdURpn6lZZCfI+D6xyOsMjD3s/6F7vPzOt2m76ia
 tH7YiHnOdX4mCgeXJR78mWK81TCOzWWtZKD5CJOmhavrRxeIP2EijulaJwfVxQ8AxiGs
 m+rg==
X-Gm-Message-State: AB4q+uGxwk6MepJ/vqzOQEypj+v1hA4hrGpZurT8Mo910tX3pSZtfO9D
 lPV1sROHO4VvMo+FJ19dVOcE5KYn9WuLBOVXG9GdZ1ESB2swvgVK5FyL2dUxauIdcfT1oHFPery
 tYy5yCDlCduY/OPhBnh89Mxy4T+Az34OO3N8RlMME2dIiy2SYLpCCUP0=
X-Gm-Gg: AZFdTZca6tLJ54uFjVsykDpurQQts1YkQuq35HYwcmBwVQsrPRj0GH4Q/q815ZBGl7H
 oci45STPuMIM/wk8hvLTguTFCMeOrFKQUzcjQE/oGmQljUeCn2SQ+yK4JTdfc1pmN8BdD+gTF89
 OnZjYT6kSpsbNChrHn7Lx5rmDnZAYudo3ZRx8uat4GaZVwPwfkRVEUaStKl2r0RjP46BtwBtS2R
 MSiPkYi67omehjxvv4c51l5PL+srDZBVQobIXSSyaehSMOrErnLaD4MIUNZX8qn9wr4zCs0aj5V
 RATfU2UCe1Mzg5E6B2JYzhCKujCqaG2HsLhiwWPMHU3+dl9HAsjA/4XtWED1YLns842kzhq02ov
 lBDQs9rJdyI833dirjQU8dp1SxcQ2bWoAK/GxbJebzUaTaP+abiRBPO9iwR8ztCeDXeQlLbkH6Z
 8A3LJ15p+ErWYohg==
X-Received: by 2002:a05:6102:6055:b0:7cc:95ed:3147 with SMTP id
 ada2fe7eead31-7daec8a1f14mr7831672137.34.1796641127343; 
 Mon, 07 Dec 2026 02:58:47 -0800 (PST)
X-Received: by 2002:a05:6102:6055:b0:7cc:95ed:3147 with SMTP id
 ada2fe7eead31-7daec8a1f14mr7831660137.34.1796641126841; 
 Mon, 07 Dec 2026 02:58:46 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d1724ace05sm25544626f8f.12.2026.12.07.02.58.45
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 02:58:46 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 1/6] fpu: Use CLAMP() in exp_scalbn()
Date: Mon,  7 Dec 2026 11:58:31 +0100
Message-ID: <20261207105836.99185-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207105836.99185-1-philmd@oss.qualcomm.com>
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfXywVHL/lyya6m
 +2Hcg6KycUcbWGbnQtKEyGAvZ35Fo58iYogumor/Ru2aNdzd+WwDj7fpHrRx00Gaxn0INCCe50G
 tlrYHtKelJNrbpd1P4QwMhYt1/+RaEk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX+YrRZHHIx0rM
 mwGOavOBnvLMRfrgOTkY+zljxAcJzZpv3icCy2sFmVDgCHxO/zeZSvoiKxMZSppkhfcKXfZgf13
 HN0ycAa79AoHxlBz8c60ngDzdYPvoJkI0zI2WCov33j+njG2kVAkNT0M+R8vromc5e1uauoP6E1
 JbHg6t65q8phLI238Afl9pz3CADwaDAq+E+PAYzRF/vwR4+DmYLVwy31mMywO0bumbJMEi7MZ+4
 VbgyBD8M4lylvUbAA5i64F7QSEaEogg5aFmaJL3RVPJqdFZM02uTcwN6ziA81smPSNHtdvIjfwq
 G8n0iDwASh/Y9Km/4AGScqzPWkHwqedA9m3OaNJh1vJ6I9AW7zLTMi0M+3HPZs7GstOKR5W4UJM
 Yc2waPhMxuWbCun3iw2PGwBYMeg0Bs/QbzSXtKdxyVosH0wMLlBiLqdbAN76D6zHyAjbkx9QSuy
 nlvRdGYyceWqrnuINlQ==
X-Proofpoint-GUID: j1iN5IouPYvKOGGz7SD0j-6cdiKLia-l
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b169168 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=cA3cbUnm22iZYevN4ZUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: j1iN5IouPYvKOGGz7SD0j-6cdiKLia-l
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070033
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following macro calls are exactly equivalent to GLib CLAMP()
macro when low <= high, and for no other bounds:

  - MIN(MAX(x, low), high)
  - MAX(MIN(x, high), low)

Here this is the case because SCALBN_EXP_MIN <= SCALBN_EXP_MAX.
Prefer CLAMP for clarity. Convert using the following coccinelle
spatch script:

    @@
    expression v, low, high;
    @@
    (
    - MIN(MAX(v, low), high)
    + CLAMP(v, low, high)
    |
    - MAX(MIN(v, high), low)
    + CLAMP(v, low, high)
    )

Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 fpu/softfloat.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fpu/softfloat.c b/fpu/softfloat.c
index bc244a44ffb0..bf22c9d4c532 100644
--- a/fpu/softfloat.c
+++ b/fpu/softfloat.c
@@ -612,7 +612,7 @@ static int32_t exp_scalbn(int32_t exp, int32_t scale)
     if (sadd32_overflow(exp, scale, &exp)) {
         exp = scale < 0 ? SCALBN_EXP_MIN : SCALBN_EXP_MAX;
     } else {
-        exp = MIN(MAX(exp, SCALBN_EXP_MIN), SCALBN_EXP_MAX);
+        exp = CLAMP(exp, SCALBN_EXP_MIN, SCALBN_EXP_MAX);
     }
     return exp;
 }
-- 
2.55.0


