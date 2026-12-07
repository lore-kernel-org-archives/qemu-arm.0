Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE483606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 11:00:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fp9BPCO3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h/SuoYYf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaWRU-0001wU-R1; Mon, 07 Dec 2026 05:59:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWR0-0001oo-BW
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:59:14 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xaWQy-0004ug-98
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 05:59:06 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7AQ0qZ1528302
 for <qemu-arm@nongnu.org>; Mon, 7 Dec 2026 10:59:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 u1QvepBIbFcxLvIasoVUvbc3rAQfI+ejZ3CUFhlBdD8=; b=Fp9BPCO3FCv/cv7k
 148uGDiYbltV8khq/8KOpQ6M4hiEnFFaBdETOPd435toLZCZ1pwuHIj+byqz1sQ9
 1uQ90v/6F3gu8fFrbt1M3KHqQ+2iMnmV0O+IjrOaDGX6JxNC31CZNJMARt8AWsJq
 5sACfFvDlTasnHt91HRGFfHMxV07kThiyKF+uNg+Whzr631LNPVuD3PbsJw9qRrO
 rsM8+YYhO0BrxJNo00SV8dbPL+45JSglnCCpP2EBbk2yo8Jq9ht5iJXsSn86zsoI
 BaMPBpOUlaDkHOXkXYNfTMhJmls+sJu/WIYPRwY9qWly0OOPPrSXlQS4raT5H/S8
 c4HvQA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqsg67m-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 10:59:02 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94a7d3639f5so502999085a.0
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 02:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796641142; x=1797245942; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=u1QvepBIbFcxLvIasoVUvbc3rAQfI+ejZ3CUFhlBdD8=;
 b=h/SuoYYftmUY02fbNw6txgypPH1B5aius9JvkUwiYVFvx2fsAndt9TCFQ1NTbzgOsb
 qSrXm9Qkf+GjTCz/T3iD13tw/3AksNN57drNbbuxm4rw8JIn2XGZiLJqav8U2QZPUAv8
 juqZLy6WtcHh1lvpTgbZ4taq3dNK9tvDdbJhwlBplN/pshdZf5Mzzp6zKQsu1pJmIjXJ
 F9YQB2gnp5TBjRJetyXgrbsiv/XxLoU37rVpKZtPGGIM0EkTBknCl/yP5xd8ecmP3fTH
 8mWRqSnsCh222m9tmK7Zodxq5vgRR5gBqHsYYtlHIGkdNDwKc3ztNTJJ3Q7oRuwU5758
 aU6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796641142; x=1797245942;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=u1QvepBIbFcxLvIasoVUvbc3rAQfI+ejZ3CUFhlBdD8=;
 b=GudE+Aux+CLn37nbf5kpqdnOyVuPoxLPf4Ucaktv3FsJkJdasHwX0E3VHxucje9ES9
 NwBbPGOutPeiuR/perzqcxodwSc0LmrIJfgxU4jkKCcQ3VLbXB+OgJXGb6S+TmlCG9eH
 5AsO8zKEh171JaQzFGgwjN+TYT999MpKSYeLJEHLvCvqqf4LxDHephqhO+XFDakdjGmN
 ijJILqOTSZRGyLKPdUDw8MePj81Ejw9dSDDh1OKREOVxeV8X4SOBIdOXp/hDccXMuEpY
 /JCGfykVFDF3cSt1hXsrv5JFXrYXoJYmdN7OkfSP5qbEmCIiyE0UmZBgEQZ5ic0sUTbc
 Rakg==
X-Gm-Message-State: APuU4Z8Xf7SQcpcFQdaVvvDbE1I2BgiYwBGUzm75trMP18SikH3rB+UD
 TuhW0H3gs9bpugMgYoFIbDlQ7dYXQ3Bmtt8ira+fQ6jWCCE8QwzbxG4aPZQoVzjB1Vzo/J+0EyW
 MFXExxIC8Dotir4z3Z0tj9RTgY8j+yJNXZ+aD7z/jCxgCeZaJmPrqD9M=
X-Gm-Gg: AZFdTZfhUkxWC0RAzJ5cS2bdxL75r837JRJqZ0d4COybAbtusFjTTWz8qeftSDCxFGS
 jY7clrYuWhGWCYlNpN6WW928bPVkvDZv/90i94NxzyyVZxX86pGXBVT9m+KGrQ6b/7Pj/zFP/KG
 DmTM8NL+nZdZfw1c1Scts+7pecCzCenJDul7k0w0t7b0So8vY1zFIuDou01x8N/d3T3kF/WSSx0
 rgOlyjFoRwqmTc3M/Zic4enGcLqWx/754q/iG9YF4bYV8OUMSTpDr3SFr+A/OZ+lqWccaTOAzXq
 GDyDW/XELV8MYPbNvz5v9vHGQmcSW+IgI72PyxBj+tz21sSIRRSfMnV9GHp6JPDijnd/h0WEaZt
 I1Mox4ju70DyhM79f17CHmNGWzc4SdEMGGlzEvlTOQ5J+M0iZWqjfrT1xvZFiqcYUjJhucw1l+Z
 lUQx7jsFccnxycdA==
