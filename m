Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1E9606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 12:49:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jdvWg3nl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbdYg-00012K-G7; Thu, 10 Dec 2026 07:47:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXD-0000Wj-5k
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:19 -0500
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX7-0001mg-D7
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:06 -0500
Received: by mail-ed1-x52b.google.com with SMTP id
 4fb4d7f45d1cf-6ae305e3bd9so3360149a12.0
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 04:46:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906760; x=1797511560; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HxVMozUb7r8QdzyVyg9MJqCZ/6xKG04lb00DHjo65oM=;
 b=jdvWg3nll9XjpMc+EMBIk3qv+zXgJsZ56rDYLC5oTJ7dONoZTpxQzDDs24kVMjuKHm
 uAtm9GVRxFXwYHgnMKAfxlyADbDZ36R4EHfDejfSPQbBEGbF8hz1Yiiol82aDHTiIOTj
 9wGOnGuFTVg1oM0hMDzFO1uPIBKg8Ij23m8S+MFW2w9T4GUBCwUR6KyXh1KApjz+qKPQ
 bR9Recu3Likv6cdRnrLbi5dIs4DjmEEGCMg4t/Km8TVT5xPWeTFYtpH50eYj7zoDNJ3H
 7yG1Jt/6fEgJUH7ouSfxZlwDyxcCVOgtjt+pm6KjknY6Oc6gl5LeofB3dU8M6Yi+9RDV
 gS4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906760; x=1797511560;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HxVMozUb7r8QdzyVyg9MJqCZ/6xKG04lb00DHjo65oM=;
 b=M9H9cQKsffMey7LRa+GIvqwDsfR70oZacywepclqAeQixwIfoi6x7pGzm9VFHis1a/
 0G5C2lzZ/Hj2Mt2/ArhXTDI4BLiMk/+vikhpJEVPKe++hZW+CtkuYkkN1JCqn3Prx3H+
 hM5p4Uj/hze7wd7a8REx68dCFnzEuVv+Qo3uwA/8j+c8U5yk87/AL9fh+vwQCBbVRCWp
 ngcoR2RFdZenIndvEjic2sQo/z+b8dAQijNZaj5WsFOVYuVXv8MSgcSW717QiKDmJHUn
 edvPrBrP3eExkXNukRvhS2alc6JTbe0ghf/MMvrXDaJTsolTYAS7n9ZIW4LeYFPHltpq
 U71w==
X-Gm-Message-State: AB4q+uEvFECVFrct+CF6G/M8WvuAXCopDJ31b2iJv3UANbnYEJmp0lAr
 2jOOubNgVk40cMIi8vKczsM5qtzKfKS6FXgUkLYG34DphlnX5Ot6+8dJbS/SajnSZsW9G5zrUFw
 ROZMxJ+I=
X-Gm-Gg: AZFdTZei8auR188uwjzfPsOixBSwAbCUe+fViwlGh/s2GrBZ8flcvZciL6JTijzCkTz
 PKnz0YcP1LOw2lBrPOZJDdY7dfXOGewK8TL1iUZ/VcYvS8usqvek1O0vmtQcsCkXrMif4a0Jhf3
 YSL9L8wF42J0RKGVZ7X3QCDQXA3If35TW/rPpRCDlsunZEELZNRx1GpgCrVFWGF0AbIWVtF/ncO
 3cOS8Pt9Ruqm923YJoajvzub1tdZGhxkuBsHh0xa8IlHNGAqzRgktWOFRnrcMXfj5r8K4iKqxGH
 tGXhz2w4aSOk23lp7VTqLyRhzAOwezP4QqoWPU9+640JKW7xK9jtli1QNHiHy9Ll1WwuiYzsdB8
 837VIpt6sNNWDYn3GMias47yDE5c/KtPSqt4qUKRzFD+lzNCr2jt70tS5R8q9joi7Q1AqI9Hp0o
 Lwqa9sl50F2r7kltlX/la30xWBg5bt5plNqRyJsSXCVvWGwTGpXWGCJhcXtgpUFLMhcIhuVq6LN
 eeS49qARyPEVNaKmlytIb9FJKGSzBuX5vCzCoFehNzmyLl5nC5mLiZrKWZRQf6rzXyrEiD2vf+/
 l1KL0GRqzkqd5J07K0YI/C66tLAp+C5KoX0jrWSKHY+PD+J4x2u2BuG9E85biCqV228qMAs5qla
 kS+thREBE1QaqHyknmCPSWi6mPdcpHFlqEm3G9SxaNeAb
X-Received: by 2002:a05:6402:c9e3:b0:6bc:a8dc:54f2 with SMTP id
 4fb4d7f45d1cf-6be65e2f9cemr3994742a12.31.1796906759721; 
 Thu, 10 Dec 2026 04:45:59 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.59
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:59 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 09/10] target/arm: cpu-v7m: expose PACBTI on Cortex-M85
Date: Thu, 10 Dec 2026 13:45:44 +0100
Message-ID: <20261210124545.79727-10-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52b;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x52b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/cpu-v7m.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/target/arm/tcg/cpu-v7m.c b/target/arm/tcg/cpu-v7m.c
index 3da2a2a5f7..c00db3d663 100644
--- a/target/arm/tcg/cpu-v7m.c
+++ b/target/arm/tcg/cpu-v7m.c
@@ -269,14 +269,7 @@ static void cortex_m85_initfn(Object *obj)
     SET_IDREG(isar, ID_ISAR2, 0x20232232);
     SET_IDREG(isar, ID_ISAR3, 0x01111131);
     SET_IDREG(isar, ID_ISAR4, 0x01310132);
-    /*
-     * Real Cortex-M85 CPUs can be configured with or without PACBTI.
-     * If PACBTI is present then ID_ISAR5[23:20] read as 0b0100,
-     * indicating that QARMA3 is used. QEMU does not yet implement
-     * PACBTI emulation for M-profile, so we report as a "no-PACBTI"
-     * CPU for now.
-     */
-    SET_IDREG(isar, ID_ISAR5, 0x00000000);
+    SET_IDREG(isar, ID_ISAR5, 0x00400000);
     SET_IDREG(isar, ID_ISAR6, 0x00000000);
     SET_IDREG(isar, CLIDR, 0x00000000); /* caches not implemented */
     cpu->ctr = 0x8303c003;
-- 
2.54.0 (Apple Git-157)


