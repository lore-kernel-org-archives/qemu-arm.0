Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C451D606A330
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 11:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QX/drM3X;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iwdjCTov
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaWRU-0001vf-6w; Mon, 07 Dec 2026 05:59:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWR8-0001pH-I8
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:59:17 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWR6-0005YJ-4h
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:59:14 -0500
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7APpm5069097
 for <qemu-arm@nongnu.org>; Mon, 7 Dec 2026 10:59:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 0T3Lt2iyVawTkkCyqL0gDd1Et7gxL6CAsHWmc0k8KMg=; b=QX/drM3XZRQrSX/p
 iDsK3/x82SdlIM7oY1OiUqPKv6gPciw+SfhVVfN5Yi+FHLzfUrYPKkN6cIEDEjcL
 mzK/L8fhBfl2fX3NcZbLGEmn81GlhxYNZmm+auF8RDZSHZR4LhhmwYcQR8NRrat2
 oEhmEH8Y4898v9SvCgmrQCdF6MtPU3bed3GIEvFYSALgoJw4ZrtfCX0QrYObNeb2
 rigjPoY1poj+0zBYXXKdvi2FvVkqSwsdHWKYA0LKZVhKKfK1DtsIpu5RHJhN9HtM
 Gf9yPLIuexaKS8uX/8vtsXTo4id17TB87NbzoIttIOBcjswBzIl9Grb6c395M9WX
 c9Emgg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8geu3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 10:59:10 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-94a7d3639f5so503015885a.0
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 02:59:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796641149; x=1797245949; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=0T3Lt2iyVawTkkCyqL0gDd1Et7gxL6CAsHWmc0k8KMg=;
 b=iwdjCTov3boLYF8PW31N90ECBp1wNM5VhgXERXHnLNRAr6er24FEUE65nScDjveNoB
 EpN12AoBaxQelYZvqJ9diz7Jk26HK3MePLukk81LozWsvB0Y2JJp1yRwRpustchlnhl1
 5TMnB3C/WK4mlnJnfFnVQt7njiRemL4YOCTLlXaPdrrS1hG0qRLsUXZRT3ki9sZLoMr6
 sUpamkc2RFeoFk/CmynA8oiD5oMt9vkBbK3dVbpMfl01mmc3fwk9KMosKkAZ4WvcbxiD
 pSMvDynK6h+LyPoz7HEUBs4iAQXb2NZB7nAoPBKYx822x6YSL9VGW4REf7RRUrq43mj5
 03JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641149; x=1797245949;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0T3Lt2iyVawTkkCyqL0gDd1Et7gxL6CAsHWmc0k8KMg=;
 b=cITJzkfSws8/K4iC5oDWV+HyfSJcdd0BZjnG4dPBPEG6vO8XAIA2k/jZ1/ibSMdw3v
 Kqtdwmjf1T2NbX+UhrNhBhOnCdYSpgZiCCYt4Wkej3Ko8E0dZ2I4dZgL4LscqzYEZcX3
 nSorgzR658WwI0hmzuBacrM5xbVsj6EIJVS0W2umvzfMeigwk2h+GVXn1QPvHTNOtfDa
 sYBIsqqC3682SiDMhOQ3ZnT7vFWIVzSne7i0ydBP7GQ0VMrkccq8IdugPlA3jaEz+Dp5
 FkwBiPP83LjOphliSKpQeY6x8UW757iLi14IhrJ6P0ZL4RpLJQ2iDey9x+N0stXJcqBi
 Xj5A==
X-Gm-Message-State: APuU4Z91OTCwSGp6L5Jh6lUAOXlm6X5510TaF1N1j1BhfTNGetvpcUsV
 C05NF61jCrG0ueOFHD9T6nHqaaoyQiqTmHYFjG0+jsL+CwQed+JA+cBifokOPkP5zBJSsmZddYU
 k3WG4Mvfv76rJC5aPA0Evk/3UCtWclNtZhAWwsfkDjqdGdUnTsAtb+ZU=
