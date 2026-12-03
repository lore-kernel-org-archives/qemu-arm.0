Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C3E606A330
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Dmpzz2zd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mT-0005RW-FT; Thu, 03 Dec 2026 06:15:17 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jv-0004Qf-D4
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jo-0001t1-I7
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: by mail-wr1-x434.google.com with SMTP id
 ffacd0b85a97d-4a358881793so7615711f8f.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296348; x=1796901148; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ljjvDik1vrL5YpV24vGR8L8IDImZ7OwMV1clvlOtG1M=;
 b=Dmpzz2zd5bEPklGJLwLT1C7tfmJxEly/a35y3s1Jjj6xZMy0z/hcTHF83DQjEpAJcA
 YuX8q2mIbuPzxHHg0bLdhAKlkPnZf8lXGEPiT4prLc64HQRtBu58UUSai4RgQABUOSpO
 vBLxvXz1fpPW1wKZBhGJ2xsYLUe40J27/ugFzdYFLdEtXaXJzLwzgFgsB7XzNnQxAVi4
 nIbEGLsaPr0QUGA0plxMOTi+s3era7Cy1Dp03UUj6BIiiQJG3YMmPqFEi2AOUTzrZWiq
 u9wJfdADvo9QSKpYlZqatYIDBUTiiv+fy4Tfk+185LBnP60cpPbmAERhHvLoQP8w9djt
 zehQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296348; x=1796901148;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ljjvDik1vrL5YpV24vGR8L8IDImZ7OwMV1clvlOtG1M=;
 b=Zz75RAVtfxiuJi6ThkpSazTqb1li7TFx8piSdQP/XNBrgRcCncrajYNbRz2dL0fj8X
 txJuuaSpMK96Z1WlS31gGoF3YxBIPf6aXf62xW9DzR5O0FJ6USPkgSVg1cSjBFdfnntA
 +3xZoWk/YYt+EeFrkA1oNvPJ2TFjtdYLwPe4uh8AqL0B4256wdBVgjFYC+8Jr5lAvK+W
 rQIkIHd5kiP+Y2h+UgnfXP61tP9d/dULtGKLeWjNFwUDpdKuWduUt/zESxUmDTAMXse2
 4T24KUoFrQSiC0kwoIugZsRo6Eqj/vDUpQ+LjU6wXOn3WcYUFQeYD1KqFb+1dm8t1xuf
 DoWw==
X-Gm-Message-State: APuU4Z/39i2lUB8n/SIJihEc8Smah9XFjYlU48lHzFP06IMpOhq6He46
 RlLU2GAmCjVcWTvmy4Kqzi+g02kAMz4MxoTAkL9+xmNFDPAatFDB+OOwZGYIAh/jFNo8FSgSqwH
 S/kLg
X-Gm-Gg: AZFdTZd5UMABZ0nfiOagFh3f0RATnrjvbBygf099PE6RFOE2Xx4RP8EdnI+/IRbKym+
 hublGZAWrnvOzIu6IodLl35e5ytPELw6Nh4vQjQOEjfATf2O8tk3v8cyBp3FadPvz4N3N94OzL3
 3+g56dylT4TfpL/yilvQWZLViP+7IZ068O52r6yP79+2DTwkWj5HDdMeL9NaDFB7pbvPRXglDKL
 O1aUaQ0WxBf7rlruTnhtvRqUacqd+jiE2/RUuCZqTGgay7r2xqW4Id40iSgqotXwEN9XJ2ZaDSA
 Pb/X36FrgfYqCJi8wVxnON/b/racJQBYS10EQIfoS/guR5T8/2V9p/tWYplCka/vfx04U18xQio
 Gz5zKPPRZiSUIMv+gD+p9rfmqOh70rDwKZ+vYO15Be1LioqrXP02OyB0rfGmJtle4WK0fPa1Mhe
 OhHfmTd8PUz0YrNFU0GwcX5tgXz7EOSNBjKnAmsl+y83VB11XtxC1A370nKWV6QmTL2ju8HS0Dv
 pAVZCamM6DxdgqZBj826HFsTSL7PS4+6CGicacrdFTPyWa6kDS1E6Tb+M/E6OGouQIivoagqYdr
 K8G7ARQ1Khk3rMrHBtapVy2MPFvChHWBe7IKZU2Rc/hqsMKeIwZAtnG8D5AhOBpQJk8h01WBunR
 1bi9W3WYf7CZ6PFoxP5PGRsEzm7/sHzr08Q==
X-Received: by 2002:a5d:5f4b:0:b0:4c9:845e:7722 with SMTP id
 ffacd0b85a97d-4c9845e7738mr15498118f8f.3.1796296348166; 
 Thu, 03 Dec 2026 03:12:28 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:27 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 67/77] hw/intc/arm_gicv5: Handle virtual=true in
 gicv5_request_config()
Date: Thu,  3 Dec 2026 11:11:08 +0000
Message-ID: <20261203111118.1380524-68-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::434;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x434.google.com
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

Support returning the config of a virtual interrupt; as with all the
config-setting functions, virtual interrupts can be dealt with
similarly to physical LPIs, just searching in a different IST.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index f72a354cae1..f75c9ce0f8f 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -988,9 +988,19 @@ uint64_t gicv5_request_config(GICv5Common *cs, uint32_t id, GICv5Domain domain,
     uint64_t icsr;
 
     if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_request_config: tried to "
-                      "read config of a virtual interrupt\n");
-        return R_ICSR_F_MASK;
+        const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+
+        if (!cfg) {
+            qemu_log_mask(LOG_GUEST_ERROR, "gicv5_request_config: tried to "
+                          "read config of unreachable virtual %s %d\n",
+                          inttype_name(type), id);
+            return R_ICSR_F_MASK;
+        }
+
+        icsr = l2_iste_to_icsr(cs, cfg, id);
+        trace_gicv5_request_config(domain_name[domain], inttype_name(type),
+                                   virtual, id, icsr);
+        return icsr;
     }
 
     switch (type) {
-- 
2.43.0


