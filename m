Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3B4A606A323
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OpDRa2kb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYh3l-0005tl-7x; Wed, 02 Dec 2026 04:55:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3f-0005iv-1H
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:27 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3c-0005bW-Av
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:26 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8b9c51097e2so5235836b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205323; x=1796810123; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5AIn7Z6QjQJ5G594YXzM0U9s+aR/7mG4Q4qCnpJOlhY=;
 b=OpDRa2kbBbO0bXW1so06tPzN5ZsTkfcoZaFuvZlDx02olEHtXZ7lOUX0J7QRFgWLt+
 2ny2y64rA67OWWR7f1oN5RPA4/qd0W8LEzIGxOBLLLG1ZnCIaXzdc+aNJ/75j4+E3Q5c
 i42kYWH0Uvn3x2v3rZlCqy4s+mz8FW6vQndjE7gDbzDaw9KaLqnHVBbgfHjdjC6TAFZW
 s2XtwCMf6X1EbBU59vd18SZLqBvp/veCnYLevnQfU4c8qCOSbSxzP5w9jpT3xYFXhUCR
 4s22kCalMnz92qi3+griCRyRR/9kpiUCHPxameYBryN2OV8pykNRNFMfaDjW8TXZnkOH
 c8Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205323; x=1796810123;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5AIn7Z6QjQJ5G594YXzM0U9s+aR/7mG4Q4qCnpJOlhY=;
 b=fTNia6iaU106pVKJ3hPWQUmqDFx/5j4KTqMzGvDZMHZ6TQFBUfU8ZUrzKL4pf9KQSE
 I3lTSAU8I0zefSIjfE+3LghDO9SZTHKCCBgasfGJY9PNbE2XPdEq03oKlp2C53B0omAA
 EnhLtmLq58+hQO9mB5H69d49ZVepE3Y5fNNdxqgH+ujXk5giq8erKd1JfJaRMRhLNb6t
 KFaEAnC6pTP5+kBXgaO4ftFj2j1XYzTBV3EfImHSPf80qnpLqEO3iZqm493ZiafGUwFL
 mg+WcmrgV+XvFKzCxjjVp9e/1DV6WjzY2p0/rJ4CCR50UH+bYZdoCH9jJIfLXi88JLxf
 OtTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGXY5yiL7l19/wc8BVLVATbWUnqV1awC6Hv1Jip6RKThrUhDBsUnlplQXCrol2Nl2XDI1gJY5bKhg==@nongnu.org
X-Gm-Message-State: APuU4Z9gw2j2PH8bNsLsNo1pz65QdkHSp2Rvc3pmcG2gjZzNbeuq9HB7
 PAZUkTzcGyB0Il36UXx/ZlbOocMo0/8iGEJirAYYhs9xcsXqrLAfiYJo
X-Gm-Gg: AZFdTZcRXXEBBl/COupU/WCS7mbMpQhInM/Lntg0XewIzJG/TqHW5sPrP9hOUy3FIsD
 h3yuj+mGZJlCO2YK1re5IJc3YzGCIZvF3AirddHwRi/EYzM1ZLMem8f9wuoKgXQSzDxUgc2ETjB
 hlAiXbBaZqJtmpu8A4F2x7PcENfgjTBwiHbY2XiMRkRFYgFmJxHcWrK0j5gLiYTBUKbFWnQcCFY
 9jWqSM/SgNJ9tVwWKOhmb0iv6bjrrKOQ9Tss9xARza5aw8N3vlZjXm1OzBusLn0h/b3OE7KV2S9
 VXCqRxO/X+uW2EXbi8FoJbn4QCkUZsIDAZf5Np34aFeaPEvuLXneRORdGVcFxo25v9M5seBY00z
 vr5XfQBVMk7ulocoM96f2P0FFhY3P6GmyAE8hvBUGEAFZ7qaKir/C4K2YNb0ehRn8MDeU8blgQR
 teuYDnEX8M4dbBJc3NewkjD9hQQjvpHyDKBb6/mt5RTtLvRp4b6WJ99IrsE1Sj6RAEIaCj6XTPu
 GDKkHLpu9LO7qL7NXQg7TaiEt5E4lDRIR8JR+CuMyLBodb/wwd2Lj9AT0ud31t+Y4cIGnVANuac
 Tl8VwhbEp3OYdGa4KomnbHS55WqZPM7q5s0UgvgkR7u+RGGYNLMAOdYXeSz+dcYmFGCZJogISNr
 WhwIO0YAQg+VplGSu84SyEi/zYdGHolo=
X-Received: by 2002:a05:6a00:1808:b0:89c:1f2b:a73f with SMTP id
 d2e1a72fcca58-8c87bcbced8mr38894596b3a.17.1796205322912; 
 Wed, 02 Dec 2026 01:55:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:18 +0000
Subject: [PATCH 06/10] hw/char/sclpconsole: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-6-5e5744748015@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
console_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/sclpconsole.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/sclpconsole.c b/hw/char/sclpconsole.c
index b938cc3..02cff8e 100644
--- a/hw/char/sclpconsole.c
+++ b/hw/char/sclpconsole.c
@@ -302,9 +302,9 @@ static int console_init(SCLPEvent *event)
     return 0;
 }
 
-static void console_reset(DeviceState *dev)
+static void console_reset_hold(Object *obj, ResetType type)
 {
-    SCLPEvent *event = SCLP_EVENT(dev);
+    SCLPEvent *event = SCLP_EVENT(obj);
     SCLPConsole *scon = SCLP_CONSOLE(event);
 
     scon->iov_sclp = 0;
@@ -327,9 +327,10 @@ static void console_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     SCLPEventClass *ec = SCLP_EVENT_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, console_properties);
-    device_class_set_legacy_reset(dc, console_reset);
+    rc->phases.hold = console_reset_hold;
     dc->vmsd = &vmstate_sclpconsole;
     ec->init = console_init;
     ec->get_send_mask = send_mask;

-- 
2.53.0


