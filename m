Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DD6606A31F
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 13:14:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ob7K1YQs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdSK5-0003wt-Ep; Tue, 15 Dec 2026 08:12:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJr-0003ma-K0
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:52 -0500
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJo-0002Hd-V7
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:51 -0500
Received: by mail-wm1-x32f.google.com with SMTP id
 5b1f17b1804b1-4bc28257948so7543045e9.3
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 05:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340307; x=1797945107; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kR2FcddjNbQszS9xYNyFFApmPrF3crrVZY35TPMKRLg=;
 b=Ob7K1YQsomtNeLQ5EO8w/Nli0Mee34Xzj8SwopJOe2m+SNqgbMWi37LuauwvQhIXou
 45GPO0dChPpyu533r482niJKBA02P5XlmYFsBRIOeqsERQTX3/Oo5jtiPxdmpYstsq1Z
 9Y3xdeN29LHFo6fRIMMQ4X4FY2NTJmL0R/VMOj7VSVdpQCZVoDBp7sn4vorpvDODZZdu
 fnz/GAXk2adK1Epp5hKTDYPx6jzOnWZ91OOPI74r/HBD5lLuzQc7NtM4RFtgunPIwVdI
 4I1LEZsLw0z5N9fJcYbW0Od4U1rMDQJD+Cn5mBslaE15X7Rmjqjnot/fAOYOgtLZLCIy
 wV1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340307; x=1797945107;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kR2FcddjNbQszS9xYNyFFApmPrF3crrVZY35TPMKRLg=;
 b=YHOVjwUnfaPJ/1GH9SsEVm6hjOXrLpbXabfmnxkP6oSN9E4/zTQDgXa8hjy8np6ara
 wRSiTFY+UF+50kjAjg5JKHBHn7gOhO0+sQL0TiJ5un8ceL1IjuX64IRITrCrFwL24cUx
 bZIHssfXS5OZe7aabvanNqkAasyh1JtAd90tQi8uN8sNU/omIOxMqYWYO3VrsjEufZNS
 ig8bd8umAfyGbmLDuNKHBmu5fVGSXdoF0H/M5bgXZY6HIZ/Y/gBRbyp1HLWcM6Luu3Uh
 T1FZAY8eJK/8JEYQSAtEPUhf7VzVfRCILaotGNzWEtqi+fOhWB32bIqAZdhW8LDXnDli
 KQYg==
X-Forwarded-Encrypted: i=1;
 AL+hErFCyPx7f5j1L4qYnzZT20KyZumgl2/yS8nV0S3Dyz335PU+RV+Rhpq78R0ElfOcEA8dPTBcRsyB8Q==@nongnu.org
X-Gm-Message-State: AB4q+uHlN7dgOxFSITseZKH7cbrQ3XbxIQGDKJWirN28JN0e+UQOeJx2
 tsyFEOGqUN0OIQhSr1ZcnymMSJU7OQ407l9XxspkzENzuNodji5PbMymT9J0sesPtYo=
X-Gm-Gg: AZFdTZcdYUnoJCUUvYkgUVxoytfRSz0wtJiWRKpMWMH61/Ho351a4mxOu3rBEHdbABi
 ez4RlLT/wfOG09OZ0NrIszQ1FpWUtPXCWGWnYsmA4pkUQYraSBddGS1bXu/oFpVqlPTYYGMlIN9
 nuPHuooPhAVWCSN+sj56MVnYM+z3szypMSGDo5fz9rNQwa4Ksi0yVkfbBgQEq8RuhxsR2qK5TzB
 G14p9z6hJ1eA6n5NdhCTj1Imfs7dmccSzLwzSKcg0hq8mOsKbjPxYSppTxUO+5Ugd6aVsPQCajH
 XdcjBAbgFxZ8qDtCF8Lzyv0gaFGNDIPmh/uoypocpo5k4a3wM0gk0pam7n8hph1OQzqYPh9+TgD
 p6HI1x0w6HWkIYqUI+CbT+6MOvF1I0KzAHeuf3pF65g1/88Xon8RqiwyMpoL/svL0hhef7Acodf
 IaEQT5bD4ZZgv1qDiDFBeKAs2ZpBCtFwMPczDkRGpUllVLnbtxUOrywmxf7ZYgbPKhSQPtujHP+
 sxB0NWYHaiZ405JOIX8hnNMZxhLRcdhkeUoVwDe+hhUDy7FzQMuedK+avcAibCkUQMVY8bsQHPJ
 YsdIOa8KuvvnLIP5wWo55Xi+ayvgDmG9S+WMoCjvZpAsjd5tZnIRuVyct0h2MhE2OTSWu/upLMB
 /AjUK1pN7Tw3j2TWbhZAdHqK/sYnRhYxIHWWnGbEVueeCnV+DLxY+HLR9v0qQ8xYC6mj91McZQA
 kpsUT6iZOJgezg9eySg6+ecqbpmRlO1fzfB+s6k6LyV168dtoyufM=
