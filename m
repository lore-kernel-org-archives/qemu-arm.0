Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7226606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 22:27:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ssWgxoCR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYWJF-0002Zq-JV; Tue, 01 Dec 2026 17:26:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJB-0002ZC-Ei
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:26:47 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJ7-0001pY-TS
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:26:43 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso62794375e9.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 14:26:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164000; x=1796768800; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=vf/u6O/4oi4ODeeRYNIIl5waZ/9QGUk/BK0ehxkZL3E=;
 b=ssWgxoCRuOorcKjzNqWJ/J26I4OigiaEPSq6er3jZnNLEzz9cvzRLWP9W7oU6XWQno
 5tETQLIzlsTUkyzLMBw1D9Ikc10WmFHdewn4sgJKgAogrIthagHTPu2VQZDkGvwn7SaK
 8YTiE+M3DdFDPdE6XDhfCboDwYjaBOlAwQeg+rdYN8jj6sUo60V/3N4g7FRuiZ+5N9n+
 KNmPQK013ZKLReHj2dTTAIzCCPkCD2Gz2oDmS4S1Mxa5Tch5AWeQsNzN3HjL2YkCLoIQ
 f6DBBH6rns0gourw2CtMRdo5CfbrNgNuVzcUoR5nyOrDIH4c96a5Qua3Aku8HGJ8/Q9t
 OAvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164000; x=1796768800;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=vf/u6O/4oi4ODeeRYNIIl5waZ/9QGUk/BK0ehxkZL3E=;
 b=nbbExPUxBwgavVsb7FwYaO+T6AZIzvrtvhwTqyUwG1fKjUBgstaoBAeKSp1xtxwC4v
 RVEW+HsTdjgCDWO17dg3k8hWqs80vBMT6ctNHZ5ddO9U/1uh9UtWQ5zc3nQJ267xz0Mo
 VOaOCWGBJhYWodHQVvpD3IwSzIf95Ed21JQvE31Raw06iVb02oNgRubkqkJZDVvH9v4Y
 aZqZ6vrlSas3wz/I+PtEtw1O8zAU1LNRPsmxylACRgHtL48ipangjKmP9kLlIYlwTmW0
 31tEkAHz7QW95b7qo1dZDyaT9BmKx3Unvn9OU9y6BLbKiBVfrC6AKoOFpiy37ooMdOEj
 dfcw==
X-Forwarded-Encrypted: i=1;
 AL+hErEvNzunKtVmSR6k65OSrAjVOFb+oCujjHCxmY13yNA58pdJYn40LXwoCZ/+jcOErdRaHxJuuHNx2g==@nongnu.org
X-Gm-Message-State: APuU4Z9SWU3t9VBnHLfClEko0gdPBiCrgWCs2qkYaI0kGG4o0jDtxzk8
 Twq2CYYX7i7Djh6w3pffakIMoiq3qsITfJwNqw78caZYODqkceIm4oovxwKFogwvIBs=
X-Gm-Gg: AZFdTZf3ClVlYU0rB3ao1FEUBnHQl+p601K9GpdeGWvHfG8sdQ8PBPJ/kvp0LicWg7w
 G8zSusWfYwVfHJh/HvWJCfb9dhTMDPVSgy6d247TzkEJTXzbPfhWF80ibvEuxZfWa8qTgWHteCS
 mlmtJb16/aGzy/Ny8fO9fZdaanIlGEEbK2r2diZMHbjNbdjDJVq1zmk5t/1vG3DMq6N9p2F2bjL
 i8S3dvJNwVNrC36R/6PuauaDMsk3NKzD9x0a+Vxzwng1bKGERqnDSjz9qOFtgwLPmY+0Gyhleod
 WmPQTqmxEuBodC9huuuQCY77/GstqQOTMiGlIPDaCLCLOeWk8cty/1foUDHkj5EjO8SY9Jew6C1
 iJMjUs96xtQ39e+TEwioGG9uDzvuGBvbJ43yAbBgYIiOF1XNUNK59dKQx9K6OTJxnP8fh0v+phE
 PrZih6VWz6bSZ/EdEr09vb/d02Lo5R3QbHRcZ/ij4Q4cz2FnDZdEy7GKkfz8Qdmvh+0t+HDMVk2
 Rd/ZLLVlpcF7jhjqCqOqr7iVsF6cO/FqkC0o++EYHLhb+Xecqmiw1wwYvi/9GYwF39IZ59U5a+3
 oqoDkr0Viud31nSLjkRvuTg3YCUqw8YMh3tfB4Zszh336vtMmlHELQFdPiRCLP7mal8bakpehV7
 NdwEc91/vek+0Y9z2x2+ikS9oAjkJFRPMye2u5dJUnlDjFEpyPbTgIhzkxIuVJWLvlQ==
X-Received: by 2002:a05:600c:3113:b0:4bb:5f45:c97f with SMTP id
 5b1f17b1804b1-4bb88816b2bmr817335695e9.27.1796163999870; 
 Tue, 01 Dec 2026 14:26:39 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:39 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 00/11] Implementing FEAT_BTIE
Date: Tue,  1 Dec 2026 23:25:32 +0100
Message-ID: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x32c.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based-on: <20261030194318.319310-1-richard.henderson@linaro.org>

FEAT_BTIE is an Arm extension part of Future Architecture Technologies.

It has a high level overview documentation at:
https://support.arm.com/documentation/109697/2026_09/Feature-descriptions/Future-Architecture-Technologies?lang=en

And is documented more in detail in the Arm FAT system register and instruction documentation,
together with the pseudocode in the XML provided as part of the Exploration Tools.

FEAT_BTIE is a prerequisite for FEAT_S1POE2.

Git repo: https://github.com/mediouni-m/qemu btie-v2

Mohamed Mediouni (11):
  target/arm: ptw: implement enhanced guarded page bit
  target/arm: cpu: handle 3-bit BTYPE
  target/arm: translate-a64: query whether the page is an EGP
  target/arm: translate-a64: implementing btype_destination_ok for BTIE
  target/arm: translate-a64: determine BTI state ahead of time
  target/arm: translate-a64: set btype on returns
  target/arm: translate-a64: set BTYPE for b/bl
  target/arm: translate-a64: set BTYPE on conditional branches
  target/arm: translate-a64: set BTYPE for an always taken B.cond
  target/arm: translate-a64: rework BTI for BR
  target/arm: cpu64: add FAT architecture

 hw/arm/virt.c                    |   1 +
 include/hw/core/cpu.h            |   4 +
 target/arm/cpu-features.h        |   5 +
 target/arm/cpu.h                 |  12 +-
 target/arm/internals.h           |   1 +
 target/arm/ptw.c                 |  35 +++--
 target/arm/tcg/cpu64.c           |  21 +++
 target/arm/tcg/helper-a64-defs.h |   3 +-
 target/arm/tcg/helper-a64.c      |  41 +-----
 target/arm/tcg/translate-a64.c   | 216 ++++++++++++++++++++++++++++---
 target/arm/tcg/translate.h       |   2 +
 11 files changed, 274 insertions(+), 67 deletions(-)

-- 
2.54.0 (Apple Git-157)


