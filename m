Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26583606A324
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=y8Uk278E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaauz-0000gZ-9T; Mon, 07 Dec 2026 10:46:21 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauu-0000ee-9g
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:16 -0500
Received: from mail-ej1-x62f.google.com ([2a00:1450:4864:20::62f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauq-0008TC-7l
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:15 -0500
Received: by mail-ej1-x62f.google.com with SMTP id
 a640c23a62f3a-c530a7692bcso296704566b.2
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 07:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658370; x=1797263170; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JpTX543hZ98dIWk1/CtagjBhc1N6kSrNoNONKoa6cD0=;
 b=y8Uk278Ehx+J9N6zbwyNCFxq6Ew2VmiMDEDEn2z7ZIpTr6REUjTWQ2FbY2mfnT3CBO
 V67hiP4T5tKX0k0278yP173pzyYJXOAxuDv6f25PCfZJT8cByrYztbxVGq3+4RKu5nY0
 hTCIBxtKqCDd8YRq5+/e08gsQi2TmATZQJsnq/Y6/1c8Rwl1x/WGX17dcaNwxspLskue
 C7vPQ7JesWPij+9oOojlgE1KUN43UdBGMyTVMMUrpVj3eomBzAOxQwZ0x3c70GmVUrz6
 6YkjAWusAAOJagJ9tHCJYR3ELdUHoOclhms1vK/A9EfeSIdqSp/uxXueaG5y0nYfl/4Z
 S/rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658370; x=1797263170;
 h=content-transfer-encoding:mime-version:content-type:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JpTX543hZ98dIWk1/CtagjBhc1N6kSrNoNONKoa6cD0=;
 b=fKbOM+46w3Iyx0v6+yS88HK3yJMLv/+2Blzj9KqTOeWaYB4riRuJfNX5mOFLSFin89
 HcVtYjmlCaXApZ7ZMSwkMmx6phJ4NxpBhUKEdjpMNpAI+iC/g9XYX/vFFDRhfOE5sX8d
 Re+Kpji+48KCiobIkJGkcapB/wHRxz+iky4+E+Q80NK/Qe3iaWJSyRYSzb4+O1zoxPoR
 P3cqng9VMniAr8Q+88ufQPt4Br2ZAsCazxsVZg7IXogCg0jpZ2zqKnEyV/vmyzT3y4qL
 riDy7e5TqzPyIkHyl8oBF79XjFtygKM4Oy0VzTTtKxZXK93KbBACNHwBRt9Vxi8zOBpk
 kmrg==
X-Forwarded-Encrypted: i=1;
 AL+hErFa7O26hNVtS9IlJbLYpfxcta2vGYvaTxpTLpmA6qV/PY5/Y5xzxYUrUlk4F/zO8RVrstqinPo8wg==@nongnu.org
X-Gm-Message-State: APuU4Z+aXNn50+PCz10xIoTpfCd19gKiPCkcpPT6/Lyd7HzKB/HGBwzN
 7Q+PRKRhkuGF3F+DQ5Y8+AzdSVqYbMu75ZKs1Zsw7furYCB9hRzcqJ2vR/i4igkHLjA=
X-Gm-Gg: AZFdTZfVnJ39ItnZAgWv04xFFWRnLDFd/lUYY8G1dOQX5Sy5kR8kfGOm6hCQMHPU5EC
 017qeGXex3FE/XHUf6R7zp4bivA2O2w1kSYcKIcMPNtlGvgHh7SUa8bR4zQQCTtSyeNSOMjT5tP
 EPGE/dEODEPrrlDaubKwZEwf2BHmVKStpAS77ONqYSytwHFzUZ7SOZvjwYZ1Pvl1C+O1L8HscwO
 me3arFt3BCNdfrV2uGyk9kAyP9ykRXVTCZJg9VbYO6nJR2xOe3h4rgM0B91Veh8nxvxBtuSoONZ
 KUrI17sXTsxbDokV+YuK+VWCAuLQ0cpuLcKj6gUWTqTTLu89ZGgbynlrPDL9y4sgDZZJMI4CqpE
 xV511/A2Qraph8PWkvI2reMHxqBDNXIYn0vGKDzK9NOTmhONiRrm/MKsEXugLxVV9us6FcB0XAB
 +u8pwO9doQP+md0dTLrnaBtpfvOe9FktCzAhmUKex8pwRDa3Uxcqsv3aabxd+UB6ab3b09MqjqI
 mzVTl9jRVZSrWyLmu+ibWoB2UqpGcmtPuo2IgolM3CCAC5KyiPB4bi31sF79TFzudmUlEuQECd2
 nkI98FbhVRQJFjarJ0shcZghK76Q0ogTEM9sk9qLkBBSS5+9OcWYzza8z0Y8wH01tEnXgLrplz+
 RlvJvwN5jgMM8kTsNqZZm6IY4cM+cLmiEFCk/22MuMsCJ4h0pX/+e3p2P+XzTXkeNRw==
X-Received: by 2002:a17:907:728f:b0:c55:678c:5cf0 with SMTP id
 a640c23a62f3a-c55678c5ea5mr146001666b.13.1796658369792; 
 Mon, 07 Dec 2026 07:46:09 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.08
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:09 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 00/10] Implementing FEAT_BTIE
Date: Mon,  7 Dec 2026 16:45:57 +0100
Message-ID: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::62f;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x62f.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Based-on: <20261030194318.319310-1-richard.henderson@linaro.org>

FEAT_BTIE is an Arm extension part of Future Architecture Technologies.

It has a high level overview documentation at:
https://support.arm.com/documentation/109697/2026_09/Feature-descriptions/Future-Architecture-Technologies?lang=en

And is documented more in detail in the Arm FAT system register and instruction documentation,
together with the pseudocode in the XML provided as part of the Exploration Tools.

FEAT_BTIE is a prerequisite for FEAT_S1POE2.

v2 -> v3:

- Rewrite with always fetching the state of BTI(E) at runtime.

Git repo: https://github.com/mediouni-m/qemu btie-v3

Mohamed Mediouni (10):
  target/arm: ptw: implement enhanced guarded page bit
  target/arm: cpu: handle 3-bit BTYPE
  target/arm: translate-a64: implementing btype_destination_ok for BTIE
  target/arm: helper, translate-a64: BTYPE check for BTIE
  target/arm: translate-a64: set btype on returns
  target/arm: translate-a64: set BTYPE for b/bl
  target/arm: translate-a64: set BTYPE on conditional branches
  target/arm: translate-a64: set BTYPE for an always taken B.cond
  target/arm: translate-a64: don't use goto tb when tbflags_invalid
  target/arm: cpu64: add FAT architecture

 hw/arm/virt.c                    |   1 +
 include/hw/core/cpu.h            |   4 +
 target/arm/cpu-features.h        |   5 +
 target/arm/cpu.h                 |  12 ++-
 target/arm/internals.h           |   1 +
 target/arm/ptw.c                 |  35 +++++--
 target/arm/syndrome.h            |   2 +-
 target/arm/tcg/cpu64.c           |  21 ++++
 target/arm/tcg/helper-a64-defs.h |   5 +-
 target/arm/tcg/helper-a64.c      |  77 +++++++++++++-
 target/arm/tcg/translate-a64.c   | 172 +++++++++++++++++++++++++++++--
 11 files changed, 306 insertions(+), 29 deletions(-)

-- 
2.54.0 (Apple Git-157)


