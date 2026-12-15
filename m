Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBAD606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 13:13:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x5Dd/Ez8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdSK7-0003yk-E9; Tue, 15 Dec 2026 08:12:07 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJr-0003mm-UY
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:52 -0500
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJq-0002Hx-4M
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:51 -0500
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so482870f8f.2
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 05:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340308; x=1797945108; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=KklnP/58fcSbPYnTssZNOCgM6DCi0DVBVswUG5eTC2U=;
 b=x5Dd/Ez8mIxuaqkA7mQbOZM42UqrSryS9SvNFpBgKb4WhfyH7JirE9Y2H2HtBvzrT2
 AixvJ7/4KrPclwzJ2XjheEyshr8cVRmiE8NsjXZM+LGA8yHzrTOKB3tCoE7tMLQzTqnb
 8JJk4lfuM2MSz73SGvghqGOKzQ9/zI626wZ4RjSijYC5VD2i49Kv85htv9r4yTrgro3k
 E/DFhg2NFPlJNtKFqm7VvkhhIAnnffCH3xTJSLlr1iSZaSrSiMmMe/IgSYg9/kZrHFlo
 nV4XN5j6CExM5pFhrQ3tHV8IkmSxSrRD9nEMB0Ir5WHVu+0BxDBXZTmyqRasFPHmKlLP
 LeFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340308; x=1797945108;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=KklnP/58fcSbPYnTssZNOCgM6DCi0DVBVswUG5eTC2U=;
 b=0tkdFKBzaJB1/E0qJuWBcOytTrPsgx/B6sWttSOUPvhqL46DivUWbXX7PZytyd/FJq
 0dpM8JVAbRXHQWIMWhJfOGSqr6oVcfZI8vbjeYaBgJ04JCXsC9I0mvTLL6YS05J3OL/n
 1Bx6aNeADpfHbBMShvRR3cOcREeKiUs6TKkUe24CTb1P4nzBgqxLeOfRI1mtMh9guscK
 LzP9AFuarztou+0vee6pKmZbaTtqzSSukh7vKkj04xLZhI4mY5q26aAQlB6GrkKY7IDu
 QGhjvzo8WsIM2CiuQZ128heBB+YOeF1YbLIOQ+6DKC3FEpKvsFNXf4jDNBandHuXrgYf
 niNg==
X-Forwarded-Encrypted: i=1;
 AL+hErH47Q176u33NNvGyfdiNJR1vOtIPLZW3+hhTfYb0w8j7/Y0+P3GHSPPxQmmVheaoc2gOLl8ghX8Lg==@nongnu.org
X-Gm-Message-State: AB4q+uFH6LHaXcFtaCvoBoQGdFT9eUPWtFjesgbhDIpq+4bG/EjwDJTy
 OLTK/CKJ2vStXFQk4EjyCywoQh3NBwtalYY+7W4cExDy8TgKKE5tqJqlzds4MbuNx7g=
X-Gm-Gg: AZFdTZdMS0y4mkwc7HFdeLLrCXyy2iNn2NlwQErHZAjE116HgOmSH1yZlcDZ5Adpxgp
 0gVjfoeRBCplSQzQidh9Z39EIC64ll8o5ldlOd29CYOtfJ2fLCSSGErDNgHqig1f/Di5SxhCJCI
 iBLtNQj3C2C0ftD2qDc4zBX/4G3I+YI+kb89kaSJj/QECVQTChC43CCrJoLRCCjrYXpJprZYfWD
 +C6ikZZTBNF9OxddC/TqZMG+nPn4zdoLucFOk8/A/q0FlU1qMC8QP41Of41bYfNMBhRw6D+Nl+J
 s/GP0YLP7YMS6kS6VgtYohTPcJ7+CzHXt5+YA3eyCYV8U0jRRu4n814ZRJLCMvLyo45S9sfICsH
 iMtViczmq4bD7azXzZBidFpoEbMlkCZoZlKbMr7Z/EiCriq89Qt3l2GT/RSsHtZgwiydbCFLCJ5
 DVoTNqzMEFJBtUMNw9Kzf27cjmhvikGg9Ph635dVR7WTAwSP0BibyrUc0VifTnoMbluOKNeSTTb
 /bUosCv9PRRZDA3R/r4qJdhN5YADdUBPdBs/9piiAugf2fQNOD5aFQnXzxzll5bU0LjXfEDaLDo
 ecNupQCdUwGRpmHgUc9iIaD9wXRLsnAOz4Z1aTVBRxnJ4sGKarvwC9HWjmOe9JgCrAMQ64X+39+
 g2i+4a37GXftHZVXejbDSiBFfP2/IClR4x2k+K2Om7CiVerRZIq0/3AvOBFtADMTFiqyep7dk6a
 lySfZ3nepjQ101FtPqrl8zqOxc11TBWZ3ZTVEXEf8KycRwkxkHSpc=
X-Received: by 2002:a05:600c:c44c:20b0:4bb:6814:7391 with SMTP id
 5b1f17b1804b1-4bd8c1d606fmr29906965e9.25.1797340308107; 
 Tue, 15 Dec 2026 05:11:48 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.47
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:47 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@linaro.org>
Subject: [PATCH 4/8] hw/char/pl011: Factor pl011_xmit_cb() out as GSource
Date: Tue, 15 Dec 2026 14:11:37 +0100
Message-ID: <20261215131141.45430-5-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x435.google.com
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


