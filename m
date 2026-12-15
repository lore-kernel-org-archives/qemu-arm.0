Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D77606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 13:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LtzLhDcP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdSK3-0003uG-9s; Tue, 15 Dec 2026 08:12:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJq-0003la-Gp
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:51 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJo-0002HQ-02
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:50 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bd86ee2b3cso4745935e9.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 05:11:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340306; x=1797945106; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sy/Q3pls8FK6JQ+M4RCJ4pMSRLhzed+AnQJ72vVMgk8=;
 b=LtzLhDcPCeLx1maXwjBey2zUMRpx1ISdONFaB+SIXPwyfXOt0wi0SNHsBtLyHQFbda
 jqUI2ktQHRXAqIx1dJd1mR8ZYqkKPfwUiMd1uGOJzDuq0N9yroycGTOcBSv7plubBdaK
 Iwsb5oR0xdD2lB/zQlMyM3IQrK07v7DUZVAc4INtAYR4Ez/D5/w/iOkIw5iwqbCLS/k+
 H6Lh8Cp4rLTukJ0IJNhQxni0JL8HpykNKzXo98GhUIzftrRPEn6pphB9q/4KWhBjA8wa
 L8hfXFk+ScYacRIUNCYlgY4SH1faU4g6kO7xGQT86I07Wm4KdWCwpsiHtf2paVZscmh5
 zesw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340306; x=1797945106;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sy/Q3pls8FK6JQ+M4RCJ4pMSRLhzed+AnQJ72vVMgk8=;
 b=0GMZcyov3hdtU+9OMozXuxMwRvBVwfTb03S+32kRinZr3w99JTyw5dJKTGb5WB24lp
 AJFJPSH3MA85BOKI+S9mXBcP7ZB3A2Y/aOLqphcZtKLhPxrAJxpQ5xwSgN+Ttu1Hgp8m
 D81kfDuhEvo86oJTkXY7BFngYi/q83d4MDqbzP6KusfsKjzJWgeePANKDddk0ogCL3ce
 t/9/KR6zxnT8Y3qiR0SafE+iht4lzMhwa4zpqVeHwIxI+bbE3aHVqwpMi1pUFRExRkKf
 ooGCdxplS9+ky0vI4ygErqRivunGuQVNPd+dnvmcW54kuIVEzZypXTuJo7yKp0g/ZBAY
 +dyg==
X-Forwarded-Encrypted: i=1;
 AL+hErGTWPtHFTDhKHTXhDrM0Jb05cHEm4gScKMdATRvYfVj1j352DTIGlguKesFB9kFHzASni6E19i6iw==@nongnu.org
X-Gm-Message-State: AB4q+uEssBcudm0byvPoRU4RYEUtv5vcO4i64yUn8j8E3Isq5Y/Sp7RR
 NNPlEkHyJWK6SgOkT60QVmAqeMMIPzZgOCZvNA/743e9MmZ2rbW69agL3P2/NQVkVnA=
X-Gm-Gg: AZFdTZekxYkyew9WNJ7Gy8Z1ihDCoZySgMHTlbchnuFLALKnVU34eECk0sBI+G0JPdN
 UISUaLaLLF8pwcoHinL0F3+0dB9eEDYlPHCU/K0PVYHaNJs41SotcMv5ZKrip3ze7vY9wBODrSn
 8Odeu7jkBU2ZhEtVojIMiV+nvsTvX90PgGjLZKM8iXMAaf+2VOWIVxqMFVKwyDaXLvzh8e838pv
 dfWWFmB1Pdl8OKTkYNATNVAGSsqesJb9tmGQt/+egR0do/54mjMHIA5Xj5WpMJ3OyL85UBYFG/+
 PEfXQkzVLi+tKULIAbxff6gcryv8Kz8nww/AbUDMNk4DqYWmYCUqZh/p93ormkmg9ap7iyQHxE4
 Qr4gB7PQfO6zHx1T3NbjCtnYYFFJUpIQtwE/7nkxdFqMFNzkYh0cDhmOOABP+74Yi7MzN9pxAyg
 BsZQpn+QfDgjJ56SwUXXYMdR/oZR7+AH9Wnush7WvICTNrnkUCepSWYQyNBk5w+B753L850wwxG
 kJy3GpHaBP/0hsxerpslX7sz6OSVBjGgAekvquH9W/9nL+8QsN8l2eA+ZtZ3eoyae++LDFr7WVj
 PniYTeAtz5t4zsKk6jhb+9AR45vgpuJV6+qYwVBgtp/lAsXWEwI58EqBaAyiQSps7fWeTrp8SDM
 k9aZz3bsfgzYJIi/anRESDm1VGVPbUCrPTxWnF4Utf0FDgpnKciYjk/pH9xc0c865nPUEg6UUa0
 WHv9LBgpVuG0bHyAkC+lfRuZ8ADa8DQVH4zP9fwj50jMtm2b/wCRM=
