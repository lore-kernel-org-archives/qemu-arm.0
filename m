Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3C9606A31F
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 14:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OsxG2y8S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdTLs-00047y-8R; Tue, 15 Dec 2026 09:18:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLi-000458-V0
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:51 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLg-0005EZ-Bu
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:50 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so5427945e9.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 06:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344267; x=1797949067; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=cnp3iznzrZGTG5qxsKEOQ+THqqHNxu+QzPePGAt0eSY=;
 b=OsxG2y8SnPW51GQ0Vy4seE8r5FW5yGP1QiGtwnxW6D9mfZvceG5+qLSMprImaj9hKV
 4kuTyuN5v+08PTt4GfZSlkizmeNYwAnBh7i2dGds3n/kXS2mSw6ynSmBDySjb8pgyUbE
 hzHi74JBVwfLAorOf3eC8gViewqtTL0rPJKqRoj0AtoUpjYWcZQ0K/XA0g02frWO4ccQ
 p6UBeRXKGMC7r5KgDV7xrPD0B7U9Fgjk26u/79j1hAWv4zGuFvebv2o7scEb5f0H6Gi9
 ANHjyMdwjPLmz3BclV5e43W05LCl0t+iWsxlE2HMoaqq4i8HbzSgF8gMpc4wQWpYv++V
 qUuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344267; x=1797949067;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=cnp3iznzrZGTG5qxsKEOQ+THqqHNxu+QzPePGAt0eSY=;
 b=K3knGYBGT+IlMyGGPcSFUDJV31sb3NNFHk2JKMPOkPu1Ecp3rOPHv75M6Djuk3rflI
 DPFFCGwaceqIHNWNCEvbvBjuQRSi/dSB/f7Z1fM77ykXq8YUIDBYfieiPHl8knrP5REW
 70L7zdBSZfP2zKXJVZAzLVqpMh2qt9SRtgIirwzCsK9xCTkNCBuxAp+gxs+TVm/ruV8M
 63z3c4uoziI59I+FiyvIjBeRhpVe6tbCWnBAa3qjqep/XKcoqW1Cu2JQBfsIoni8g80c
 t9WFdKYwDrDHPEqi8D1wLSL7rZO1njkTLbN9iB0lcSIi4Y5WR8Y28XdS7YPqM26g7ikq
 Qbkw==
X-Forwarded-Encrypted: i=1;
 AL+hErGLoSkGfNPg0e6CUu9Eqw6toesDUuI1DocWO8MQ8O5xyZodAc9gXgkPU6gImlzBl6Nmh7Lyr9D7dg==@nongnu.org
X-Gm-Message-State: AB4q+uGuXBfyzO4QhlV5fIINd+AMFpH58SpHhhIK+jFJMT03iPvEF7/O
 XEUFc/v3FotKU951kgNSwk6k/dnL563eVVW0ZUqTL0EUVHwKgyKYSz/G9cwOhybYcXQ=
X-Gm-Gg: AZFdTZfXXyuwjgUC7FZr8QdfYBqO5uHGQlMLSMKzdaIwXyfVR6I2qWqhNRlqWPySZZU
 tXIVgfGDSBVFYDtft4dxqt8ZV2qA2yMn3E0MyvDinRVTJNLUbRVwbsNiP2dkxZ3e06mZfqzazuX
 P+WvhmKkJgRrmaJWtUjwkdRlhq9v+3n6J4Ep08t8CMpk6U3VIXej+UyO4FT1Wus9VEKNeN9ADv8
 N3gnsO1szAGL0++tjgsQqf/dtolCeb+m/dW72IvMcAluEcmQ57Q/QF7tLEPV1T6AKWNl2LJD+ph
 wp17IgZh1gymolk68MUz7793Ltb+MKqrYQb6IFxPIFCZepEe/0XcIB+3yhjcQYmWu4e32si4M+F
 Fs2ztsKyA1Xp/1BHAGgIZyzH9ardivUwgqUxYpwzTyHWYGGzjM8SMwLwwdkcC1LwjpFRLUfo1qC
 PmlS0MrG6pXnGl8vGJ0jGbq0x3Bbk0tO/oaRikrbEaA+U29HJXQmzIrFWV0vFTN/vU58jC1BmkY
 v814Kp5JDz22hiAAHMtSdgv+HWOIAM7VMYekRAKVHNleQCjZuIFaTqo9G4dT+Nv/LIjKR666SC1
 lWx/D/3AEAx9fqiaL97LKuFQo84MOuGBoTcvR5uZ4yOGquQCMFOR5Owr6vTtKtOetdX2ec5keFW
 +GoINdBbfe/wdTmTRioCCmhRjmcTZarLBt6J/9Jms5CKaC1P55w92z4jaNd6eY407YRmYODZHIF
 gkHYqdonxXXTJjKwHo5/loZOUgAlcylUArt1if3+NQCyDpwbhA+nM=
