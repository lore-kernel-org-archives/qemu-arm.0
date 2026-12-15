Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264F6606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 13:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ya3dyUQj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdSK8-0003zw-2E; Tue, 15 Dec 2026 08:12:08 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJs-0003oH-V8
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:53 -0500
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJq-0002I7-Qk
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:52 -0500
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-4deb7e5518aso549568f8f.2
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 05:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340309; x=1797945109; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=o62oaupqWrnbk7KpRG0UiOvqJe2N4rZm2xBc7bEbsIg=;
 b=ya3dyUQj16mWAXRWPhWM9e7/UDNYEmMfyHL7DbEs0WlDH53r3OHWJhSM2VME2LKmDh
 4hTEsv2bpVTOdrJikE4v5B1wf183cci4YqlzEdlng8pV6aD1HIbiNGHFNh24GY5Ly36c
 O4iDWisb2GpRXyG/W0+7TLxsTSQqFOMPQjErgarWO40Xi/1QuYmFp2CvM8NNpgnzkx9X
 wgTkOuLIWYr0cTG0E9esMChbBxo6mCuBfHRuhjM69dWPd+IN1Ev4WzwVR1BZSivcsA76
 w332MfxAlnueVbU2Dmve0yFYGLiasvMP2dy1CsoOVqGJFLQFbntpfUq0jLLGek3vRDGC
 A8ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340309; x=1797945109;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o62oaupqWrnbk7KpRG0UiOvqJe2N4rZm2xBc7bEbsIg=;
 b=nzZlog9Mmo3WZ+brFnutVcxnwQiY0fvooxT3vPqdYpsGiP4sPPOpHTpIm0fZ3uWopp
 C8VurnxxdoYFJaUVoXVSE9ztS/ebP19lkvhy0a98EF+wDDKK/2y84jPN+APilzQnhvxN
 qrHHRH6pPi40sd37cuXJ3qD9bSS0av3ld+7xQojmBB221I8JPQonG9F7803qyuZlQjvO
 TToJ0EzixbCb4D1xPEGtMUyFike/EqxVjSx8POD0jWNyQ9StJyUdZDIJe/74qSTenbGq
 Rw7/X41fcnbFghh73Y1f5owaoKfriuMFuxFrLUbkuhAQSYO8vtClNgBxw9l1P9wHfwFp
 E9Rw==
X-Forwarded-Encrypted: i=1;
 AL+hErG66b8Ca4iwMbCW8Wu9RWgfSNDWlu/MelyqNeqouQESg+yj+FEH2P0ojlAKDtK4YYyjQlztXrjySw==@nongnu.org
X-Gm-Message-State: AB4q+uHS4m2hWHC4g5vaNxAfFSlPaZSee5cpZSv8+IhsgM1oumSJyPsi
 WGihMpAzHZG9CihrJH/hERpR7yMVTVklpB/4yPmYnGf+TyWnxx8emyPNWeEWH7HZiDc=
X-Gm-Gg: AZFdTZfexIXCAU9y3WrKmHY6e81MyNEt6taQITRxh4qozv8tVYSh88pM2CskK4LR/vl
 7RUgSxSPN3YBOHw1RWazgvYqKobKjfvfLa1EWDHXVP8RxQb8yX+lzHv55gvJ/K9csgefMS4ey3n
 YtaJmYpDJU+WCxWRB3HRSAUTT/qVzPJEhdcE+FV5/snwF0K8of2xuTdInMVldlTY6J4LDRXwJRQ
 3u4OIk31F969xrNMTlT1V7bQvJRNTXBTGHL2/lwGrkv3qgFnY0fv2btkmRefzj+CIlN2VASw78l
 qcgGSEScUdm36lCRHPVvG3vw6DCYSa6mBAt3Hxx83sBWFNUuwf9xPl5jGxVKsYr9sGEInHIQTV+
 3AY1vxKnh4eSrrNnDx4WZQFLkpRnn/IgY0/Q67dcL+ZCSnbpBg5Vnzj0lGDliGRRrw2C0TLLlpK
 RkmpUn4zcV1CjXF/RD1eEStczT28GYZS9P3BLEaGYHJvn4XjV3i+vlXFILqcCF5OWHTVg07464W
 R+jdLxP9tKTqZS56Zcc8a4yBNjYn75YJbSfPuFw8fzgc4dMSkZlL7ia41wrLEWM2HlMcE6V8kSV
 eKAEBPv68dy9SnMPNVGfLdz8gzTs3sExUNphIJ9aJtorO5sRdLnd2VcqXpR3mBFxkJSzgbA8yHt
 1mtIEAKrV2ztEZIuJgAtiZFr3UDwyi7UFdjpKjZWjtFi0aj+y6PlfyXTK3Du2e9OZbSb2l9VKTH
 W6lv8oNTGwfY5K76sUoSY7wjPr14QycBJFl6g4TfI21QYTvANzjQIJ4/Zsn01f3nasqbetqFnn
X-Received: by 2002:a05:600c:8012:b0:4bc:2e89:8cfb with SMTP id
 5b1f17b1804b1-4bc36817ef5mr179566355e9.2.1797340308943; 
 Tue, 15 Dec 2026 05:11:48 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.48
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:48 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH 5/8] hw/char/pl011: Trace FIFO enablement
Date: Tue, 15 Dec 2026 14:11:38 +0100
Message-ID: <20261215131141.45430-6-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x42d.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Philippe Mathieu-Daudé <philmd@linaro.org>

Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/char/pl011.c      | 3 ++-
 hw/char/trace-events | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index 2bc7d1fb06..7afca32f60 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -500,8 +500,9 @@ static void pl011_write(void *opaque, hwaddr offset,
         pl011_trace_baudrate_change(s);
         break;
     case 11: /* UARTLCR_H */
-        /* Reset the FIFO state on FIFO enable or disable */
         if ((s->lcr ^ value) & LCR_FEN) {
+            /* Reset the FIFO state on FIFO enable or disable */
+            trace_pl011_fifo_enable(value & LCR_FEN);
             pl011_reset_rx_fifo(s);
             pl011_reset_tx_fifo(s);
         }
diff --git a/hw/char/trace-events b/hw/char/trace-events
index 449834eb59..e17622e69d 100644
--- a/hw/char/trace-events
+++ b/hw/char/trace-events
@@ -64,6 +64,7 @@ pl011_read(uint64_t addr, uint32_t value, const char *regname) "addr 0x%03" PRIx
 pl011_read_fifo(unsigned rx_fifo_used, unsigned rx_fifo_depth) "RX FIFO read, used %u/%u"
 pl011_write(uint64_t addr, uint32_t value, const char *regname) "addr 0x%03" PRIx64 " value 0x%08x reg %s"
 pl011_can_receive(uint32_t lcr, unsigned rx_fifo_used, unsigned rx_fifo_depth, unsigned rx_fifo_available) "LCR 0x%02x, RX FIFO used %u/%u, can_receive %u chars"
+pl011_fifo_enable(bool enable) "enable:%u"
 pl011_fifo_rx_put(uint32_t c, unsigned read_count, unsigned rx_fifo_depth) "RX FIFO push char [0x%02x] %d/%u depth used"
 pl011_fifo_rx_full(void) "RX FIFO now full, RXFF set"
 pl011_fifo_tx_put(uint8_t byte) "TX FIFO push char [0x%02x]"
-- 
2.54.0 (Apple Git-157)


