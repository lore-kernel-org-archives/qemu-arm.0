Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BC3606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 10:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GMdxuuQz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gO+kus2+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaWRH-0001qn-Ol; Mon, 07 Dec 2026 05:59:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWQh-0001nN-Ab
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:58:47 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWQc-00033q-SK
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:58:44 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7ArsT13839887
 for <qemu-arm@nongnu.org>; Mon, 7 Dec 2026 10:58:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=rT9IXLoTGC+n5Flvv5cQ/m
 LP0hg8i9tjcAIPKCHexBU=; b=GMdxuuQz3WxVdeMXWhDO05BGTta4NEcpsxtBGr
 +MiiFWKWLIYtiFwcp/ZqGae+H/7dHPFTRzFcpd51OBBODK4/kWdI6Jy9nrlUoWAo
 /CqeDAMgNpw84JaeuilZlRWpbXQEvHteFEgpuYJLTJjCsG4CuRFB8fMuj8EmWMHJ
 UeP5gzJ09OlKXIO1orbwPqFAoXkoiaM5bOu2RZRt2LgCmti64LZMYb6Cs9/fR3Dw
 fx3zTOsVOc7gF26938CQTtLSAOgvAkDNXT0/Mm0D3H/ogNYTST+NhjKuF0QXXVqt
 GQSfR4mKD9pz46I5ZNOd34PlrR50Kq9dTwZGNKM7dGjhHPTQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com
 [209.85.222.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew80hu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 10:58:40 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id
 af79cd13be357-94a75bc3ba8so494839485a.0
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 02:58:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796641120; x=1797245920; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rT9IXLoTGC+n5Flvv5cQ/mLP0hg8i9tjcAIPKCHexBU=;
 b=gO+kus2+FUzOlUu27cdtTmP7/dPWq37UJ8uzbYeJKfEVrkUgXmZ/SBwQWGnRNlIu6c
 tZcqO9eEEkhTRZDT3f3k/wv8N6dinl8PDQ63eN3JfHSvhRCUKBy6HqLbemUoeFkglnru
 EW1Buc4hanfCEDJhxRxsNtMWlq2ICuL7WOwbICCI1NfgA5bnrmoIxujV0DYrF036fxYX
 K5xCW4qF6S8c0kWdHrc6uL1y5FwBdnoJJ1+Al+sZ8EBfzw6lhA8NYtXJZ7NSRnkAnzqp
 dT5pQw8N36q+5b/T5Jv2grouk4Hjz2TPquAbQA/H9UM1lbMF5JiWtYx/tGGs9yMQaSmj
 Eghw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641120; x=1797245920;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rT9IXLoTGC+n5Flvv5cQ/mLP0hg8i9tjcAIPKCHexBU=;
 b=WjMupWBDb3+GsdjpqBMJr5v9rKqyIBtn2qfAr0K5VhgZnhWN1YU0OKSKGnxxjjTphy
 ZBgC2N5nPjPNkkBuEFV03tqtisD1MGYh2W7f3tyArqakt9Dj8flqx4CARJViMSw9zRr+
 62vT/uoi+bt8lmqSrZFOfCGB0Kx9dxzEIMgjzaUSD792VIu08nnoy1CuxDASfZelbsL/
 bJ6+ohph+WdDd8m0vEAWK3HfkhtcoZfjEonJttfKwGVeozgVyha8e1s4m9p4lDHV5wOH
 uMfNz9Yd1oz+sKGhtGEMyGRm+7MCnmhqA4KFLNXcsgZKZY6cu51ba5Y9DWoO3nAAz/j1
 rmAQ==
X-Gm-Message-State: APuU4Z/dG8giJV5RpOX67wRmUi8hbMmfpsPZEhtELosED/toq4FuF1Ut
 2kJBSFcTmb+D+d028sLkH34TM7wtBBj/yPXImyyiaoy32dME2DZH/tWnA4p8cvHD+KBteakunt8
 hGoerUpXAV/oJoCeKEYLqq/9bKoC0NqaNQFf7nlnhpfCFIFiFM+48AHUFaIVH0rc=
X-Gm-Gg: AZFdTZceWXnknReLY2qQc5xC4+zQblp7asBKlBY3+st/c14QSk0fEIP39wfZ2U3RWKp
 Dko5vnbizHuhCTHBJ47qJAQU0iSyUgnnHZHqfxA07GinB5/vc9yeDpG76QMjU8Z6cvpvHkU71FP
 MysHz+6Czq3GqVzrMRs8QJmIJPEreaGqwKNWYrnWAarm2MLUIL+7UKXMnhsAqkimexLV1Sn6KQO
 m4lHPdW1I2QHv40QmDyYP7DGwX5cUjfffRNwX5W1Go8VlvDuwNX9ERt/FLz8R0mf4sCiwS2z8nY
 itDPwuA7DAfFyEth567B3Mql2rmyPjWCdSw7uAEe1qPCdEDxI+xWahpNBZz2uIe5mpBHt7Wp60N
 wIMu/EQJ45wPBiO9dYRTuRDw/6ePnLYk1N3nt4rq/yP/tFoaXcWOnFWO4Xypw0LGKhKf4QCVi0B
 WTtzM4TyMoGDb11w==
X-Received: by 2002:a05:620a:3188:b0:945:d852:1618 with SMTP id
 af79cd13be357-94a82dfacb0mr1489267685a.70.1796641119813; 
 Mon, 07 Dec 2026 02:58:39 -0800 (PST)
X-Received: by 2002:a05:620a:3188:b0:945:d852:1618 with SMTP id
 af79cd13be357-94a82dfacb0mr1489264685a.70.1796641119351; 
 Mon, 07 Dec 2026 02:58:39 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbea09a089sm536837345e9.1.2026.12.07.02.58.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 02:58:38 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH 0/6] misc: Use GLib CLAMP() macro instead of MIN(MAX()) or
 MAX(MIN())