X-Received: by 2002:a05:600c:3b18:b0:4bc:ae4:81f3 with SMTP id
 5b1f17b1804b1-4bc368dfe08mr190715315e9.32.1797344266587; 
 Tue, 15 Dec 2026 06:17:46 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.45
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:46 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>,
 Mikko Rapeli <mikko.rapeli@linaro.org>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 10/10] hw/char/pl011: Implement TX FIFO
Date: Tue, 15 Dec 2026 15:17:34 +0100
Message-ID: <20261215141734.52419-11-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x336.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@linaro.org>

If the UART back-end chardev doesn't drain data as fast as stdout
does or blocks, buffer in the TX FIFO to try again later.

This avoids having the IO-thread busy waiting on chardev back-ends,
reported recently when testing the Trusted Reference Stack and
using the socket backend.

Implement registering a front-end 'watch' callback on back-end
events, so we can resume transmitting when the back-end is writable
again, not blocking the main loop.

Similarly to the RX FIFO path, FIFO level selection is not
implemented (interrupt is triggered when a single byte is available
in the FIFO).

Reported-by: Mikko Rapeli <mikko.rapeli@linaro.org>
Suggested-by: Alex Bennée <alex.bennee@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>

[Have the TX path in pl011_xmit create the callback on-demand
if it's not already present.]
Co-authored-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 hw/char/pl011.c         | 49 +++++++++++++++++++++++++++++++++--------
 hw/char/trace-events    |  1 +
 include/hw/char/pl011.h |  1 +
 3 files changed, 42 insertions(+), 9 deletions(-)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index cb24123fda..bcb1e94965 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -258,22 +258,37 @@ static gboolean pl011_xmit_cb(void *do_not_use, GIOCondition cond, void *opaque)
 
     count = fifo8_num_used(&s->xmit_fifo);
     trace_pl011_fifo_tx_xmit_used(count);
+    if (count < 1) {
+        /* FIFO empty */
+        s->xmit_pending = false;
+        return G_SOURCE_REMOVE;
+    }
 
     if (!qemu_chr_fe_backend_connected(&s->chr)) {
         /* Instant drain the fifo when there's no back-end. */
         pl011_drain_tx(s);
+        s->xmit_pending = false;
         return G_SOURCE_REMOVE;
     }
 
-    buf[0] = fifo8_pop(&s->xmit_fifo);
-    bytes_consumed = 1;
+    count = fifo8_peek_buf(&s->xmit_fifo, buf, fifo8_num_used(&s->xmit_fifo));
+    trace_pl011_fifo_tx_xmit_peek(count);
 
-    /*
-     * XXX this blocks entire thread. Rewrite to use
-     * qemu_chr_fe_write and background I/O callbacks
-     */
-    qemu_chr_fe_write_all(&s->chr, buf, bytes_consumed);
+    /* Transmit as much data as we can. */
+    bytes_consumed = qemu_chr_fe_write(&s->chr, buf, count);
     trace_pl011_fifo_tx_xmit_consumed(bytes_consumed);
+    if (bytes_consumed < 0) {
+        /* Error in back-end: drain the fifo. */
+        pl011_drain_tx(s);
+        s->xmit_pending = false;
+        return G_SOURCE_REMOVE;
+    } else if (bytes_consumed == 0) {
+        /* Couldn't send anything, try again later */
+        return G_SOURCE_CONTINUE;
+    }
+
+    /* Pop the data we could transmit. */
+    fifo8_drop(&s->xmit_fifo, bytes_consumed);
     s->int_level |= INT_TX;
     s->flags &= ~PL011_FLAG_TXFF;
 
@@ -284,12 +299,22 @@ static gboolean pl011_xmit_cb(void *do_not_use, GIOCondition cond, void *opaque)
 
     pl011_update(s);
 
+    if (!emptied_fifo) {
+        /* Reschedule another transmission if we couldn't transmit all. */
+        return G_SOURCE_CONTINUE;
+    }
+
+    s->xmit_pending = false;
     return G_SOURCE_REMOVE;
 }
 
 static void pl011_xmit(PL011State *s)
 {
-    (void)pl011_xmit_cb(NULL, G_IO_OUT, s);
+    if (!s->xmit_pending &&
+      pl011_xmit_cb(NULL, G_IO_OUT, s) == G_SOURCE_CONTINUE) {
+        qemu_chr_fe_add_watch(&s->chr, G_IO_OUT | G_IO_HUP, pl011_xmit_cb, s);
+        s->xmit_pending = true;
+    }
 }
 
 static void pl011_write_txdata(PL011State *s, uint8_t data)
