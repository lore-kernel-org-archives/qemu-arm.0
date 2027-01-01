Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800CA606A31F
	for <qemu-arm@archiver.kernel.org>; Fri,  1 Jan 2027 04:56:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GxnhTAtR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xjUfw-0007tL-7z; Thu, 31 Dec 2026 23:55:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xjUfs-0007sO-Tn
 for qemu-arm@nongnu.org; Thu, 31 Dec 2026 23:55:33 -0500
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xjUfr-00088a-AS
 for qemu-arm@nongnu.org; Thu, 31 Dec 2026 23:55:32 -0500
Received: by mail-dy1-x132b.google.com with SMTP id
 5a478bee46e88-38ab58f2d41so20046954eec.0
 for <qemu-arm@nongnu.org>; Thu, 31 Dec 2026 20:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1798779329; x=1799384129; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7s8VRmzT3BbEFuv1ZQ+f4CBe+vjTqC/c72uv1C9kxAk=;
 b=GxnhTAtRJmtOqXjmhYKxAru2w/nCX2jb70I6ji29fLbV87PSvMZ46ySNa841PHncgm
 PJH+AQkuUe6sQ6/Wrfvh7AzQOxl8/lG4N/XS2Vvby8CPcdv20dTg0nVBwGIXFHUwfb9q
 iYLje2Y19z1A0VnsORgtLZZPkXj39/9+nWj/LRhbiteWdTnZigR4ZgYBTUzv0sVfrKrg
 bYwj+2pRR4FuZD25MxiZFnkS1UJ23Cl+1jjrTNr1KInjhFAgyKRgNYEz0TrZxgthc52l
 XO1M3X8ROEuVFR7e2XCeU+bXUhPlQkmIiSBqyohUfQ0TakMuJewrdxPNS9OfjPEDg8Ce
 zcjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798779329; x=1799384129;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7s8VRmzT3BbEFuv1ZQ+f4CBe+vjTqC/c72uv1C9kxAk=;
 b=hwIn2FVqZS4r/hoJwrDqAWOlTq3sC7cCq/avNLPE7xAQyY4BPtlw5RRpfm2pWa1ktC
 JFVxlGjHFPanyzxs04GXv+5x5L6+y/sDjwhS/bKyYMJKS1jrJA2dYPDZjAPrnfLGP4lV
 0PZWSfIn4fiv8P/+0Cg0DhoPuhbQ++8wUi8JEeLGfoSUe9GMfDJtVoXwbzZRdKQEFFIh
 +p9uTMIUF9db+KOadQT+ySYEy8KwFmMYUng4iubfmkN3I2Mlg34OELa9bNIGQVgcEfRV
 lb0x2+TCUiSX056kVzJUijzTtNUbVHBGvyZQZXHF35R15vXkyJL2+5LDpoljuwcxw7Hf
 vh3w==
X-Gm-Message-State: AB4q+uHQLLOhtU0/6h5Q4a52eLyNTH/q/0THMmGCIfiSt1bQ+11m9QGk
 rUxoUhoKIS207GB646948xXygcHXTvbpIg0WQLLwJptfAySJqB7cdm+gQaz9kRo4ncs=
X-Gm-Gg: AZFdTZe1xG7NUFPd8DM3CJcfP965clO1aiQhyBOHvSWzZOROxm/NqtyDACLoHn0mQRH
 jmhCjRvnF2HrMB4ctDxv/gaApoKF60IMMSDuhT1A4ktnXO4F5PC0AVgqc4gQfKdJKAXlnzkacLE
 Ldu+KIFxGUBtVgV0AF9njBS13VurRl+GZ6V+wrNNz1FLYPCaOhmWlT3CVOniCm5f/PdFg02L9oN
 6J9Sh9aw+JJ/7OSe42ZomV4r29um75b7R7sZWDEeO6Ratqy9zcHTKzohGkGJ9bDgZegQ4c4GZ9G
 4Owzyp8Vaw1SDSTD8osSmaU2Mgffm8asWSEIVjA6ZLHTiqG+UfB6uVeFcY0i+ynLTAY38gBgbxj
 7lKL8p/K1MgOFWj/xICBHAZM3bTK/vTOX/T6YnKyXdLrjyytvUMjdB7byttRpav3cR2uKxanrtY
 snGYKfn3IoKKT4NPuTyHM3qEo4XcvGN4c39vkZL99UHfXpIG35//FsBdHs65/TP3KwbOSsOug6R
 TtP6//3VPS3po+6XzIJlk8D/kdPlNn9XNqChuyraLaSnmcUwok4Qu21wFqhVY7zAwlec5dsPHJ1
 XTx/Rg1rsuEULkH6OwK9xXb37WeisUft3nKLA8I4mC+pKZcKOZn3MJLeMXfZc9l6l6maOl0CnEW
 i
X-Received: by 2002:a05:7300:3b1a:b0:38d:8e2:1cae with SMTP id
 5a478bee46e88-38d08e2207fmr39824482eec.26.1798779328659; 
 Thu, 31 Dec 2026 20:55:28 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d2cc2384esm67000232eec.9.2026.12.31.20.55.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 20:55:28 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org,
	qemu-stable@nongnu.org
Subject: [PATCH] target/arm: Flush tlb in gpccr_write
Date: Fri,  1 Jan 2027 15:55:22 +1100
Message-ID: <20270101045522.958602-1-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132b;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132b.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Changes to GPCCR_EL3 affect whether any given translation
may or may not be allowed, so we need to recheck everything.

Cc: qemu-stable@nongnu.org
Fixes: ef1febe758c ("target/arm: Add RME cpregs")
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/arm/helper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/target/arm/helper.c b/target/arm/helper.c
index 5e1b867fed..44434e7d18 100644
--- a/target/arm/helper.c
+++ b/target/arm/helper.c
@@ -5207,6 +5207,7 @@ static void gpccr_write(CPUARMState *env, const ARMCPRegInfo *ri,
     }
 
     env->cp15.gpccr_el3 = (value & rw_mask) | (env->cp15.gpccr_el3 & ~rw_mask);
+    tlb_flush(env_cpu(env));
 }
 
 static void gpccr_reset(CPUARMState *env, const ARMCPRegInfo *ri)
-- 
2.53.0


