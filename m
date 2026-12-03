Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B9CA606A335
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:35:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=W+rr53uv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4me-0006Cm-A8; Thu, 03 Dec 2026 06:15:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4ju-0004QZ-7Q
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:39 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jk-0001ms-8s
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:37 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so130907265e9.2
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296346; x=1796901146; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FMRJ57sfH+1W1LphKFY4qzHZwnwUZ6l3CVQYdXg2FM8=;
 b=W+rr53uva527lcic8AV6ivhEnK3EsjbxDsVnzr1WaJiISYfRdZQv5/zQJGkW7KhGAi
 KUUE5SatFMVqqpbqNBYEND5l8Y8eVq1xAxzIaOTWgqk5gNP2l8EO77cOHQ3mnOdoq39V
 J8TZ1ferJSPfyeLfw7Mod7BCzeUv6ptYMrRqcsF1xhVLAi3hFpXIKR0SQWPyp4oKqAtP
 YNaKEkDN3eFI6tHtP3zvOkzP1tGEDA745nmUNsJNolpGBM+IEjGPg2p4JpbhrrOeK0MO
 BsrRu99xDL4m3e+3affpON7UxmgjwiUwIzPOU8DZ0EMr5f66XVQ2crC+ycCEKrOs8jAX
 AHfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296346; x=1796901146;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=FMRJ57sfH+1W1LphKFY4qzHZwnwUZ6l3CVQYdXg2FM8=;
 b=rNFKr9XG2zauZlGmc1D6W7gHSueHzN6p09EU+GkllImgSnwZpO/qXSw6PKxuGyuAsv
 jB26jsTNlnIPjKFH50ackB7KoEF37F/54YimnbS/1ZFtrSxpps5Cmk12gc0HzItgqwjs
 VkOF7Yi28+KNk1DSn/ix6qvrLGQhphJZ5dkrSf7znYCxoe6+zmrdXg8V+ss7m76GD+pW
 b7nJEu+96X5pzySUMWzqNaQH5G6oK9ReAh/vLPM7+I8qJIXaO4NMlj3iAT2mY1hUy9Ky
 jpTaWnN46MI9rqyBqm4und6CTdVxLPgnvXKVklCboZTMxQsLwKV+NPYX9EIjhZ62HdOj
 nypQ==
X-Gm-Message-State: APuU4Z8HgRd+4VZ9xsS3RoqwrUGoq/rJveg5NfSI3sywhaPkQSo4J7F4
 LHwm9EusWtl4b8XsZ1WE719HbjcSdmMU4zUW8b29L1itNKSxFUWs7NJDuvOlwXlOE1gQOCSgvUb
 fS3xx
X-Gm-Gg: AZFdTZdSp7Q4RawbfATU0XSL2Pq4hpuvXUhVs7zknXwez89li90gS4PAHnniLZAUxEn
 vausx10/61mkWtA82lIjfHm5Xuw1lXFxkz1s5fqzrarU3d81ejTdsh1uBENVL5s1yOmnsUN/ZK9
 /J1ta3mnXiJ/oR9s9ZrdsrEX31tKkL38iX85PbtyrR/hQTi/dP6Gx0Asu5CdQ1Kta6Fc7an/YjQ
 4qnauCERLE3AHJAclf2JOa6QXr0gYvykO1s2tuMy+fqJQ7hudhaIoeGnwmLVdbvhgEyIq8+Bm4L
 ou1R8VWp4ZiPEeL4FARJGQQfOH8LRjmtzUPN4476k7YTbc0ILfpdBqDurr+p9+scFCBCRl5MQky
 MJ87y/MMQPh6Uvq2yfLRzmUl3F+UYH35k2d6KAmBxmXyzq164NUelkxyipRNoaBRRbKjt9m/bmX
 svZH9ZWi7YFVVzU+iZudFbZWHxp1z0TjRJRfNNPLO9hwLlUNDpritRCQ6Iom88hGCzan/c5l5TR
 +iX/TLezRYR1l2Bh++hEFPax/iIz76dytlMc6mdILUPL2AnBifeN0tCTtO6+jmvr3QADQuITDl5
 QF/EcrMXiuVZI2yDo/BP8EtOXH5n0zXEZtzevjw0zUDMkyCGmMQ9WA7/Gs/XVvVoqo5CGy8bZcf
 xwG1yBPCf9q2L9i3aSXpZkUGwZB+ZC9anIQ==
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id
 5b1f17b1804b1-4bb8881c3b3mr779650775e9.11.1796296346482; 
 Thu, 03 Dec 2026 03:12:26 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:25 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 65/77] hw/intc/arm_gicv5: Handle virtual=true in
 gicv5_deactivate()
Date: Thu,  3 Dec 2026 11:11:06 +0000
Message-ID: <20261203111118.1380524-66-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32a.google.com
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

Handle deactivation of a virtual interrupt, using a similar process
to virtual interrupt config updates.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/intc/arm_gicv5.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
index d34a72f3c3c..934acebc870 100644
--- a/hw/intc/arm_gicv5.c
+++ b/hw/intc/arm_gicv5.c
@@ -639,6 +639,7 @@ DEF_SET_FIELD_FOR_IST(enabled, bool, ENABLE)
 DEF_SET_FIELD_FOR_IST(handling, bool, HM)
 DEF_SET_FIELD_FOR_IST(pending, bool, PENDING)
 DEF_SET_FIELD_FOR_IST(target, uint32_t, IAFFID)
+DEF_SET_FIELD_FOR_IST(active, bool, ACTIVE)
 
 void gicv5_set_priority(GICv5Common *cs, uint32_t id, uint8_t priority,
                         GICv5Domain domain, GICv5IntType type, bool virtual,
@@ -1091,8 +1092,12 @@ void gicv5_deactivate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
     trace_gicv5_deactivate(domain_name[domain], inttype_name(type), virtual, id);
 
     if (virtual) {
-        qemu_log_mask(LOG_GUEST_ERROR, "gicv5_deactivate: tried to "
-                      "deactivate a virtual interrupt\n");
+        const GICv5ISTConfig *cfg = ist_for_vint(s, cs, domain, type, cpuidx);
+
+        if (!set_active_for_ist(cs, cfg, id, false, &iaffid)) {
+            return;
+        }
+        irs_recalc_vhppi(s, s->res_vpe[cpuidx]->vmte, iaffid);
         return;
     }
 
@@ -1100,15 +1105,10 @@ void gicv5_deactivate(GICv5Common *cs, uint32_t id, GICv5Domain domain,
     case GICV5_LPI:
     {
         const GICv5ISTConfig *cfg = &s->phys_lpi_config[domain];
-        L2_ISTE_Handle h;
-        uint32_t *l2_iste_p = get_l2_iste(cs, cfg, id, &h);
 
-        if (!l2_iste_p) {
+        if (!set_active_for_ist(cs, cfg, id, false, &iaffid)) {
             return;
         }
-        *l2_iste_p = FIELD_DP32(*l2_iste_p, L2_ISTE, ACTIVE, false);
-        iaffid = FIELD_EX32(*l2_iste_p, L2_ISTE, IAFFID);
-        put_l2_iste(cs, cfg, &h);
         break;
     }
     case GICV5_SPI:
-- 
2.43.0


