Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ABA1606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yCxIqPR+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYgv4-0006jw-Kt; Wed, 02 Dec 2026 04:46:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguL-0006Tk-Vt
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:45:53 -0500
Received: from mail-pj1-x102b.google.com ([2607:f8b0:4864:20::102b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguF-0004it-V4
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:45:46 -0500
Received: by mail-pj1-x102b.google.com with SMTP id
 98e67ed59e1d1-3ae691283ecso6168020a91.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204741; x=1796809541; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+qGMFRrihMb6B60ZWtYEHTMd1RQDuV4EUeg8eG6ld4A=;
 b=yCxIqPR+0xjunTOOhD/AVf1XZDjyc/HP7JFVLzjmIVelsgjEVBsMsvFj1IyZP/3HCV
 gHAHkeIf+rBa+TxW1ElTUV43732nY50nybnLgwDvrRK709QIDvcprbdhp+jqemGeDL9d
 8VogilTPgQFA5HRHZtfuDTbKuCjq9DsENYSne2fnwECzUrJlP0ju+hbBiARfy7V7Ic9R
 Rh9eQErhcHaisSmaUvhR1mYaAxWDRR9StnaDgEPMWOVv/ByKuVLiaRqmM5h10s8R23vg
 hvZyGoPabZI7V52rO4vhh9gLESF08dzJYQ3TrmxBhrPOpZ1tmEEdEW+EKKRxWxyDL7HR
 +/lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204741; x=1796809541;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+qGMFRrihMb6B60ZWtYEHTMd1RQDuV4EUeg8eG6ld4A=;
 b=YjICMVXUbEwMgft2byQzC2wkeApNFLUiLQMhg8Yw0Bo9J1v5l34vkJO6d1agJkoea1
 8+jrDAagrtQnk3fZxfEAWBNZEQLFAxqPUWf5RisvRZjIrQdjvWdDcE9jWwahvGckHLs3
 faTGvvDhmJn6WTm+vQtcQaJsGDjGE6QJvHy1oO3EOZ+bz6XOtn0VLNkPlpMLP78sFeoj
 y/cIwaxC/wSSPl/aBmKCKSMYGINR4Rn8kK0GRinhCDh/14T+QIhUZgvjLi7+5KdLLIkS
 Xzn8JZE2+DPcgp31DHlfieetynDjJVwarZUlIewL5XKaPFXTNr/+mqTApOXE08qV8WVr
 iO5w==
X-Forwarded-Encrypted: i=1;
 AL+hErFTKoj6flqPKNqK6TE5VBde2zaxWPzbOrjpJnwDN2orWV6NOiD0AtaIzgmseEWnf5LIaAsLJoL9lw==@nongnu.org
X-Gm-Message-State: APuU4Z/kfdshRaAxQQ4Y+HreprsQWB9gs/NwnjomRRb1aqssYf79cc1J
 fWZH9Si1cO/I/n/05/JL/3LVyFoAChI/qHO4YoIQbbgJujygEUitpdD9
X-Gm-Gg: AZFdTZfj/6OX7svqEp9hYHq9JwgslxzFXm4slKUMjPHyAp+P1Iw2U86mIFu0xp1lTJs
 DpvIjprG2caidJExVjQjX/r1j3xod6jXGv9+YYlsYxhv0gDIT7Sc1riwipOQ+apj0L+nbwifa3I
 ZTQ1QkMICLUa21FAyRnE8Z03QnVA5NfYMkH5+mC05/yZRLR2CHM++J9HhvUne7D8lquLAzzp2Uq
 ri0CotBPXZLK27Bu6qsRsAeeBxP2xjdgHpys2rUKdYHNfuKudKTyv3CZtlB0HVvfw99q61oxhMX
 KFLH++6kXqQz8FA8H+QKxLSAMcn0dViuBjvRnRdV+ttHfoZFDEOeXqBcA672Kc8o6h4nr+RCNy/
 hMkIumGxQIFgcGuSjVukLQ/PBZyx8x2HrrqVa5zrdx4Sy9maKKbROHPDUypzhUTz05lpFxbBd0I
 duCgNS8zpA7NfSwqvwitFQvNEGWE1+s/PE+oV3+/YfHagNkQt9ljM830sOAtqxQ4YW0br871jCi
 4J89HK4bk56ipSI9vYqOEFpRaU64nB21/IoTbDYEFERMwIkYmcJyrhJJYZgKg503JiZhYNwqV+z
 50C+EfRNbkpARu/T6PN5wtHWf/UUefiOwyKPgj16+Sp3Awc8x3hIQI96RWGYMNzQRkmwEnXKqnO
 fvSRSjwUPO2R7Bz8yvKeHw46jaYB2pnY=
X-Received: by 2002:a17:90b:5887:b0:3ae:3e9b:5265 with SMTP id
 98e67ed59e1d1-3b41c93c24emr25864075a91.26.1796204741227; 
 Wed, 02 Dec 2026 01:45:41 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:40 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:21 +0000
Subject: [PATCH 03/10] hw/char/digic-uart: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-3-4c01e5a91154@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::102b;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102b.google.com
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
digic_uart_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/digic-uart.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/digic-uart.c b/hw/char/digic-uart.c
index bd66917..0c9f8b6 100644
--- a/hw/char/digic-uart.c
+++ b/hw/char/digic-uart.c
@@ -136,9 +136,9 @@ static void uart_event(void *opaque, QEMUChrEvent event)
 {
 }
 
-static void digic_uart_reset(DeviceState *d)
+static void digic_uart_reset_hold(Object *obj, ResetType type)
 {
-    DigicUartState *s = DIGIC_UART(d);
+    DigicUartState *s = DIGIC_UART(obj);
 
     s->reg_rx = 0;
     s->reg_st = ST_TX_RDY;
@@ -179,9 +179,10 @@ static const Property digic_uart_properties[] = {
 static void digic_uart_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = digic_uart_realize;
-    device_class_set_legacy_reset(dc, digic_uart_reset);
+    rc->phases.hold = digic_uart_reset_hold;
     dc->vmsd = &vmstate_digic_uart;
     device_class_set_props(dc, digic_uart_properties);
 }

-- 
2.53.0


