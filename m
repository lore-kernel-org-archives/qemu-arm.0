Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE0C606A334
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:36:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pw4CJzHL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4lg-00014d-53; Thu, 03 Dec 2026 06:14:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jc-00045E-IC
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:27 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jU-00011X-6A
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:20 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-491846221ffso12365529f8f.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296323; x=1796901123; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6XLB2fz4VJomuDjM6NIUNGPGdo8nk1ihbhiPtewKdok=;
 b=pw4CJzHLpd19Jrgj1TNDRf3ppvjLJPNZkEN2ZorGoGnWFNSp4oxAmpmFLqHDQiFZcJ
 pfSNHh8Adl1yA5k3RJ9mQYeAYr+KpjjFNVChAnJR8ikKbCmB1MMcfxqFCEOcySpov7jN
 ViADNclElas0i8nqGug2stOl5E7YKBjUdTqSCNAcyhXktEC55s8XYDJuqAxvkAyw/4il
 ZlWqoAlKlcZJv+LdlmtaILXj02JVEqLkGT9VLGUfKSKNrqPaIJT7v5DOmWJSDwomS6IH
 js7sRfI+DhXPZftffrxFyuGXpzrrJu4fMiMmjgXnlmDniFglKO7d1b9lhbRF5fpbUo89
 +ZaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296323; x=1796901123;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6XLB2fz4VJomuDjM6NIUNGPGdo8nk1ihbhiPtewKdok=;
 b=IM3ngvhKCduma989IZWfATqXp4z6ovKLoM1HiWOqBCH3tC/qu9dZKWioSIiB/qbnCE
 oM8oQeDkwgUiTgM9taN3uTxB1oEhN87aoggcTpKS12h8MzNyEvtDbh17qMPtY0J6CV41
 gLoZ+fb7/TIoTH9Z82SJg1966/FAZRnrsQ0Zl2bw+NXF7lf0kOduOkILLKLN+vMBcdp9
 XIjzFOaOddoOzSP2baxN9zLcHtaCbqh+qLbTIo5m51Vt3XkfslwKEE/iqJXu/KtFIQEd
 RhLLnyQlD0Dy/wcP3hieeHLsO9CefWjKcW/dJ8bOoOtq4P7J7sMwIJnosq6OLSzkPp4c
 sSgA==
X-Gm-Message-State: APuU4Z+jJdWMBSP0yLjXeP/7rjG9SEoQMdBWyh48y7COVSWmeskl5+IG
 I9ghswCnlhVr6vDhadJdIcHo7rpssGWWJ+s9ziUjXsFlX6kkwCS3JcJBHNNEHZBhDjBZZfOu40N
 NUUpp
X-Gm-Gg: AZFdTZebNX69sspRfi8X1TqoYiXOl8fm2JQVaLKLqQlJ2yZzIupLUmFxpuGCQNEj585
 Bi52BwgTnX7TqyFl3y7TfjLkZeFE+Bp3Tkl58YGF8NdHB8h5Zg5jiP2erKAO/xJlI+NO887K0fL
 vQIVvy8ifmSQC4mnnUbgMbHT50Va4ODoqzeiyiAjbCwEvz2VUQcr6NZ8HqI9IR2lnljCAWLdLqk
 R03z0F/i92CYboiUPe4Mfg+F70VeodaZYtvnr8tuhMaaYNtxEHw9FInJsWrWOair2yScyVzpG9q
 DAs0hm4AG33qPnv/OpVrbkyoHDLH1ma/69Gb+RnUfuq7A4k/esCdPpc+3fbfzM593l1NLRZRHy7
 Aop/c6Pk5gMXv1/Pv4DWEfxKBvkAWzcpxjS8zuTtf+dK9wOwtudbf1ChjVHqMll/tRchiu4nN0B
 zxNDLrP4yauEMF3IORf6e0kn6bWwSsH9kpKXZTvG277CzWh0nFKkzFDROsLiF2r3gfqZLHVydmj
 DuGJ90Io0MTahq/Yuip0lhjszrme+7kxHyg9ICg/5sN3rTVAOHLN2SX7NNCW0wqB2v9EyBcqjUb
 k7jk12H9fuTZVavWZx6CUpA/2pke98Beie6bl5X+doKQ8vr4jrgpxMRLFKpMZsSGyhkO5Uu3lK3
 Z35LT1QKT9cE6qScvs6F3XwWuuNPDpfpWow==
X-Received: by 2002:a05:6000:2c05:b0:4a9:df02:6040 with SMTP id
 ffacd0b85a97d-4abaac57bf5mr79212302f8f.3.1796296323327; 
 Thu, 03 Dec 2026 03:12:03 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:02 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 41/77] hw/intc/arm_gicv5: Correct offset for IRS_VMT_STATUSR
Date: Thu,  3 Dec 2026 11:10:42 +0000
Message-ID: <20261203111118.1380524-42-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x430.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A typo in the definition of IRS_VMT_STATUSR made its offset 0x124
instead of the correct 0x214. This was harmless for our initial
EL1-only GICv5, where the register doesn't exist, but needs to be
fixed for virtualization support.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 include/hw/intc/arm_gicv5_regs.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/hw/intc/arm_gicv5_regs.h b/include/hw/intc/arm_gicv5_regs.h
index c504d8642d7..997444a0195 100644
--- a/include/hw/intc/arm_gicv5_regs.h
+++ b/include/hw/intc/arm_gicv5_regs.h
@@ -149,7 +149,7 @@ REG32(IRS_VMT_CFGR, 0x210)
     FIELD(IRS_VMT_CFGR, VM_ID_BITS, 0, 5)
     FIELD(IRS_VMT_CFGR, STRUCTURE, 16, 1)
 
-REG32(IRS_VMT_STATUSR, 0x124)
+REG32(IRS_VMT_STATUSR, 0x214)
     FIELD(IRS_VMT_STATUSR, IDLE, 0, 1)
 
 REG64(IRS_VPE_SELR, 0x240)
-- 
2.43.0


