Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00F8C606A31F
	for <qemu-arm@archiver.kernel.org>; Sun,  6 Dec 2026 11:54:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wjsota.com header.i=@wjsota.com header.a=rsa-sha256 header.s=sig1 header.b=Vq4StcqQ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaApH-0000JK-P4; Sun, 06 Dec 2026 06:54:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <root@wjsota.com>) id 1xaApG-0000JC-3k
 for qemu-arm@nongnu.org; Sun, 06 Dec 2026 06:54:42 -0500
Received: from mr-2001k-snip6-11.eps.apple.com ([2a01:b747:3000:200::6f]
 helo=outbound.mr.icloud.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <root@wjsota.com>) id 1xaApE-0000T8-8D
 for qemu-arm@nongnu.org; Sun, 06 Dec 2026 06:54:41 -0500
Received: from outbound.mr.icloud.com (unknown [127.0.0.2])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-10 (Postfix) with ESMTPS id
 99B09180015F; Sun, 06 Dec 2026 11:54:34 +0000 (UTC)
X-ICL-RepId: 01a24b34-b2c0-75c2-aabd-e605caf8f1b5
Dkim-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wjsota.com; s=sig1;
 t=1796558075; x=1828094075; bh=aas1ZFiGgcXekEEhXCXMzM0/iGi2ZX/4+hGstxJW0wo=;
 h=From:To:Subject:Date:Message-ID:MIME-Version:x-icloud-hme;
 b=Vq4StcqQiTwaRQUHr821D4ykI7arHDaVNXVcAq0FSF1z8rdXM5W8EeuC1fhNBL1dDd+oCkEQqIY6tKc+M8KfxkPrmLD5lOGu9IOv47UFNeJvsScO4kEEDwzaIiYsYaebYK0HRA2UHxdAbwwoQL/8CN3heUOMfvS+dgEyi0mwyExQryk7iQCgk/ZY/jZ2rwFSYaQfJg0lCDD5JSHMjkzXYSPeThg5EgYGL3ko3D5nXCTdIDgaGCN4gv5dnwSjQ+ZsLMDg4oOJNqFwIIQ9ssBEiIbleNJiCPAqr78tZgwhhIRxjhgXjBD6KJ9kHp8ZR/0fi/SwDRTvsI3Uri6LjvDIoQ==
mail-alias-created-date: 1720232268917
Received: from localhost.localdomain (unknown [17.156.200.36])
 by p00-icloudmta-asmtp-us-west-2a-100-percent-10 (Postfix) with ESMTPSA id
 A9A4818000AA; Sun, 06 Dec 2026 11:54:33 +0000 (UTC)
From: Solomon Tan <root@wjsota.com>
To: qemu-arm@nongnu.org
Cc: peter.maydell@linaro.org
Subject: QEMU emulating A64FX and Neoverse V1 unexpectedly executes SVE2
 FMAXP/FMINP
Date: Sun,  6 Dec 2026 19:54:29 +0800
Message-ID: <20261206115429.60615-1-root@wjsota.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: DY-fjMh_66SuxUFUpdcktdc4SPbx63Hs
X-Authority-Info-Out: v=2.4 cv=OMyyTiaB c=1 sm=1 tr=0 ts=6b154cfa
 cx=c_apl:c_pps:t_out a=9mRn2PO/+PIrVdEbaIuMPg==:117
 a=9mRn2PO/+PIrVdEbaIuMPg==:17 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=fajnDIswKVxD1YtQT70F:22 a=M9Sav1zvfn_GK7Wt-FcF:22 a=7CQSdrXTAAAA:8
 a=HFWW3F5IKu2a9MEwoMQA:9 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-GUID: DY-fjMh_66SuxUFUpdcktdc4SPbx63Hs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX3D19anbiJqxS
 S7bnVMl2d4NfHhazHU+lTIspI77hqJiXkyVZraqEcPL4/Eq5NW6eH3ck5szijWj7rp8jMeSiAia
 mVQAoA/Ce1zIS3kDT4BYTkLQXLpRhXRx1xaDm66oBLS+D8tQu/YkFgycblVxKROnYSC19ekxToj
 kyLWkuHed2SHxH20Ar5qrjP+rVEgGLfbsLPA+S7B45E4vxs0NWu6PnKAKHHNHlGkhqb/X9QxDmn
 cT1ZAnkYSb6BCTs54fI09Iwhl1bDbrfQl4t8enUqfwj6KUkXkDPHx49olQL4xIKss0zux4x1IwB
 JPX8+c3J8hljN08Wea6P2mLy0VAQEmJXgLRsHmHxmugXtsjW62H1XXY1jCRkmY=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzOCBTYWx0ZWRfX8zIxxA/xrEjE
 Zjhnohfmcn0LunAIg5o9vmreMNdw4rpQ8pylF7kAQ3ATyg0a+Rry/3NjgvDEANsOsfmTz96N6OV
 qYwjEMM7tm7rHEicISqECmgiv26UJj8=
