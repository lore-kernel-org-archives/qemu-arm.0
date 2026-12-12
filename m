Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2089C606A31D
	for <qemu-arm@archiver.kernel.org>; Sat, 12 Dec 2026 17:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xfd7LKql;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RbMNkvyP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xcQw9-0000KU-T2; Sat, 12 Dec 2026 12:31:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQw8-0000K5-Bm
 for qemu-arm@nongnu.org; Sat, 12 Dec 2026 12:31:08 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQw6-0003Nc-NV
 for qemu-arm@nongnu.org; Sat, 12 Dec 2026 12:31:08 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58cTK191005
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 17:31:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=PGQ+YNtIvsU9ydj3SvF3Z6
 0P5QP8omgX3f2ORnoVOGQ=; b=Xfd7LKqleJJ4BWrCzs8IhrjP0dMawuRxecc0Hc
 oTE2Me11dbZEGxUmTAqI567ygVlFKHj5HIeAghpLXzWZ83XWDJzQC9lh+nTNZZux
 JsWrZO2o4z7aDRn1COo1RzeBYyWbJar8Dd7AbaO1L/vvlM+SDm4SGUNnyJfIAxt2
 60TTf7FBuCd1O6k9Pl8U7MceP3MtiLX74BesJSlG3//7N1ncFP6EaENB/2F9hqJQ
 ZznOuoYx8Vq7cUT2m7FD1A2HISR6I5naGDAkanUQLn7fiig0sHkzftyTBdH32B/d
 VGyrlBfe6/aP4yr9gnDrows02/RxZRoRgFKFHzr5k7WH5bxg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrh5m4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 17:31:05 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-536778a8137so35464561cf.2
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 09:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797096664; x=1797701464; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PGQ+YNtIvsU9ydj3SvF3Z60P5QP8omgX3f2ORnoVOGQ=;
 b=RbMNkvyP6TNn/7h+iH7xrFLXGt7Yaipxvwsil2g66pp42MSnVI+tc6jwx6kCckmUW+
 qQ1/PMrE+0PXxZWoFAN5UAe+l8dIxyGpqFXhafSX5waVaaPx1N+9gKcl6XeQBhM3ajGT
 Ttv6NQ35cblRIM7SUNkGkjRYPYfbhLlux6hSOBRVatK2FYB0QErmoHGeMKHin9m8eUSw
 ujTiPmVPGCrSMAKiaug1i4Xu8uvIL+gz7tGRptfa70yw5wKagrcqjs2D3KEm+C6uZy7o
 DsNZzTCOcioqbXt1Np8VHN/XBnjI7W+R2jaAbnaW90GMi04GgGk6YXBtiEFS3Am8trX8
 qVjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797096664; x=1797701464;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=PGQ+YNtIvsU9ydj3SvF3Z60P5QP8omgX3f2ORnoVOGQ=;
 b=sgyVvQ/mZTrEUe8i7H4VwBQ8CO+WFmLSL+K24iopjHYsEW9MRHbPSW3wF+sJ35ZNIe
 Ss8yesCD0QUclaZVdt5jKS/CzM0OH7RKrlwTps8JP5H11NgbSFP20I1EBxkYk52SG4YE
 IYegxGLH53fhNlsMxX/L5NhWgU814npjzyaMnsOTLX8yaway4XzyA3T5mbczqo/UqstW
 EBG9Tzm9NHOCeEBBwlt9uj6O6ba3JQH6tpLIj0QIl0fGc3P/PI4mDikKcZ86DDuGDtqU
 V3zCxXLRYU0NeqylkQZWJqkRLXrnE+rd/KHP/6auhYAHsg8WC4iXySUCxWl3/t2A0fAn
 PJtQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF1BWe2dhZvBI4teePvhSBi6W2TwxauhgznUQOcMR/Y1a7bUrejOe8G9ZJfpHo5EM4HLXPt08s9cw==@nongnu.org
X-Gm-Message-State: APuU4Z84blHj3nxffB/n2akg7OYjim6yiEQE8c22FTk8KXhWMQgdxb3K
 EO8P/C6NBIdi6F7QLEZpHds3DSLKz6IX20yV7rSfTjSo7g36tLPFckeuiWUjuh+fmhqvySCGVnK
 BRWyzWYwBVBxRtI24jQ4AX8BlaTJQK89yeQReZ0AAv+2+gzBAZ+yINs8=
