Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EFE606A33A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bPAlak7a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxis-0006Se-DR; Tue, 22 Dec 2026 06:08:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxih-0005lr-EJ
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:07:53 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxif-0002bF-O7
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:07:51 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38adaf3b69aso652100eec.0
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937668; x=1798542468; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=UsIYDp08HM/usy+acoj8QSrjSUjMeL6dufeMLbCU+oI=;
 b=bPAlak7a49qExx/dBkqJTkc24YDrLitNJK353l6t0t2uiqVskuZiklD2WZqxjwa2qI
 cSZF8YYiEpMHQ5+Th99H3AX4Oz9rk89QoU6rqq7HMAUXzdaQJlcnesAvx4vx6AfHZCOe
 JQ3O+m3kLkSXHV77wDAmDc9OTaczuWH7Nf0m8xdlmHwUo5Mj9e9jB6G/Wzg9vQnWQPcZ
 oU9cLgU6tpXBpmskJiR8Tygqc+7VHyqGJ7D9f0KRfrWlMWm2lUKW55ZfWUOMDOH6ScR5
 ZOEpl4TiqFqf9ZulzgXezKD7fbhjMTkIetrnMgkfS4bZSm+8fxBAqRpFeS1YEyGSfMmy
 1hxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937668; x=1798542468;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UsIYDp08HM/usy+acoj8QSrjSUjMeL6dufeMLbCU+oI=;
 b=BHgfzC8QDKQ0zrp9WkrduLbEnf8ZHlM8gRzZ23fsBYNdDxHWD9lU1WT5Ks+3ZBAe0l
 yFrRi0cBcD245CGJ9aMlE9sS82XCmIb3bmzelBAuva/5HaG5fT4d8Eg3rIEsJJuEggZx
 QcgH7alVcZfRjbcG5PUP+v2YgVB82MwzTtCiZnfmwYV1oly9m49C7mN+EC0+YfUUIhoP
 4BlbWpP5MkzH/2zq/b82hSovQfkavK80OAe3x0anCG336a+zZ5RkoVRcDmvdd3wzGpLf
 Re6gxYDok/Q0WwSvN+8R45YeHJgPwsC6YgHZyV9CS/3x6dwykx9+rlhWNyjWKerpQnom
 YGNQ==
X-Gm-Message-State: AB4q+uG6aNnZ5gxp5YuuIP5g8TCCFPuODDeHs9hCA7vPBOEjw1JFUC+t
 V/dRQm8+dTCtakg7NvhmqG5xsdZa1L6cHbQ+3LteansB16cEFT0WNlmWQ0z4VXuUQjs=
X-Gm-Gg: AZFdTZc9JGfIP1E7wzL6PectsRyDKiZwoMCSXVgeA/so7RW3laPHLN1QXCV4xKW6LUW
 S9+CUInaihlIwkJrNWjK8uXPXaCrj79Oq7TYfCZ1PoF5rV7l6VBkxLPLlWchwUpsIpsFoiE5Wo0
 4gY5/PpAwYwLvLe0R97GWnjUxUxEnPvtHh8RXdaqCwWaMbsGcffIdMeJZ4/5CWh5cL4t35DOpCy
 lN8YpOhKFsS02/VeOE0y9nS52rxhAQIOCdhIFo0m529nNZyVkjPLFGk98YjXtWC5JSx0gigG6JW
 tYRe4p0rLxTsvY+Htu89ztS+Ek45pIJFqK32QGNfonINRIkY1ori1GtOBwH6kL4O+Rgu0PwVlcp
 tvymx6GhgfXqI+g5LUwhaBR0+QAik8k0e6g0cs+8hxryheL5JPGoxFRuYIa9XsXe3NlQY3c4YMq
 zUUdD5gu3KrbSLDIgeblXrdampReTSxYXn9Ym8P74iihGwdc1rZ53q8GHvO/2pM8VJNDytt2GTe
 Y3zsmeE/If9brVL0NH4UfMrG69Aq9njxnYkY34xmKLkzEHgyDDdGYkAAnEU0huTuegcf7A4y4k8
 mwlsF7Z17xXKOPzR2K+38S3hHoq4Dwdy8HpCNBwsvJlaNkgTMjBvgbA=
X-Received: by 2002:a05:7300:d507:b0:38a:cb9a:8a8e with SMTP id
 5a478bee46e88-38b14813eb2mr2282196eec.2.1797937668124; 
 Tue, 22 Dec 2026 03:07:48 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:47 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 47/52] accel/tcg: Move ALL_MMUIDX_BITS to hw/core/cpu.h
Date: Tue, 22 Dec 2026 22:01:30 +1100
Message-ID: <20261222110135.3769238-48-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132c;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132c.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/hw/core/cpu.h | 1 +
 accel/tcg/cputlb.c    | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index a12f1f4cdb..bd1dce2e59 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -207,6 +207,7 @@ struct CPUClass {
  * Current maximum is target/arm/.
  */
 #define NB_MMU_MODES 22
+#define ALL_MMUIDX_BITS ((1 << NB_MMU_MODES) - 1)
 typedef uint32_t MMUIdxMap;
 
 /* Use a fully associative victim tlb of 8 entries. */
diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index bbfc8c40f5..f2844aed50 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -69,8 +69,6 @@
  */
 QEMU_BUILD_BUG_ON(sizeof(vaddr) > sizeof(run_on_cpu_data));
 
-#define ALL_MMUIDX_BITS ((1 << NB_MMU_MODES) - 1)
-
 static inline size_t tlb_n_entries(CPUTLBDescFast *fast)
 {
     return (fast->mask >> CPU_TLB_ENTRY_BITS) + 1;
-- 
2.53.0


