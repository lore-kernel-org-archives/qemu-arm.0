Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085C9606A31D
	for <qemu-arm@archiver.kernel.org>; Mon, 14 Dec 2026 06:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSg5HSjc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xczWM-0006OW-8h; Mon, 14 Dec 2026 01:26:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczW1-0006Iq-Oo
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 01:26:32 -0500
Received: from mail-dl1-x122d.google.com ([2607:f8b0:4864:20::122d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <q1969730106@gmail.com>)
 id 1xczW0-0000V5-1j
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 01:26:29 -0500
Received: by mail-dl1-x122d.google.com with SMTP id
 a92af1059eb24-1b5d5f9938cso1967217c88.1
 for <qemu-arm@nongnu.org>; Sun, 13 Dec 2026 22:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797229586; x=1797834386; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=xtp3fmg+D4lyG+Zv/n60n3QB83wgkmBbKzoC2JigGOE=;
 b=xSg5HSjcBmDcCcwSU5AouYgADsWV9khngO9aH2DG8BkDeQTy23FmuMaXhnJcsZEInU
 e6atQMVWxEgR8/EDhMlw9Gb6sTecx4sa977YQ6t1PdMCoIlAbQdU0TuL6+WDYSvcfFVr
 CE2F7cXK4xD3TdWC0Iq03gp3EMBRA1aiWNd96XvgS5sPv70q0/BH62OUhXu6wHzWEMZA
 Xy25bCzRnxNJBQZDJ8IFvwPUvJBVgiEIqqJt/Ymap11D/OfXQ90PslnDhbiFO4cJi0IF
 Gk/nNhFl+h6GKYB0SY0ZE0hJfCdYaEm/XWR3v5aKcaBH1UOw1vzGH8osb0m3tr0IYQ9k
 807A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797229586; x=1797834386;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=xtp3fmg+D4lyG+Zv/n60n3QB83wgkmBbKzoC2JigGOE=;
 b=khUP/2V2EDgEWDUeKsQN7Q3y6JVnSNVRZIGGwUm4u65pFvvOgNDHwYXGSMAfAEsDx9
 gIPNdcZYfDbenzs/hwCe3HWqbd8MjbN7tAq7tIP5N49qMujxAdAfHo35j6gG7x6PJP0X
 j3nhH/EHrRbzL4ZJ0cTT6+511zpqb/Jv0vdhl9KmJQ5hDmcVVfsBC0uJwii9sDZa0ddp
 WqzaoRmQ7WFfCIIm/JhJugGdVqrHThbu35IVDXYN51sXTL8+YiZFCo0SxtZVbitWthaP
 /Rjyzh9bib2GamobAHUOZdTgkPT06AiOpVuzWBXYKY9qcg5m30o1DAEfFWQqAKLFhSpk
 Bmww==
X-Gm-Message-State: AB4q+uHNpOZbEp2cOBAnARLxqvSpLS3TDsIPobUyoPdf8vH9+tT1fssx
 dS/JXyRcMc4MWtUSdAlcfbsRuQ5UmoDfYO/O2awT+KZlHo7zDNyXBRol
X-Gm-Gg: AZFdTZeCd4YUAO2fuXsArRWkV7tvZKE/lhgBIoj4UFhvzKfsr0gA9EYi2WwuVSYwQGp
 Ky4f78Zs1tbRrfqilNF6iNpyvUUmehgXyyrgkxnfffN6Pi60bGicMZWvboT6nVD5t7+fytmMgKg
 t9mXZnxCoHpL16oFpInZdpQRiaE2btPJ55avfbfPcD8mrn5sfBlS+Ll5bAWIWfpw7zaPK5URvHL
 WNHQNFIVNdRDrO07FOKzU0ZXj5ShegbXyCJzsSP7/3SuFRofVklsZiJUaO0OMtPqjWe4O6U37yj
 1TOHvkxLBrfl8MheNXQxGWE8V5oSfmjB3hcgDNdFrI6aJhQn5/GAH6iDfY3zqZALJ6j2BgHArYR
 kmEW6d5yZ/b1YOO2hjdLjyFJ8JvXv/JAvNsIk6brXkbBx6ZGj5zSd7fmYX8ZKCWf9PMA9jT0KgL
 rPgiIfpkhL0xy38LJcvLQI+ywEHOHKGOTtTg49smFoehjMeAxpyBB7bnZFdozs4DwZLSoohvTJC
 5vYp9ooAXEBhyKRJCQvSO2Jdns3cCKuzwL8sfK99CxZanXDxEpIq2Kuh9O35/ORRut1UsoadDbf
 uUC8droluHqYj69zaBw+Kz9y37MT4PjU
X-Received: by 2002:a05:7300:2386:b0:386:b5ce:4627 with SMTP id
 5a478bee46e88-389f6416dd9mr7980473eec.30.1797229585794; 
 Sun, 13 Dec 2026 22:26:25 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f7702c4asm23356403eec.22.2026.12.13.22.26.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 22:26:25 -0800 (PST)
From: Wei Zhang <q1969730106@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Richard Henderson <richard.henderson@linaro.org>
Subject: [PATCH] target/arm: Fix GCSPR_EL3 fieldoffset in gcs_reginfo
Date: Mon, 14 Dec 2026 06:26:22 +0000
Message-ID: <20261214062622.5172-1-q1969730106@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::122d;
 envelope-from=q1969730106@gmail.com; helo=mail-dl1-x122d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_INVALID,DKIM_SIGNED,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GCSPR_EL3 entry in gcs_reginfo[] sets .fieldoffset to
cp15.gcspr_el[2] instead of cp15.gcspr_el[3].

Because a64_translate_init() maps cpu_gcspr[3] to cp15.gcspr_el[3],
writing GCSPR_EL3 overwrites GCSPR_EL2 while leaving cpu_gcspr[3] at 0,
causing EL3 GCS instructions such as GCSPUSHM/GCSPOPM to fault at
0xfffffffffffffff8.

Point GCSPR_EL3 at cp15.gcspr_el[3].

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5172
Signed-off-by: Wei Zhang <q1969730106@gmail.com>
---
 target/arm/cpregs-gcs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/target/arm/cpregs-gcs.c b/target/arm/cpregs-gcs.c
index 9c9ae9c..ccf7c7c 100644
--- a/target/arm/cpregs-gcs.c
+++ b/target/arm/cpregs-gcs.c
@@ -121,7 +121,7 @@ static const ARMCPRegInfo gcs_reginfo[] = {
       .opc0 = 3, .opc1 = 6, .crn = 2, .crm = 5, .opc2 = 1,
       .access = PL3_RW, .fgt = FGT_GCSPR_EL3,
       .writefn = gcspr_write,
-      .fieldoffset = offsetof(CPUARMState, cp15.gcspr_el[2]) },
+      .fieldoffset = offsetof(CPUARMState, cp15.gcspr_el[3]) },
 
     { .name = "GCSPUSHM", .state = ARM_CP_STATE_AA64,
       .opc0 = 1, .opc1 = 3, .crn = 7, .crm = 7, .opc2 = 0,
-- 
2.43.0



