Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39683606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpyBOQzV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYukv-0001YX-My; Wed, 02 Dec 2026 19:33:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukR-0001Rz-Sr
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:34 -0500
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukQ-0004EK-1O
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:31 -0500
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b49a6e8212so6603208a91.2
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 16:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257949; x=1796862749; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=XBF93ZHGpUy4cCb7wMH2sXM6tnhHtD+NYY78M6Gre3k=;
 b=MpyBOQzVoXMGstb004GZzioCRkSVDBc1iJT4ifJh39TwIxtSDL3n6+2Z+iGvSK6QtU
 vs+Qv5SVcoTahJZ99xdatG+S2ly40EqzE751Q9uDvrs+BRueMnXQjBSQManNh20OVMTg
 5XwakmdFn612zjm2ITjfDAtRlkcbSm6BLL7A/FQ+lTpPbT7PzXduIN6h6Af7xhFalj5y
 OuUwAfrBf/wUDUJ81RXb1Iksn303evQ9LtPrtkq/V/d248J9oK6SSEsKGbwmRjl7/q34
 sdA5TeWJUVG1zJ/SMhhdInH4EZa5m0Rx4rUlRDl4VpbDaSSuTiDdGqD4WoH5wRx2xiax
 5ckQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257949; x=1796862749;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XBF93ZHGpUy4cCb7wMH2sXM6tnhHtD+NYY78M6Gre3k=;
 b=i+tm4Iqe4k45ShUL8SeWFXLimVLPU0WrpIHQVh50BnbHMO1AiPezqROU4BPY9UA5eG
 cmIWsbJRLoQRQnT+yRf+/WhPhmTwXJSPgSnuFeLgj5+tj4ncVRpDKS2+SIjwi4nIoW8Y
 xtOt0F3Cq/HbQKnHFnW0Vakylwre8M+F6prGgu0pscWSV3nWJhazB+IENtuP9AHHG2Ig
 DxGLoMtjdXtllFsU3JHSqo2jH0FJZYt+lZT138fvTl1MAs8upnWG6tkNq6Ky2gm69Cdt
 MOJMKAO22u2qUnW2DZcWAW3QLz3+tgy1wUWYro+SIdOjAIq9ioeWPOd3mgjn77qs1j2Z
 Hd6Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGBALNUI0TdprnPIbltbafmlfuwgTw+iFNEbc3vBI71KxB4fdChzYRxNPAFCwrFV6+OBTsy9Q/Org==@nongnu.org
X-Gm-Message-State: APuU4Z+7LWAtqdfcSF3VIObSeWdBEea4Or6tGWvD1E8kJe+hY+RoAeAp
 xM+If6Xc1v94kbX46T5tgYF+wh5U1NUQ720yfgNt2WS+hDORCbRZjXuU
X-Gm-Gg: AZFdTZdh9+Ho9G0V0/+r8FEQURo8fMWYaxB8lA0k7Z2rp6FUWMfpOg/EDX0E7DPYsPl
 NvaOX5CfoALfKIMpEEc6HPuuvsY2lkR3iyanHGTETRYSNhOEsMZ1lWV7Q37GAEaMzTri7qtBjxO
 rzH1HRBTwdYmx5Xu6+ziUbk1Ad+dwD+KP9nErCrgjH/oksQLkXkm5iAchSYzg6AkoRdXAvrcLsL
 8XJe00OwLxkAqE+9XxNgp4R77/HHODOrWgMXqsEM++LfxyNrTAwuNz2+Xl9pyNov1Me7hS9Hnjs
 fzmdidZEbr4FHMBOKclmU/5Q3AaZZH+klmQ6kdL+FrpRD+pbA37mg+4VY4Cdvt3oeeTApBA0yFf
 Zd8pCwnkCybwrH4fzUDo5OFlT2u6V5txme2k1X2/tK/PHe6zjKa1yaHeJ/CwrAfVeItm89CClGc
 Qisffn4dk2Vly715W2giYBaw7DBtFixh2HdowG2Y2TiVcvYpJAdktwdjxX1EQlXRZHK/oFZS4c1
 pVGZu84DiILL8X0BzanMf6nl6ItSARBOZ/3oyzGpJwGCPObW4YfzVjKdl4PCysdlFtYKnCcHg5q
 R1oVDCIstyPcRF4I0BSNJ9O3QhWEGDl++4th/uPpZnC4zD25prkIKM/FApTPDJE4BFG7j2aDggP
 TAtkxfGzO6e2UsFCfy7BrYI59Hid9siI=
X-Received: by 2002:a17:90b:3912:b0:3b3:b632:7f1b with SMTP id
 98e67ed59e1d1-3b41c9b2be0mr45843490a91.12.1796257948712; 
 Wed, 02 Dec 2026 16:32:28 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:12 +0000
Subject: [PATCH 8/8] hw/net/smc91c111: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-8-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1030;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1030.google.com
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
smc91c111_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/smc91c111.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/net/smc91c111.c b/hw/net/smc91c111.c
index 3b526524fb..d4628479cf 100644
--- a/hw/net/smc91c111.c
+++ b/hw/net/smc91c111.c
@@ -367,9 +367,9 @@ static void smc91c111_queue_tx(smc91c111_state *s, int packet)
     smc91c111_do_tx(s);
 }
 
-static void smc91c111_reset(DeviceState *dev)
+static void smc91c111_reset_hold(Object *obj, ResetType type)
 {
-    smc91c111_state *s = SMC91C111(dev);
+    smc91c111_state *s = SMC91C111(obj);
 
     s->bank = 0;
     s->tx_fifo_len = 0;
@@ -462,7 +462,7 @@ static void smc91c111_writeb(void *opaque, hwaddr offset,
         case 5:
             SET_HIGH(rcr, value);
             if (s->rcr & RCR_SOFT_RST) {
-                smc91c111_reset(DEVICE(s));
+                device_cold_reset(DEVICE(s));
             }
             smc91c111_flush_queued_packets(s);
             return;
@@ -928,9 +928,10 @@ static const Property smc91c111_properties[] = {
 static void smc91c111_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = smc91c111_realize;
-    device_class_set_legacy_reset(dc, smc91c111_reset);
+    rc->phases.hold = smc91c111_reset_hold;
     dc->vmsd = &vmstate_smc91c111;
     device_class_set_props(dc, smc91c111_properties);
 }

-- 
2.53.0


