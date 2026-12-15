Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41546606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 13:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VbMLdQmH
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdSK8-0003zy-38; Tue, 15 Dec 2026 08:12:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJt-0003oj-CG
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:55 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJr-0002Ic-DS
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:53 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bc36889656so5691445e9.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 05:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340310; x=1797945110; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NyQAQQ2ZiGE4S4X0qeBi0d8qjFPiHj6gGCBAumVgReg=;
 b=VbMLdQmH6kY8P0LsmXu0wuwy1nMOs6DHip9+H3f0kD2EArLs5VW0H1lp9bg6QpGNef
 WjB6ea/SNBQBqLfQacPCXoEDahTvVuFkfc88J9INsEJiQ0jxFTXpLPeCsPLKOQJHi7rt
 n34AMPR4RVLc/dTE2VV102e7WDcefkIqbAndUFJJcmX5kVV3PqE8Lrjk4nbuyj3TySwr
 XwI8MDNqPpuDvfYNcyaCQXPVH8N3uqX5+BTZtcFCzOHH7mMOjRpJUdh0Y9ulOGLVE/w8
 t0iqka9+d1icdU8vpkXoSgMqQx2P4OHCrXVUibgkw7xz8mNpxtEA/90GJwgbroW0c/30
 Wb+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340310; x=1797945110;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NyQAQQ2ZiGE4S4X0qeBi0d8qjFPiHj6gGCBAumVgReg=;
 b=j5IEu2Ph3usnwCBuXqFfYJKxP4hBxxrlpOu0K+ev7DtorGI5PoAWG3Rg4dulEGVrIm
 6tcG/DYmqJetnT1UKIzPIzprx/k+USkbYJXFfhv5VXBSJ/SlmLPZ23V0vW7oM0XZhelz
 kuSjU0mxfW9wsWVpNNZUZWhEuYHBB9o7XigaQ1VK105ef12f/oPTWfZpsgjXq58DDfKT
 W/HrMdlxcM69W2HRU53dm97fjsmVqq2aQjVGxwClAZ/p/GFn+wkUTlRIVrMu6oBYGUSk
 TfubgxmXgcW2jEJUoOyfOjWJ0JjJPIzipSCkJQ017mHNr5WBkaWxrf+C6FJLgmCHg70S
 QYnQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGIENuRBtFm5o1XMpj2BmPtPwwFou3gtIiDT4B0f4bJRxtQVdva1GdHqxwl3Iklh/hsUFRiiJWYlA==@nongnu.org
X-Gm-Message-State: AB4q+uGYks3OQozmcJu+FiD7QK8yTopktjCYGQrl7b4IHd8IA/Xv2RgY
 NieJsPE3Y59aDiB4IKya0TTZWWSr4JdcyWampdVqlyQh9iLMaUEEtMb5tfQEubwh3x0=
X-Gm-Gg: AZFdTZccJwv//S7PyB8HAtliSAbtfKW0DrFKSZ8LD/oCrLq1dK09YHSumDq7TrkDRf7
 tb3iuaW6Ug/W95QbpmSjwmDlmtWFSLfQ7CED7fPNIh05fuD75UV7xEc9k0y8XRKUOd8qr3FxT4C
 SZXdLrFcLjn3UFpKQbhRmvjabNGEipIXTO/9v6HgRDvtdVd1ki9d3R7lPQLlY3gD5n0dV5kYN/A
 TTkOYGGj/UYzt6sSodeRiCfo6WVWmnDPPhRv4s/cthl/jAtSbDMd55qBsmH7niReD/DjNJVYAbE
 dqGtZzFrZh6Cwr80u7Sy3WtyHNXaDJh9cWRnNlFMvhV+usr4Q4f4So+h6P5F7tiNHTQuup79L/m
 PI3dX6TfKpW7W6N/Qdzdh37teSqpmAH8T3zviMNJ7+MIeaurgMKIgjmC50bg5YB8LW0UP63/hKr
 lshEIcRdNK/IBFC4z4ySS/EqYAZUpjywzgz0vqMvX6jMNOjByhexpcT2yhrkD7QCs68NmknjFwV
 d7UZJfn50oCEHdY//d9ELXtq8s7AngrXCw98gjXe7DdqKqxWeLo9DUkLZPYB77FwG7RxzwnmxSw
 HS4NTyanoEj1YdpxgZvUnuuGGVMK/20sfcoRW56a0tS5Fi3qcs2WWZXYAA6MzPcYt8/RjXq2e6/
 vMFDeRTGp6ATDB24UeCjIwp/SI3jzPO2n2FRT4778XzT4lHrzd2vCTkLvHc/5zzzz5kSlZ8DQcw
 ODeOZ1ytU+uV20iDPnqEG68o8EvIUh2VTfPwrT6Sh+EoWojl44lRo=
X-Received: by 2002:a05:600c:a205:b0:4bc:38f2:701d with SMTP id
 5b1f17b1804b1-4bc38f27151mr117769755e9.12.1797340309790; 
 Tue, 15 Dec 2026 05:11:49 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.49
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:49 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH 6/8] hw/char/pl011: Consider TX FIFO overrun error
Date: Tue, 15 Dec 2026 14:11:39 +0100
Message-ID: <20261215131141.45430-7-mohamed.mediouni@linaro.org>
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


