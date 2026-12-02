Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1378C606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V32dUO+c
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYgv4-0006ju-KW; Wed, 02 Dec 2026 04:46:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguP-0006Tz-Cj
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:45:54 -0500
Received: from mail-pl1-x632.google.com ([2607:f8b0:4864:20::632])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguG-0004p7-SY
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:45:47 -0500
Received: by mail-pl1-x632.google.com with SMTP id
 d9443c01a7336-2f04bea9a93so111970775ad.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:45:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204742; x=1796809542; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kAKbqRLljNvTX8Q/SayCflu4emWYC6MTGKktrBfAMUA=;
 b=V32dUO+cEGawAEUDg3U+bMy0ZWS8Gy+/ZK/BgXJyXARrUBv/RsQvjoBIVLA7tvF8k2
 Eazfnm9mmzQJo5Zgv9njAEk1Idvq1BB9cqHbAh+X9r1dwUhix8FnbsfHwqmbSG/xh6gZ
 ZmLDM0O05JBjOmJLbkRP/w/75VEdC54h/IzqR6kPYGzoyiRtj/lunACwYIQ2GhHELsDc
 BP+eFRgTRIGNexmBC+66aP3Y8rJw+u7AcCncaKn0pjSYPeMwTdIiNJFz97aFRlMBzpoE
 N5x3c0fN0U3b3h0dc9hVeGayeyEsKQzDQJzk6SkRSTwiM7vsvHrylvPE468tNlC/ic+a
 mrsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204742; x=1796809542;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kAKbqRLljNvTX8Q/SayCflu4emWYC6MTGKktrBfAMUA=;
 b=B557cxsGml3bDyMi+6xkeXzS+nGe9K77oL3IEwuJXDwPeLj/lLrv3wEAQr5vBAGkKJ
 gs7nWlEjDLo29FKWwIFZnjxzBarcePeOOMfLDJInRaVsz4QSzlv4fsTMcpszaWOFAyRi
 +Al8EFWSuOnIpgSf3P++Hlb1xR+OYGcHfB6V9PNiOX1Iy0pzfGcRX8+0mWXyyZTxUZPf
 1uAJGDrQMq2g4I5UJpl+NdoFkWssS6bxE9yMXt6maMzbdONpfxc0phaVylhT9ZyCTSg8
 DaXhX+HwIc1Asjm1kaqBpIQ0HB70ydQfar3ebc8qS7vFwYPX9IAPI+6rb4vQy6uXrdO4
 SwNg==
X-Forwarded-Encrypted: i=1;
 AL+hErFm0Otq+fbV/B1af+hDHWFY+jMRh6V3yuC/DORAjugeakMaFmB3eFSvjX9gnZXUrAhFMqJb2jyqKw==@nongnu.org
X-Gm-Message-State: APuU4Z/LBooM2lY543mjmDlzeJlKa9EV69hjtEw2FpwPcSIPw7bhl0Op
 3y3iBXOUA9ZCOJN8QaH8Od7Y7TNzi9cm/dzanTUi9vwCpCiIyYH5+T8g
X-Gm-Gg: AZFdTZeFslB06M4br9CvhEMikXXcKZt9MQmdYV4OCzCuL3dTXdxYyz+h37T4WAabUnI
 5bOwtJT+skH8t8c1VT5bQ9xGxqPKDsjj/6idzaVlpDbAzWMiUK22OJmWAqouFkSGgsyZrF6u7CF
 Rl7Gm0UAtO2Xg2oAMcxmjPFFYvGZUAY2+Rkm9t7/LDUFHLoPISA7CcQaYt3jrr72DvIBf+Ld0HQ
 kQIl8rFWrEbxhWele9J+jkD0DZFINNWItxVKj0sERwTfQa0BfRXPyKD5sZT6Av0+QA7d1zX8lk/
 KLpL2huqCXQCJeVwEa9bsKpwpPMICtu8SVpJ58XeFUWroyh6w7nFcAB0F628QA9Q+L6EeYNVp4y
 ngNGDwiEbZYgogeDUHk7RyKD5zev0GUPAIcikCJEoICT7RYfdHAvm0hPTMB1dSAONlt9Ethiy35
 N+CGDLDcbV5DZzUo+uHOdgmTZrHjwQuXLDFzKCek9lp1UhZUZhJNZceilgHA7mXJIQFYSEBzlk5
 P+DQu059wQ0V+lYC6ELV0K6Mki4vuLsP1TjFd17JBCqj5wRWqeugd1Dudjo5iopGu/xzkNcGfxy
 C0hiFOQwvv4QdYuOiJVWjorj1iFdH9b5MsKbSl+QUZiUF5/8kN0zNTQoVvyT6tsGjaxzECqyfS8
 DY6JWtVrd6LgYqBVf8Z7x2I7dBmAnjDc=
X-Received: by 2002:a17:90b:1802:b0:3b3:cae0:2b6c with SMTP id
 98e67ed59e1d1-3b41c92c569mr44184474a91.34.1796204742494; 
 Wed, 02 Dec 2026 01:45:42 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:41 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:22 +0000
Subject: [PATCH 04/10] hw/char/escc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-4-4c01e5a91154@gmail.com>
References: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
In-Reply-To: <20261202-char-resettable-1-v1-0-4c01e5a91154@gmail.com>
To: qemu-devel@nongnu.org
Cc: Michael Rolnik <mrolnik@gmail.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Antony Pavlov <antonynpavlov@gmail.com>, Laurent Vivier <laurent@vivier.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Chigot?= <chigot@adacore.com>, 
 Frederic Konrad <konrad.frederic@yahoo.fr>, 
 Alistair Francis <Alistair.Francis@wdc.com>, qemu-riscv@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::632;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
escc_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/escc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/escc.c b/hw/char/escc.c
index 7aae627..8e38009 100644
--- a/hw/char/escc.c
+++ b/hw/char/escc.c
@@ -340,9 +340,9 @@ static void escc_hard_reset_chn(ESCCChannelState *s)
     s->wregs[W_MISC2] |= MISC2_LCL_LOOP | MISC2_PLLCMD0;
 }
 
-static void escc_reset(DeviceState *d)
+static void escc_reset_hold(Object *obj, ResetType type)
 {
-    ESCCState *s = ESCC(d);
+    ESCCState *s = ESCC(obj);
     int i, j;
 
     for (i = 0; i < 2; i++) {
@@ -1099,8 +1099,9 @@ static const Property escc_properties[] = {
 static void escc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, escc_reset);
+    rc->phases.hold = escc_reset_hold;
     dc->realize = escc_realize;
     dc->vmsd = &vmstate_escc;
     device_class_set_props(dc, escc_properties);

-- 
2.53.0