Date: Mon,  7 Dec 2026 11:58:30 +0100
Message-ID: <20261207105836.99185-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX4sw2jpcMurjp
 fZAOlVKpu6nRdrO1d51DR78LBBhiyjC551KTy4m/OG+qaYxFbD4e+t29d/i0p+PAZyJzFmbJkx5
 3L1rO7Pmu3SreXYaZZusnjNW1acgcYooXRolqyBTwQDYAE1PvkC2r0u3s0K9dK+iKUjmd+zT8+6
 ebJTTfkhtnzw/OtXRJmQGp96AILCGs5P+sCNPIJtZ1NumOnAzNeDjrBb8h5r34BtroP453+gOT0
 6pQr31ee1l2j95JEaHVeIf5hVCRk8d434WkCG5NzHjCiklFoVlu3owhhAt8K3dw7y/+o9s+Hsed
 voSj/QCkX17gG2CQ7qIN/LCnnujN7wcLExxD4az2HVoSskYQo023MqOwNwiRqR29QcSnyRs9eyF
 ZjwlCkvYAQB0tZmGSoHBQDU7eKbRwYI2pWVLmDT9LFAi9nHdVbxOS/q6KuiyjiFNAcLUglol68d
 VsFiAeIyQzlaOdhxygA==
X-Proofpoint-ORIG-GUID: jEpK_NhV8hYVDxGS6wpa5ll9p5kVX0oi
X-Proofpoint-GUID: jEpK_NhV8hYVDxGS6wpa5ll9p5kVX0oi
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b169160 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=OhqEGM-vRUlWwL_fKhQA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX2HYUlegfWbUC
 8xyx3AuI4qbOUNZDcFvu1NZ/9299btuFt9R8x68SjapRTNV1bYXEPoFt3kgcHECcJEXkD1gaaqk
 RfkvcY0I9ie9erlSfO0inmdYuGvQu/c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I noticed some cumbersome (to my taste surely) uses of
MIN/MAX macro while reviewing clamping use [*] and thought
the GLib CLAMP equivalent is straigth-forward to figure,
thus this Coccinelle-based conversion.

[*] https://lore.kernel.org/qemu-devel/20261205150306.194227-1-fxlin0261@gmail.com/

Philippe Mathieu-Daudé (6):
  fpu: Use CLAMP() in exp_scalbn()
  linux-user/i386: Use CLAMP() in get_elf_platform()
  linux-user/aarch64: Use CLAMP() in gcs_new_stack()
  hw/intc/arm_gicv5: Use CLAMP() for LPI ID bits
  hw/pci-host/astro: Use CLAMP() for map route
  target/arm: Use CLAMP() in saturation and scalbn helpers

 linux-user/aarch64/target_prctl.h |  2 +-
 target/arm/tcg/vec_internal.h     | 14 +++++++-------
 fpu/softfloat.c                   |  2 +-
 hw/intc/arm_gicv5.c               |  2 +-
 hw/pci-host/astro.c               |  4 ++--
 linux-user/i386/elfload.c         |  2 +-
 6 files changed, 13 insertions(+), 13 deletions(-)

-- 
2.55.0


