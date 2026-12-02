Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 142A2606A327
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0rTHjpzc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYh3g-0005kQ-0R; Wed, 02 Dec 2026 04:55:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3e-0005i7-5t
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:26 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3b-0005ae-3h
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:25 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8c5ebbc5150so8728667b3a.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:55:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205322; x=1796810122; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vw86ikr7B60k9xkJAgmr2HPUVwn08Ndm5iJ0sLczJxY=;
 b=0rTHjpzc3ml/cwhBgK4/yDMdApkY56+kotpTE/0hCK+ukvYXTdIzKm8TvnDZvxoawq
 GZgN/Vge3lMRn4ppiCL8MHrJlT+Jc6dVdrE9sCjCNyrpSKB/zGoXRP0+3PoJyWxAUn+C
 3d7mB7YvLeb6Db+ZtRWGDYXn4XIjwLwQ8YuVyRrJSHnBj5DdcE/gjEkm7vt6hJnMLKhl
 TqS7Gc499liZ0RXvc9+blhQUR00PNj6k+UWGi0yPkhB7GkULFbpyyergTkHmxGBO0b00
 SCxIjQ2pWwe+eLsWS+PLutAvVxfmNR/N9YivP7WonUJKflsdIrOFDm9s/xjTeiMzuDvb
 vflw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205322; x=1796810122;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vw86ikr7B60k9xkJAgmr2HPUVwn08Ndm5iJ0sLczJxY=;
 b=oHDWX/gMQHgFm/ZFaClkOewkdYnHcWd79rnWZ2YWFyAkWHmj43NX2mpzmDwC7wlvC6
 2E56antsv9H46uNnCD6MjbJJ0tsxoER2liMYGsUZ7TyrZ0/ni8jvO3HkeaotqfoqaJ70
 IUGYGMWalsvsxhoirwc9b269Ko6sA107ub2QWbEjsO/VtRxW5Hrpit8LO2ixgPp0Aa7H
 OW6ZUCTkY+tdd7oCZIW/BgLI10Vv2/yBKrf2kqtOo1lca7ANcCUETyWmRjxrgmWDwToI
 qABxUnhAHT0eXXbtvAEV7EhzvZP4g2OOniQ1sUHWWNWFcIK5cwlecjjQ79gQ3lyQkNcL
 Gbxw==
X-Forwarded-Encrypted: i=1;
 AL+hErGs6USFtE4dso16DF8zhMOFmbmMAFCUJ22Il3ZiDMDVhYZBTqTtxiA0uCo0EQVM014xdw8Z0Gfw5w==@nongnu.org
X-Gm-Message-State: APuU4Z8Ds0tId8hz7lLvvJTPefrWKs0miuWFwy84ycPqVqqM41nkZHVI
 C9w2IlLS/EwFqEZk3uatMavjOtcwae4K9JBc3rMwDujIgm28T6z9GSvU
X-Gm-Gg: AZFdTZdfbwAVhjOexrRAighslpzFT0unmNG6muxHg+YbEHbqnTmiW5KffZmKU9/LAYb
 qQDh+hVztDl4A8EIIvBvOu1gctR9uwYkG0eWruqin4qAJTRbnUZtVBM/7UHW4bSin4ZfA9bZciM
 wNlqAB75Y+BmgVNPUf0zev0N3Y1Vp+ffZ7XKWKpOhRUKsHNuwUI/e7BF7qqXE01DERMu/AD2zMf
 MZke2T6ppWrSGi3NwxqbERJAijaeb+329idWIz0Z78h5aLqxlTEjulehBGQkYVEsiHjP4k/AJX1
 17MquLvYrgZZrivmYB8Na/s7bRWIHOt6XLSQUhp8JbvGq90o1S8HxL3IVaK6Z+pwBwbXg1IUg0N
 0AN4kma5+NBJUt5OUX2r9h1jvzsAUAqWTaALDsDo92FwWcVswQBet665uEuZvM96bIwFDHLclXC
 9bHmWTjD06kptL1StGW+finE9esw6MHaTxfQ24AnCtRg45YknMEP71yjNl4ifPVcUi880NHW96y
 nCr1oYg/gEfoWW6MZeRnema8q69bIB/nLGO1QBWOVnhbGtvOFPR5yteB1G475p8fz1IL+vrYZph
 FYfoXn+gqokLaPDSPDuos6/1ssufyWjM3Q24+zLNSNLkAeKejlbtOj9sKezY5pExjtKMWhRB/tl
 9FCxDFJ2eA4FsFugil7hZn+ovSYzqrKk=
X-Received: by 2002:a05:6a00:10d0:b0:8a0:1c79:b442 with SMTP id
 d2e1a72fcca58-8c876736f60mr42592370b3a.0.1796205321616; 
 Wed, 02 Dec 2026 01:55:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:17 +0000
Subject: [PATCH 05/10] hw/char/sclpconsole-lm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-5-5e5744748015@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x434.google.com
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
console_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/sclpconsole-lm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/sclpconsole-lm.c b/hw/char/sclpconsole-lm.c
index 4261652..956d1b3 100644
--- a/hw/char/sclpconsole-lm.c
+++ b/hw/char/sclpconsole-lm.c
@@ -324,9 +324,9 @@ static int console_init(SCLPEvent *event)
     return 0;
 }
 
-static void console_reset(DeviceState *dev)
+static void console_reset_hold(Object *obj, ResetType type)
 {
-   SCLPEvent *event = SCLP_EVENT(dev);
+   SCLPEvent *event = SCLP_EVENT(obj);
    SCLPConsoleLM *scon = SCLPLM_CONSOLE(event);
 
    event->event_pending = false;
@@ -344,9 +344,10 @@ static void console_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
     SCLPEventClass *ec = SCLP_EVENT_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     device_class_set_props(dc, console_properties);
-    device_class_set_legacy_reset(dc, console_reset);
+    rc->phases.hold = console_reset_hold;
     dc->vmsd = &vmstate_sclplmconsole;
     ec->init = console_init;
     ec->get_send_mask = send_mask;

-- 
2.53.0