X-Received: by 2002:a05:600c:5246:b0:4bd:8168:edb4 with SMTP id
 5b1f17b1804b1-4bd8c50829bmr35241735e9.35.1797340307136; 
 Tue, 15 Dec 2026 05:11:47 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.46
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:46 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH 3/8] hw/char/pl011: Introduce pl011_xmit()
Date: Tue, 15 Dec 2026 14:11:36 +0100
Message-ID: <20261215131141.45430-4-mohamed.mediouni@linaro.org>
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

Extract pl011_xmit() from pl011_write_txdata().
Use the FIFO to pass the single character to be transmitted.
Update flags appropriately.

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
---
 hw/char/pl011.c      | 43 ++++++++++++++++++++++++++++++++++++-------
 hw/char/trace-events |  3 +++
 2 files changed, 39 insertions(+), 7 deletions(-)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index 04b69c4a36..ba589a6d7b 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -226,6 +226,36 @@ static void pl011_loopback_tx(PL011State *s, uint32_t value)
     pl011_fifo_rx_put(s, value);
 }
 
+static void pl011_xmit(PL011State *s)
+{
+    int bytes_consumed;
+    uint8_t buf[PL011_FIFO_DEPTH];
+    uint32_t count;
+    bool emptied_fifo;
+
+    count = fifo8_num_used(&s->xmit_fifo);
+    trace_pl011_fifo_tx_xmit_used(count);
+
+    buf[0] = fifo8_pop(&s->xmit_fifo);
+    bytes_consumed = 1;
+
+    /*
+     * XXX this blocks entire thread. Rewrite to use
+     * qemu_chr_fe_write and background I/O callbacks
+     */
+    qemu_chr_fe_write_all(&s->chr, buf, bytes_consumed);
+    trace_pl011_fifo_tx_xmit_consumed(bytes_consumed);
+    s->int_level |= INT_TX;
+    s->flags &= ~PL011_FLAG_TXFF;
+
+    emptied_fifo = fifo8_is_empty(&s->xmit_fifo);
+    if (emptied_fifo) {
+        s->flags |= PL011_FLAG_TXFE;
+    }
+
+    pl011_update(s);
+}
+
 static void pl011_write_txdata(PL011State *s, uint8_t data)
 {
     if (!(s->cr & CR_UARTEN)) {
@@ -252,14 +282,13 @@ static void pl011_write_txdata(PL011State *s, uint8_t data)
                       "PL011 data written to disabled TX UART\n");
     }
 
-    /*
-     * XXX this blocks entire thread. Rewrite to use
-     * qemu_chr_fe_write and background I/O callbacks
-     */
-    qemu_chr_fe_write_all(&s->chr, &data, 1);
+    trace_pl011_fifo_tx_put(data);
     pl011_loopback_tx(s, data);
-    s->int_level |= INT_TX;
-    pl011_update(s);
+    fifo8_push(&s->xmit_fifo, data);
+    s->flags |= PL011_FLAG_TXFF;
+    s->flags &= ~PL011_FLAG_TXFE;
+
+    pl011_xmit(s);
 }
 
 static uint32_t pl011_read_rxdata(PL011State *s)
diff --git a/hw/char/trace-events b/hw/char/trace-events
index e387c8853f..449834eb59 100644
--- a/hw/char/trace-events
+++ b/hw/char/trace-events
@@ -66,6 +66,9 @@ pl011_write(uint64_t addr, uint32_t value, const char *regname) "addr 0x%03" PRI
 pl011_can_receive(uint32_t lcr, unsigned rx_fifo_used, unsigned rx_fifo_depth, unsigned rx_fifo_available) "LCR 0x%02x, RX FIFO used %u/%u, can_receive %u chars"
 pl011_fifo_rx_put(uint32_t c, unsigned read_count, unsigned rx_fifo_depth) "RX FIFO push char [0x%02x] %d/%u depth used"
 pl011_fifo_rx_full(void) "RX FIFO now full, RXFF set"
+pl011_fifo_tx_put(uint8_t byte) "TX FIFO push char [0x%02x]"
+pl011_fifo_tx_xmit_used(unsigned sent) "TX FIFO used %u chars"
+pl011_fifo_tx_xmit_consumed(unsigned sent) "TX FIFO consumed %u chars"
 pl011_baudrate_change(unsigned int baudrate, uint64_t clock, uint32_t ibrd, uint32_t fbrd) "new baudrate %u (clk: %" PRIu64 "hz, ibrd: %" PRIu32 ", fbrd: %" PRIu32 ")"
 pl011_receive(size_t size) "recv %zd chars"
 
-- 
2.54.0 (Apple Git-157)


