Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC90B606A32C
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:38:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6Eu088l
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr5l-0001BM-Be; Wed, 02 Dec 2026 15:38:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4z-0000jg-9E
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:32 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4s-0003gQ-UR
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:25 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8b68e59ab33so9829882b3a.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243839; x=1796848639; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=tqvmxHuZ+CfC7tXzUpstqD8NpGvOUGcHWelBMSf6nBM=;
 b=Q6Eu088lCcXH19sCDCGIBrXmWHixRV4QQ9bAMeAxsS/x0JN6UrXtUAPSq51vEooSpL
 aGMbVkhE9uyEaHlb2R1WDBazBpxHhwzIJtMRpeJgEht/zwmmWioT9Tz6H4M00pRxyQzL
 ipfg9gg51qiObeYNRkCVOGeU2IJxkuGzYFXKWFCWyFMxHe3BYvvZ+tobGC7V8DAa/MXJ
 bNVpXmWoRKCTYtL3wjK/WkdY53kPUVqxD143UbMHVHVF2YWaUVfr3IqZkSLneCor1B3O
 rq+UDTLbNPTxFEdepypNfYhVGxwJLj1Mjo57I545frZMxNSQoHhXe7uw1vg4iYw6dkZx
 jr+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243839; x=1796848639;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tqvmxHuZ+CfC7tXzUpstqD8NpGvOUGcHWelBMSf6nBM=;
 b=nBUYEnTgf8PLuGPlFjV5t5oW5h6aNIsShQcZJQ8rJXqCygvb0w945uv+oq2CVLEOnc
 V3PsxbpmBYF152OvdzslU4SYOsRJtJYL8vFxfg2EgkGNCkrwcZg6C6XFOf6kuQQv9eK0
 IaM5lh/HW9WWz6WS3m1ZD1jrRA1QdrjIs6YXpQ811l1OF5gOwht5/l178Y6nc03J28ef
 9b8k/4ffF6a3zC2SyTassWMfTDqjOER302fIWTHAChD6BJHyJyIOy/dc0B9A41+nQGPs
 F/Qocrgl/1YIgrNjFQ3lJPLwg8S2ehZ9VJrLUQu2j7Hh7qT5V1+C3W5qm8LyH45koarK
 W/Jw==
X-Forwarded-Encrypted: i=1;
 AL+hErFtrB4JsEvw6CJd+xKKiiUJhpBJMSlEmuDwaHiedFvRajB2K590IJE4PsKVGVyDZKy8L9ZxlB0miA==@nongnu.org
X-Gm-Message-State: APuU4Z8FS0+HiQJkGXkuB1PCWjKXP6tdo/sSHCniXeXoeKQRN9LmY1Kb
 arQTYJhnzW6Jc9asE1xZP5CjLuX0tt04pybqmP8v8n3uE3dCNtookbAAqDgfM4At
X-Gm-Gg: AZFdTZdHeyhFkzcw3TqGdOsNBhv7RJEQ/3oUZJL4OLbSrvOQ+nBUvUvuCqRnpzANwmx
 dFHZOy/sfPX+a//xyhVw8AXiNlEpo/jcqDBDHABu+R8031QZlzNoOVkcwQXg7jPBHsqVq8LH7Se
 bX2UdndsFsaExFNmkva3aawEXfdO+q7CouXjH3H9YWLdVwyJoFLmy/i+qR19fVXJsT3314W8Ph2
 ghZ+zaUYEij/yIUdK1bDmMQV6sLoaJAC9MYJpACZJy1KEN1r+JPS+J23INxHSkak7w6lY+OKQWF
 3wTcCYPfOW2auoaBsjgkIDFOm+4wk/CtugyHlVMqMe+N8wOZgdW4NTI8A4QZ7/qPMmvCfHolu+N
 LGSDveTZ+OG9Uko6fUk1QYe/uRBnqEPlbgWStrlFHRmdg+cLEd9soAXVNpSBiXFtMGCNUOn+f0R
 OjZnu9XCKkwy48Ap4RB81oFSjaphSJFntPCQSjqM3QR410S7WLLu7j1WBJ479zipqXCONta48rs
 IsrK/diRndHQOvDszN0oSA08i508DWi6GXvpNZE2HPTIuvAZ62Mg1YtdhaD6YJtLa6ahNW0Smr6
 97j3oJ+WGvfUg3us26r/aNta+QntaQvT4CfM0SzHgK/s0F9xK56X/45f3ShA0g303LBIWwVL9rN
 fbGT93/nFFoBSRJx18bfNqs6iO+u9PN8=
X-Received: by 2002:a05:6a00:3902:b0:8b4:b88a:c2d4 with SMTP id
 d2e1a72fcca58-8c87d51b319mr46236610b3a.59.1796243838982; 
 Wed, 02 Dec 2026 12:37:18 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.17
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:18 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:12 +0000
Subject: [PATCH 07/15] hw/display/jazz_led: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-7-5a38ea0f926c@gmail.com>
References: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
In-Reply-To: <20261202-display-resettable-1-v1-0-5a38ea0f926c@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, 
 Gerd Hoffmann <kraxel@redhat.com>, 
 Dmitry Fleytman <dmitry.fleytman@gmail.com>, 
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
jazz_led_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/jazz_led.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/jazz_led.c b/hw/display/jazz_led.c
index 84fe105840..d21c7b0dd0 100644
--- a/hw/display/jazz_led.c
+++ b/hw/display/jazz_led.c
@@ -287,9 +287,9 @@ static void jazz_led_realize(DeviceState *dev, Error **errp)
     s->con = qemu_graphic_console_create(dev, 0, &jazz_led_ops, s);
 }
 
-static void jazz_led_reset(DeviceState *d)
+static void jazz_led_reset_hold(Object *obj, ResetType type)
 {
-    LedState *s = JAZZ_LED(d);
+    LedState *s = JAZZ_LED(obj);
 
     s->segments = 0;
     s->state = REDRAW_SEGMENTS | REDRAW_BACKGROUND;
@@ -299,10 +299,11 @@ static void jazz_led_reset(DeviceState *d)
 static void jazz_led_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->desc = "Jazz LED display",
     dc->vmsd = &vmstate_jazz_led;
-    device_class_set_legacy_reset(dc, jazz_led_reset);
+    rc->phases.hold = jazz_led_reset_hold;
     dc->realize = jazz_led_realize;
 }
 

-- 
2.53.0


