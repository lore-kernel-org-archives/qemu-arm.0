Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCB6606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moxQ6ekb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY35i-0004By-37; Mon, 30 Nov 2026 10:14:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35V-00042E-L7
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:42 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY35T-0004Bj-8D
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:14:41 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b4a93d0814so4013102a91.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 07:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796051678; x=1796656478; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ysBdfSES1ozJeyx7HM0lN3R0KPV0gVhbp05aXmTl8Yo=;
 b=moxQ6ekbvhuSJopcoUjc/NKEEvtRwaGwlrOYrSeI7RAP0RuGIS8qP1mtlSiGc1uQ+x
 OevubEqWZ9Ao18ys1UyAlAdPqmCo58eGCXEugLwjnplAj+hcgS/shQ53Pcz+XdkSd9Z9
 DLl45c+XqrVojmAEouovbva5P0CCg6bQw03vh5/IkDRIwZ1fA3u09n8HBsts7jvG4Vww
 HFdgaZ9ZtF5Zvxo/z6M7m2XJcus8aw4GimD4x9AZjRtAL1Pwv1Fx8v90uF2CAlTROwob
 2tHL3zmjLpovgzyAwSRtzbrTkBNua7nBB6OLNrjBwPVdsDAZgSX8BVDvBfDuWJPs+y/I
 ilfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796051678; x=1796656478;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ysBdfSES1ozJeyx7HM0lN3R0KPV0gVhbp05aXmTl8Yo=;
 b=XaJRy50x+yUFg25ZmDchdOoYnY4NA8M/K++on+9ZAa3HYVWCJe0BLQ3UmR94RnV6Qh
 mXI7vrhR8J0mq7BkbeX9V6dxJAz+952kNUi3NUzSqfQtnjxX/r19vUn/m7wEcl/XAtCs
 7VJcGk/YdYmMcKFcNaUpGmteFT8PKnvH99si+ZpZFPLb/nMmRm4AFC6uHNUaHFjEZsWK
 rgxaDqdf2x001PDbX+JAEXZS9vY60juLGZAqgkT1G5IHTrnyuz3eBsC8ADBX7dHqcz6k
 QadC0tFudgEDiZfeN7roJyf8SPNP1qTm8f0kCm+2NR/ohrQXcyYOgpp7hNFEZAOeFVCn
 MWiQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHuno7vsLEP1WRL19/un+rQdamC3jJMN/e4x/E6DlbaJRImRtGuPbWND0yRFxQE1/WXWVAsKAGX3w==@nongnu.org
X-Gm-Message-State: APuU4Z/PrZDXp2d/qMnwHo3hEFKiu0NVVwerU7RofQKs5A2RdI2VF69F
 bPSEQZuz4KVOHxHQyV50VAzEu7dr31hmf2oPT9al4FPoXc10msX5oEgm
X-Gm-Gg: AZFdTZeXcHtcaLwNqNmL6Z24gKEeTnSIVSlRO60ppcJjLGOfMJOaU3A4DS1npC9DL2F
 yw70dnfzyZ1RB8J26MfQF1DIsLPO43DSWSneF0l+/PX2ZqFMd1XThiKgDRVI/qJQuZSfDsZ9jlL
 M0jtAMliEIytdS7SxqID3Cu8TQubqwhg0oIsnocP6g/LRZjm7Sc+zmGzMcSld16GPrdevAiulRl
 zhBP8m+UnFdHWxke24zpYv3XvvnWfCneYLA3omqOG4wAN2PFwEJrUOp0GYuNSMJ+cL7IYSHUrRW
 9+X37qj29gv4zJ4d/TBwi+wWxD+xk0RPp+TDrxHkLocL5ZuxnpiBxcG46q07+wdCELhuo0WfAQ9
 tipXoy1OZqFMZtRha3/pXqNCLpgoP5LL/XmvNPgX5QAcfrTSFdpgpZF2XttmOfnuLYNH6aDwz1q
 CQ28qzxjvMTOPfBD0ZbcQjVV9QrsdJndOhFedFGN9StatKc0ii39qXTymgE7aN56DyWxpcPhX7b
 D/4m6hthYzZqtkyqLsUU63LH/EPfzNkk7Kt3so706Ob4dzRIYnDraLDq7Q5bPzJOU/MB++EGe7y
 I37wZAjCJUyOtnU0jMcS7fwZcLXU2LQ9kqns6Mak2K9kcGQd2xOHVdOBZNOJujGrhzR9EuvAule
 fqXulI4m88OrPaKQlMRB2jGNwuSZVkZGPFfee0CWAIer1DoN0C9/k
X-Received: by 2002:a17:90b:2701:b0:3b4:184c:c20e with SMTP id
 98e67ed59e1d1-3b41c7b6809mr30356045a91.4.1796051677384; 
 Mon, 30 Nov 2026 07:14:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5210be133sm21457838a91.11.2026.11.30.07.14.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 07:14:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 15:14:05 +0000
Subject: [PATCH v2 4/8] hw/sd/npcm7xx_sdhci: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v2-4-865a72f1ec6f@gmail.com>
References: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
In-Reply-To: <20261130-sd-resettable-v2-0-865a72f1ec6f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 Bin Meng <bin.meng@processmission.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1036;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1036.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
npcm7xx_sdhci_reset_hold().

Reviewed-by: Bin Meng <bin.meng@processmission.com>
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/npcm7xx_sdhci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/npcm7xx_sdhci.c b/hw/sd/npcm7xx_sdhci.c
index 0233d7b..cc99572 100644
--- a/hw/sd/npcm7xx_sdhci.c
+++ b/hw/sd/npcm7xx_sdhci.c
@@ -127,9 +127,9 @@ static void npcm7xx_sdhci_realize(DeviceState *dev, Error **errp)
     s->regs.prstvals[3] = NPCM7XX_PRSTVALS_3_RESET;
 }
 
-static void npcm7xx_sdhci_reset(DeviceState *dev)
+static void npcm7xx_sdhci_reset_hold(Object *obj, ResetType type)
 {
-    NPCM7xxSDHCIState *s = NPCM7XX_SDHCI(dev);
+    NPCM7xxSDHCIState *s = NPCM7XX_SDHCI(obj);
     device_cold_reset(DEVICE(&s->sdhci));
     s->regs.boottoctrl = 0;
 
@@ -152,10 +152,11 @@ static const VMStateDescription vmstate_npcm7xx_sdhci = {
 static void npcm7xx_sdhci_class_init(ObjectClass *classp, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(classp);
+    ResettableClass *rc = RESETTABLE_CLASS(classp);
 
     dc->desc = "NPCM7xx SD/eMMC Host Controller";
     dc->realize = npcm7xx_sdhci_realize;
-    device_class_set_legacy_reset(dc, npcm7xx_sdhci_reset);
+    rc->phases.hold = npcm7xx_sdhci_reset_hold;
     dc->vmsd = &vmstate_npcm7xx_sdhci;
 }
 

-- 
2.53.0


