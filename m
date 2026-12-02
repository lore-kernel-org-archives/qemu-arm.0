Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D446606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=So0qtzep
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYgv7-0006lY-Bo; Wed, 02 Dec 2026 04:46:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguV-0006YY-6J
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:46:02 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguS-0005Us-38
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:45:58 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-cd62c570b5dso8568903a12.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:45:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204750; x=1796809550; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=1vRU7rhAAthXW449x9GqvJ5xJbBPDdkMKn8JiuuJ7Tc=;
 b=So0qtzepaziA49jmO5r0XWSffVC0D/1t1DekpiHQCPVZXIwSUuul9jv2zwOVRnAsm/
 tZ7WreUbfxqtSScSD8i6ZRNlnwaq9SZeZ1wRVPZc3y8FgsM3gU9ndJZsB32P/zMbeyug
 tY2+EitK+IJDbixR+LhKqwDvAZov4pGf+W+XJajBHK73/H9fEH/giERhrHpbTsV0cQf/
 y19stUOLWqEZ/bDwl/4dIFxDcORhjmBwTvgv4xvxlz5LUfbZZ9np3F+2AMrZO1822IrY
 rkSL60ESk8T3eWCbuA7hRqxOOcvF4Mc+oUwOJz5QXOf++GG95fPig/bZLxcY7qLX7bk2
 L+CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204750; x=1796809550;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1vRU7rhAAthXW449x9GqvJ5xJbBPDdkMKn8JiuuJ7Tc=;
 b=GbjWDW7mLIHEFfm6jq4wBkxm/zB015RWuW3lsuVJRgccOfgv7phbQQG50gi9s9jEeC
 xTB6rUOL2PMDFz7pCjbaYlfDfQ4j3yDPw0cubekj94BJHktuRP2Ow3bkPObcgRS59xb6
 X7Jq0hK6d3OPwjmDKr8WkISD3ji81JW7DFSxn7Vm3Xe1u2Qoob+HEl9dt6hNJ4jBBy2N
 n2kYwWI7LYijDhLvnLhH7AjaV5QK1b0QBum05kC0ApESloyrqNlvlr5GVdZAc6JbEVoR
 08h5OvQY689VH2wsInU+nwjkJ5/aAcd0S9xamHg0qTwSuoaY+53pQC7Ro6BuK++ibWfZ
 Gcsg==
X-Forwarded-Encrypted: i=1;
 AL+hErFjr1XFtQAzl6y32OvdV1w6Y7PIawLXMoW74mz4xFViCHGVP/loktaADvKS0R2XIRpHhfcSVCdobg==@nongnu.org
X-Gm-Message-State: APuU4Z/p+MULPWGJLAbU0Em51Vd0fLxu6851ioE0lQy6FxVFVTXuq1Wr
 FlpDCU6vGl7ATRLA1W+GpMUBqeW8h+L9Or1Xd1eQCp1eFD8Mc11DnQEk
X-Gm-Gg: AZFdTZcQnIKH71JUYR0AdGyMnrf3uJplcak39TnQ6LC0k4fH571IeFJ1MDCBQt2/UP6
 HjZZ+ECgwcL4rpfL6iYDQh21U2u5LynANsfXzSDuG1NWMFz6tBH1jLo+Js4f2sEtl31pkW/6w4i
 8YEX/CznMwbFV3C1d3AA/QDO8fpk3LYMp/t/dAyNLn3DRkouQBXG2XanajAqN01hZm8QgI5BRR8
 D2jFA2DY7Pe1X5Y7OV70faySWRbUFnujMdJTXw0KQqBGKNtjyHRgOXXJ6a8EWXXtBx6kxPm54fz
 +/9D0OXUBFQEGkY+G48OAbjqlaFM8XEOd0grPrtmSiACtoamEd40Hb72gJqT0sf5AEUtTO4VsiW
 RYg9PqNO3xKBAGvZDgv8zZsC5Gm2zTMP/Mr/2BggysH4hefhrAWO0HXq/SWDPMoY+08UDKzsZJR
 2jQo3YRDXf2g/BH3mCYRo4xiB0P+x33kfNzl/Xl478xEZ8nJ1xkxL32hWvbBSRTkQXPqFHZ+Hhg
 cdR/VSG2/iIBlwY8K6JVFbL4dWXGkdGxusswOGihmJx2qTcuy/+2y1TQIP6Gad1F8jtN+OIgp9n
 r/SAadZVLvf5IcZMKyaHIdQLDz2dBtZLs71WcStPHdtbfm2nf57m9jnvxtXxj0QG09wb+Zp4xuK
 XKQ8CFeISBJRC5IPXhPT7AnpLKL6jEGE=
X-Received: by 2002:a17:90b:5287:b0:3b4:1ada:3c89 with SMTP id
 98e67ed59e1d1-3b41cafd797mr40437081a91.43.1796204750434; 
 Wed, 02 Dec 2026 01:45:50 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:48 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:28 +0000
Subject: [PATCH 10/10] hw/char/mcf_uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-10-4c01e5a91154@gmail.com>
References: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
In-Reply-To: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Antony Pavlov <antonynpavlov@gmail.com>, Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52f.google.com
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
mcf_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/mcf_uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/mcf_uart.c b/hw/char/mcf_uart.c
index 24fd42d..404200c 100644
--- a/hw/char/mcf_uart.c
+++ b/hw/char/mcf_uart.c
@@ -232,9 +232,9 @@ void mcf_uart_write(void *opaque, hwaddr addr,
     mcf_uart_update(s);
 }
 
-static void mcf_uart_reset(DeviceState *dev)
+static void mcf_uart_reset_hold(Object *obj, ResetType type)
 {
-    mcf_uart_state *s = MCF_UART(dev);
+    mcf_uart_state *s = MCF_UART(obj);
 
     s->fifo_len = 0;
     s->mr[0] = 0;
@@ -325,9 +325,10 @@ static const Property mcf_uart_properties[] = {
 static void mcf_uart_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = mcf_uart_realize;
-    device_class_set_legacy_reset(dc, mcf_uart_reset);
+    rc->phases.hold = mcf_uart_reset_hold;
     device_class_set_props(dc, mcf_uart_properties);
     set_bit(DEVICE_CATEGORY_INPUT, dc->categories);
 }

-- 
2.53.0


