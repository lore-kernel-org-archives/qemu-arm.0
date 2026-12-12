Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87783606A334
	for <qemu-arm@archiver.kernel.org>; Sat, 12 Dec 2026 17:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bRhjbGfr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZKoKIxYk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xcQwI-0000Nf-HS; Sat, 12 Dec 2026 12:31:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQwG-0000Le-2T
 for qemu-arm@nongnu.org; Sat, 12 Dec 2026 12:31:16 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcQwD-00057v-Vq
 for qemu-arm@nongnu.org; Sat, 12 Dec 2026 12:31:15 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC58Vdn190568
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 17:31:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6WvOLbA/cTD2/8SEiQnp/aMXpv68qHrp4GswW1m928Q=; b=bRhjbGfrNGNFBn+1
 1EXsW89wLJLGiitXkZb1uQ02/I5fhbWdjGCPyg1cbbvHt5zhrT3wGnChE/1eTFCd
 /K9E3JeRNo1fwTzZkurKQWKWGyr4KmSQz06TD/+tz2Xy+Sut1kuOPDgp7CounJm0
 YzdZQER3Fwg2xLhKU7A0RTrB/9x+0pgzQaDCU1nNABk1Of5JdmlxRwA6Jd2ROE3x
 ihSqxz5G+ssxJIYNkRNUQTEonDvX5MdNOGlIMl0aRkPw7d72k5d9ZI0m5mZC0s1/
 A47HfUzGGSjvuM4yP6/10lWaXdscnlwqu0ntcLJa0DSX3XKJQKlKkYAKUSat+HNZ
 CzuRIw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com
 [209.85.217.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfrh5mb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 17:31:12 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id
 ada2fe7eead31-7d2e7fa9fbbso1237762137.0
 for <qemu-arm@nongnu.org>; Sat, 12 Dec 2026 09:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797096672; x=1797701472; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=6WvOLbA/cTD2/8SEiQnp/aMXpv68qHrp4GswW1m928Q=;
 b=ZKoKIxYk7SbBiT+A5wcdmdLA3V41XG91FiwxVJ3NnG8y+CK7rXybsLI3CpGJxz0uSE
 mxOnpvf28iaA2gyNzw2z+e9fGMgt+DS9hFd0+/KhNPwxdsEzgL940GHf6RO+5gb47Mlm
 Ra5l2E3M2gvp9YPzocw7nzbRQJgdFhYhcPsD5FLIy/FRMofAhNdbq5St5LBJscSpfFe5
 yDo7EwlpYMOYaBnB/2MDvrDxDx9E/83TRtBWJhSPpPCRG+Xc61Z5v5pMrOKFst2JRPy1
 2QfaU4iGbdxBEBYhexqEpHPW9r7ZOr2GO0BodedbNFNTAbwAOxVbvGD+hChcWwtR9Cx1
 OCpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797096672; x=1797701472;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6WvOLbA/cTD2/8SEiQnp/aMXpv68qHrp4GswW1m928Q=;
 b=lWdb5X6/IF5RmIzi9sQGWe+lXYxuWRI+y4rw09Lf3epR1KCD1vGlKZAUhF2NQbW18Y
 HAgwxGxNxZ+xpxRd54Kck41Zza2d7n6UdMSO9Leq4MXe6OiX4Ufdu81jPPRQtpoyce4G
 qN0SFpybY8fwgtqb/1Bg3pddbN9yFvKgMhpG/2agf8+L8iKGwjFSGwvx8MmSZFBFRktw
 4xZ807A8uiMGuykmq2QkZwuycoO3Bp01yXeZyg/u2KsjrQoqBXuROE+KFIVkw1DHq7Bm
 48ZX8RJDmoqZ7tWQ413ldTDPxeWRuavYy7A5bl1BgGenHMzQBzab4Sf//M86vuP24paS
 HTZA==
X-Forwarded-Encrypted: i=1;
 AL+hErEvyPhSJH7aPf5Vuplp6KOE07WLms5p9nNdHcrfo4lz9fRTa9V95rdTf+Zjh4VcfCwHtuJRioXYiQ==@nongnu.org
X-Gm-Message-State: AB4q+uFIIVT/U6LQUX07iK6dPHYRM2qz/XQixG02+Dj6CzIznK9EJnn2
 kP1u7Z5psqf9qEDz/FanIsTIvT9ydJk7ticUu0yop6zQsqKqE/Fg7hNeF/wXVzC9U0i0vXapcv5
 v4RtQyr8c/y5yedIelUrKWr13j8Mf8DaAPvIjSZbd4JQNDJ2fGNYvxKg=
X-Gm-Gg: AZFdTZcCqG49lvqS/atq9M+s+1n4eEMFnvxRAZ1ORIpbrgBzzEsLAuiwnoTd49P2prs
 zkqYX89QeorJ30cOpho5ExJGMHZ33gGiVgzhqBk65+Mq4i9iTvPykIzSpiERMjeT5j5GF1LiJBT
 RHL2w4MYxwBnmEyVrEuTL3mMD5OgJziqTtiaEg1BxXJT24YmvqgNCA7lr99ezdkyoWZXQ4JpR0n
 S3XJQqM91ztYpGHlllizEWQfODyF+u0I4bPyr7qIV3gUuPlU7zqEma52DsScgFe8/6gVeWfvZt7
 iFuaij8nwrpwvJOYm1RzPmZ6wHjaYUNuK7H6KHiHqs5PuVDNwb71XheNmeZp7uespfliEHwDe1q
 Wk2ejOR6p6tKqhw0X5gRtUyHAKkFLOXz9vUwJScNZpSGt3Ge1pa8clDRRvA2cu1pyG8FxFJ2gzK
 +ZKMvEBTIxFGt/4RLZRlnblwej
X-Received: by 2002:a05:6102:512b:b0:7db:278e:4faf with SMTP id
 ada2fe7eead31-7db872728f2mr1473932137.17.1797096672236; 
 Sat, 12 Dec 2026 09:31:12 -0800 (PST)
X-Received: by 2002:a05:6102:512b:b0:7db:278e:4faf with SMTP id
 ada2fe7eead31-7db872728f2mr1473918137.17.1797096671770; 
 Sat, 12 Dec 2026 09:31:11 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34253313bsm12267422f8f.40.2026.12.12.09.31.09
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 12 Dec 2026 09:31:10 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Fabiano Rosas <farosas@suse.de>, qemu-arm@nongnu.org,
 Subbaraya Sundeep <sundeep.lkml@gmail.com>,
 Laurent Vivier <lvivier@redhat.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v2 1/3] tests/qtest/boot-serial-test: Add the emcraft-sf2
 machine
