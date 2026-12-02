Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E989606A336
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZEgbgFYp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYgv5-0006kd-HL; Wed, 02 Dec 2026 04:46:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguV-0006YZ-65
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:46:02 -0500
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguQ-0005Gy-VN
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:45:57 -0500
Received: by mail-pg1-x533.google.com with SMTP id
 41be03b00d2f7-cc4be0e5351so8254585a12.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:45:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204748; x=1796809548; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=k32nka2hbos1mWrER7TLfmwCU/IEleOEn8K51k9TfbY=;
 b=ZEgbgFYpVzyTZUgMIxGwxPmD+DlvnpuweoUX2kABVNy9grbxc984M8/m4RvaWo1hCR
 sBzmNEvYFbkiaheTfMrkP07VyBVdOMiuFcQ/k6diUrGXBX77fdJU1z8bXct3o5TMTbbd
 sUx4BbFvknytwHwbV6x/LrntP48fhzbdS2WYyNO3KWeKNoXkjLMzvFb2McVnGUS39Q73
 uY9ppHWVM4beWaGMENQyNMS2sYGXrXJn4WG5Q3YMoIo272/zPzmh4m5afC4Rw2BT/Rog
 p5DHyBTb0UPZKc9NqctKojifS7JH8/PzTXpch2YJ5jZ7MVgByG2vjyqBNrXVa25DibiC
 sL/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204748; x=1796809548;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k32nka2hbos1mWrER7TLfmwCU/IEleOEn8K51k9TfbY=;
 b=PaqXCbcDel8Mh6/ixwZMZm2grAXSgF7xUfx4d9/r3s/IKMHUURKaFWV6cdFwSKBaZM
 FO5tUP38FsEHJaDGo236FuEz4ebMscMETJsrdRAENRl4exubL7OhUF91Zr6ojPC0Zxsr
 yF9pBoAIJ0OCGC7rGQz7dodvXUDg9HPeu7zEIlc8cU00OcPx9eRNHz5fRQpsXDOgzDBT
 +iLngwmJYhAniRV4LhONZcqUJA6ZHVaaFmR04xp6TxvPddJ1wyf8BYcoXnoxt4B/iGYf
 LK3Ws6hpATf4KqcdjNqRucBgP31DQ0Jgl5zsjaGGb7S9+FfrqeK9Lvf5jIZvKlwgPM3C
 MKlg==
X-Forwarded-Encrypted: i=1;
 AL+hErFiOiLO8Ql95RcUsVOkGbD9YXZxJjzyKGIwBqSI8C3U5lOFL4iTpFC1Mow5wJMU4LzGQ5N0ssyBhQ==@nongnu.org
X-Gm-Message-State: APuU4Z/QEihPctJDKWe8pT6kKqdVXOkBIthsIQdSZzpcXmSbfMiyizBK
 +TOJ9ucxJ1FPACS80UfxMz1r7uHJ0DWW42ItboLrI+6B/5IdGDtcv3pF
X-Gm-Gg: AZFdTZfiUYrme3tWrIZU33QejBI2CjZ2blpkt9NcPVE9/oCldyeV/2XG1FQijoQ0bmq
 rXJDX623CQDrZh2z6tkhCnb4Jp6g/W0NrjVDtBj7ok6Gpl5IaLpAfzgwES0UM+UbWHi7q1iI0l/
 0Otlu1hatuPFsZ2UsPwbt9KlICd0q6BNBwXdA4gKjtgeEIaocZIvbm71OY2kbf+0IUZwxNCvjoq
 Ctuu2mLQfxzmswscqgAEWay0W/4ngKJVx9r46Am/FjjGlgnxwac7m/YFB/f+h1lqAPeAzYvYrRV
 EYN86sV4IpDyJpd6A2LZtElaeRWQijU0C2JuSef4uPA8TtaeqARPakQJLXzMjvG/iH8rIYC1NYn
 mjoYdyssE5wL8BCXSgKxx7nfOzEclScOGWy2UhQLROAMRT/L2oTb0RjZ+NQgcCfSgfZiAI38mIO
 FFM4y5tHAwvED+pF/i422MPmNigo/oz1lvpIXYqk3zYWQhiyJ2gHAmfYxoPY3You6Poe5eusogl
 iEnCKEuzNtdNHEm+AVYqCJQAWA699v1Zt/yuyEtbsk955Hz8Ob2PA8jWtf7OkLecLOOf6lpz+gU
 2tercmu8xEDg5DhgaxFSbeiP87GIseQozk/e1GN/czvTdyouSQjWx+xOrJQNOeTdHzZj9OR758/
 C3XFbdk3kL+QovSvKqTn/U9rLZoq/Ry4=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:691:d073 with SMTP id
 98e67ed59e1d1-3b41c95b0c2mr40414608a91.55.1796204747900; 
 Wed, 02 Dec 2026 01:45:47 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:47 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:27 +0000
Subject: [PATCH 09/10] hw/char/imx_serial: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-9-4c01e5a91154@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::533;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x533.google.com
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
imx_serial_reset_at_boot_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/imx_serial.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/imx_serial.c b/hw/char/imx_serial.c
index 8780678..9a82356 100644
--- a/hw/char/imx_serial.c
+++ b/hw/char/imx_serial.c
@@ -167,9 +167,9 @@ static void imx_serial_reset(IMXSerialState *s)
     timer_del(&s->ageing_timer);
 }
 
-static void imx_serial_reset_at_boot(DeviceState *dev)
+static void imx_serial_reset_at_boot_hold(Object *obj, ResetType type)
 {
-    IMXSerialState *s = IMX_SERIAL(dev);
+    IMXSerialState *s = IMX_SERIAL(obj);
 
     imx_serial_reset(s);
 
@@ -471,10 +471,11 @@ static const Property imx_serial_properties[] = {
 static void imx_serial_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx_serial_realize;
     dc->vmsd = &vmstate_imx_serial;
-    device_class_set_legacy_reset(dc, imx_serial_reset_at_boot);
+    rc->phases.hold = imx_serial_reset_at_boot_hold;
     set_bit(DEVICE_CATEGORY_INPUT, dc->categories);
     dc->desc = "i.MX series UART";
     device_class_set_props(dc, imx_serial_properties);

-- 
2.53.0


