Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D237606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buqwtVYK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLdM-0002Ae-3F; Fri, 04 Dec 2026 00:15:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd4-00025n-V7
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:43 -0500
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd3-0007LX-8e
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:42 -0500
Received: by mail-pj1-x1035.google.com with SMTP id
 98e67ed59e1d1-3b439e37813so392677a91.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361280; x=1796966080; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kR8ywbqX1B9Kz4zSle28o/gLyvQA1jZdL72gUFiCzjk=;
 b=buqwtVYKZgIM/vKuJUNzJTm4TbYAL5tzhp6zCzjKBv1WTFzJSKlJTPR+hsPm2RWrrW
 94omfM2cIdyvKfk4x3nqNWX1uUD2ORuxtgL4a4h+rQgbAS4XyW1BqTi8WyPih2f54eNL
 qxl5fjBPEa4YnOYrBGv/cePeQf8ZeU/1k4e97S9P2LW0XOEqgOWuNy67XWQLdAYgsjQ6
 oTgVYbil6SAMbdQinNTLkS9OVvIQOTtUR/albq3eX/NxAyl4+95f0tP6k2C/2eNx1py1
 K9kRkIHNxdrpsC2Mw+cBvA5JfebOtVLwCeRppVyz4kcnYLcu4hsunaJuCip0UqsAIC9A
 KbkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361280; x=1796966080;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kR8ywbqX1B9Kz4zSle28o/gLyvQA1jZdL72gUFiCzjk=;
 b=fWZiqscv28KkoOT186IgCMQMHE7B1qEBu3NehQtQH6s5n/9rZoMu8TyVYET1dhUnlR
 HBeIr5OHfbETYe8WD/nS3gDsYacckSNa6/+yg5fVAgU0+dHp5XETzU+KLhi/n+nOErVT
 hiv6teQ5YNbId29Z8lY56AN+uLOBlBVPDEhvpJHgDfHwxwrKzbkda7OBk3s2JLYEejlB
 MpsNPg25Dw6GIZXjaEWZglaCj5VeAI2J7BOwNUcxfzj+XMV0hNKKUHAm7fXF1dpdtKxk
 2WR3lji5vBRqLpo2Kj7AW3vkRdLphQdXUyLI0bewOo74k/AKZHiyMzFc/WcP+VcKI/u8
 FZ2g==
X-Forwarded-Encrypted: i=1;
 AL+hErFCgeafyx2qDGlvoTK1rww3WMzbBkMnSZ7V+8POQKsweqBvB9GTc+vhbRyqupHZRAQV19KVb7le+A==@nongnu.org
X-Gm-Message-State: APuU4Z8PYkk7+ScfWqfMaGrTXReFEntKXrdkvzo4T16+pYNV5HqgRfd2
 FZ1MfNUTZvLAuPyasws/HrYm19fwJpkx2mi0q8FtwugDHOaRgx7Y1Rkb
X-Gm-Gg: AZFdTZftsKoiH1ULXhjA7qlVBQDP1zM2CXHH/D5RhjayXFN7c8jrXm9c3nFHAZvFx0O
 o7CHb4HCOeNQymGcqsr1R6OodWBSRbsVL7T+oVSZLqjUmuZFAUtyxKtPn2panbnVxLx+jNIPENZ
 h4o/uCgIOUiK+ZdAWTzz3r192YoEr3Iqp/ROkk1OYXh5Sg0fGzgnFf0DZTCKgl0amxI6VKd/4+x
 d3mLBIbwQWJ110JEByTlrpZas2r6F940oWRBVPZWE0xnyx/12kngO45oTb6ZOszASQsoldpTVOm
 DObQhybPk3GZnj8JgBnMwcGhOOU85pymPMeQZrthABeF7d7A9KTtpW184glFUnYmuAnWL1yEff1
 qPRkHtajO0qONsqh/beh9TIFiF46yDkAOW5GPOlr+OvuWsoaHuMJa14l9n50QCgDDd0p6bkKIyi
 B9x2W4JSWoJ/EcKsKsrH5t4BN+sFU1Ij4KeEdfqZURjJbxGsRMlYzOsnUuiovRZPpRLY5LQDsp1
 QEHx7N8ekllPPu5BTtkTAIp6dq8SHV453boQFG44cT2FiVnzE4wKNpcX8vUYn0MqnAoUhmCPDFc
 4wSzqROjPsrAVRp850H1HVLlepgDlBunv4M4VmxnxxLhYCg8Uwn+xSs6K19vBKhxvxv2W7PAhVu
 jooHGAd3hiWN0zakcpL+Lp1JnNqD14NMS
X-Received: by 2002:a17:90b:4acf:b0:3a4:b0a1:c7ed with SMTP id
 98e67ed59e1d1-3b5e06024a0mr738218a91.13.1796361279788; 
 Thu, 03 Dec 2026 21:14:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:33 +0000
Subject: [PATCH 09/11] hw/misc/imx8mp_analog: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-9-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1035;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1035.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/imx8mp_analog.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx8mp_analog.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx8mp_analog.c b/hw/misc/imx8mp_analog.c
index 592512071c..642c71233d 100644
--- a/hw/misc/imx8mp_analog.c
+++ b/hw/misc/imx8mp_analog.c
@@ -17,9 +17,9 @@
 
 #define ANALOG_PLL_LOCK BIT(31)
 
-static void imx8mp_analog_reset(DeviceState *dev)
+static void imx8mp_analog_hold_reset(Object *obj, ResetType type)
 {
-    IMX8MPAnalogState *s = IMX8MP_ANALOG(dev);
+    IMX8MPAnalogState *s = IMX8MP_ANALOG(obj);
 
     memset(s->analog, 0, sizeof(s->analog));
 
@@ -150,8 +150,9 @@ static const Property imx8mp_analog_properties[] = {
 static void imx8mp_analog_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx8mp_analog_reset);
+    rc->phases.hold = imx8mp_analog_hold_reset;
     device_class_set_props(dc, imx8mp_analog_properties);
     dc->vmsd  = &imx8mp_analog_vmstate;
     dc->desc  = "i.MX 8M Plus Analog Module";

-- 
2.53.0


