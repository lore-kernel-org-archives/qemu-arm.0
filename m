Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF7D606A326
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 13:13:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=imEwaseP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdSK8-00040n-O8; Tue, 15 Dec 2026 08:12:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJu-0003p9-6k
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:55 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJs-0002J0-C8
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:53 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so5922645e9.3
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 05:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340311; x=1797945111; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tBbtlF1mLqyDikTTixlg4N4lTLSWgeOLXxS+h/ELDLU=;
 b=imEwasePD6fJpRPuD9EbXr1cdFIKFrIHgjsaPcyTvvPbTMj6OM3iiyhpxGtN3HqPJp
 OF2o7CAkAOMSlvahyvP4lV1cOxTqJ1rTwU1Xul687xl90J8x8j4CKIJcCx6PvK68WRbg
 OKwFkXGdlmsAejEwPIqVomJoPki92oWuIJk6U+8omqVkl7qk4e5OPNNF7Q8cmE36m9X7
 ke6Q27u2M4iq0XVop4utI/tHGoNJhRnijQNAXNJ9iULWNq9QFA1QtEfZ6Er0KP6rajay
 CavYEVJ5AYP1W1iZndyTEDxsWf5K8ycAkiuP/KSiifHFDYyycLRivnLAOwlBibhxbigf
 tAlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340311; x=1797945111;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tBbtlF1mLqyDikTTixlg4N4lTLSWgeOLXxS+h/ELDLU=;
 b=2L3VJYCjWzwiHvx+HKrC+e/vFZPOOe8kwTgByj3fynZfJ8iIyjlyAYk1leG0Kn5lWJ
 9jNNp7JhbsChcnVV2i8t1l/x216U+am3zy4cL69qV70jn9Sw4eNZaAPhyuHzlvepg3Yf
 uBI46YEPQXDdvc1Xgg2lUdMlgJNOZSNJvmPZcN8IFkPuKPt92VoEcDNjwshWYfrURE+/
 6A9KtLPpceA/vVHcf03Xrmqo7w/Pdo4z/aIdU/Q/4iwan6B8yOfFLrZ0s/45A/yCfIIa
 SzjmuxlJYD0QtbmqI0En8fWzTr6hRx0VXBBTW1jB9U2OkjcKv8JVQe+Bff4KMPSpjKK1
 W5fg==
X-Forwarded-Encrypted: i=1;
 AL+hErHWcGItBPNB9fAarDWCLvVUPFf9/T+/9TSYyEAUTWroAANO9GeiTKcIQ1jwZgCM8p56TUX8RgLFLg==@nongnu.org
X-Gm-Message-State: AB4q+uG1oLok9Y6CYh2+T6CT8U4lvOMndcMYJSMiUnMnIN+O3i7cAwKt
 QxxubYU4z1L5rgvMZLC0QCYn6L6QOccryIfhvc1kaB8yknCUi3tgJcXKwLFm9QGzHYQ=
X-Gm-Gg: AZFdTZf+u+49RGwoyfnVKAGA2BqtMOBcUSUlqSQ31i1co/BBeovGzS3/x0b+piPvoBN
 LJWI930BTWjzRRxucYO9qm/EvTqf6aezyaEqRX3ILSYxtIiqzHHpA49g7OmbS0kERjwsXT+wkVG
 Lu9olI0/Yv+2FTREMp8E4wZxt16j91Zp0Bi7jvePozT7bJmM62mIlRfw5o43zHT9SbAc9/SbWaQ
 tudRooCPBM6R0LEvsOPfh5GGoEOPZ7TGyqFWT3C9B6wjjZY807DinX1Ou1Lz6zZ8HLfT3RHUlBs
 NgoG3vO1de/pevxDhJp5nrE4vuExK4bDWrLZJo2X2e1BTWz4wpya2gZnZdusTRETucZA/f7owwB
 G0BDp7pzcjokHMz/T+v6VPv7OEg1UehUSsS3s9bKhgJPBG/au5FjUz4mEN3sqcY01KkZiUYpZB6
 z6iqiEIKYQEasx+gpsSmJ8OOnLczXLz0XzgiZ1+fo811EfwrOwID0gpIEQXi4VuSUFfPfAPzAMe
 QCDCppfCg/sihdSvcYrn551ROr1fZvPgEXgsGr8BbPed4Z4AKp8l+y66eKCjKp7peOQf6Vwzdxy
 XvLjvye0a9E6VosTDH61wTUPCogEkjc+k8fA70sw7dOvNLvYiXHP9iqfx7LEWN2JEOYJSB35Vvv
 a6b65iQUy7e00JIrrcE/oVRbKMebqff6SDrVLeVmkLmBvwRcftkAJSZhgNPWNP184Q0cKAogFQb
 MQ3phrCBfPkG3USe7knA2EfV2X3DliUjY3BqpCILWYbBEm8CjaK7M=
