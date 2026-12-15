Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B124606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 14:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RTsVTA4J
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdTLl-00045z-Ng; Tue, 15 Dec 2026 09:17:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLc-00042r-9s
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:45 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLZ-0005CB-Nl
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:43 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bbcb9bccf6so10267665e9.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 06:17:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344260; x=1797949060; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XDreeazlHD2gTfrdP46P72hGHFWScXdyDJNJJBHelwU=;
 b=RTsVTA4JLXZlsPP5zFeSe0BMVclW/7glNyw0/fc+rYxtTfVG0V2siFFW7jbeFS+HfD
 rwlkY7y8N8+Di2WpxykpDbjCFtT6YNqHRvWH5ADlndiyRET4dfprpmJojHRFI6lkqI4o
 sz03GApi/bwnkpNwMRCb9v6VPVlI98yKl1yCDRvbI1JA/VrqEOKA9x/edfXTHn/IPKQ/
 +blGjrabwYCU5IYeVtHLJaULW/6UC4SNE/x79xwojKgrMTE8mXPNeUPKWvZdao3xDhVO
 Xp0kkM1njpG5ZMiNE6+l4hsV7Y4h6kRE7JUmBeJP8j7/4yHP60hS+wjPFY4qrG+d1u2H
 fDMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344260; x=1797949060;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=XDreeazlHD2gTfrdP46P72hGHFWScXdyDJNJJBHelwU=;
 b=tTusbwVNtvpI1Lsmqo8kBmvpetk3WEzzNdO11kWQMQuxxFTr/cWFy/MCMKq3OpXbrj
 kypxb9wwvc3Nr6Oac916kPp7htayrybYN5ry+zHzYr65/ljcc8+MHak1zTnQEOeVUAyB
 +GPwdtS4dO1MJoMtGEXSqo2LZLH/i/EI+6UFFA3+ztJmDHPikRK6CAeZWPxGmIddOFyy
 groLoN3TlFW+RXIFlLB4ZNkGXp9Q30oFjmBfOZSKs1wRlaqkGwgkKVUE+JGDnRE5hGCU
 EkMCph5KX4w0vcP4t6h9Qfdd3AAJwjecYBINQotpEOH4UWAN48fFlhgIROZ1XYHh14N/
 yCIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFcGv/26zTgNSnJt0L+Tjy80vMaWFPn643rnwt9LAZm9IcHjwwINd9bAq9Kf60OALDuP0n3iWgf/g==@nongnu.org
X-Gm-Message-State: AB4q+uENDgzpnsUrn8e9GHkF6NZXEoodF5dRX+AgqG9uN8okI1dFXANs
 r+2IB+iOXemqzx9KW90h9hrKEZgLPTtJIT9dlpWsabJXgcWqDrj3Xv+2f6cYq25y+JovLQXmSyC
 Q2Ew7xmY=
X-Gm-Gg: AZFdTZfH/eigf4CZURfTIu1PNFy2E2gfU9rtaLbWoF50gXU9KemYaccwhR2q8B3an4s
 mShT+qtUonsy2lGTW+ZOxF0oytS1kOu7mcc65avNO23mbLUK6l/0emJJ3QFrS9U+v61UNCZ/1g+
 g19ZDGYZpYY9GdEPmX3EYBYWorlwnJmG0KZchuTZly6FPTBCxmlZgyYW0ZqLPHQ3tREsXK7vK+e
 QyOo2+pjiIFGanUhyQp4wRmZHcZMqWZJLd+ouVBJ/VbOvV7HeFqO+hVVN9ok66Ov+9apS6DF8vX
 BMbhe8Aq5wae7A0cubz6RT9Epe0xYaOhidJRFJ7HOf4EJuPY13VCrNXXWVuE7SMoNnvznKRKbiW
 dqJqOxjYJbbzv3RMkNl4rvhbraMbanVoeIv9zQM5YoWWTpo0CWeOAZahF+7p2JX6gDfylmDKZSh
 eJEkV/jckzqNtTGDVAY/EHiAenYIkCNUp9RbhVXB4MmV4awrkHUQYfEFe4HQWqvYU7TAkZr8tgR
 8jiEwEoyOIpamkDYob83MSKfhhDJ45opVATIxWSo3vDOztvQPbJi5vp40GNkQ1CfTNPeMqeKpCK
 Q/2+xBxYmOnqsxE2cnpLzL2sfwNZ6KGXUYJCZyobBuFuITNFErlpNrj6JzNGZMQ/woHlcUBnXaq
 O1hgH3gYDxI3bUfNUsAcUgXFfa4XI4EwDsLrXNH6sTuWiv1Mq3s3nUngoddcX4GSaBIDHvUiYqD
 RhzZaKhcG9/KBunAcunFjLQi1WmNQMefafPzI7eq6KQzpg97swP28=
X-Received: by 2002:a05:600c:5395:b0:4bd:8327:c400 with SMTP id
 5b1f17b1804b1-4bd8b919cc2mr51873715e9.9.1797344259923; 
 Tue, 15 Dec 2026 06:17:39 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:39 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 03/10] hw/serial: char: clean up qemu_chr_fe_write test
Date: Tue, 15 Dec 2026 15:17:27 +0100
Message-ID: <20261215141734.52419-4-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x332.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that there's a 0 return code instead of -1 + errno == EGAIN,
check for rc == 0.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 hw/char/serial.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/hw/char/serial.c b/hw/char/serial.c
index fefd2cf9fc..cf0cc53cba 100644
--- a/hw/char/serial.c
+++ b/hw/char/serial.c
@@ -263,9 +263,7 @@ static void serial_xmit(SerialState *s)
         } else {
             int rc = qemu_chr_fe_write(&s->chr, &s->tsr, 1);
 
-            if ((rc == 0 ||
-                 (rc == -1 && errno == EAGAIN)) &&
-                s->tsr_retry < MAX_XMIT_RETRY) {
+            if (rc == 0 && s->tsr_retry < MAX_XMIT_RETRY) {
                 assert(s->watch_tag == 0);
                 s->watch_tag =
                     qemu_chr_fe_add_watch(&s->chr, G_IO_OUT | G_IO_HUP,
-- 
2.54.0 (Apple Git-157)