X-JNJ: AAAAAAABSzapDLbxwcu2jkSBRUgAE06Zx8AoYRD3toEz4VN2sSAsSFrDwhDwTNvQmbcsxR
 b5D5qwRcc0QF/xECJFICEe4gZxiSLHVAyWCVfGdSX6qh0oWHR12m1rzsaB7orrPXo0U0UF
 QuBV2cyMRj9pIE0IgdFrQHsMeg8Ukqu4bEDpX09oj4NXJAckaV5Ctz6jsuZDjT/dhYfvhG
 1epLD4vct0ZGFCM47ndBcDB8mKcxKRAO+s2IVBtjVZxhG8RTe1i5fWrn3nTEAEJgmVou/g
 65rbgFJKMTDS1ck7u3bF5HWZX9db+OfuVwZc0XdbQMuKvHyt1/Fie8GH1wBmZHzXVRM/6N
 kXbFxeTgd7w1YDlXBdvmNndEANEA0VibklGR8xjV5GgW/eUKfHHraCqz4aI2jTTbopG1YL
 +Xsg6HILEBAU5emkMpdXlV3M3MM0jJxqJuyUpsPTCHnXmHbxMJTFSrWYj2tdR7IV5pxtgi
 btqJ3wKUq6YV3BNWLi7WiiNWeD36r/PFt2nf0TL4UPjivFLBHQhlST7bG/XEXhIAts6TJm
 bm2IQ5dmZFtYU0h8bJPZP9Nkt+jNYxdxkX+LvgS3W92E9XTxfY3AKLKMUGUMZ0Yt1sHQXj
 rfIoPsw2suRadXa/uFjNWTPTinY4+TNb4Enp9SNV/VYDkj024ll9+Ww/zQ3InxwQzbQ/oP
 a7HduVE5pcIFd/L69QLbljGyY54aPje/9BTPWvrB1jy/Z47ieSzF5X3PxS9uH/1HgefH0v
 bZmlgeDGreIru6VTWR19qWY9H2VU6UO51NPu8gyKf272pCL5K3emPopl0v1+o41k8Axo7V
 P+SIcezox/+a5IyCGrHm726kmZnovVD6zjezf3LHdFq/tShopBkCa/LyqgQk8hqMsSIa5Z
 WKcRQz2dyd1g40TIB0BT0Hes0E+/qus4to1bErCMEccRYsO36+ZoE+xHKFzGG/6Y5yMhL3
 dBwoq83hq5AR3F4FtONdhif9XFfSa4B4Lfd9k3RXEZd7ZdiU4/Rk84pOmIWXEGxmgui/CO
 q2u3hhbpsAjTYnK8veHCzcpivrqFbI5uyb0PED3lWAXD2p06RimrFRZdkBiCH1s6s78UW7
 8OiNeen5T5ivZjocrVFa4CWED+1twNF1zDOjCctAi38ye034II8x1gWI+Cq3zIt3nZi+ov
 qd/8tXzLv6MTDByemsu3upb/NxrXMc8ttHd5vWXj/ZhLMh577Zqqmi2DNize0IDvkrhKqk
 Sfw=
Received-SPF: pass client-ip=2a01:b747:3000:200::6f;
 envelope-from=root@wjsota.com; helo=outbound.mr.icloud.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, SPF_HELO_PASS=-0.001,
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

Is QEMU supposed to execute the SVE2 FMAXP and FMINP instructions when
emulating a CPU that has SVE but not SVE2, such as -cpu a64fx or
-cpu neoverse-v1?

On master (1774f2209b), with qemu-system-aarch64 -M virt, they execute.
FADDP, from the same group, does UNDEF.

I tested this with a small bare-metal program at EL1. It writes each
instruction word into memory, executes it, and records what happened:

```
    -cpu         encoding  instruction                   result
    a64fx        64568000  fmaxp z0.h, p0/m, z0.h, z0.h  executed
    a64fx        64578000  fminp z0.h, p0/m, z0.h, z0.h  executed
    a64fx        64508000  faddp z0.h, p0/m, z0.h, z0.h  UNDEFINED
    neoverse-v1  64568000  fmaxp z0.h, p0/m, z0.h, z0.h  executed
    neoverse-v1  64578000  fminp z0.h, p0/m, z0.h, z0.h  executed
    neoverse-v1  64508000  faddp z0.h, p0/m, z0.h, z0.h  UNDEFINED
```

    result:
      UNDEFINED  QEMU took an Undefined Instruction exception
                 (ESR_EL1.EC == 0) at the instruction
      executed   no exception was taken; the instruction ran

In the Arm ARM (DDI 0487 M.d), C8.2.202 FMAXP and C8.2.212 FMINP are
gated on (FEAT_SVE2 || FEAT_SME), the same as C8.2.158 FADDP, and
their decode is UNDEFINED otherwise:

  https://support.arm.com/documentation/ddi0487/md/-Part-C-The-AArch64-Instruction-Set/-Chapter-C8-SVE-Instruction-Descriptions/-C8-2-Alphabetical-list-of-SVE-instructions/-C8-2-202-FMAXP
  https://support.arm.com/documentation/ddi0487/md/-Part-C-The-AArch64-Instruction-Set/-Chapter-C8-SVE-Instruction-Descriptions/-C8-2-Alphabetical-list-of-SVE-instructions/-C8-2-212-FMINP

In target/arm/tcg/translate-sve.c, FMAXP and FMINP use aa64_sme_or_sve,
while FADDP, FMAXNMP and FMINNMP use aa64_sme_or_sve2. They used
aa64_sme_or_sve2 before cc80ed3524824 ("target/arm: Remove
DO_ZPZZ_AH_FP from translate-sme.c").

If this is a bug, I can send a patch for it.

Thank you
Cheers,
Solomon