X-Received: by 2002:a05:620a:6891:b0:949:70ec:7e76 with SMTP id
 af79cd13be357-94a8269098emr1422038885a.1.1796641141817; 
 Mon, 07 Dec 2026 02:59:01 -0800 (PST)
X-Received: by 2002:a05:620a:6891:b0:949:70ec:7e76 with SMTP id
 af79cd13be357-94a8269098emr1422037285a.1.1796641141283; 
 Mon, 07 Dec 2026 02:59:01 -0800 (PST)
Received: from localhost.localdomain (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbf168fc52sm84841625e9.0.2026.12.07.02.59.00
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 02:59:00 -0800 (PST)
From: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Laurent Vivier <laurent@vivier.eu>, Helge Deller <deller@gmx.de>
Subject: [PATCH 3/6] linux-user/aarch64: Use CLAMP() in gcs_new_stack()
Date: Mon,  7 Dec 2026 11:58:33 +0100
Message-ID: <20261207105836.99185-4-philmd@oss.qualcomm.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207105836.99185-1-philmd@oss.qualcomm.com>
References: <20261207105836.99185-1-philmd@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX1GIcKulOgTD0
 rO+L2l/SrwmXqQdhmxhl0z+32ChWYAwg40xMN1GuW2wkPvz3cDS4kD64wPMj+DmtDXKEbXXYKn8
 WNzJH89UhG5R5d1Fv1/CDgT6KCo+8ho=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b169176 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=m5Ej2295qxomJeXjUYkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 6n_y0knQHdyzOt8QvUSt25cAgMzk91sa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMyBTYWx0ZWRfX1xFCTl4hiOh4
 HZoEvwY+zOdkznt2U/io/PN3tSWsgNzX6mo9/1ICi/cWYId7IBXacP9EWIjE83M6DUht40b0d7t
 4hVTwOGBuP0VQXjIx9CubnAufNM/PCs2TXDw7E0I/lbwoiFBmk9C3lJIJ9OKPWdHTpcMs2A5Hww
 k7xnI2wVZiqDWdiHKRXlqrvywj122rdS5sa5/ZssiCsQX7g3CWEXm15MzEDhel/ReS0xyepXkeq
 9IshhdW7vpG4whuD57K1N8AjnSWJPKZN8OZ8IqJGbw6671Eb4x/c24z7kuP8W/Gsf4v7Um+x/jh
 XZAmZfqZyQljZPheY+lfCB3UTTgXWqbO8rehUNEvWy98eG5pO7MIp/f1jm9SiqoggXa4WXR3ELD
 t0jp9hzrvXX/Xst1nUP4Yxq0/3u3F5X/R1tgj/I4ht99hHs7ENlIE+h0EE8iUsgXi+fu55CoPe9
 lu7jtJGjRSstUXwIoFA==
X-Proofpoint-GUID: 6n_y0knQHdyzOt8QvUSt25cAgMzk91sa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070033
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The following macro calls are exactly equivalent to GLib CLAMP()
macro when low <= high, and for no other bounds:

  - MIN(MAX(x, low), high)
  - MAX(MIN(x, high), low)

Here this is the case because TARGET_PAGE_SIZE <= 2 GiB. Prefer
CLAMP for clarity. Convert using the following coccinelle spatch
script:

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
 linux-user/aarch64/target_prctl.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/linux-user/aarch64/target_prctl.h b/linux-user/aarch64/target_prctl.h
index d91e75d60d31..448acb5e8d88 100644
--- a/linux-user/aarch64/target_prctl.h
+++ b/linux-user/aarch64/target_prctl.h
@@ -240,7 +240,7 @@ static abi_long gcs_alloc(abi_ulong hint, abi_ulong size)
 static abi_ulong gcs_new_stack(TaskState *ts)
 {
     /* Use guest_stack_size as a proxy for RLIMIT_STACK. */
-    abi_ulong size = MIN(MAX(guest_stack_size / 2, TARGET_PAGE_SIZE), 2 * GiB);
+    abi_ulong size = CLAMP(guest_stack_size / 2, TARGET_PAGE_SIZE, 2 * GiB);
     abi_ulong base = gcs_alloc(0, size);
 
     if (base == -1) {
-- 
2.55.0


