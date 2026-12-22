Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E05F606A333
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GHBRzsgx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxe1-00039E-QR; Tue, 22 Dec 2026 06:03:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdp-0002Z2-Rs
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:02:49 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxdm-00007B-9E
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:02:49 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38acbc73b74so1057495eec.0
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937362; x=1798542162; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=q31OpDR153C5gSuEDX2evbji2uAq0yDJHKt7+XXeNtE=;
 b=GHBRzsgxt6549C3pD/X2EDK4cy4ui0syYU7pXFjHGrpW+lF4uWHnmmLWvi61tMto2L
 MmNudSuigQ/mXdPnH9OR9XHHx9qy/0lvIAw45VQjT3mzOUlf9Q2gARjqCrnYNPbcVdR1
 rla1hrHeycA9OIELFPWpT7yVJP1dP4uA0tV2N0n58QHiDNWBk+V95vyQw+ANXIsgmZb9
 0cVVjskoMjxeu21cor+22dp9+zyHBemTeb8P0V/RPcEOY80Qi/gN+r/MZFym/s3kjhXf
 ULE7kQJUxTNikV/eQyWIVqDgm5euBEGf//n1l82mRtO9MWkVOAUCROuqedMzpts8kDzI
 8avg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937362; x=1798542162;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=q31OpDR153C5gSuEDX2evbji2uAq0yDJHKt7+XXeNtE=;
 b=lEFtX60S7SR9FzctIcRfnP1YLsrtnel2avuLazKxg0ugLeQrPT+g/SDJZ6zKTh25Gw
 nBYWhVepEDp0X+R4MbuPsdXqBhcDKG3u5tmLmyJWf2xdX5lvc7AVm5gIN+iHIHrlMguy
 xbq9uClEehG/Qv9Hap9Tgb2Dzf4XICi3pXhpNZRfex/I9VZ+0SHUgj5cNH0HEGJPXr95
 C//kb7TcZHQljvIvNGeJQG2aFO6V/vyRCUePxCB8dGxrKreEfyLJ8GI18KXDrpvTE9rd
 uucSgFiPYVgGX0y9DtHj5RLpB2vGdAqCP7JEoza93HTzsyfovZE756NzLRewZsMupp6c
 EjyQ==
X-Gm-Message-State: AB4q+uE9Qq7I/dXLh2ek9NgSepCpdhvkCui/boKQdrcQIS0O6WKeCedN
 wUMBa4+ifL79r0R/YFqSNvQO3peSn4ZeT54avZrJaakvqUsVx9LvisvqtFPhkezNrm8=
X-Gm-Gg: AZFdTZeG+mpyHVmbmF5ZEaQeKYDnXWw0KFyT/Qp51Hkixra7zDDkSNPr9J5he2pDWub
 MV9vn4EshyOJYF3688Je+VPOQo1Sk98LWe1AJc+yFtioquud/6/gia1OniCwRwIG4Uh5nTmPanN
 Rho7wijVJqGHRB6YHx+CpVuV/FIuZGKhc/fJODqWuieX3NqI92jdkLd+v+eNAlLjQI4err/AHFC
 HVzsb9SfQ8GWMlmHf77+dttEy7nuVNTavQ2SMfPhNhFFIzizwRUwz7ML5UN0YlJKXWsGFOeklfE
 QNpDwL1W20xOE5JcUrKD1K7TIHbTjjq109A8TKL+JsKPyVejytwUmwF2F0ArRHN1G2m7mAqiptj
 KOQZmS9dJdKSP/MRnCP8cdFCypAjfTd1EvwZ8ANNNxT3C8WeDbTPee8LNmTuYq8xJLMzjIbGDu5
 uNFPWJzh5FFMAaqOnHSDTa2oGEd9v3wpYx/77xOZW18cChQ1H+zgxAQeu+99xu/AGHLvMs5Rsf+
 H8zlZuWfT0sYxuy1HcWMxngtqaRd8x3FWzJJtkXLIwg7M2X2W+AUNpAjRgvRAg3kMcLD+WInm7o
 TcBqjZ/ej9PQlD0WevKBI7op1pzvt8Em0hm/byYPrjFqpgiKpP0fT/c=
X-Received: by 2002:a05:693c:87d9:10b0:386:b4f1:dab0 with SMTP id
 5a478bee46e88-38ad483713fmr2951379eec.1.1797937361924; 
 Tue, 22 Dec 2026 03:02:41 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.02.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:02:41 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 15/52] target/xtensa: Use bp argument in
 xtensa_debug_check_breakpoint
Date: Tue, 22 Dec 2026 22:00:58 +1100
Message-ID: <20261222110135.3769238-16-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1331.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Use the ID of the breakpoint instead of a loop over all.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/xtensa/dbg_helper.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/target/xtensa/dbg_helper.c b/target/xtensa/dbg_helper.c
index 557a7852c8..b08bd03435 100644
--- a/target/xtensa/dbg_helper.c
+++ b/target/xtensa/dbg_helper.c
@@ -67,18 +67,11 @@ void HELPER(wsr_ibreaka)(CPUXtensaState *env, uint32_t i, uint32_t v)
 bool xtensa_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
     CPUXtensaState *env = cpu_env(cs);
-    unsigned int i;
 
     if (xtensa_get_cintlevel(env) >= env->config->debug_level) {
         return false;
     }
-    for (i = 0; i < env->config->nibreak; ++i) {
-        if (env->sregs[IBREAKENABLE] & (1 << i) &&
-            env->sregs[IBREAKA + i] == env->pc) {
-            return true;
-        }
-    }
-    return false;
+    return (env->sregs[IBREAKENABLE] >> bp->id) & 1;
 }
 
 static void set_dbreak(CPUXtensaState *env, unsigned i, uint32_t dbreaka,
-- 
2.53.0


