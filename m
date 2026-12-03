Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1C3606A683
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=o9D/qnd8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4jE-0003qv-Es; Thu, 03 Dec 2026 06:11:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ip-0003YM-Mu
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:32 -0500
Received: from mail-wr1-x429.google.com ([2a00:1450:4864:20::429])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4in-0007YP-59
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:30 -0500
Received: by mail-wr1-x429.google.com with SMTP id
 ffacd0b85a97d-4a42b34e930so12674842f8f.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296282; x=1796901082; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8PKg1p5vr/jhE0joz3wboL6zPDoGHy5UxWItMIPdX8A=;
 b=o9D/qnd8FTTl8hahAhSm2Banq4YUp4X1hcDn8vdR8RVOy0EKzyyEGOpBQvN4dwPp2H
 z2YDkZ6MM0AHeqgvZID/TLNiT17h70tU+KDGBq/h1ddWk+ixyjorZgDqnS/t2qwn+PM8
 Ls5re3yvNUIMomY8fD/WwoktmElo7RinZ/1aRaDGy2pVwAS9TcFW//Z2tjV2JPAwaLnI
 Ips4I/VTI+RIRAD/EaMmBkytlKALgyepTHmIJITATatt1eXu3neB36uGno4Myp0YISCM
 Wilos1Ls5YL/Co/WU9FqHnqjzOo6Qm6kEc47NPe9OgfVHqMJ3uhHiPMqx2XDMRUQZSlI
 aMMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296282; x=1796901082;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=8PKg1p5vr/jhE0joz3wboL6zPDoGHy5UxWItMIPdX8A=;
 b=OAeoyqO9gMAWgzYIng3cn1sIs/I3M2JYxi4486HaPugPtf2Cad5qgDDQj6zZ03QQt4
 zGW59tUwslnjUPw32D24hxyLh9/Jwy47kNwY58XfuONbZTIG+bjAaEv9SP82e6b7HXp+
 eaiP9cCIedzmimZlr23zboq/SWM6GHEjZySTuasDTyzxPChOa6QsW5kziexSbnswuifk
 /AjIiSMn5uHGLkU+WpeyMeD8X/FVSJ3Ikkquz3XWb81iHld4WCEqWvX3DWlP3QDlqt8T
 trpuBnaqnEtDuvMoH3tEHLvN60PyOuKHsX29emZcXKX/vpvOTus957fpGzkQUSMr3rVS
 JX5w==
X-Gm-Message-State: APuU4Z+hkoYfkvW56T8VeKOGTytMHzNmmhWtI29BiMZWKgOK4K4hHWgA
 Aq8QUa0ivzPlzyhlDVDaWtuS2lvqJAT2bo3PhKcwRap7JhuH63ujNxN8ygjTv8yETeouvU6E8Nv
 Nrkev
X-Gm-Gg: AZFdTZfRGxyMRZl6nwAXBIsD9Ou7RWOSN93ta8drRol5G0bhGxTp3ag4iF6IUvwz3b3
 zYdCfZ93HHD1iKh2JbN3i3i2LB8N08GAQb4M24s9uBVUhfe+XYKGinhYNjzvG+3OV7oz8vKuUq7
 gM4KHDcnmaaq+uLCHJPpa/n06soiczo4DqUoM6LyaS0nC0L5rVlMQpUNp/vIcinKtOcX9Aa+M1t
 GsYzzB89gTcZuzusEj4ugR8famNwF6JyZ8l+IKxUNLKTWDhWTCjakh2zVxsvNTBLlm+ha5XCH3u
 /wfKkXDIyra8htaIxiI0JocEE79FWjPcPlMFDEg4zSFgPt/y95T7ltG45Nz7AFWr9jyPJsQp/MV
 sexP90IachQWmKqp60FwCNyCyx+Zl+BSx/JSyL+iidBTZScIFA3ilhLJP2qOQlAgn7nl23x1y8o
 2p9IhsAexRQFGJ2WqP14pbiQdJ1/nLGARR1kj+DagEj0oI8uV+buRaJ7Ls+I//MNCSY/wwNTSgC
 0b5E2zmhptVdvOSpu+boRXwq4Eb3SebACG9k0TSSlp9aFppA97Sr3e5Tb9LGmDqfkl2Zd5oxbr4
 ZK+0Slbv1DINde+OcY+F5tg6Yvw0UA1ixGnkLp3lpPR5/UQL9D6IDZ6tpiV1cXEQ48NMUV4F6XR
 oZkeenQ8IBSAqMWpeKtNfEnQy3IrZCkBCZw==
X-Received: by 2002:a05:6000:200f:b0:4c3:5e14:c4 with SMTP id
 ffacd0b85a97d-4c35e14011amr29873279f8f.11.1796296281862; 
 Thu, 03 Dec 2026 03:11:21 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:21 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 02/77] hw/intc/arm_gicv5: Fix type of "id" in hashtable
 foreach fns
Date: Thu,  3 Dec 2026 11:10:03 +0000
Message-ID: <20261203111118.1380524-3-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x429.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lpi_cache_get_hppi() and irs_clean_lpi_cache_entry() are both
functions that we pass to g_hash_table_foreach() to iterate over the
LPI cache hashtable.  They both get the interrupt ID with "uint64_t
id = GPOINTER_TO_INT(key)".  This isn't the right type: interrupt IDs
are 32 bits and the gicv5 code uses uint32_t for them as a general
rule.  The use of uint64_t here has no harmful effects, but we should
use uint32_t as it matches both how the hash key was set and how we
use the variable within these functions.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 5a923eae6cf..28ef3e71e3f 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -389,7 +389,7 @@ typedef struct GetHPPIUserData {
 
 static void lpi_cache_get_hppi(gpointer key, gpointer value, gpointer user_data)
 {
-    uint64_t id = GPOINTER_TO_INT(key);
+    uint32_t id = GPOINTER_TO_INT(key);
     uint32_t l2_iste = GPOINTER_TO_INT(value);
     uint32_t prio, iaffid;
     GetHPPIUserData *ud = user_data;
@@ -1260,7 +1260,7 @@ static gboolean irs_clean_lpi_cache_entry(gpointer key, gpointer value,
     /* Drop this entry from the LPI cache, writing it back to guest memory. */
     CleanLPICacheUserData *ud = user_data;
     hwaddr l2_iste_addr;
-    uint64_t id = GPOINTER_TO_INT(key);
+    uint32_t id = GPOINTER_TO_INT(key);
     uint32_t l2_iste = GPOINTER_TO_INT(value);
 
     if (!get_l2_iste_addr(ud->cs, ud->cfg, id, &l2_iste_addr) ||
-- 
2.43.0


