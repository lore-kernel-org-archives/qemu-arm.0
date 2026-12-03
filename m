Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E92C606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:11:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HjCHWnAN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4iy-0003d5-1x; Thu, 03 Dec 2026 06:11:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0003Xx-Ib
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:31 -0500
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ii-0007cX-HK
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:26 -0500
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-492f0a1b685so10296092f8f.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296283; x=1796901083; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K/G2ONmD3Y570mIhAlX3X2UVBRKi+6d4yPHVoF5QTc0=;
 b=HjCHWnANoCkAQSVTRdJ2CWGHI6l8UWiqwFJThGEA6eBnPV6BWH8pdOVsloH6/gNRfT
 0oEqqqU3rfZYwgX6JpGr8gyu3fasgJhVPsr4xvSVmYjTPmb5zXCtfd53fyYfgpkLysd1
 noREiuCEhICr5DcyBazQNqBPhpu7zkBMTSLDEHZaqpPj1WihoHBCRknE0EZ00aAoxrLj
 ebtwKiti15vHvBWlTsSykbuEv1UQE+OIiTC9Ct9osicR024e0nE6dO4MeDaRxvb8O2I/
 tmc2jaUfmzWAT3wTChOFLlsts67/bbPCiGs09ZAAtMrT4axzgD71G3DMF8486JIXfEUO
 piSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296283; x=1796901083;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K/G2ONmD3Y570mIhAlX3X2UVBRKi+6d4yPHVoF5QTc0=;
 b=us3yDry1bU3yDA3idlrd9Ng4znSOpfI2d9dh7ubo8p8Xu7nLYoJJ0qdclhZxu/rLcp
 QkA2BRPOs+E0WdmCUCR2BfUdld7mFLbLeLtz79/ict1951kYQ5G0yqugPbUM5RovTLfR
 ir1wpoxIj9agRrZN9k0Lxh/dZ0Wy/0LL8V+AX/3CrPyBoDyIwgGTPGdsliw02cCgHbuW
 PsRT9j0PUlzCTxszuvbzI9ITzIkG5JMhJl1W3Yr1K6C0Q6n9clJaLoeT9C/e3pQbsLuV
 WNlCsaNA3Utv/Nq3vomxQo0zO81Jjip2jdq2gNmdm7HZ8VSIjpcX5sVVl+s7CKxFd6pm
 R6qQ==
X-Gm-Message-State: APuU4Z++LGtWnlYyrYGujDjYSRC0PA+JL1rUXssLeanRogczLAiqlzH5
 wkUJR1RAfeDIRRAG5VqjSGl+S9xXmx71qD1ViBQ+7O9RvwA+uC70x8269lCkVgG0ITdSBOrsSyE
 EghM3
X-Gm-Gg: AZFdTZcFAhXQh35CkiDFhdrmI3v4d7+ao9UT+eRM4VG332oq5giiqZeb4n/Ia+xx0nL
 6wvM4JHK+q/HIpaRAbr2wh7ckWGA5IDs1G7+Y7eiS3RqIMYyIKh5hGXBCJJpxXXLlJVn8UsR/8Y
 VIyMHjKASIikKsyr74Xh/hQXaoBujz0i7Gw0eqHmluBg+YyoJgloBTQFqQXBcg3tArgjlMsTaWT
 qBh1Bp4hPXpbgxvMf6SupAFdDWPFR05zjvzRmUQO9QYUXl7ye0bHZ8OWRj4LApiL9t2NLwj2qVs
 9qeSOcs63h30XnOinL/ZNHvRun8ZLl7NX/Gjwa0pGYe/yL8gVgXNtGyRS87u5nuEzsa+ArgQNfw
 kC2yp3MQFvksv+rtzIcVMFtGv54PE1DdDiMSEpvDgc5F/pn4CSdRIzRamGWqBORoYyDUPq/OQkv
 cOz/1wgv8zkXnOU7epCaKgy8SC01Z12yXO+CM0NSNFll1+7hOFuwHT4NQQrg3CWrBoER6PzkMaj
 5MZYUai1Svf4ye8XWyZb6KrAiIvlStPN+fhpqaUXB/ygmjK9wlizGGSbnZuBRFQiBmfVKIYPRVq
 CHQNVsnvLWtitnetA1Ai0z3UWtuMxAB6dRSWYmg6lAOxdBzqpGuaSz4azXUTgPVsyuJM0dCgqXC
 X+T97Eh/HgRVs29+OevzX5qERRcydEyJF416YYFs8mFu6FnyCWD7MjBkA
