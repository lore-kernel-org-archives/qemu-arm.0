Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A5D3606A32A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8kI9mxV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYh42-00068k-Ad; Wed, 02 Dec 2026 04:55:53 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3k-0005t3-IF
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:32 -0500
Received: from mail-pf1-x42f.google.com ([2607:f8b0:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3h-0005ee-H8
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:32 -0500
Received: by mail-pf1-x42f.google.com with SMTP id
 d2e1a72fcca58-8c70c2ab5a2so5122670b3a.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:55:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205328; x=1796810128; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=n6egWXB8T95VfcRBFOTTws/M2zsfBHJhTlsPkTzSzD8=;
 b=O8kI9mxVGxjsPpNqd5cVJ1csWaUzq9Eff9MtWmoEpsksqedCAoVMYkI6eYO46YcPnx
 TWx1fwAtnw/jlVwPFrN22/36V6KiqZn/dyqFUQeKQvBmSWtI1CSjQ6AZXqdf8qTUxc/C
 ZubrqNGnvF6E2ARtjHfuiceLy0S/FL30gx9oCFUv7LXccYRtlbQNcDGpORApvs06QWsY
 rywSeTAmXohAWBCcVepd1XbzlHJbVoqhnCACYzeVc2MNtU2eTzgdMvtJQokHnmD5aULH
 SrkelO4ijdaf9MdW/So25dIqlD37kKp9jRAS2vKU6PYQyd+MsqjCkgg400tM4uE8s0uO
 7iwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205328; x=1796810128;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=n6egWXB8T95VfcRBFOTTws/M2zsfBHJhTlsPkTzSzD8=;
 b=oCWcloKyOr77z+k5k7ASiwlR6Fm0PrX1XLCTaQcY7+sq35fRqdu9UCwdo2X/5Xcr/U
 byXCfYRt+ef7vmq2/hsRMjfXpbh99N2APgjSpKpJhhO0MJnDg2BlntqLL1j/wgoir28M
 JkdEZCM6mEcB+mX45EfzmX2DPdSHfw3To3sCnELrANICP+4LiAvoPczPkvnacdNpNMnK
 e+RmWGeHex3pfwhJFQfsZGcWD+z57DaGjvPK1F4LtlFai1c3Zv3bgnVDDwe67MDfz97P
 pRtiyEuuzu4RC0GxlcUmCDIGlOS/+c5W/DUCoWJsNh/aGtUpDY2fow6VpXwrNEudWTxo
 FabQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFujJMF1joXs1V+LMYzmyFkUwQ+X8AzFwN/PaQmvvMUdop2tQpGMJ08f9OrjNZAFK5MshoOZqpDuQ==@nongnu.org
X-Gm-Message-State: APuU4Z+K2ow/mBA/KEcp+ZKuvBuB4pV3Ry9IoFzu2qXc336kcMZK5YuC
 J6/pFA5B6eCzOwVFSzZ+irnuA14GTfGNB0xFyv3r0Kl8zGNSgXFjvAaS
X-Gm-Gg: AZFdTZdbdYTGFhVc2MYVEoCCvsToVTtUXD/7wU/oL1uQNN2MBBaCIjG5cH9vjsPKJ69
 IjhUo6wgi9G3EiTzFQPoojqs9IXhB+iok7T1HipePGg1fQk55DqCBaak6iscliBWnbhyI76nnuf
 8yWHg0KABTN/cclx3b7mHFJffabd5QzKPw7gYT3RaugzhtKXh/KjwFDlnncOH96CmydI/juzm7h
 AvnVyrm9iuKKMgrRM3XyTRKCXQKB+mG1Pjx4QXa9oTymxU6pxupnqN6uuiH9+hQJwckljihpIwA
 VrHUf/P424dnRvsBaUfBmsqZbQjoU+xyFDlxqqay8f8jW78F4inTUUoB9+QVY9HofoNBiTiQmKq
 Vdole9u4NRLbeg39MklEyA7IicNunOJQsQha6DlL1MjFWTcZ0c8Z7BDwGSAd9PTFcGZjxqGd65Q
 kHy36LqOSr5Cnm3ywVVChv9j9faVJQx8oeQ0TghwdD4ZTmsggzBy++ZeLz5JeyU3fpLiGa/y8Cy
 itwuYfH8O9kKKPbmzIWYqWCIJolFI1/kxFFN2Iq+ShHlTN+rFp/MhQL052efG1Jd4pb2HG1I433
 YOPajzJ4NE0OvUThd+O7TtWsd3TsOA+m2f53b0uQChsqkca9/GCSc6N7SUJ/DWIjJnM48ytZhnb
 7ZveJZ6CoYKzNlxYLPetHQHhHEovGDqw=
X-Received: by 2002:a05:6a00:198d:b0:8b6:400d:7cc8 with SMTP id
 d2e1a72fcca58-8c87c672510mr37098810b3a.30.1796205328042; 
 Wed, 02 Dec 2026 01:55:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:27 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:22 +0000
Subject: [PATCH 10/10] hw/char/xilinx_uartlite: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-10-5e5744748015@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::42f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42f.google.com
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
xilinx_uartlite_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/xilinx_uartlite.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/xilinx_uartlite.c b/hw/char/xilinx_uartlite.c
index 3ef99ad..bc444a9 100644
--- a/hw/char/xilinx_uartlite.c
+++ b/hw/char/xilinx_uartlite.c
@@ -93,9 +93,9 @@ static void uart_update_status(XilinxUARTLite *s)
     s->regs[R_STATUS] = r;
 }
 
-static void xilinx_uartlite_reset(DeviceState *dev)
+static void xilinx_uartlite_reset_hold(Object *obj, ResetType type)
 {
-    uart_update_status(XILINX_UARTLITE(dev));
+    uart_update_status(XILINX_UARTLITE(obj));
 }
 
 static uint64_t
@@ -244,8 +244,9 @@ static void xilinx_uartlite_init(Object *obj)
 static void xilinx_uartlite_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, xilinx_uartlite_reset);
+    rc->phases.hold = xilinx_uartlite_reset_hold;
     dc->realize = xilinx_uartlite_realize;
     device_class_set_props(dc, xilinx_uartlite_properties);
 }

-- 
2.53.0


