Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734D3606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:11:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=C/JP7P2z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxfP-0006QD-RT; Tue, 22 Dec 2026 06:04:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxfA-0005bS-D4
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:04:15 -0500
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxf7-00021h-Dv
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:04:11 -0500
Received: by mail-dy1-x1331.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so1565007eec.0
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:04:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937448; x=1798542248; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Mxi5wIO92MAXA2ehzW5NgkwWYDmIAKZXA+GIXDXSGiE=;
 b=C/JP7P2zfF1eqgGc76GBTnL742U/sCukVqmz1UfcqSixOsByknvwyxIf9TI31dIOji
 7MEo2nbMOUOnkF99eD452d1A+gY9D2wT6vZ4z+LKJr9akEJ+vH8j81IqR8wtTQsq7pJS
 LvP2VXzjamyMktSUip2B2vnXvCtv6u9koodLLTaBEGLaLr5M3Zc56QnEtoX4+u+13i+E
 ap5+NSN/tgPEDrMIWygWfTl+ekxga8aiUJIkFaxDtlIuIZbdQm873SkrRVCQ9pLCLKkG
 dPhqBoS3C69/h5kNPfwah0WTJdSFT/CBqMgoUBF37Gc94ef9ua0jPnRkcpaD6szuDXsv
 WSGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937448; x=1798542248;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Mxi5wIO92MAXA2ehzW5NgkwWYDmIAKZXA+GIXDXSGiE=;
 b=wu96r02khFpi8CdE1rVxbgCAqooOGUdFcxbuBN0CLsaEoAC0OPF7unAh5TuAv/ia/k
 kok2I8A+iiUW+GI+jbbXVxfW3O1Dk5qNsBSiMSuFIgaUaD7Z04m9f+O48mDkJXzm9D6u
 wwQvj/bQFypNNjIqj5tcJ4yWQQq70AcpZkv0TnUPakSJXCgEicmSQkZoFlOhuudviEtc
 FSZoetA6fmubY34cR40MVSpoo9ypd/u28J8GNst+WS4rQLThhVr6OxM3D/01tsnkvftW
 9jfy6aH8xC4/ayHQVXTb2fgtRgCdBNDhRuahYE+1OAZOhRLY9X1pkDDUBeoahgJlYGHr
 Sszw==
X-Gm-Message-State: AB4q+uEqXKYnyZO+eF6svB+JHHvjCyWuV0iAhFhs2IzHawbLTSdAfp+X
 mOJ25ltlYr6mPMIZUPgPQvMPig2fXbAWrq0ZI1xwXiS2ERJ2+0FEp3GSyoSr8hW85Qc=
X-Gm-Gg: AZFdTZfE8hlHybdxpeLdmVZXjDJB2IQfcuzqFiuWwLUKpEGLM+WBjVecVg59axGeQZy
 XNAEWlYyI2/tbEIVVFPYCIv8D3W/+oHgQ8N06oVPzwfn/9+NDyFyzGsajyU13BaWAOaR+A2vkme
 W3AuRcIbF3S3FB88aSnMwVVph6RrQns/ohHLt3do4qJyVQoNTP86Vo56+LoELxU9kz6XnNDBAmw
 pyVehKwZZk4gR0hq3MPp7aG84qJOBotifw6c9Ytiwx6iMMdU0gpo+QzWyHxIprq9RsaQkgRcVA0
 60Zo4PofKF23NkBNVCCyK61a07VU6YP9gu7pyujMAP6WBJytmcPt22zLZoZt902LmxX5eXq9QMx
 k/D+2oRW2UOJPTutaOHPU4nKyiOlEc72DO/SV3SpLuAJvrEpe51OWh6v23Athwx9VKCz9k0jKaU
 a9HYbCe1LJyEV+waPbq3+Mh9Cd2DXeNuNMykhQkclLeURg/KYZh4H0GKyLTEIpe/mh3xTm49lFh
 OAAe8DYCykPfnUo5YodsbTVPYngl0WsQaQ+JHYmFOJ7O+PsXHkg5n+jarNhtybY0KeywbL9fQtj
 KTuzf/Z01pLA5t93xdFoCsw8tcdAGY0HElQfxUNmX9pNiGqbZJ5qyac=
X-Received: by 2002:a05:7300:fd13:b0:386:9b9c:ef1b with SMTP id
 5a478bee46e88-38b181e8086mr2844718eec.3.1797937447849; 
 Tue, 22 Dec 2026 03:04:07 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.04.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:04:07 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 37/52] target/riscv: Simplify riscv_cpu_debug_excp_handler
Date: Tue, 22 Dec 2026 22:01:20 +1100
Message-ID: <20261222110135.3769238-38-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1331;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1331.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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

We no longer need to test for BP_CPU.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/riscv/tcg/debug.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/target/riscv/tcg/debug.c b/target/riscv/tcg/debug.c
index d5d2ad90de..4f29be571a 100644
--- a/target/riscv/tcg/debug.c
+++ b/target/riscv/tcg/debug.c
@@ -1018,15 +1018,7 @@ void riscv_cpu_debug_excp_handler(CPUState *cs, CPUBreakpoint *hit)
     RISCVCPU *cpu = RISCV_CPU(cs);
     CPURISCVState *env = &cpu->env;
 
-    if (cs->watchpoint_hit) {
-        if (cs->watchpoint_hit->flags & BP_CPU) {
-            do_trigger_action(env, DBG_ACTION_BP);
-        }
-    } else {
-        if (cpu_breakpoint_test(cs, env->pc, BP_CPU)) {
-            do_trigger_action(env, DBG_ACTION_BP);
-        }
-    }
+    do_trigger_action(env, DBG_ACTION_BP);
 }
 
 bool riscv_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
-- 
2.53.0