X-Received: by 2002:a05:600c:34c7:b0:4bd:812a:58f with SMTP id
 5b1f17b1804b1-4bd8c100c91mr37836915e9.4.1797340310693; 
 Tue, 15 Dec 2026 05:11:50 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.49
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:50 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH 7/8] hw/char/pl011: Drain TX FIFO when no backend connected
Date: Tue, 15 Dec 2026 14:11:40 +0100
Message-ID: <20261215131141.45430-8-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x329.google.com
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

When no character backend is connected, the PL011 frontend
just drains the FIFO.

Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/char/pl011.c      | 13 +++++++++++++
 hw/char/trace-events |  1 +
 2 files changed, 14 insertions(+)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index ad17ad11c3..cb24123fda 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -241,6 +241,13 @@ static void pl011_loopback_tx(PL011State *s, uint32_t value)
     pl011_fifo_rx_put(s, value);
 }
 
+static void pl011_drain_tx(PL011State *s)
+{
+    trace_pl011_fifo_tx_drain(fifo8_num_used(&s->xmit_fifo));
+    pl011_reset_tx_fifo(s);
+    s->rsr &= ~RSR_OE;
+}
+
 static gboolean pl011_xmit_cb(void *do_not_use, GIOCondition cond, void *opaque)
 {
     PL011State *s = opaque;
@@ -252,6 +259,12 @@ static gboolean pl011_xmit_cb(void *do_not_use, GIOCondition cond, void *opaque)
     count = fifo8_num_used(&s->xmit_fifo);
     trace_pl011_fifo_tx_xmit_used(count);
 
+    if (!qemu_chr_fe_backend_connected(&s->chr)) {
+        /* Instant drain the fifo when there's no back-end. */
+        pl011_drain_tx(s);
+        return G_SOURCE_REMOVE;
+    }
+
     buf[0] = fifo8_pop(&s->xmit_fifo);
     bytes_consumed = 1;
 
diff --git a/hw/char/trace-events b/hw/char/trace-events
index 236ea7ddee..748880ece4 100644
--- a/hw/char/trace-events
+++ b/hw/char/trace-events
@@ -72,6 +72,7 @@ pl011_fifo_tx_put(uint8_t byte) "TX FIFO push char [0x%02x]"
 pl011_fifo_tx_xmit_used(unsigned sent) "TX FIFO used %u chars"
 pl011_fifo_tx_xmit_consumed(unsigned sent) "TX FIFO consumed %u chars"
 pl011_fifo_tx_overrun(void) "TX FIFO overrun"
+pl011_fifo_tx_drain(unsigned drained) "TX FIFO draining %u chars"
 pl011_baudrate_change(unsigned int baudrate, uint64_t clock, uint32_t ibrd, uint32_t fbrd) "new baudrate %u (clk: %" PRIu64 "hz, ibrd: %" PRIu32 ", fbrd: %" PRIu32 ")"
 pl011_receive(size_t size) "recv %zd chars"
 
-- 
2.54.0 (Apple Git-157)


