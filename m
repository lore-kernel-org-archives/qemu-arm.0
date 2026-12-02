Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50062606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=od6vVaqb
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYh3p-00060B-D2; Wed, 02 Dec 2026 04:55:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3j-0005qR-4l
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:31 -0500
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3g-0005ds-2Z
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:30 -0500
Received: by mail-pf1-x42c.google.com with SMTP id
 d2e1a72fcca58-8a0880a46e7so7684950b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:55:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205327; x=1796810127; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FdCjN86It8Z+6yoYYCPFHXtFWSQuP5GJ7RlyA6Fje7g=;
 b=od6vVaqbSH4Qp+9CIvwUeHYncg1KvnV64DKbiULBjZPNAvsbZ92sv8JQ2j1CbAhPeh
 Bb2vGp624pxApFY79EeSabqLt+14zcLdvTU8Wl43sS1PrDttz2ZmoZ7DNUvLCMaUcn6i
 X8RmDUSipxF0mIMmIuokqkrwsmGnA18ZaWJ0YAbB+FdT63tC0XBpX9hX/eaTIm1YP+fM
 Gw6cd0mC38yqCTruUHRlfIlcfJBBDMTNReI8Z/0Y1sV3n/haIU2EmJEqYcrgxc7pXOEJ
 yTo8V7NDlqq7/0RbmjbvVqiTU7VyJTccBagwGj61ObfK2PHghniQA1XPj1psApDzUaFX
 cfBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205327; x=1796810127;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FdCjN86It8Z+6yoYYCPFHXtFWSQuP5GJ7RlyA6Fje7g=;
 b=HyXrUmYI1MTDn237vfYbfe97Fs/5eKgYA/ODzH3/EEBH3C1huDtgjtOq17+RB/QZ6j
 lzalN7y1J3oj8aC4I1Aow6wYLz3QSQt4Aeug3iYSUj/DFBwh4uSpXM+mq//OX2+1i9RB
 SR5mDvgWv0XhNJijMjmyWWz0T3YsMJmE8D722AfehqvxJAFRzxesXUO91sVowC2sNy7q
 EJ1g0WY1hyO7GWfslt88nkLOChps13I09UaYyiZZvlyI6H9vtpJm6Nb1U9nWwrIWmDJs
 NFJUKlQwhpHvMC/JO26yr4Axsf/NaQeNukmJv4nlq2rUF7w6tKEuZPadeMxSxF7h+xl0
 ZPDw==
X-Forwarded-Encrypted: i=1;
 AL+hErHWRrUxa6j+WD724AJ6yfR6kpaCL0O34vb3qZ2lmpTriQHcKTdSvO4ejAjTr8NQLo1jHcbprCp1Eg==@nongnu.org
X-Gm-Message-State: APuU4Z8fSRa/ZQMk09XYnw9ITT/pN7eV9iWGZIX9eNh6H+X0yYqV6B6i
 RSieZKwk6JS4sBpH6AWtFLbrhHk4ltmAUutPAsQhukqAtZpRfMfn8734
X-Gm-Gg: AZFdTZe3bGOg7fWLKrnhwkEWWvaKbMESk472uzAsJIn8RZ+6sKRjrPymdjmkYjR3KNk
 1wn9EqKCx1p66VO8fQmoEPNFw2srhtb63rsGvjCPHx+UfN3lPtTWhCo12g8r4flQUKRq3S0Qf7U
 lc7vHrzX9MQCZ3LvqMH+t1JjgLmqc1D9uphw6gntTmBHDnq3Mk9PJl6kjVyq3kLbCjt/tHsPhDZ
 0v7jriJ93+fH9SJ169jdmOQg0St4sdR2Q+Vi1S0v+wD13/zF2Qb8f7bPS+1csMGpWV+0QvNOjNt
 Uo/4edWWqjsIiDBQ4EbYOmSsPYpQvKvPk73u7hRJb1VxkXkPulAfH7QqK1rt8/MMB5MlF7k678s
 jbe8Zlcx7w6StBgVhyob8939bJl9D5JeunDGUV12NgrpjxluarPPi6SN+QDM1PFUSfhL/hfbzLV
 oMiz7B1SMK8GgZLWUmzkkbRxLCKjANQbPlMrA2HtVL5vHSFuA02KKjSUEnkslwrNmiPMp2tOcdW
 +x0OoBj7tn8oM/QD2ijua9BKeb9wvKxdPFzdvPcpyOEIw0EiZSPbhuCR0Y9xbIYR5YcMJ4JNALr
 l94Fa2wSkYK6N6Z3z1/DiX0/YTbJoEjrL/mzWuk9hxjal9nRe6KQkrKRJl4sCYu9/FAuklFXLHU
 F86D+tBC/gLi1ohm3YjsUvit59VgPD08=
X-Received: by 2002:a05:6a00:2eaa:b0:8b9:7b94:19bd with SMTP id
 d2e1a72fcca58-8c7dd3072a6mr28055743b3a.13.1796205326725; 
 Wed, 02 Dec 2026 01:55:26 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.25
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:26 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:21 +0000
Subject: [PATCH 09/10] hw/char/stm32f2xx_usart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-9-5e5744748015@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::42c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42c.google.com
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
stm32f2xx_usart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/stm32f2xx_usart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/stm32f2xx_usart.c b/hw/char/stm32f2xx_usart.c
index 2bf0161..4f9cdb4 100644
--- a/hw/char/stm32f2xx_usart.c
+++ b/hw/char/stm32f2xx_usart.c
@@ -73,9 +73,9 @@ static void stm32f2xx_usart_receive(void *opaque, const uint8_t *buf, int size)
     trace_stm32f2xx_usart_receive(d->id, *buf);
 }
 
-static void stm32f2xx_usart_reset(DeviceState *dev)
+static void stm32f2xx_usart_reset_hold(Object *obj, ResetType type)
 {
-    STM32F2XXUsartState *s = STM32F2XX_USART(dev);
+    STM32F2XXUsartState *s = STM32F2XX_USART(obj);
 
     s->usart_sr = USART_SR_RESET;
     s->usart_dr = 0x00000000;
@@ -223,8 +223,9 @@ static void stm32f2xx_usart_realize(DeviceState *dev, Error **errp)
 static void stm32f2xx_usart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f2xx_usart_reset);
+    rc->phases.hold = stm32f2xx_usart_reset_hold;
     device_class_set_props(dc, stm32f2xx_usart_properties);
     dc->realize = stm32f2xx_usart_realize;
 }

-- 
2.53.0


