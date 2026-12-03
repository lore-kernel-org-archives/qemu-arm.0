Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34FB4606A6A0
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:39:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=vQVKTWah
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mp-0006yP-HN; Thu, 03 Dec 2026 06:15:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4k2-0004pF-NC
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:46 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jx-0002MA-6c
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:46 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-492690dd5daso10997201f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296360; x=1796901160; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hnHWaIfv5q/M2A5HNBzZTOwgxW96TGX4/fwEWpndVMs=;
 b=vQVKTWahyw8ZU3gTitlEo7FmTitAcQbokUVVOaMGXYU/Ksj4Cw2UmhrMwfg1jxnEQN
 JvL8dN7MI5kfmOSGT+f+LkQTemwSGzprVQ3oRUdxqmf8qLh/4E/H60g1dBx2w6JDKRn5
 ZTJ09G003gjN6rDLrtz68d54CitpzpODzd3RSmJcOFHgQvKguTAMOv3eab1hGVNN0OyY
 HtZiWoySSfkGpCa1t/Va/orq/Xw+EKVM3lFAOmC4ogA8afaeUbraC0gbCWs9+d72xUwo
 i/skFX2ZoD0147WHtIez/KxsSUmQEYDW+3FcR/eummoP8Ah6N++iK6VZ/mXHxb/TNzD6
 OU3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296360; x=1796901160;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hnHWaIfv5q/M2A5HNBzZTOwgxW96TGX4/fwEWpndVMs=;
 b=wPrC3sYwwS0JWGXNmO1xXeOxjGI0Lo4myl46i+uf6Ljsg0hqmDU7VHG0bBD/tmXtqg
 5BuqEhROVjg92ZLU9V+OPV9EKYXtXAVlrSUF2XyaKwmwRoMUqHzMiAr6k9fRU/X3B4eG
 ceuLmTLLuAX9L2TWewWKNLOLI1RxjoagAqerdIzyYryFXXZyEsQYXfmalDsd26TSsqka
 ML1ZHxF4lVgXEUZaQMrqk4YSPrVk4n14GTEUAyzzqrcFKtlxsehfUDIrbtnYyNXmwv4K
 cBlQiQ/0jdbZ303yLqejvNpwvmS37MNJ2aq/G6d3ivMYP1iyKXyJhpDmYt/MrUBsaXD3
 /RDg==
X-Gm-Message-State: APuU4Z8rOvRwzmwWApgVyDo25DjONCciCYfULGEmhKtQ4EhceBQX8owF
 7gIvHF1ACXRBJnC4/a7nssV0nrlcfRZ4m/pl+n5gfLBJgKah5hj0xMel32pZTc7JdJEHhNhjMfJ
 NhX6D
X-Gm-Gg: AZFdTZef5+lIM0y4A96iW4CCYlHoPV5/XOLQQ2TVb1+BPkVJynthqwHzL8odqBcRqZQ
 xNZ6Duh3FkbtQ2TdHAMaK2te9/dMbGPrTnHX5erctm0iFUbtpBCcqNT7RHkRvRX3JdhpJLjVD70
 W9q0QfV12xnxRxGnf7q4ubRU4JPFwZumq52KTJ+KhOd4TaK6ynVGkuy1VMzdsWYxikErUaUM8Vv
 P0SkDS/hCPrrO1mFK08fnfAq3eUolln2fVBlJAhwbxQYolpRasJG+P1xihLBs7hCtDOKETvLOOa
 t4S21gLSrpkGUHc/gzNRVHBaXXYUn7AQeOuOyx5G8zq+TBozkNMRf6Kyr/+RnDIqyoOFpYOV8J9
 qSRufGRxlNY3PGimJxvGKfHuzoiWbm9jQoNu9dOFx9Db43by4eVVkYckUzjoLASw4qz8gK5Eto+
 /B2JWt+JrBMg3K/ZUTJyDuZqUVDAeiiDXCRE8JhjD9gFUxI39v6x+bGkLyIl7Kkn+mxLwlCRTB8
 jqGERhe2p1vDCvIyqYF+jVBcpS8EmW8QLPynQzBTMkuqqUVMCpalZKAvIkDcOpzp/MopV8qjl1I
 6UHdLAmwgm+1zR2wQeScvVcb8MsZ+XPxsFXsiuKz+HCjMDC6sa08Ntm6lf635gVWhoaguSXvlwX
 tJmnizLwUA4F9bm23L3p/Q3oJBMMEeM4rew==
X-Received: by 2002:a05:6000:1889:b0:48d:ee35:b3fe with SMTP id
 ffacd0b85a97d-4abab5ea3b3mr101738332f8f.8.1796296359686; 
 Thu, 03 Dec 2026 03:12:39 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:38 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 77/77] hw/arm/virt: allow virtualization=on with gicv5
Date: Thu,  3 Dec 2026 11:11:18 +0000
Message-ID: <20261203111118.1380524-78-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that the GICv5 implementation supports virtualization, we can
remove the check in the virt board that prevented you from
using 'virtualization=on' with 'gic-version=x-5'.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/arm/virt.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/hw/arm/virt.c b/hw/arm/virt.c
index 0b11f7e328c..3c99a8e0641 100644
--- a/hw/arm/virt.c
+++ b/hw/arm/virt.c
@@ -3032,9 +3032,8 @@ static void machvirt_init(MachineState *machine)
         exit(1);
     }
 
-    if ((vms->virt || vms->secure) &&
-        vms->gic_version == VIRT_GIC_VERSION_5) {
-        error_report("mach-virt: GICv5 currently supports EL1 only");
+    if (vms->secure && vms->gic_version == VIRT_GIC_VERSION_5) {
+        error_report("mach-virt: GICv5 currently supports EL1 and EL2 only");
         exit(1);
     }
 
-- 
2.43.0


