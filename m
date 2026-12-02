Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98634606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uoqzvs6W
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYh3g-0005lS-74; Wed, 02 Dec 2026 04:55:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3a-0005ec-Ty
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:23 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3X-0005Yu-EU
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:22 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8d9a1df134eso1036386b3a.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:55:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205318; x=1796810118; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=t7+xHCIwBnXA7XaJkp0KvEIF7Fl8bK1TUSB6wE6vmGg=;
 b=Uoqzvs6WfvdN7lBm+rfMwGN/wvrViAnHsqSGeaT7O5/+tb7pzKQD7AgoOCEyhrG6zz
 QsFdk6uGw5xSzFVx7GG6ZqXb+FMJXE3Ux8m8qDvZNi9IizOdqpk/iEW6XvPE0gie6WkX
 7mKczVA0sP1mjKno0Bgu+5xFiT+PLv9avo0/DcWTJmHpOxNPGjCKn8ot9SxoJP2B9m8L
 ojrrIqkjZnOLgZIXtyUOje05XN+PIyV4aspYRkycJmTo6qQj8mZAIBJPOaQzL4nBGa/M
 E3htWpE03RvxNjEXZyvP3K3xe/pu87Mw4PPXW/91H3o6AwRGCX3yqoouttK08vNgBIYA
 Oahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205318; x=1796810118;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=t7+xHCIwBnXA7XaJkp0KvEIF7Fl8bK1TUSB6wE6vmGg=;
 b=hz017rf8jNKpwA5KfBcDX7gwqtNvEn1da29KnyPSrE+ZnJMYcBufQLHhVl5x3cR0Tp
 1InzK7h6Ch74KA8nwAPyzsuvEP1AcLL3gbZAt0YyJu3/zbC8+XbLXxdo98knQkXdP04c
 zw2HY+SsrGp8wdBFEyqq/sAb2OCxFmcZpw/w/GNOUyweBrgBuI72JBzYZuDPsYTnVx1O
 3KloIe7hULlLiDXGzZ0JHJ4Vc4reNRu+Oki42/evqx0rLnzlmdliuogptgscfiAmwlPy
 bPtZZGgf3WFZ8JejTMY1bBuFL/cljJKRQ7PGF8P8JavrNYSRC6HL9LtjCsw4DIGye54O
 aJBg==
X-Forwarded-Encrypted: i=1;
 AL+hErGsqiL9awok4Qb6yevf7nN5wkDNGR6J1ZLq7FyZQDaFNM2UPlwbDfOn55Kl466mWZPRysdXnBXSwQ==@nongnu.org
X-Gm-Message-State: APuU4Z9ySB9pFx5gFk4W911vfbBvwEb+03AwbfBHq2Ot0Hz6JHHBmRfg
 iXD7ACG3Wx5NsQt+cjGM58fMCXU2u1PeEHSr0EBCT2xOptF4x4Y1zR0D
X-Gm-Gg: AZFdTZeYotLSavrFHuZilmH97lD6/ruKwp+sOZOez5Di0f/XOzLi6fn9zWIGit1Ze35
 hMSs8N/hsREPA/ClTxEphPNaF+EUO2dvN55WeRlrxSyoc+gmbWb4JrKa5I0bGJlZbHmhQzhGso3
 aALYu0Fac8PDIngvW57kQXbILuQhkQjUbfWCPOgE+dgSMLQL7YjSXXOuruf4p1c56gcCO55IN1x
 jeAoQ22TljDBJlQXLqTbYU27Qw9En5NF9uuDH9Bh7YW7gk8OTFrm7RmkdetrLSRFLlR45gn+ttB
 PZERpKTTfnd+CSmQTukrsrZJ2dJZzv4VWMAXcZxCtKBciWmuGtZPvSX4WO+K6LQtOjm2OqXa3Y6
 mwNY9QGMFNRjHN6zbNhpqyiJcmjDhFA/ES4zdpSTVjZiqH064WUvRMb1UIJLKQCO7w5da9rTOGm
 XBxuO4HvgJ6hYBywt1tD2dpdbg3bXj/9biD96Wm4Kups24/5iVpHZWRbXb2hM/UVLW5arh/sCNg
 +V29ih6H8zMp1T9yqLuvQeN8GbQpaRYQG9TP7LmiV6inhGF2MfXfqSzbAObv9wvX30mkRW4gmIl
 +dSVZrAg3YIlnv7rBxFGbD47AXWwH1W8TQvFDf0/HzUIQP3tsmeWWeAPMoCvc/EkyD40864KcrT
 tkEbhCxLF6G1251Vcw7weiUdkjWBPW60pWWNoauWmyLR/U0tUe8aJ
X-Received: by 2002:a05:6a00:44c7:b0:8b5:b5cb:762b with SMTP id
 d2e1a72fcca58-8c87d5188ffmr35694746b3a.53.1796205317936; 
 Wed, 02 Dec 2026 01:55:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:17 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:14 +0000
Subject: [PATCH 02/10] hw/char/nrf51_uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-2-5e5744748015@gmail.com>
References: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
In-Reply-To: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::436;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x436.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
nrf51_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/nrf51_uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/nrf51_uart.c b/hw/char/nrf51_uart.c
index 96f0d08..289dbbd 100644
--- a/hw/char/nrf51_uart.c
+++ b/hw/char/nrf51_uart.c
@@ -193,9 +193,9 @@ static const MemoryRegionOps uart_ops = {
     .endianness = DEVICE_LITTLE_ENDIAN,
 };
 
-static void nrf51_uart_reset(DeviceState *dev)
+static void nrf51_uart_reset_hold(Object *obj, ResetType type)
 {
-    NRF51UARTState *s = NRF51_UART(dev);
+    NRF51UARTState *s = NRF51_UART(obj);
 
     s->pending_tx_byte = 0;
 
@@ -308,8 +308,9 @@ static const Property nrf51_uart_properties[] = {
 static void nrf51_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, nrf51_uart_reset);
+    rc->phases.hold = nrf51_uart_reset_hold;
     dc->realize = nrf51_uart_realize;
     device_class_set_props(dc, nrf51_uart_properties);
     dc->vmsd = &nrf51_uart_vmstate;

-- 
2.53.0


