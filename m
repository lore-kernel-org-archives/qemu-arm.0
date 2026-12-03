Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BAF606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qCXXCIJs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4mP-00054l-H3; Thu, 03 Dec 2026 06:15:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ju-0004Qb-MY
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jm-0001rC-Jn
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:38 -0500
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4a358881793so7615693f8f.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296347; x=1796901147; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HcV0IOjn5iSpbyviNg0aw8PvTvdgD96Cn+uy9PspFd0=;
 b=qCXXCIJs9Ei2XJ2ELoJ75VPOMqflyAelt/K3WUCOncR1NtxkvLVS84HgB3CaK5LkJV
 vE6nmEyHKfi+ChtPDRpSCj9M+pZ40qEOms3Z5R2do4EWmwIP+Hgn1HzffBf9c13K9zOB
 zG56/xoZEsv4oAbonPZ94Mpqx7AQ+xa2Grn/tIUUWjFCW4XtARy/0zllC75ym2eYkTFX
 OsBQZMj2z40ZC5g3jhPRfwZqbtqkVtOHOp9l80E4xkAqsfgqG1uACmx8FQ0EAOu2T6gK
 3IbVsGBwhsqhdCAOVSbbf5cAApWxbwAHUaf3f9FmQDym5AE0v+pjpPHc9RMLYWsj0qZI
 3r8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296347; x=1796901147;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=HcV0IOjn5iSpbyviNg0aw8PvTvdgD96Cn+uy9PspFd0=;
 b=RBbIsBn27z+gzNbaigoa/1LdTp5sB930EWysavmO6eNal5JCL8gUIdpQ+Aj0k0oLgx
 ARAn8vxKV0TD3KeJnGRf3/tB5jut9nT8lQBJlc7SMpGlQ+BiVtpf94QNPuK0/EWHq6PH
 bSer+p/INK4bUuUpvHe7vA/I41HW2USlHAhJv/mfmOypgQMksKLRpjMa7VF53IZxu/JL
 NdQAnnniSyjGuDw4Yk30Wo5c8IDrU0RCq2gS2b7XqVFFBfmI10862nROIkXwdM4szBzk
 HXJYYuQkO5oSSB55pSl24HHlm72dtyuYXWftEUUVRbSgaOKnbnGjbxGWno2sQTa8BG5G
 Xdug==
X-Gm-Message-State: APuU4Z9D0ebw6kiQuICraVFFo41t7WcrMmLtIx4qdkAIiQIWu3/cdWUH
 6EZj7bzKPcanlj3ITs9bzXZvDuHnEusV44JoHfCQTsn4B06q8thwvkf3VgPxBNauadTmMUpQunB
 SNx93
X-Gm-Gg: AZFdTZeYZwZXlOqXmA97rAzba0ujZono4EuxF2quv35t0UdQSF1usq54i9u/eSuJkc8
 xL7deH8kvWpDdTJlmcRJtdgEWeo7ahaMyagSwBiWQxrQaPHiBsDchLbrbTgFrfSUdI4IePAVuHu
 Q8Qd7dBMZ4QbwqIKlk7N4I+q28/2CcAxwSp6zNi4mnWCTBLv/jk53CligTk2kkfb8fBbANEEWGh
 +zEGIfZprotMqRKcxk5nRUZm5Dh1+s0web0smXDEeIObK+ayjKnWjP/+bG6x2ofNBX8nOhtPwKh
 9ql85p0QeKDJe147VHjEzMk/ac0fp1IItoV9/f5J3vn4kJ25uibZDp/r7TjG1HEL0uoKH1fCypL
 WUPiLfSvO/01MjwltPQhXEZVul0YgiGWO/EIXnNyHAotqBrV/2W6M11Y+ersN89JcuJnto4T9PJ
 w/BQ0FGeml574vNPSGeHUEUU09nbuthsVAsWwI85Q+bYd7dvsipySA/ojTweaa+e42jWmLxT7pX
 aBr/jAEv/nH/MN7ZLxsewFWADsTGG+XozZWLrOQiOUdoXWCITniJ8qael7QguRtfeQp2ztkJsEE
 wavoOPHZznvGzWXIxgpaQPifEeX8na53mc/Xn0r0DmSfyXvRwO630QfrErHwL1Yaro8/0y6/Y6k
 zV+94jsqelr8Uew+mSMYVlqYbSwob7xJy/A==
X-Received: by 2002:a05:6000:2f87:b0:4a6:bc53:246b with SMTP id
 ffacd0b85a97d-4abb5144ebdmr83071291f8f.30.1796296347313; 
 Thu, 03 Dec 2026 03:12:27 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:26 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 66/77] hw/intc/arm_gicv5: Handle activation of a virtual
 interrupt
Date: Thu,  3 Dec 2026 11:11:07 +0000
Message-ID: <20261203111118.1380524-67-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x42a.google.com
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

Handle activation of a virtual interrupt.  Because this is more
complex than just updating a single field in the L2_ISTE, we can't
use the DEF_SET_FIELD_FOR_IST() macro, but activate_for_ist() follows
the same basic pattern.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 41 ++++++++++++++++++++++++++++++-----------
 1 file changed, 30 insertions(+), 11 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index 934acebc870..f72a354cae1 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -1025,6 +1025,29 @@ uint64_t gicv5_request_config(GICv5Common *cs, uint32_t id, GICv5Domain domain,
     }
 }
 
+static bool activate_for_ist(GICv5Common *cs,
+                             const GICv5ISTConfig *cfg,
+                             uint32_t id,
+                             uint32_t *iaffid)
+{
+    L2_ISTE_Handle h;
+    uint32_t *l2_iste_p;
+    if (!cfg) {
+        return false;
+    }
+    l2_iste_p = get_l2_iste(cs, cfg, id, &h);
+    if (!l2_iste_p) {
+        return false;
+    }
+    *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, ACTIVE, true);
+    if (FIELD_EX32(*l2_iste_p, L2_ISTE, HM) == GICV5_EDGE) {
+        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, PENDING, false);
+    }
+    *iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
+    put_l2_iste(cs, cfg, &h);
+    return true;
+}
+
 void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
                     GICv5IntType type, bool virtual, uint32_t cpuidx)
 {
@@ -1034,8 +1057,12 @@ void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
     trace_gicv5_activate(domain_name[domain], inttype_name(type), virtual, id);
 
     if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_activate: tried to "
-                      "activate a virtual interrupt\n");
+        const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+
+        if (!activate_for_ist(cs, cfg, id, &iaffid)) {
+            return;
+        }
+        irs_recalc_vhppi(s, s->res_vpe[cpuidx]->vmte, iaffid);
         return;
     }
 
@@ -1043,18 +1070,10 @@ void gicv5_activate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
     case GICV5_LPI:
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        L2_ISTE_Handle h;
-        uint32_t *l2_iste_p = get_l2_iste(cs, cfg, id, &h);
 
-        if (!l2_iste_p) {
+        if (!activate_for_ist(cs, cfg, id, &iaffid)) {
             return;
         }
-        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, ACTIVE, true);
-        if (FIELD_EX32(*l2_iste_p, L2_ISTE, HM) == GICV5_EDGE) {
-            *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, PENDING, false);
-        }
-        iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
-        put_l2_iste(cs, cfg, &h);
         break;
     }
     case GICV5_SPI:
-- 
2.43.0


