Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C2C606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=CVIRTQvR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaavJ-0000nl-A5; Mon, 07 Dec 2026 10:46:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauz-0000gc-EG
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:21 -0500
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaux-0000bj-Le
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:21 -0500
Received: by mail-ej1-x62a.google.com with SMTP id
 a640c23a62f3a-c54f99933e8so284412366b.0
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 07:46:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658378; x=1797263178; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RpchVY5NF/8NqBZPF8AS+k5Kj6/JdJLAjpiS4B/YrdU=;
 b=CVIRTQvRNTxZk0w/wP82Hq34zRpTBdPshfJvPEeF+K3Gp8wdbg8W2c33azMCDCZFUi
 nSRtCEIKGqGI1fPGs650toB+JgQL4MJXFBvxZ8+XAYlY+1IcE88N0WmmUxRHLbTzITD7
 djfLpjVnpdwQf6DOF9rt5GoAnZwEEpwf+KFIo80CB/32vBRIwJ0O4xgpxLfdEj7MTXwB
 9mPKlY4Czx5yNTN+N6VY7GuydIjZjgSAoTmxRqIb4gj3QUyuI8QCHL6AlH+Tu766iN2q
 lUIRq5+mVqZ/IRsvsixZiFioZykHFvyuV+WI/cwe2OhDgz1IipZS5+xRUjQplnRs9yIj
 MkGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658378; x=1797263178;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RpchVY5NF/8NqBZPF8AS+k5Kj6/JdJLAjpiS4B/YrdU=;
 b=TnG8/wlDSUM8f7AHcmG4o/V6bM5d8BeSo2+kMgb/geEL49it1g2t9ppiy1TYqcrMeP
 YznRzdFHyFQT47CVd6bpnL2ss2tnKK/ncmJCgXB8bHd5eigEpa8eJ8ke07dZkK9+4C6H
 8pWsZKttnRAMpTUdo/EPN8gKGHhIQKUZ7aWZtuUVAFdUHdluBT/pcKZ/qeHj6xPnI+OY
 8F3dMNvlPAqAeZ1v0aE2+HpfSpOv1NBrqLMA3SsOEsNOAqOUjBGG6krC8muByH54T6ur
 wrD75Qj3YguHJmBkeXvMvVLfdRuOZGVEOx5mzSTxz2l7o1mZetiKYqk5zakNY+b6zuAJ
 OLwg==
X-Forwarded-Encrypted: i=1;
 AL+hErGgEOR0d1r1vro+POuFua2vb1SvbzdMuh4dwtanWRU3blO/m1cpXAlKS6CMP/GbSzx9yik+1pNJ2g==@nongnu.org
X-Gm-Message-State: APuU4Z/XZe4BFLke9qwRBI1ndwxR7AmlliVlYjCeVqD0tT0KWrpfxcdu
 3X7w1r/3B50lTWypfklxaIz43W5gGYAXxFmLv8d0yxggtVaQjYcJDG+djYwSWgXj7zo=
X-Gm-Gg: AZFdTZdsUDlMNw1wvn/jvfGhmhAunK5tSlbDxbF60s02JcnlPCf1LfO7cM+E70CZ79m
 hxHMWkc/b3yFMre1dWOBXjEE+GCcAgxogoVv3unyhNWVai+5zRnwnQuPZhmCrBb27MsHVgaNRyU
 jU696zeiTYdQ/CtzfxvFdE+EQpZG0ZdjeD86L8uyhAZPfyoWs+jbiMT1IQuOWN4DhWM4O+XwPMJ
 8jlY0Hyo9RmRzIJiGDKIp3/UEqJpaK3GneJLHvxh8hNy8liy72pMSb77c8hHOOTu+WRwBRM8ozD
 kzGTVKzyTGVZlcF/cCP30/GqAbvL9ebcVuCqA1UlBrWHc0yFW7rqNxppSt+lpM9SdGidhtxD+Do
 nCQ2qyUhiIfbPxgtATJkLjI5G3msiF49UyocwwPiXVLFInPcUAl72XA5i9I/OfFdFTHxmADLAvY
 r7Y7bfeyP+lyfA0y/QBbFIE13qurJJuZgfiGDfYT8FwUHSUwHhexiRx2C3e9NbyUZ3kW8utNDMy
 Bb9M27JAEe6aVWO/A0bk3R6nga5fOxahNR4Hdp8oRm9NhEhKXWGnzR/Ny6VsPMC7aVvDetoUC3X
 hg4DWv5vi8g+ZwHHF0dFbwPNT1qhgRtJb8NbZIoYx+X1nFM2iA5aQoz6Z408IzUFNo+EK/715nf
 VnJDnotvgvUOuwzD1MBNz4GVXrQxCN90xWoTDVIIY1naH
X-Received: by 2002:a17:906:d555:b0:c46:d493:501a with SMTP id
 a640c23a62f3a-c52621f7019mr676893066b.22.1796658377803; 
 Mon, 07 Dec 2026 07:46:17 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.17
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:17 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 09/10] target/arm: translate-a64: don't use goto tb when
 tbflags_invalid
Date: Mon,  7 Dec 2026 16:46:06 +0100
Message-ID: <20261207154607.18329-10-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x62a.google.com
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

When tbflags are invalid, avoid using goto_tb.

This is for FEAT_BTIE.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 624b12c786..b167637440 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -544,6 +544,9 @@ static inline bool use_goto_tb(DisasContext *s, uint64_t dest)
     if (s->ss_active) {
         return false;
     }
+    if (s->tbflags_invalid) {
+        return false;
+    }
     return translator_use_goto_tb(&s->base, dest);
 }
 
-- 
2.54.0 (Apple Git-157)


