Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 934C0606A32C
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WEj8/f0Z
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLu6-00066V-0Q; Fri, 04 Dec 2026 00:32:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLth-0005va-RB
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:54 -0500
Received: from mail-pj1-x1036.google.com ([2607:f8b0:4864:20::1036])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLtd-0002W5-PH
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:31:53 -0500
Received: by mail-pj1-x1036.google.com with SMTP id
 98e67ed59e1d1-3b44bdcea8aso1124153a91.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796362305; x=1796967105; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bNVesidpNArGpJPAII4ZWOUB8KmqV4cJxgjNqa5kmV4=;
 b=WEj8/f0Zkx+maK0dBePK9BjIKIVWo7X58v2aJt0SIrkFsT0KiB6fFc89QXCKR1Bhrj
 9bbk8tijztosl2Z88qokR8YVYCTRM3QNLqXIwpVN/fG1lbkEr07OMfg+KkqAVL8fijUF
 ZA/sdh4O7ErDI7/+m2iJPRDyinZgK6I6J1YSplz2Eh0qdHZG0Va+IsCTzIOD3u84pIK4
 jUvu3Sta7nT8/dKMZif2OkBHiVfsBtYvFYUAnjQ7uyCPYxWrblCIQh8Qu+V7thAIJbWG
 9bC6bL2qNK+pJoyxSg6WT5u4VdGHcybqXQxROY9iuX0EKCCITL8SxJ8doeF5jpXTgg1+
 9nOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796362305; x=1796967105;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bNVesidpNArGpJPAII4ZWOUB8KmqV4cJxgjNqa5kmV4=;
 b=YelasttQe67PKENXMO7M1zYaukuDqO2tMciRqs8VV3IhhEhiPGpQswthRUjtg1cVSq
 xHzjrcwuAoZs7hUgx7FhZaXG0kKmZKZQzcenA+M8EPNgrMntUqAITPWp3kOtFo7AuKY3
 Ftr7znu9NSRlyD+5cNv9W7q4CCrgNcsK85jopehtW4/zUosqTNjERtHw5XhKFxYq3ese
 aaSRlpdyDYQS24VhkLbYaQRx8eOm3Hx4MpLT448ucTPdIfV6gO2uZCnmFhHh9KHEv3zq
 eH9jrO4xt8esVpzZlQIscZRIWNlu4+jT5xhuq3cZu9OXmGXipDr1y7XxHLlA1P8eaKU3
 BBHQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFggpmCzvBJhpFgDJp4oGRf59C5CU1MeB+Nhb356a/X75AdE8GDCanCK8CQPPua0yr8QzFdTj+0kw==@nongnu.org
X-Gm-Message-State: APuU4Z/QpkHJk8FV5MIant5R06r1T+PZo1mcpprrnETG6XXoJwNipW6/
 pV8XrMMJ5+jkNb9YiMGybveoSXZmmXpuJH6SxxZ+87gJKYnRA3ld6vDlbshBIkNY3YI=
X-Gm-Gg: AZFdTZe3BMoj8qRhxJ1Y80E06JReUU9c3nq9ozFMd1Fq+rq4O9nnfg/bOwxInX0hQCq
 24KksPcexIj8tNYVtEipifWW7YFd64TGbbQi11jR8DKl0pCWlTiwrjU66jg3oDmN79cT07F3yE6
 cEA4cdZK/37lR81c3T/FAZ0ekPsR1ZTfNUhc0YYl0irvR3YSjsxui1fEG/qP52PPq2i/Orui9I8
 mcMqBWUePQacYuPgYNg5qT/CH+l4gHaX31kwPkDag2iUc716JklDnQfkXfwno48HO6i89vvR48z
 wRORU8sEzRu9we0v5slLKHDuk6aQQUsqvmurMc76t876/Po7q/V+oY3OsR2GbKeo5Q23ux/l3mU
 45G3Oa/+issz/Lr6Jw6JRZ/UTTEFHEBTzpNKKto7yy9TQmR2RxTMru1rrGIAf9dBA3nTC0FGPgJ
 ILQDbWjWmmS7G4+4Go81x23+tM7ht0he8qrArEm8+f7j2v1Wv4ky+FRZc5OkxBWnq5wrl6L2Ne0
 OJzKSYvPmeUDMO6dMIx2FCYdr/KV5/iGlWGMsHFUvR4e+r4Vv63brNr0uVZjmnKBTsAj/mw5PL9
 Jgl6Y/MgZI8I5+DfnjHXlu7iyhOQZv5Rmdgffe8/ltmyA6DDSZQL4LfjaCTLIupjW2xyTengM4Z
 2QutBr6HS3a7/IqZ1FoAV6rr5NF1u3KU=
X-Received: by 2002:a17:90a:e707:b0:3b4:f983:e52b with SMTP id
 98e67ed59e1d1-3b5e05490e2mr516657a91.5.1796362304713; 
 Thu, 03 Dec 2026 21:31:44 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc35aecsm1947942a91.9.2026.12.03.21.31.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:31:44 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:31:42 +0000
Subject: [PATCH 3/7] hw/misc/stm32f4xx_exti: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-stm32-exynos-v1-3-adf22a6aea13@gmail.com>
References: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
In-Reply-To: <20261204-misc-resettable-stm32-exynos-v1-0-adf22a6aea13@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/stm32f4xx_exti.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/stm32f4xx_exti.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/stm32f4xx_exti.c b/hw/misc/stm32f4xx_exti.c
index a9d396c5dc..9f50243875 100644
--- a/hw/misc/stm32f4xx_exti.c
+++ b/hw/misc/stm32f4xx_exti.c
@@ -29,9 +29,9 @@
 #include "migration/vmstate.h"
 #include "hw/misc/stm32f4xx_exti.h"
 
-static void stm32f4xx_exti_reset(DeviceState *dev)
+static void stm32f4xx_exti_hold_reset(Object *obj, ResetType type)
 {
-    STM32F4xxExtiState *s = STM32F4XX_EXTI(dev);
+    STM32F4xxExtiState *s = STM32F4XX_EXTI(obj);
 
     s->exti_imr = 0x00000000;
     s->exti_emr = 0x00000000;
@@ -167,8 +167,9 @@ static const VMStateDescription vmstate_stm32f4xx_exti = {
 static void stm32f4xx_exti_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f4xx_exti_reset);
+    rc->phases.hold = stm32f4xx_exti_hold_reset;
     dc->vmsd = &vmstate_stm32f4xx_exti;
 }
 

-- 
2.53.0


