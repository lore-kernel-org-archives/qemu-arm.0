Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F1C6606A332
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 14:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AoDc0qtI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdTLt-00048H-Ie; Tue, 15 Dec 2026 09:18:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLf-00044a-Vi
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:49 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLd-0005Df-Cb
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:46 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd84544573so5876675e9.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344264; x=1797949064; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=o62oaupqWrnbk7KpRG0UiOvqJe2N4rZm2xBc7bEbsIg=;
 b=AoDc0qtIctSX2v+T6MbmvD+Jri/BSssNW5aDS9QX7Hcwz7C1jjgxqMtghY3g2P01SF
 kOq6LO1YWVnXyoTeb5Uw3/nH6f6JyeSAltM3tMcsoZ3xVwr/7bj7Tkk9bIRiC1SFdfQ8
 5KtAkX+uEtNUNTiLvxdOopTHfp7OG+IIpVl8pRk3IWAycowmEbAsCXR18+FErDozp209
 jnnekZOf1A26EW4QN0Vf9cd+I34SdrP965GJAZPwg9qb777UBvoNnZZmckPhB7mh2wUe
 Fa2H3YdXXYFFAqHM2lDU1lo6k6G2Uz8L4E9G48vIuQ9VeUgYgW0R47okI5js5j2j/sd3
 8kCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344264; x=1797949064;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=o62oaupqWrnbk7KpRG0UiOvqJe2N4rZm2xBc7bEbsIg=;
 b=pvi/cC5F27YwEQtu1psTULVMVaCrX0gw9udU/SX/HwdTMP1P6YbXj8uQOVlZ+unmJw
 yjskTS5w/Ycj+CT+9ltfxPjHnjZkn+Sqlmra4bkW/Msvk5W1DH0cJ5AtudQAQO3fNiUW
 BhTjHCJfqOrTihdPo9uErZbjAVEMbWGEbUliQZAd7I6ZWsIT3DOqoLNQrYm1AkWWZwQo
 iF6Qz4z3O0wYv+o3O1GXqCEBMObc7WNVwQOOEWokAbS6d+IAdZqA2VYf1mOjk60EvO89
 W4Ve/HlZtCgOlN1mHPVimkiKhoEN/Cjv9wUB4CaGh+F/WrdlICurbicykj042re6UvPV
 4EAg==
X-Forwarded-Encrypted: i=1;
 AL+hErED1P5QOiz1X6O/2SHeMSaXWJRqEbbu78/hfMRzxHtTjOBKzXF6jVu1TSUrP3BG69WflWkoCjdTJQ==@nongnu.org
X-Gm-Message-State: AB4q+uH7I5x9xVaq9fQhomSjAwurXwCY1nTHJtX5zLnJ/g8eCZHsiwpV
 nhxq5104+L7tUuT6p/j64yoUDugja7km61I2TjnXgQK9gNemsHj17DYGpgFunbvsrI0=
X-Gm-Gg: AZFdTZeEgznSdSLooOUGAbyxMb0XoEUppiumAi/Wn/8kHyJrFgNgtDZwpeyHXjd/vkb
 a0ubGYYzJslxaVfOvlSGiyMp8eoMSh/gB5YhVpKXZZr8DiAaf3ZJas++oTs+p5NfhqtjnGgooAW
 yiNsILGeLtlIY70jTpYaTyoZ6NZIcQeQP+r8H27a64fwM6v9gG5B9WJg9Sd1gmXn5+dvpOQwfID
 /9Ro76l9VTMVjH5gOXOT2iq//8OapCHexVBaB85yGE8brrCWkqzMvZr7QjAc88EwFnSLNPQXGu/
 8A7Qv/X+JUL2HMhVoAJVR8IGKD40KmZBSHLFDhfcuiFT+lnUYYhP+IFzfZn9Z1wPL+j+nVVRba/
 iLjQUeEhmXSrAq/B0P0sBP1zDYijPRkLPuPQqJeLRNUif+3DzCIndIGnoF5LdA+MKnTdSUiyxyu
 3gf6u2O0/wiBJh+B+sDALfxvDnE0VwADwIHtyd+sx/6+doIeBWWC+OUaqtckBVvtsaN8nj/tNAY
 xvFWnPCL8LA03RSjNg+PP4K8TuzUVOqHqKw/awJjC76mUGxCY4kKyuOUo/53GNbFaIMWcpFPEf2
 yY6n8O4P88vhUv+YAEC5JJG+o/5zYwCgs+f8DUJ9bkU+rxhn3iYHqZhRLVL1/Q2FmP49gPt4a2d
 oJ7H1ocV7Q1epOlmj1cQBDUmnPn+nknDxVSOBqqOjn9PTcMHS/KTnHIDDZ4Iyj3lOgmBlN1zbU4
 gotFtEIOgOrbaC+qHHyp/b/ZMUHUkhWbNbuHlXbrD9cWQ5Sukr8+A+
X-Received: by 2002:a05:600c:3e0f:b0:4bd:8846:fc42 with SMTP id
 5b1f17b1804b1-4bd8c4ec53emr46404405e9.20.1797344263825; 
 Tue, 15 Dec 2026 06:17:43 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:43 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH v2 07/10] hw/char/pl011: Trace FIFO enablement
Date: Tue, 15 Dec 2026 15:17:31 +0100
Message-ID: <20261215141734.52419-8-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x32b.google.com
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


