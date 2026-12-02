Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B30606A334
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BuWeS2cS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYfly-0002no-Eg; Wed, 02 Dec 2026 03:33:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflM-0002ai-LU
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:30 -0500
Received: from mail-pl1-x636.google.com ([2607:f8b0:4864:20::636])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflJ-0001pZ-KB
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:28 -0500
Received: by mail-pl1-x636.google.com with SMTP id
 d9443c01a7336-2f02ee04378so98645805ad.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 00:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200344; x=1796805144; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vmUL049cVJvoH4mAsb6eeGRqdcEu1mW3C6n9qyKARFI=;
 b=BuWeS2cSCKTEoHp7f3RONKUydPInn+D9i+P0JKfUPTUatUTlRlpiQcShVzUgubGe0O
 cyRhLt2rt6Dhgy3Qow7vrg1nO0r8XRdbgG2PFOF9VInanmuSrLjpX+khWqaoj+/t+Izk
 As/HOHev1loDGX8pUBjhPvgm2uRRDPHFJvAUt5ZlsjndXykeve+G3AN6HZowOaDTYfPs
 mcOg9909PM3xJFBDmg3JYUFHOUCUnVnB7Rg/2x3rdC8Xbo0ezpHZFmIjdObKih+CF0/Y
 hmU/VA0iMH3Xnc0EopVFejr7EdfsM6F20CpvSS36yOHf3ENx8GjkwMnuGf22/vUwv4iK
 FoIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200344; x=1796805144;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vmUL049cVJvoH4mAsb6eeGRqdcEu1mW3C6n9qyKARFI=;
 b=jRaiun00h+AHfHjLNX7Hxh2DSSOQvT9EtWbP2MxWO5z/zgUXb4eomi/gSEufyKG0Xq
 o5FOugy3Y9LbMzpRs+fpmkABMffPj+hsGnwld1IPptihJ2AcHUp7UundepxQOrhvl0ZA
 m2u7LW0QzON1VsBdMZtzwUSPZGJb6TVpJpPCSyzEodcX8wF+gPuyHxYXMOVPZ7JdK8hz
 bCqs6EprPvm4/NbE8wZz/KgUwA3MMMTjK65mDeZASLhJcN6h3SFIgKLi/ZoZ0KT8VH1x
 DU++QaVwiNgfrHLV/O+PXffqbmbDGkKzWzdrpS42AxOuQUBnVSKOzplfvbQWroU5z1kv
 B+nw==
X-Forwarded-Encrypted: i=1;
 AL+hErHV7kSImC5/sNbUd+p+fTl6cVpj89NH19StnpNVciLKYe3cvopx2eQ6lgGigPsQ50RmmCeZyO30aA==@nongnu.org
X-Gm-Message-State: APuU4Z89pOE3BmvQTe+9hMrYmgotleOI+vvtElrZP9BIwZXjC+V3kQsh
 x49gQHXO5Sjxc7ydyKVCT+aQS+7MXBAy2YQRXIAM7Bc6Oeabbb00wRzn
X-Gm-Gg: AZFdTZe+6svmAt5qAlrr8gndcLZXs2Ptf+9yqlUptUNe4Q9FhY/Mu4xeeJeT+FG6M8k
 HfBnmboRz9eD6IxX7xcfFkBqRUiIeJ7eTvQls+hHeB0ueawQFqpAHhnnuExvFBE+NXaCtZaMlhy
 xsx/0N5zhwtqCDsKIF78DfoVZ7LaB3Kg0hRtoS+DHxxgF31AleFH281GtFdofgX76AZYOO024jY
 mgp9vEgBiL+UuZaHj58v5vD9t7GxLa7nBCXlifJDyWgSq9BsSmZwNVjybr0COgcUjyYtepWz/N4
 7wsGW+zYrpING078uwoQjHpuG3xmYpibxqXGAzDyIYsOfiQ/tl61jjRls+PwwubHC+P0mfFn6w2
 2N+1sdRxVavwCrV8lQ7Qt67L67ylK6XJQvgltlRqA1k8UYhTyTSl+F+CDGOPHAIg6TqmYrNKcVr
 e+dSYMl3lPpjgXcWlimQbJcXnIHOysV5UFsoGjb07z9ffkmGH+jdL3Jpn68f4H48ff/2iqLpOh+
 g8KieB2xW3yJLK5Lcn1UOHCQt1/MV9MW0R9P8MEHhsgv3ehk1sOHWLo/fvBTqxg9xR2RkcSpr6f
 GGAaeLxTfN4jgT5uMLcJYFzEXG4IhpbBv95H0PFWhfHiFnmJqXbiWW77WSDRq2ygiUw9fUvDdUs
 593zoikOeG1oNkNJC1vDWbEc1F8Dhzs4=
X-Received: by 2002:a17:90b:4a92:b0:3b3:fd13:683a with SMTP id
 98e67ed59e1d1-3b41c995b82mr39460001a91.59.1796200343634; 
 Wed, 02 Dec 2026 00:32:23 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:23 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:16 +0000
Subject: [PATCH 08/12] hw/gpio/nrf51_gpio: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-8-9dfff1d55b1f@gmail.com>
References: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
In-Reply-To: <20261202-gpio-resettable-v1-0-9dfff1d55b1f@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Glenn Miles <milesg@linux.ibm.com>, 
 Alistair Francis <Alistair.Francis@wdc.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, qemu-riscv@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::636;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x636.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
nrf51_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/nrf51_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/nrf51_gpio.c b/hw/gpio/nrf51_gpio.c
index 567eb1f..bb46ac1 100644
--- a/hw/gpio/nrf51_gpio.c
+++ b/hw/gpio/nrf51_gpio.c
@@ -258,9 +258,9 @@ static void nrf51_gpio_set(void *opaque, int line, int value)
     update_state(s);
 }
 
-static void nrf51_gpio_reset(DeviceState *dev)
+static void nrf51_gpio_reset_hold(Object *obj, ResetType type)
 {
-    NRF51GPIOState *s = NRF51_GPIO(dev);
+    NRF51GPIOState *s = NRF51_GPIO(obj);
     size_t i;
 
     s->out = 0;
@@ -307,9 +307,10 @@ static void nrf51_gpio_init(Object *obj)
 static void nrf51_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd = &vmstate_nrf51_gpio;
-    device_class_set_legacy_reset(dc, nrf51_gpio_reset);
+    rc->phases.hold = nrf51_gpio_reset_hold;
     dc->desc = "nRF51 GPIO";
 }
 

-- 
2.53.0


