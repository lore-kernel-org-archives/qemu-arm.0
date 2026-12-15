Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E055606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 14:19:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dEW6ocNd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdTLt-00048J-T2; Tue, 15 Dec 2026 09:18:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLg-00044c-15
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:49 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLc-0005DJ-E3
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:46 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so7146535e9.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344263; x=1797949063; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KklnP/58fcSbPYnTssZNOCgM6DCi0DVBVswUG5eTC2U=;
 b=dEW6ocNdLIxNv6RCbt4cyJAi00/oRcnXH5WvUFv1K54S5ZDYpm5fXk/ROQqJ3Ic4gm
 eSm1JNZ8KDAg99MpF4fX0NblNIRJV6sFRQIoTfJYOdfOIbK0crj5EbMQBCVPTyF3qqaT
 tcb7g0wdJPy3ImRrziOv+A330R29sDWkfbpQc0XFiBYzDRe17G8bWvmZIdd36IGE1mpD
 zk1TO266OIZvZx2q95nqiiG6hVKbgXEculqosLNy5X39Y6NaGS0wxC7sRVSq+CaymTqC
 /GXTrhKyh9GsQx6Y5/Hsvf9HvNqMkgsTHaLNemBALtKJYoe6sy7F02xfbkTwiy1XcEOr
 jPaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344263; x=1797949063;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KklnP/58fcSbPYnTssZNOCgM6DCi0DVBVswUG5eTC2U=;
 b=IldCoI2zHqgTj9mMk2uS5tCWWonD1ObzA9IXTs9cwZalNSpvThY8454n48P6rKEZy0
 lR14T6GP5V2yd8RJPUXCPjogCQWwMwcT3higqH3RVD2O/sUV6mIUkn0DaQktyfBK/2OI
 +I6moSvXW4Y/nLP7RcSMX0ETB2l3KM6HoNIy5U/5Dk8qjcnew+v2e7B4n3jJbANqAxG3
 aeCvK7RoefMvZrG8zEUkHkOCT+HrclqhgRNdJb/O7Hca+H6eVtDSj0IKjCVPcx+wJnNP
 LhIv+HTzxhQpgaW4te+NhyLKSMqLHT5DqOgO18M65cKt9KLl02+H6b57kE2gDbfzFIpg
 264A==
X-Forwarded-Encrypted: i=1;
 AL+hErHCPYuxsSD5LexHt1VUDPDehXoczYwxd7ChnHcs6QVpRf8tVmrFIrtd4cw4I4TkJVVpKbQyRQDepQ==@nongnu.org
X-Gm-Message-State: AB4q+uE/XfqNDc3jQBBf4Z30wguqd9HjTmM+ActbyZn1Iwr8ZR2W18KB
 Acv7qUH8P47L9RmO/hcBQo57coOPdg7PhRgv0kOKkRpegqUGdWHxb4mgTO6iUhtnoBUELPKTrJ7
 XskzvTAg=
X-Gm-Gg: AZFdTZcLEqD1wJ8IleGMgErRJJoTnVgQqSyCuxx9rJATH2I07EbOgvm44LMDjjUjyOt
 bc/w02lzKZLHTfyb8q/cH1oy+Du316R6aHm0FREvMKcS0+vznnApEUga7Ve2V3MpcYdUSNW0TVu
 MOjHpNpqPxhR3j7Lr62YotOYMG1OwnUdVtMm8I0av1b3pAJNoxAH7POTa1CHoEXoQNVA8oCe+/A
 5rn6FQPcX3m00ZP80CSjsXJc1cpzA9rRi6zWqvNCG00RWI7DpBLFixZc+6RykgGsODxfyF1FCaQ
 uISWEYesFldymI9j/2uqqREpkU/y0wDUHI9mRFoG9d8IVJtO5wmJOUu4CEdxXA8aEVKkJSr6Kms
 Vk1fxxlGtLB/MeNMYcO0xu2Jul7p0rwFDGE+TnGQLcltqoqxE70PK8MQZKphb3/TJ/+qyHYJyTc
 IhreFhFOitD7v4FJu1h8FsfRsN2W1Kg4Qqy0332xWVsWhiti7Tpub4BSzdjaXg16/KiwI855vT8
 hdFOE5dF3DGS/58+OBMtOrI1EdsegV93kmqwD2WcF+k9LzNvnjk0RA6PK5w9dNQqovkHPqanosx
 CCFL7jpB9agfNiMOzGZI1S33X6j3XeHqCESvqYeAgLO2FZ3OnrCLuAgULdObZMBG0N4ju+5jLl4
 WKBevLqb+Csx7wDM8oM8vPu5H6xqAQ7D9cvMuOKMgnNvhk+fZrOzS6ERwHam9XP/r1xH90bziLI
 dpyFqCSZzthue7vrOVWZllV/lQnyJBIcxc83dVoRCVU8QLaJWV/nI=
X-Received: by 2002:a05:600c:310f:b0:4bc:450:d973 with SMTP id
 5b1f17b1804b1-4bc3689add8mr175361885e9.13.1797344262949; 
 Tue, 15 Dec 2026 06:17:42 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.41
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:42 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH v2 06/10] hw/char/pl011: Factor pl011_xmit_cb() out as GSource
Date: Tue, 15 Dec 2026 15:17:30 +0100
Message-ID: <20261215141734.52419-7-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x32c.google.com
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

Implement pl011_xmit_cb() using the FEWatchFunc prototype
to register it as GSource. While the return value is not
yet used, we return G_SOURCE_REMOVE, meaning the GSource is
removed from the main loop (because we only send one char).

Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
Signed-off-by: Philippe Mathieu-Daudé <philmd@linaro.org>
---
 hw/char/pl011.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index ba589a6d7b..2bc7d1fb06 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -226,8 +226,9 @@ static void pl011_loopback_tx(PL011State *s, uint32_t value)
     pl011_fifo_rx_put(s, value);
 }
 
-static void pl011_xmit(PL011State *s)
+static gboolean pl011_xmit_cb(void *do_not_use, GIOCondition cond, void *opaque)
 {
+    PL011State *s = opaque;
     int bytes_consumed;
     uint8_t buf[PL011_FIFO_DEPTH];
     uint32_t count;
@@ -254,6 +255,13 @@ static void pl011_xmit(PL011State *s)
     }
 
     pl011_update(s);
+
+    return G_SOURCE_REMOVE;
+}
+
+static void pl011_xmit(PL011State *s)
+{
+    (void)pl011_xmit_cb(NULL, G_IO_OUT, s);
 }
 
 static void pl011_write_txdata(PL011State *s, uint8_t data)
@@ -654,6 +662,11 @@ static int pl011_post_load(void *opaque, int version_id)
         s->read_pos = 0;
     }
 
+    if (!fifo8_is_empty(&s->xmit_fifo)) {
+        /* Reschedule another transmission */
+        qemu_chr_fe_add_watch(&s->chr, G_IO_OUT | G_IO_HUP, pl011_xmit_cb, s);
+    }
+
     s->ibrd &= IBRD_MASK;
     s->fbrd &= FBRD_MASK;
 
-- 
2.54.0 (Apple Git-157)


