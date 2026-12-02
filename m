Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E04606A691
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 08:34:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nQQZybMV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYfm0-0002pm-76; Wed, 02 Dec 2026 03:33:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflM-0002ae-1w
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:29 -0500
Received: from mail-pj1-x1031.google.com ([2607:f8b0:4864:20::1031])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYflG-0001eF-UF
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 03:32:26 -0500
Received: by mail-pj1-x1031.google.com with SMTP id
 98e67ed59e1d1-3b4021b572dso7781732a91.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 00:32:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796200340; x=1796805140; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=W8fZmLgRwsIrPq5mk+J4JbD3+D3V5Yn1sg7wT6nfcyU=;
 b=nQQZybMVzM4oAA9MzPcA/aK14XRaJ/q0BtynoB6gBYyBhCmTiu5oIbGm1T9wSjNmXS
 atc2dPZ/94LbSjSleGXK62zw4Pgv1cVJ+0mDhD3s6Fk9MldLapP7SqAMkzJrIfVlEz/0
 xVe4faWaWsUkIBq4Jj4tVCBlILcDs6yGD5N/0TBgxzKh5Ym/64IU2wNvZBW70AsggWJt
 8QYwTyr+870S9RHUiva1atwJoPctI7blHRfGZkuaS/52n4CvaZZrd8mjl9JARwM1sG9Q
 Azxu72j6PmPGcZOWo1IH4g0atiGTIgF2uWH22d0rd874mYvcz6FOULXI1/IYnPEQdpJr
 Ix6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796200340; x=1796805140;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=W8fZmLgRwsIrPq5mk+J4JbD3+D3V5Yn1sg7wT6nfcyU=;
 b=TeMD5FIM31h7Z48Ye2A528ukw9eIOEDE9wZN9YV1qwHeEZLbTCSIaCddg8oE736NJn
 9XngV13ujt12NSMckblGjB0S3MVq9uQ+hVrrOrj2szCznt3UwN7+XrC2So51ePFnfyvB
 3ltaoHtL7vPN6u/EiYrHNPfdNTohwvjv8xJo4Vug0a1iCB27vmeN32mRK4HnvpFL3XNf
 1GPvmVhsmGwAx1jCRjyIGZliUpPGYFIPJq4rDAkK48uYCztdePSoEPfnXmxS0bytrZR2
 Snu2koMYhUzAnnqRvX4bqUscNuCsaRzx2uJo4AymVVNJBpi4IRV+6W+a+H32mL5rtZfp
 gA7A==
X-Forwarded-Encrypted: i=1;
 AL+hErEzVMMfePUCFPP2lkhHitwnJHpKvgTxP36U4Nmd3n2WyCmpeQs38/vSufbrSaGgprCpSaESxk3brg==@nongnu.org
X-Gm-Message-State: APuU4Z9Lw7jx+ZRBQlh0ZRCcdPOSkvFiE9NOfP61YOKF/vr9h6C9iXos
 bhoOyq6JwXeYYS827MgxWMmUZtSSrn15c6aCsF7EZZzksqq68MII3LSD
X-Gm-Gg: AZFdTZdqde4SYxpLbK8negi5dyjVPx1M4OZgBp2lEHjQiN4Al7B3KvZGD6E5ftapm0O
 rD9qJf3XqRbsFI+H9V3wlw5Cq9NBwbfv2cBRh0X03HOF1PpbULhkTb44slDtiwVAknbFQVk1cjz
 O/xBgx08oXh61jE+Z4uem8QgDqeaWvrN+lIx44Y3ssVw6o1cBkk0sCFM3OV1F/abBMiRioVBiVZ
 JgMf8EflrdlH27Tpe/TSOnvbhat9CeNUygfYlCyjz4AZcFOVa49nFhxmAymWaRZyVYiquQJvFhx
 1Y2frLdV8iXiE6Ujnss3s/QwVKMaLhwianMaiVDtVtpeTFwEMnycaaSj1KTYk/iYBbhBk8aCk5A
 xka1OY6AgruuPloCSKv9WlLWnp44P5xD6TJ+R+8Tsx4qIzPN/GoKoXhr+MJo2YBJJh62Y7fe2/x
 jz44T/j1hBvHzVbrkOgRtibucvOFjiZtpRdiIbCWZOygREJDP7kO9Fk8hIrFQwgWPZ/YC4VUk57
 EZUZggjcZKvKkP9WIhx+Bhj4250ktzxIIKPpeJkTsD6xNdOKgUf8ScsDkkQkrw3hjHsQkl7BHPw
 zo2BwO3fRwpzmv7iPCbtsOS+AjloYtHpdjP7NPSKpS04Y+e2wS1MMN9Q4+s9qpR01EL735HBr1C
 +/fnmd0T5WElo8U26OZ62hlM9KGF2NALJbBR+fTJauMu2EKZkmLfQ
X-Received: by 2002:a17:90b:3891:b0:3b4:127a:2bc2 with SMTP id
 98e67ed59e1d1-3b41c8d9bfamr39505700a91.14.1796200339630; 
 Wed, 02 Dec 2026 00:32:19 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b405d63728sm68560561a91.8.2026.12.02.00.32.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 00:32:18 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 08:32:12 +0000
Subject: [PATCH 04/12] hw/gpio/cadence_gpio: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-gpio-resettable-v1-4-9dfff1d55b1f@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::1031;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1031.google.com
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
cdns_gpio_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/gpio/cadence_gpio.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/gpio/cadence_gpio.c b/hw/gpio/cadence_gpio.c
index ce8256b..da46872 100644
--- a/hw/gpio/cadence_gpio.c
+++ b/hw/gpio/cadence_gpio.c
@@ -237,9 +237,9 @@ static const VMStateDescription vmstate_cdns_gpio = {
     }
 };
 
-static void cdns_gpio_reset(DeviceState *dev)
+static void cdns_gpio_reset_hold(Object *obj, ResetType type)
 {
-    CadenceGPIOState *s = CADENCE_GPIO(dev);
+    CadenceGPIOState *s = CADENCE_GPIO(obj);
 
     s->bmr      = 0;
     s->dmr      = 0;
@@ -270,8 +270,9 @@ static void cdns_gpio_init(Object *obj)
 static void cdns_gpio_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, cdns_gpio_reset);
+    rc->phases.hold = cdns_gpio_reset_hold;
     dc->vmsd = &vmstate_cdns_gpio;
     dc->desc = "Cadence GPIO controller";
 }

-- 
2.53.0


