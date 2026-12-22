Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AB6606A337
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rUmL2iSL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxjA-0008Ge-Qc; Tue, 22 Dec 2026 06:08:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxiv-0006k6-SM
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:08:06 -0500
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxit-00055C-Sg
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:08:05 -0500
Received: by mail-dy1-x132c.google.com with SMTP id
 5a478bee46e88-38a3a7cb097so1332370eec.0
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937682; x=1798542482; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=LjbLmVnYubIG1EgdGv9A0lywz+wte8qzqkM8r1O9Ob8=;
 b=rUmL2iSLPXncD77vEHt21LS7dPwxyEiF0nBpM64Qrj3cBMpmTmpu4avQdDGoo1Tjv/
 EeWuA20jPgB6MdKiO7+2PU+6LorrAL6FzNJQhdRNPxXIuB0BnguynzgJtCN+fLYbux0f
 XrtPXEucdbedm626RLhVPXB9tqPXYEWzuiMI7JP27rhumy1vjzJgQq6z4oY4WuXVdkFY
 3hLkx2KUJg4ARH8pXUjMbrPY7wTESAZXSEO+WyNdW2i0ZOz2qWpOzwXy6pZOPgIKmguG
 IHosHnuqUTVvf9oc+nUUBeJIr4GhkBM7X+y1Wqe3we+WRLKNs1nSzCtHYUeWfK+Jqxza
 zrjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937682; x=1798542482;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=LjbLmVnYubIG1EgdGv9A0lywz+wte8qzqkM8r1O9Ob8=;
 b=DMt7VmU9ma/urgO1jYtn6a7vHSevPGXsrBHEVq0GECx+o42gaxgF3AG4pk1n/OF9Fr
 IptyAAHJwraojNTgnuEe/NONKzrSMybY5ce0dwUHN6zPWVvEavoVFmWgebmPcMlBdLmK
 z3xVXjFJ5cjk/uSLzGaVimgsGXvHuQzR6Ex5HpSZXUf7KBiXRO3HAbsEnzonz5a+eDag
 rP80oDjPQoTbPZeh4KI+ce2EvNVsX2FXl7Kq63AXJsrq/W4SHNjNT3wnRPJSJXHlzUkq
 rwoSaFWMTDwmsnAn/tsLaAPtv5gbGAansQ4Y8MxYoYV3m9dg9u9hdEnuz7t3vEeZHZ1X
 ofCw==
X-Gm-Message-State: AB4q+uHgSCEwalM8A+GY2Oi/U4lh5BgXp+xpEVoVeh0Y30mVnWSipxhU
 KgSfFVzWKuPNLyiRQPm9klH5157x53KX7Dz6WKvBtiyrCl3yhRe3z7Xk0Qfp+pf0F2A=
X-Gm-Gg: AZFdTZcUzaESp9mgJIDMV01kweGpHy0fvpc94obJRAugDKKKU7omjmUgvQxjtMz3Qz1
 A5Pt1x6DV4jmaXQvA69aZYYVCgYB3bDYVyTtoN96wIlCPBCkWp9ZvQdHA55xF3CrA2fr8g2sinB
 5wBiH9Vb6OR5/6xwRNGOleUyQ04vk2nsbIjCfJ57qyXoEyRr/eglm4kxVMbUs98w6P1zKnogMIn
 AenK40cI+bJRGvJ0e5c+HnSnP/w4f5nVLEaYq72rrKuXv4xGPaZOSiBwogeukdlOExv5Ih4QE4M
 K/x7tF2l7xqtNF4NT3VtexDbrQ9Dybiz3E69wwWoHrpgTomym8HG85ary1/8wWV0lDoIM0G6Vn6
 j3VZc0OATcBFXcNk78Q1BlNUrQ4b8LuZIGEEM85HGbYtcghruD3hMN7ADEZqn1RipwYd8C7u/eS
 m9jVN50IDKCw0aiWXa8gJSxTnl0th5Jul5q3XPcqcr2TiFKEoQwmsFdPn9cdanv6cHZ3Bpmpne3
 iNwV8WG+0IJTEgADnPFWDJiOZWzbnmCPNrmk/uTBrx16iLVE9qogdn3Clf6LuZZ4GsVpxIXqUyy
 jP2b35jhCja2II3Khe23ukD8OijVo0UI55UO3yxg+0jBzfYXljEIfcc=
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id
 5a478bee46e88-38b2787b7edmr2254933eec.9.1797937682353; 
 Tue, 22 Dec 2026 03:08:02 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:08:02 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 51/52] system: Use tlb_flush_range_by_mmuidx in
 cpu_watchpoint_insert
Date: Tue, 22 Dec 2026 22:01:34 +1100
Message-ID: <20261222110135.3769238-52-richard.henderson@linaro.org>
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

Update to newer tlb_flush api and flush exactly what is required,
not single-page vs everything.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 system/watchpoint.c | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/system/watchpoint.c b/system/watchpoint.c
index 70a134b9cb..c7f5d127ce 100644
--- a/system/watchpoint.c
+++ b/system/watchpoint.c
@@ -29,7 +29,6 @@ CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
 {
     CPUBreakpoint *wp;
     vaddr last = addr + len - 1;
-    vaddr in_page;
 
     assert(len != 0);
     assert(last >= addr);
@@ -46,12 +45,8 @@ CPUBreakpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
 
     interval_tree_insert(&wp->itree, &cpu->watchpoints);
 
-    in_page = -(addr | TARGET_PAGE_MASK);
-    if (len <= in_page) {
-        tlb_flush_page(cpu, addr);
-    } else {
-        tlb_flush(cpu);
-    }
+    tlb_flush_range_by_mmuidx(cpu, addr, last, ALL_MMUIDX_BITS,
+                              target_long_bits());
     return wp;
 }
 
-- 
2.53.0


