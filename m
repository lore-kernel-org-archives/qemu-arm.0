Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822AE606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 14:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r1/C9mLr
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdTLu-00049K-N0; Tue, 15 Dec 2026 09:18:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLh-00044i-BR
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:49 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLf-0005Dr-NW
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:49 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so10268285e9.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 06:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344265; x=1797949065; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NyQAQQ2ZiGE4S4X0qeBi0d8qjFPiHj6gGCBAumVgReg=;
 b=r1/C9mLrijwBMBhs+Zkeq4uykw8i+4CchanjhiL4Hpn2Nah4UqIrtbmGS3oNPDJQLd
 lQvcq9n9pgVJOuZ1FYKt9HbFJKyF1RHFcdMmE3qkbvDweF0cWskY3KtkEhwXfHQZsb/I
 iFDo5gihgXc3YOc0pw9Tvio/VDsX8x6Phz8IcLrfWi2yFVHiLusJApeZrRWgI1zDnIG+
 g94WRnyJBTOLGMGdaeojlQxazoksKAgbhQAYYHdBGOcXKc6MlFTVkXmVSGzeqD1/BmaC
 j256wW9CteHs0jafSWoQ7rz+E3mhwKg//f7fHBpSflW9D7moDA1ynAXNP/JXqq6TUnFE
 p6Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344265; x=1797949065;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NyQAQQ2ZiGE4S4X0qeBi0d8qjFPiHj6gGCBAumVgReg=;
 b=uIYkM/aOVidlgHqdIcKAClC12lBDnmNrOP9sBnaIK8eZpR+zFoc23hoCLtIMb5CAHK
 Z74fGEHXCPTnTzp7P3J8d9Ds5YDi2PlWTODZYB5Jg+jvG7ozNvipbcRnmb63QUVt4kkX
 NhDRaXrMOFGOqLyFyUdgy0PHnyN6LGK38Q5wDEo8F6z4xa46wJ1JoSAHrV4RYIauB6op
 Qfx8J2egRI47OR+4ql+1qCN1jVslYzkvCbEsrenZILFZ0mwxrLqdqWAKdBOhOiJDFtw+
 BjXpPzRLkeGxhqlMej15NPBRhXeux+nRpmz2kBdIYNrKERU1c4omBaUExU2hYsuG/b4h
 e/3Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF19dCeaNDCQmlWv+WjtQ0GbBuPLqjOJF0ESc6v2mrxPZHf1jFXjRjyAbbsfcb8RMAP/60VoIb+hA==@nongnu.org
X-Gm-Message-State: AB4q+uEXmPJRmjLboeldg826Bx1S7DsrZr93S2cO49xEaAnJwjbSjVjn
 MApfJzsJxmceyWe8y/ABgtm4PBByNuTAUK8Ip1WJwjJzFq7veCqec0GboqyrFyqoH1U=
X-Gm-Gg: AZFdTZemxyQ2Ir0E0wqH3wgReFse0iew70hyPW23X1QRWfkONFBPj1MWPt23iTUuCjd
 Sf9GFtzvECCj1e79/A1H+EoXSvADrVoznZaDN6x1VtOZ90CIwixd7thXh064lW47N540dApUriW
 CfBaUsqtr9NWWOI4TdiG8xY64iHGFSe3/tB6x5bFVWPhor3SJIcBKw24AWutRTXljsGXnKZy0Q0
 Z/SCvNPZt1KHP+qqxqRn8ajlNGcBQfAOfcSIvavtHxLO4UrYYPQxF/OGv2ExBfFsR89p/wU/mjA
 9+KQHi5l+0tUeWdnGHPklRiUXLFPpcf+ad3Sf0Da7dY9yLHP9Vaou1gHNAdzNFopVpG0Dnu2n8I
 eajJquT272GoKcPgbMTA1F5+oGLlAKxBc0++bLKO60nHR9oWD/Oy5POfXOrz/4TcTRWybriNqQH
 ONEjEJxJ7Kq5FnCHXkfvKDaYOUOG1FFcbNehqJBG9PzV8NxN6ekFpjYq3OE6PO8+4c9QcIA/1sJ
 skkvxzuJ3+f7vHF/KXKm2HwMYBnjHbiDc09yPgkkNXgf1leQXJ8Wmi9g2FibA492aPpCu6QxRl4
 CFOOO4g10kQORW7duZxfd3gdlbnUSkjUbh60du0RM1VxFVKpF7hS6k3x8nghOigbtjfszLGByH2
 p+0/75op/vTaUd/6DI9OPiVFrusEAsskXSEWRIvEgTXhMe8xDQAiVOXqda3b96cbYMn3X0IaB1L
 BuYXJZSU1js0Frct3gVWPSHuFd/tOweKKQOM4kQlr5QrrRGUZBKHg=