X-Gm-Gg: AZFdTZctgewH+4l4ixT/Dv/oHm8gbGNxkof5XUTZfg+nWuzRxVfI9XnCQSrymHneN09
 bT3jak9P/uO5PuqEUymzC1YFvrkSBnrMim4dp4RUEsI/gaUnztuKBcy59lZY9H7xN2xHImud/Yw
 2MTPap+q32VsE+yE/XwOzsic6VqNTOb2rKrSHrzjYmynBAZxJPPlvWWW4LjQf86ytx719UdzRCw
 zaDLlN9TtQYKYcmBmsTTk2URShxupTKfQdiYZNedZxLl6fTZOJI1BxjJH3se9hF7sSZh5/B4B/+
 fgHCU5RLelrjVzzfn1X5ARo6/gByzuE2M3VQC1BZd+DKHFoPUOVVbMlJcmYwLyDhAk1wtD/6HR8
 ekhKu0tVEiXbJwxQZi7l2LhTRlRcv3f2nmrHQo4SKEhy5/e8nMxeOKBTMoIPo3w2Ixs0wC02pZd
 N8i14PyLPKsd/Y5A==
X-Received: by 2002:a05:620a:4722:b0:949:7fc8:c71a with SMTP id
 af79cd13be357-94a8268f7a1mr1487246485a.3.1796641149565; 
 Mon, 07 Dec 2026 02:59:09 -0800 (PST)
X-Received: by 2002:a05:620a:4722:b0:949:7fc8:c71a with SMTP id
 af79cd13be357-94a8268f7a1mr1487244185a.3.1796641149143; 
 Mon, 07 Dec 2026 02:59:09 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf17de711sm149317555e9.4.2026.12.07.02.59.07
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 02:59:07 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Peter Maydell <peter.maydell@linaro.org>
Subject: [PATCH 4/6] hw/intc/arm_gicv5: Use CLAMP() for LPI ID bits
Date: Mon,  7 Dec 2026 11:58:34 +0100
Message-ID: <20261207105836.99185-5-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207105836.99185-1-philmd@oss.qualcomm.com>
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX/w+G4AGsEUXQ
 qKW5g2VHCj1dmbLfbeCbHpf+Kx5O/csyYa7r1jYvnr0AZR8XOW+sSRHdM9tvEZC+xmPACV70DS0
 EMHp/gqUn/KtxGT0REFbvKZ0i3yjwmU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX/bY8ZrsJ8CmX
 XAwYFnKd5uWSboI9PtCObQY7182mTkI0UP7/9yytzx4uNOOw+sn7RBfyoxMwrjVypMsaiRnmaVY
 5s8dQKZ/MhLQuVIlu6miWYPa5vKHYEUY/ygkDOyqdZNNHYwvAhpRDYrCyBOJtvEXK4fpseEHuIO
 ZFOJIpBw53kFPq7cXv+46k7H3TDZwfJDrl4m6NpvMKi6Hw2WVi41ekJ87CkKSXQ1ETw/bby/wMO
 HhxgAoI/BhxR/ffkwm8MOIB+e+ZBMh/xaMfz7WNAsPTpTrpBRVBNl2SPt7uAjek/KFEO+fhmHWt
 YWabJcIoZS0KstOaWkxa3TRiIxUlswRXPmCQAHcDJSsPgJlKplkUbA5bxPotqD/mnATcllwx1rQ
 FIUZ5AEO/q5JkNqb1rLcWrtX8rXg08wfsD3pDcfuhBhJf35dU61BMRvIcw0hUYiry5MDCP6zcD8
 VGAtrcLcFs695kAeMPg==
X-Proofpoint-GUID: O2qXjteHrrNYkOK_R6Eb3zxGv5F7YUVE
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16917e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=-QyCpcMdhAXx9Kf9aSQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: O2qXjteHrrNYkOK_R6Eb3zxGv5F7YUVE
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

Here this is the case because 0 <= QEMU_GICV5_ID_BITS. Prefer CLAMP
for clarity. Convert using the following coccinelle spatch script:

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
 hw/intc/arm_gicv5.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 59b8596bf0c6..811abf71ef61 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -1319,7 +1319,7 @@ static void irs_ist_baser_write(GICv5 *s, GICv5Domain domain, uint64_t value)
         int tableszbits;
         uint8_t id_bits = FIELD_EX64(cs->irs_ist_cfgr[domain],
                                      IRS_IST_CFGR, LPI_ID_BITS);
-        id_bits = MIN(MAX(id_bits, QEMU_GICV5_MIN_LPI_ID_BITS), QEMU_GICV5_ID_BITS);
+        id_bits = CLAMP(id_bits, QEMU_GICV5_MIN_LPI_ID_BITS, QEMU_GICV5_ID_BITS);
 
         switch (FIELD_EX64(cs->irs_ist_cfgr[domain], IRS_IST_CFGR, ISTSZ)) {
         case 0:
-- 
2.55.0