X-Gm-Gg: AZFdTZctf6XkpkKEKrdpyQ4022UyL+W6yGIFW0aLfuh9ZXAU0XXEH7CYGE3j2mCy5c5
 Ujg+LVhOYrXAstNlqtxHhq2FjqS+AcW8NpelKhJKW/Ddt7N/56T3kMW1d6lxljWvDotJ/HPuWhX
 AuvDd2tBlELZfZrhtF9yOZx1UXLV1BmX3CYgLswGcpne4yIIHi+SKpDV9KtdAWTwBfe41fhp6fT
 4SPylIhBrY3qerQGrJCfZEuSXDClCY+h7wLuplmbXG+Q2t3jqGLxplSUD3Cj/uRjuOWjAbJkLh1
 c4TWSdcLG4H4p+2iK0/e24Spsr9GK79rgcG20xcGfsTgv0x38qZV9pt1f/vaACWN3NbpletlOH9
 H9nndX4PVH9Rc0Xna/z+qfclg7ycvy46uLtU9aQfBUqDOR6ELzRuIv4B0KeMFUEXhg7gqEBRVDb
 NLB3NBCScBN7J8K3UL6c9aDMEK
X-Received: by 2002:ac8:5f13:0:b0:536:352d:65f6 with SMTP id
 d75a77b69052e-55eab5defebmr25942341cf.64.1797096664247; 
 Sat, 12 Dec 2026 09:31:04 -0800 (PST)
X-Received: by 2002:ac8:5f13:0:b0:536:352d:65f6 with SMTP id
 d75a77b69052e-55eab5defebmr25941921cf.64.1797096663716; 
 Sat, 12 Dec 2026 09:31:03 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34243cae4sm16207658f8f.36.2026.12.12.09.31.02
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 12 Dec 2026 09:31:02 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, qemu-arm@nongnu.org,
 Subbaraya Sundeep <sundeep.lkml@gmail.com>,
 Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 0/3] target/arm: Test emcraft-sf2 UART and have stable QOM
 paths
Date: Sat, 12 Dec 2026 18:30:57 +0100
Message-ID: <20261212173101.92523-1-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfXx0FMbsytcngr
 S319IeyVw9mzTn+La3MFosA9uvVSlUpkZxUJuPjNdt1NluDcTr73cHSdyQ4vzIqFT10N4G1pA73
 TBBGJ9RPQHSq4/LezJXxGuJsc4oDRp8HitmoOz3FJbEal8BsM79yhvei6dnud+ykPFcEDEC0De5
 XdEkkqXHtyNrXisBdthf6dv9NqQoUp8J+PY03EL+ZHcqgWljPPUhRBq8cFeJu+95omozP9NqPXt
 RFiQwaiJ3NCnUGI3B9plaUGiffN6rwrz9B/b32p9jdODkG1rTy3Z7HmafyRgEz/UaR7gtdOCTrU
 U3DNXqqP7wrfkPmjJcLCegmtbUuKesJtjkdTOqoW2r5gUXY0V/tCIRAByyevzPwoJF9qVSU3M4m
 Z2CXJIFbWwDS4Bf3baKNePFUM2JKznNBsw1mu7ueRzZAqQnQ9QB8zvDgnxvCYx/SljVLEwtetlu
 Q/ubj0/BMWpP8oSOjag==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1d84d9 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=-QzT-rketRjhKyCdm4IA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 1c54_OE6bUJms_2MfvrHYRglVaXkXfBn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfX9CEG6Y2dILZq
 AdKIkVjNZM1T8QyZQijrXwjfN93qlUXi8HqhawHqMcRwhx4UeCxNYOK9JoJqfnzDs6ng12selM/
 YDSqyobnTzME0QT/FtG4nlmJoA5w5xc=
X-Proofpoint-ORIG-GUID: 1c54_OE6bUJms_2MfvrHYRglVaXkXfBn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120069
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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

Since v1:
- split 2nd patch in 2 (2 distinct logical changes)

Add a trivial UART qtest in boot-serial-test.c,
assign QOM parent to orphan devices (switching
to newer create_unimplemented_devices API).

Philippe Mathieu-Daudé (3):
  tests/qtest/boot-serial-test: Add the emcraft-sf2 machine
  hw/arm/msf2: Convert to create_unimplemented_devices()
  hw/arm/msf2: Give the UARTs and the SPI flash a QOM parent

 hw/arm/msf2-soc.c              | 33 ++++++++++++++++++++-------------
 hw/arm/msf2-som.c              |  1 +
 tests/qtest/boot-serial-test.c | 12 ++++++++++++
 3 files changed, 33 insertions(+), 13 deletions(-)

-- 
2.55.0