Date: Sat, 12 Dec 2026 18:30:58 +0100
Message-ID: <20261212173101.92523-2-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261212173101.92523-1-philmd@oss.qualcomm.com>
References: <20261212173101.92523-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfX0zujI52QOuKD
 S/g9UN9qZZckDlINTAqCGcqK2MeMPQef32ynnm6KOwMMjg/uT72B0pviic++dIj/54dCCIxkM06
 lXv6BJePF+cMwibF8Mx/zOZqMGffuvGKuVSHaZIiJprPuK05/B50wUbFFiJzRvoVbm2M5iND82M
 10BYBhpNBpbDPWzibRjbTbljJXAaUP5aMKIj/QNxYsy2Jj/dF8grtAONVv98j+2Hojzmax7u3qR
 cYesYSGarQX0mzIMhDAKeqlScd/SHXwAkTipIFJlq50TIq4pHVOElykfuKW8CYr4IOmTDXsJwxa
 ExYM+ZC7Az5i/YlzdvCcI8PytQPQj/U3A2KOpktdEJBaKleCvQBRG4nK188CFy1456D47CwJGKg
 wRXY9nmuDFZQ5mY3ZnWMNFZYNKVNWCEemw+ZYjg79QkAJgvC2UxJgABHiBGPm7uThgDbBcPQQt7
 N8wgjOrGc8GFIHGYIAA==
X-Authority-Analysis: v=2.4 cv=AMzCycPh c=1 sm=1 tr=0 ts=6b1d84e0 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=ECysInaTsFEu-wnJyMkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: 8MZ-YBAq0jilYw-92oiTSYAdVabe95-p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2OSBTYWx0ZWRfXzpaXAwwqEphO
 wG52ZwDLKK0xOEIF3N6xUic7lRk+H/F9jf3fdW8S0LaxCAlMkJQsyGmV9zyJnek0Fo/rDAFlG+h
 pFnpND+/XnevrDN3odMgu9lnBA5D6VY=
X-Proofpoint-ORIG-GUID: 8MZ-YBAq0jilYw-92oiTSYAdVabe95-p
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Boot a minimal Cortex-M image that writes 'T' to UART0.

AI-used-for: tests
Signed-off-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
---
 tests/qtest/boot-serial-test.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/tests/qtest/boot-serial-test.c b/tests/qtest/boot-serial-test.c
index f87de9650cc8..a81c131e7c53 100644
--- a/tests/qtest/boot-serial-test.c
+++ b/tests/qtest/boot-serial-test.c
@@ -107,6 +107,17 @@ static const uint8_t kernel_nrf51[] = {
     0x1c, 0x25, 0x00, 0x40                  /* 0x4000251c = UART TXD */
 };
 
+static const uint8_t kernel_sf2[] = {
+    0x00, 0x00, 0x01, 0x20,                 /* Stack top address */
+    0x09, 0x00, 0x00, 0x00,                 /* Reset handler address */
+    0x02, 0x48,                             /* ldr  r0, [pc, #8] Get UART0 */
+    0x54, 0x21,                             /* movs r1, #'T' */
+    0x01, 0x70,                             /* strb r1, [r0] */
+    0xfe, 0xe7,                             /* b . */
+    0x00, 0xbf, 0x00, 0xbf,                 /* nop; nop (literal alignment) */
+    0x00, 0x00, 0x00, 0x40                  /* UART0 */
+};
+
 static const uint8_t kernel_stm32vldiscovery[] = {
     0x00, 0x00, 0x00, 0x00,                 /* Stack top address */
     0x1d, 0x00, 0x00, 0x00,                 /* Reset handler address */
@@ -199,6 +210,7 @@ static const testdef_t tests[] = {
     { "aarch64", "virt", "-cpu max", "TT", sizeof(kernel_aarch64),
       kernel_aarch64 },
     { "arm", "microbit", "", "T", sizeof(kernel_nrf51), kernel_nrf51 },
+    { "arm", "emcraft-sf2", "", "T", sizeof(kernel_sf2), kernel_sf2 },
     { "arm", "stm32vldiscovery", "", "T",
       sizeof(kernel_stm32vldiscovery), kernel_stm32vldiscovery },
     { "hexagon", "virt", "", "TT", sizeof(bios_hexagon), NULL,
-- 
2.55.0


