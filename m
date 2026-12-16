Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3CE7606A31D
	for <qemu-arm@archiver.kernel.org>; Wed, 16 Dec 2026 14:29:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WpO/pfYV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U3p5QhDm
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdq0F-0002Uf-W2; Wed, 16 Dec 2026 09:29:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0C-0002TB-RD
 for qemu-arm@nongnu.org; Wed, 16 Dec 2026 09:29:09 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xdq0B-0001CT-3c
 for qemu-arm@nongnu.org; Wed, 16 Dec 2026 09:29:08 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGBb3i83380445
 for <qemu-arm@nongnu.org>; Wed, 16 Dec 2026 14:29:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=wza4g5OUq6aR3EdS3n7jBG
 Qcrwr/88nPsq5eAlPQGyc=; b=WpO/pfYVrdW6YSrZxfas6xsCuXt+HE0Qv8o7tJ
 yCxcOBDIx/1bdLb/UCgdl9jM7QfGiM87+wfIDiSYnDeygdcZqxQU98v3yaL4w65s
 4DlcBkFptBHUjNm6QEDfeMwNCYdQW9AIB4kXuDw33sRp3FZGO2fF+MOkZTN25Whl
 KLJL4kkE6871cSeI9qtI6y5Iok711SnHVZfXofBlb8qK+R3qrDmliEla0SLc7esq
 g1BRcmrtb0EGTIIJEQhVKvZ3SDBtLYkfmh7ZvzL2o0sV4cFK+IdcOaU/QMQc/+VD
 3T2HL1zvWBNnxIteYiRxlROnEWttFPqiUDibuBNHpT1a1ltQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com
 [209.85.217.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a9hfj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 16 Dec 2026 14:29:05 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id
 ada2fe7eead31-7d2ec691518so58150137.0
 for <qemu-arm@nongnu.org>; Wed, 16 Dec 2026 06:29:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797431344; x=1798036144; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wza4g5OUq6aR3EdS3n7jBGQcrwr/88nPsq5eAlPQGyc=;
 b=U3p5QhDm7AFuM/NmP0oH7/Reh6tiB7s7GIdxgNhd/Pg1A7vpnpwibk5nTMwqqOsZfk
 ayqBUPA00sDBxBeCqcEGx7Fp9NMVIKpsU0PwDRRd2oBOrUT+ke2UPvTn91T9KoxlEtN7
 muiSgCPwnzB2Yw0RtKaeIDscyNfJ3rNoVRXC/pmJx/dAOYyfW/TpRYreW8SsvOSnbp7I
 vICdqLbuNN/g/cwZdToTL7v7UyIeM8P38poSlAR2kcZrq3rvzTnRjLbU82kf+IhexdUA
 r4DS+MrDy59TDA39Fu7ooYrLlDjpW7cqa37aivU2jy9BPNU4Pm7GkkJN3TliW5QMxYDd
 aZtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797431344; x=1798036144;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=wza4g5OUq6aR3EdS3n7jBGQcrwr/88nPsq5eAlPQGyc=;
 b=y3jqiYNpaa9BDNbXxG3FIyjs4nrwsKhzorlSIBVXpuadZ2t8nltTVtBrFjPAHTesT7
 5o1oUJpWUb/xIAq1AxUFBQZLyDa8UWzBmKjs45UhxLi0c8Lq1OOqNp0zvCZTQOjp0rSA
 bfoJCoQh+AdFhzfmxVRAOaOqKQeoJTnVixty1BlBcWi549g/A2AkUbaBLT4gay0OU7sa
 VZScYU8FlbnJ5W2idtW1mKmypa5b+idd8hARmyKdwUs/FDcD/FDDe78kKfnv0FYyrPL+
 AodRQ4UNgTjWczAGcy8UQp/w5S69hIuL4C66jTPcqfRrduLDDR1x9hkyBa+Ks3oX3i4P
 4X+A==
X-Forwarded-Encrypted: i=1;
 AL+hErEaOy3EHxYLhCvXRBx2T+/SMUJPW4/hnA96fDGT+bNSerX5+/R0GV3bMCsguxXdESQRSRTpaecXpw==@nongnu.org
X-Gm-Message-State: AB4q+uH97UTD+qw+KtHeCwffdKiAqKP7oSbN91iKIFuZqkC5J2mnLGsk
 axxSejiZxXN7h1m9Tiao9AG5fO63b43fibMODl0BKcV5/D30Jtmk74WD7nG0TSGY7doK52mnZE2
 9KqgfaXWQrv5+yii08edU6XWDdRuWpouF99kxse63cPpD4QfvZOAZQ/o=
X-Gm-Gg: AZFdTZdKSLEkxncunowwxSt1eEc4ApkZ8Mzk/55PtikSgQ/aUNpopGtdu79mzRum1TL
 vBl9P8Zu8YqiAtV83ViX/us84dGYsnfMe6d+9EYeR67+fPCwPyeGx1d9Ke9Veb7S/FKSyBZ++73
 GaikSBPCnqVFfEPkxbbQ/fQ1dOeZo018Ehzs7bTax4zAFab+a60hwpwwsyDkBiNquHrt4++5mIs
 ymJ4qn7z4Y7uwWcUR0kEg39+QnFlivHRfmG6n6P2QMh0jII4jla0VpJuOEGVh+bs0tpM/+PVTCW
 MuuELc3ffWXSuUNkTV8XDZusXSrQVvK4UgjZtCmBALsXwG2NOogl+pU0g7fO2XwS1d+7kpHDdhL
 mDa2+IZLX1ja39W9e+M9E/UU159kOJbUJlEtw7eKCiKGJ80TD9fhczTO5emIm62jRCas8GdwAfI
 TcoeOBvtUV3JNfljohIy6w2AmS
X-Received: by 2002:a05:6102:32d4:b0:7da:daa1:4725 with SMTP id
 ada2fe7eead31-7dd5f8fa96fmr83652137.6.1797431343893; 
 Wed, 16 Dec 2026 06:29:03 -0800 (PST)
X-Received: by 2002:a05:6102:32d4:b0:7da:daa1:4725 with SMTP id
 ada2fe7eead31-7dd5f8fa96fmr83644137.6.1797431343522; 
 Wed, 16 Dec 2026 06:29:03 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd934769e5sm37915785e9.1.2026.12.16.06.29.02
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 06:29:02 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 0/3] hw/arm: Remove OMAP1 dead code
Date: Wed, 16 Dec 2026 15:28:58 +0100
Message-ID: <20261216142901.61930-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22a031 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=CHFVkMye50cNIrZBxygA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: ucAKOX5P941CARNF9MvEx18-YToEVtM8
X-Proofpoint-GUID: ucAKOX5P941CARNF9MvEx18-YToEVtM8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX1tBdvAdaP11Y
 klA/KYYoiUKdQTyCgmqwWfnowV4PFvi0F86Rszd1fuZAENQt29WFpUZbevVEpfJ7FYUXOlnVrCK
 bOCTSoHEgsJ8wwKotMrlysDesefC3bo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NyBTYWx0ZWRfX7jjmmqmEfi1t
 mJBkbTDWhU2VcLINUPpQ7dfP+fkKx4h/CI3Xb74So+S5ZV+D9K0pgag04V/LAqrbQETToYeCNpc
 dpvPXkLCJpox3Rn74j2vjd4mg0mBs5GxuncYZmS49Xprcof7q5ko8gXo4HUsQ7hauAeVXUTGeZS
 C1g8309YDXWq9tHB5aL/ACNDLOLJ60vcxVPH43zE6u5VJSAZbIr9SZh+bvO0Q8M7Ybc8jf54onV
 aj3YTGqAfPnSP11r05Pmokb+L5F7Yogwfdg40Yf2sr0PK+wUEKHNCMwfmVaAyEXMoXMEzvKAdVg
 rwucQp0IXKnELrU9Rdd+U799ImrR6q3dDIUjDtcqnB+rQLYGLWaKrG/Zqel15HghXbuRG/QtOHy
 SsAE3P8pJDYCjHhcxfE7oN1K1bDSwv3wgZA+3A9fENye91+lf+aQ1EUBaT8z8Iqu29V4Fx/bgZT
 q+LMC57lGWMnNlimO6Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160057
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The unfortunateadjective surprise while reviewing pre-QDev code
in Pierrick's per-DMAC AddressSpace series [*] and realizing we
still "support" the SX1 board motivated a quick audit of unused
code we can remove.

[*] https://lore.kernel.org/qemu-devel/20261208225801.1458801-16-pierrick.bouvier@oss.qualcomm.com/

Philippe Mathieu-Daudé (3):
  hw/sd/omap_mmc: Remove omap_mmc_init() prototype leftover
  hw/i2c/omap_i2c: Remove omap_i2c_bus() helper
  hw/arm/omap1: Remove McBSP I2S codec support

 include/hw/arm/omap.h   | 32 -----------------
 include/qemu/typedefs.h |  1 -
 hw/arm/omap1.c          | 76 +++--------------------------------------
 hw/i2c/omap_i2c.c       |  6 ----
 4 files changed, 5 insertions(+), 110 deletions(-)

-- 
2.55.0