X-Received: by 2002:a05:600c:4ec7:b0:4bd:9129:6748 with SMTP id
 5b1f17b1804b1-4bd91296b26mr9416135e9.13.1797340306264; 
 Tue, 15 Dec 2026 05:11:46 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.45
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:45 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 2/8] hw/char/pl011: Add transmit FIFO to PL011State
Date: Tue, 15 Dec 2026 14:11:35 +0100
Message-ID: <20261215131141.45430-3-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32f;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x32f.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@linaro.org>

In order to make the next commit easier to review,
introduce the transmit FIFO, but do not yet use it.

We only migrate the TX FIFO if it is in use.

When migrating from new to old VM:
- if the fifo is empty, migration will still work because
   of the subsection.
- if the fifo is not empty, the subsection will be ignored,
  with the only consequence being that some characters will
  be dropped.

Since the FIFO is created empty, we don't need a migration
pre_load() handler.

Uninline pl011_reset_tx_fifo().

Reviewed-by: Alex Bennée <alex.bennee@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
---
 hw/char/pl011.c         | 37 +++++++++++++++++++++++++++++++++++--
 include/hw/char/pl011.h |  2 ++
 2 files changed, 37 insertions(+), 2 deletions(-)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index 5ad9e7358d..04b69c4a36 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -167,11 +167,13 @@ static inline void pl011_reset_rx_fifo(PL011State *s)
     s->flags |= PL011_FLAG_RXFE;
 }
 
-static inline void pl011_reset_tx_fifo(PL011State *s)
+static void pl011_reset_tx_fifo(PL011State *s)
 {
     /* Reset FIFO flags */
     s->flags &= ~PL011_FLAG_TXFF;
     s->flags |= PL011_FLAG_TXFE;
+
+    fifo8_reset(&s->xmit_fifo);
 }
 
 static void pl011_fifo_rx_put(void *opaque, uint32_t value)
@@ -584,6 +586,24 @@ static const VMStateDescription vmstate_pl011_clock = {
     }
 };
 
+static bool pl011_xmit_fifo_state_needed(void *opaque)
+{
+    PL011State* s = opaque;
+
+    return pl011_is_fifo_enabled(s) && !fifo8_is_empty(&s->xmit_fifo);
+}
+
+static const VMStateDescription vmstate_pl011_xmit_fifo = {
+    .name = "pl011/xmit_fifo",
+    .version_id = 1,
+    .minimum_version_id = 1,
+    .needed = pl011_xmit_fifo_state_needed,
+    .fields = (VMStateField[]) {
+        VMSTATE_FIFO8(xmit_fifo, PL011State),
+        VMSTATE_END_OF_LIST()
+    }
+};
+
 static int pl011_post_load(void *opaque, int version_id)
 {
     PL011State* s = opaque;
@@ -638,7 +658,11 @@ static const VMStateDescription vmstate_pl011 = {
     .subsections = (const VMStateDescription * const []) {
         &vmstate_pl011_clock,
         NULL
-    }
+    },
+    .subsections = (const VMStateDescription * []) {
+        &vmstate_pl011_xmit_fifo,
+        NULL
+    },
 };
 
 static const Property pl011_properties[] = {
@@ -652,6 +676,7 @@ static void pl011_init(Object *obj)
     PL011State *s = PL011(obj);
     int i;
 
+    fifo8_create(&s->xmit_fifo, PL011_FIFO_DEPTH);
     memory_region_init_io(&s->iomem, OBJECT(s), &pl011_ops, s, "pl011", 0x1000);
     sysbus_init_mmio(sbd, &s->iomem);
     for (i = 0; i < ARRAY_SIZE(s->irq); i++) {
@@ -682,6 +707,13 @@ static int pl011_be_change(void *opaque)
     return 0;
 }
 
+static void pl011_finalize(Object *obj)
+{
+    PL011State *s = PL011(obj);
+
+    fifo8_destroy(&s->xmit_fifo);
+}
+
 static void pl011_realize(DeviceState *dev, Error **errp)
 {
     PL011State *s = PL011(dev);
@@ -725,6 +757,7 @@ static const TypeInfo pl011_arm_info = {
     .parent        = TYPE_SYS_BUS_DEVICE,
     .instance_size = sizeof(PL011State),
     .instance_init = pl011_init,
+    .instance_finalize = pl011_finalize,
     .class_init    = pl011_class_init,
 };
 
diff --git a/include/hw/char/pl011.h b/include/hw/char/pl011.h
index 5695787650..e806cf97e6 100644
--- a/include/hw/char/pl011.h
+++ b/include/hw/char/pl011.h
@@ -18,6 +18,7 @@
 #include "hw/core/sysbus.h"
 #include "chardev/char-fe.h"
 #include "qom/object.h"
+#include "qemu/fifo8.h"
 
 #define TYPE_PL011 "pl011"
 OBJECT_DECLARE_SIMPLE_TYPE(PL011State, PL011)
@@ -53,6 +54,7 @@ struct PL011State {
     bool migrate_clk;
     bool logged_disabled_uart;
     const unsigned char *id;
+    Fifo8 xmit_fifo;
     /*
      * Since some users embed this struct directly, we must
      * ensure that the C struct is at least as big as the Rust one.
-- 
2.54.0 (Apple Git-157)