X-Received: by 2002:a5d:4dcc:0:b0:493:d5f0:4e68 with SMTP id
 ffacd0b85a97d-4abb45c819bmr66084902f8f.36.1796296282730; 
 Thu, 03 Dec 2026 03:11:22 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:22 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 03/77] hw/intc/arm_gicv5: Fix various errors in register
 definitions
Date: Thu,  3 Dec 2026 11:10:04 +0000
Message-ID: <20261203111118.1380524-4-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 UPPERCASE_50_75=0.008 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The register definitions for the GIC IRS have some mistakes.  Luckily
these are all in definitions for registers we don't currently
implement, so the errors are currently harmless.  Correct them now,
before we try to make use of them.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 28ef3e71e3f..bbe141da1a3 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -198,7 +198,7 @@ REG64(IRS_VPE_DBR, 0x248)
     FIELD(IRS_VPE_DBR, REQ_DB, 62, 1)
     FIELD(IRS_VPE_DBR, DBV, 63, 1)
 
-REG32(IRS_VPE_HPPIR, 0x250)
+REG64(IRS_VPE_HPPIR, 0x250)
     FIELD(IRS_VPE_HPPIR, ID, 0, 24)
     FIELD(IRS_VPE_HPPIR, TYPE, 29, 3)
     FIELD(IRS_VPE_HPPIR, HPPIV, 32, 1)
@@ -260,7 +260,7 @@ REG32(IRS_MEC_IDR, 0x340)
     FIELD(IRS_MEC_IDR, MECIDSIZE, 0, 4)
 
 REG32(IRS_MEC_MECID_R, 0x344)
-    FIELD(IRS_MEC_MICID_R, MECID, 0, 16)
+    FIELD(IRS_MEC_MECID_R, MECID, 0, 16)
 
 REG32(IRS_MPAM_IDR, 0x380)
     FIELD(IRS_MPAM_IDR, PARTID_MAX, 0, 16)
@@ -268,10 +268,10 @@ REG32(IRS_MPAM_IDR, 0x380)
     FIELD(IRS_MPAM_IDR, HAS_MPAM_SP, 24, 1)
 
 REG32(IRS_MPAM_PARTID_R, 0x384)
-    FIELD(IRS_MPAM_IDR, PARTID, 0, 16)
-    FIELD(IRS_MPAM_IDR, PMG, 16, 8)
-    FIELD(IRS_MPAM_IDR, MPAM_SP, 24, 2)
-    FIELD(IRS_MPAM_IDR, IDLE, 31, 1)
+    FIELD(IRS_MPAM_PARTID, PARTID, 0, 16)
+    FIELD(IRS_MPAM_PARTID, PMG, 16, 8)
+    FIELD(IRS_MPAM_PARTID, MPAM_SP, 24, 2)
+    FIELD(IRS_MPAM_PARTID, IDLE, 31, 1)
 
 REG64(IRS_SWERR_STATUSR, 0x3c0)
     FIELD(IRS_SWERR_STATUSR, V, 0, 1)
@@ -288,7 +288,7 @@ REG64(IRS_SWERR_SYNDROMER0, 0x3c8)
     FIELD(IRS_SWERR_SYNDROMER0, VIRTUAL, 63, 1)
 
 REG64(IRS_SWERR_SYNDROMER1, 0x3d0)
-    FIELD(IRS_SWERR_SYNDROMER2, ADDR, 3, 53)
+    FIELD(IRS_SWERR_SYNDROMER1, ADDR, 3, 53)
 
 REG32(IRS_IDREGS, 0xffd0)
 REG32(IRS_DEVARCH, 0xffbc)
-- 
2.43.0