X-Received: by 2002:a05:600c:c4ac:b0:4bc:1aec:987d with SMTP id
 5b1f17b1804b1-4bd8b92cbf0mr45587505e9.14.1797344264752; 
 Tue, 15 Dec 2026 06:17:44 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:44 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH v2 08/10] hw/char/pl011: Consider TX FIFO overrun error
Date: Tue, 15 Dec 2026 15:17:32 +0100
Message-ID: <20261215141734.52419-9-mohamed.mediouni@linaro.org>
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

When transmission is disabled, characters are still queued
to the FIFO which eventually overruns. Report that error
condition in the status register.

Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/char/pl011.c      | 22 ++++++++++++++++++++++
 hw/char/trace-events |  2 ++
 2 files changed, 24 insertions(+)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index 7afca32f60..ad17ad11c3 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -61,6 +61,9 @@ DeviceState *pl011_create(hwaddr addr, qemu_irq irq, Chardev *chr)
 /* Data Register, UARTDR */
 #define DR_BE   (1 << 10)
 
+/* Receive Status Register/Error Clear Register, UARTRSR/UARTECR */
+#define RSR_OE  (1 << 3)
+
 /* Interrupt status bits in UARTRIS, UARTMIS, UARTIMSC */
 #define INT_OE (1 << 10)
 #define INT_BE (1 << 9)
@@ -157,6 +160,18 @@ static inline unsigned pl011_get_fifo_depth(PL011State *s)
     return pl011_is_fifo_enabled(s) ? PL011_FIFO_DEPTH : 1;
 }
 
+static bool pl011_is_tx_fifo_full(PL011State *s)
+{
+    bool fifo_enabled = pl011_is_fifo_enabled(s);
+    bool tx_fifo_full = fifo_enabled
+                        ? fifo8_is_full(&s->xmit_fifo)
+                        : !fifo8_is_empty(&s->xmit_fifo);
+
+    trace_pl011_fifo_tx_is_full(fifo_enabled ? "FIFO" : "CHAR", tx_fifo_full);
+
+    return tx_fifo_full;
+}
+
 static inline void pl011_reset_rx_fifo(PL011State *s)
 {
     s->read_count = 0;
@@ -290,6 +305,13 @@ static void pl011_write_txdata(PL011State *s, uint8_t data)
                       "PL011 data written to disabled TX UART\n");
     }
 
+    if (pl011_is_tx_fifo_full(s)) {
+        /* The FIFO is already full. Content remains valid. */
+        trace_pl011_fifo_tx_overrun();
+        s->rsr |= RSR_OE;
+        return;
+    }
+
     trace_pl011_fifo_tx_put(data);
     pl011_loopback_tx(s, data);
     fifo8_push(&s->xmit_fifo, data);
diff --git a/hw/char/trace-events b/hw/char/trace-events
index e17622e69d..236ea7ddee 100644
--- a/hw/char/trace-events
+++ b/hw/char/trace-events
@@ -67,9 +67,11 @@ pl011_can_receive(uint32_t lcr, unsigned rx_fifo_used, unsigned rx_fifo_depth, u
 pl011_fifo_enable(bool enable) "enable:%u"
 pl011_fifo_rx_put(uint32_t c, unsigned read_count, unsigned rx_fifo_depth) "RX FIFO push char [0x%02x] %d/%u depth used"
 pl011_fifo_rx_full(void) "RX FIFO now full, RXFF set"
+pl011_fifo_tx_is_full(const char *desc, bool full) "mode:%s full:%u"
 pl011_fifo_tx_put(uint8_t byte) "TX FIFO push char [0x%02x]"
 pl011_fifo_tx_xmit_used(unsigned sent) "TX FIFO used %u chars"
 pl011_fifo_tx_xmit_consumed(unsigned sent) "TX FIFO consumed %u chars"
+pl011_fifo_tx_overrun(void) "TX FIFO overrun"
 pl011_baudrate_change(unsigned int baudrate, uint64_t clock, uint32_t ibrd, uint32_t fbrd) "new baudrate %u (clk: %" PRIu64 "hz, ibrd: %" PRIu32 ", fbrd: %" PRIu32 ")"
 pl011_receive(size_t size) "recv %zd chars"
 
-- 
2.54.0 (Apple Git-157)