@@ -328,7 +353,9 @@ static void pl011_write_txdata(PL011State *s, uint8_t data)
     trace_pl011_fifo_tx_put(data);
     pl011_loopback_tx(s, data);
     fifo8_push(&s->xmit_fifo, data);
-    s->flags |= PL011_FLAG_TXFF;
+    if (pl011_is_tx_fifo_full(s)) {
+        s->flags |= PL011_FLAG_TXFF;
+    }
     s->flags &= ~PL011_FLAG_TXFE;
 
     pl011_xmit(s);
@@ -700,7 +727,10 @@ static int pl011_post_load(void *opaque, int version_id)
 
     if (!fifo8_is_empty(&s->xmit_fifo)) {
         /* Reschedule another transmission */
+        s->xmit_pending = true;
         qemu_chr_fe_add_watch(&s->chr, G_IO_OUT | G_IO_HUP, pl011_xmit_cb, s);
+    } else {
+        s->xmit_pending = false;
     }
 
     s->ibrd &= IBRD_MASK;
@@ -818,6 +848,7 @@ static void pl011_reset(DeviceState *dev)
     s->logged_disabled_uart = false;
     pl011_reset_rx_fifo(s);
     pl011_reset_tx_fifo(s);
+    s->xmit_pending = false;
 }
 
 static void pl011_class_init(ObjectClass *oc, const void *data)
diff --git a/hw/char/trace-events b/hw/char/trace-events
index 748880ece4..48e6a4a6fc 100644
--- a/hw/char/trace-events
+++ b/hw/char/trace-events
@@ -69,6 +69,7 @@ pl011_fifo_rx_put(uint32_t c, unsigned read_count, unsigned rx_fifo_depth) "RX F
 pl011_fifo_rx_full(void) "RX FIFO now full, RXFF set"
 pl011_fifo_tx_is_full(const char *desc, bool full) "mode:%s full:%u"
 pl011_fifo_tx_put(uint8_t byte) "TX FIFO push char [0x%02x]"
+pl011_fifo_tx_xmit_peek(unsigned sent) "TX FIFO peek %u chars"
 pl011_fifo_tx_xmit_used(unsigned sent) "TX FIFO used %u chars"
 pl011_fifo_tx_xmit_consumed(unsigned sent) "TX FIFO consumed %u chars"
 pl011_fifo_tx_overrun(void) "TX FIFO overrun"
diff --git a/include/hw/char/pl011.h b/include/hw/char/pl011.h
index e806cf97e6..d9ab21b75e 100644
--- a/include/hw/char/pl011.h
+++ b/include/hw/char/pl011.h
@@ -55,6 +55,7 @@ struct PL011State {
     bool logged_disabled_uart;
     const unsigned char *id;
     Fifo8 xmit_fifo;
+    bool xmit_pending;
     /*
      * Since some users embed this struct directly, we must
      * ensure that the C struct is at least as big as the Rust one.
-- 
2.54.0 (Apple Git-157)


