Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEA67606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tE3WjZfN
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr5x-0001jZ-IX; Wed, 02 Dec 2026 15:38:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr55-0000mH-3V
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:36 -0500
Received: from mail-pf1-x432.google.com ([2607:f8b0:4864:20::432])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4v-0003hG-57
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:29 -0500
Received: by mail-pf1-x432.google.com with SMTP id
 d2e1a72fcca58-8a05b210703so6422245b3a.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243841; x=1796848641; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sEUbsvM6zA5gjDd7GlyRO7sLKax43huCRSPOPTejC84=;
 b=tE3WjZfNl/D2dZcoPxiUIeaifZzLl0RQNY/TaIM3w4fHa5BMkKRa7gmNDMsmmw+RMw
 d/O/nR0JfxcVW2DrHZmEMEBCvs8tq9a18eEKCjKP79VBki4IyuL4jCosfXjY6iJYo+Nc
 X2o18JVh0EU+Wm0q7VGquBbUeDQnnufiRvX7HBGitUWopRBeB2/E381nYVTu9ZW+dETt
 A1xaIzHYf+RPlneHBkFlWvC06Xgm68QJz/eowEEyyGMzjVZUlQ93tjYsbFxeoCGrA3EU
 3LTZ3dH+TPRBtwE1sN5fg8/bMiL0fdMaLYJb3v3q4uQXKCz4JyWEVsIWF0xdNI84GPPQ
 WV7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243841; x=1796848641;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sEUbsvM6zA5gjDd7GlyRO7sLKax43huCRSPOPTejC84=;
 b=MprdppiOTMVJKpe1kFL35Q/I8Y65OLyLJyZWEB5Cn0Y3YENCknUyQvR/BOonqAOSDN
 urksAjdv55q0sadP+kZRlJSekjHEVL7hTUR4mwRv5vMbxiMVI9V+/FH2oEiivE/yIvI2
 fufrj9zRzDQ6ECOotxR6KIKgcRywQH1G4+jVhIEzDU8uyi2SI0M0ELdsbeFZHaPvDEYY
 qvhN/Sfd98tYfqyrofJDFO/0T4WYi5BWVWl212lO5vGN4Sg8QxNbr03Ruiu8cXhp3I8m
 JA2PD7iipPdGuQZiuApPPQjhbt6GLdy6CKW9EoqFfwdX9Gr3MFIu5Uarkb72+Vdnjm7R
 CSPw==
X-Forwarded-Encrypted: i=1;
 AL+hErEQ4XxtaCb8nftiAs/AM626v1xEcvZKQWZA37JP6/T1ZWEQ+bHvHRFpoFDklH0l/PImQ4aAxXLItg==@nongnu.org
X-Gm-Message-State: APuU4Z/PYT9gg6WbGiIhOGvL4KxuPPr24FH1Qi24xI9UXtyKSZjtPlFr
 FXeR0sTFg/BVrKVqltH6Xc8WoZFfWqaBclJx53KhfF7t8bm3ej1BTiwsqhPmBgiD
X-Gm-Gg: AZFdTZewDYCUarzDMf5/e7AwoK5p7nxd4nkp+flWD5ORLqytqA0ou2mr3T0v0RS34H6
 PPRH+w2zjpQ4yuVQAiF0+FgVt9qnR/uV+DiV8NH/eDbH55o6VYiRZ5ZKZ8HzaW/cYCyiee+NKlo
 PjJ4iSKtAYo+2qfrFaIefad9BdrT/kbEq6qXknMZa+SDOkGdF7JgeU56erjv603IaqOO8Bt/mah
 gRVLivqpgAGdZrIGQL4fYVbg4l/WlYE/cA0ATxbpCm4O/9Wt+AZSUb99FerdJuqcWapZoE1yr5m
 mprqGvKa585H+e6pXUBexMpQggCzZXUbm/xT68UaIGLWfSpDv32Ayn2JJmlYFPlRNq9qKPQnC/M
 c6xtM6R2S+Afz4Co8sFDbWwLDztVo04skduoRul5l05aXofI56uLU9cKJkPyCXZFBlppdEm1RMM
 dqzI8d087SDWq5Q056qqlms/hDoBY2GnAhICxwIMcXzOZ3mpUN20y4H2IbcH67ENBSbWIQDmmtC
 C4hjTFj5Ahk56uiEj4Tfigh4/wfv+7G1P/T0yMsoR1FefQbR4gwUSFkoyqkF+fdSdtii5czEXU+
 o4qLsMjejxKmcsZjMrDKuq5kBruUGBA2KbydG6fdqSMAEGAIK+/mfwjb6CGePPtvdoYr9/YPG8b
 molede2sCSs1kvh43wqG7sjHavO8eiDA=
X-Received: by 2002:a05:6a00:4d09:b0:8c8:ee55:4e44 with SMTP id
 d2e1a72fcca58-8c8ee555082mr29350922b3a.7.1796243841211; 
 Wed, 02 Dec 2026 12:37:21 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:20 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:14 +0000
Subject: [PATCH 09/15] hw/display/sii9022: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-9-5a38ea0f926c@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::432;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x432.google.com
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
sii9022_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/sii9022.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/sii9022.c b/hw/display/sii9022.c
index d00d3e9fc5..040ae4a040 100644
--- a/hw/display/sii9022.c
+++ b/hw/display/sii9022.c
@@ -148,9 +148,9 @@ static int sii9022_tx(I2CSlave *i2c, uint8_t data)
     return 0;
 }
 
-static void sii9022_reset(DeviceState *dev)
+static void sii9022_reset_hold(Object *obj, ResetType type)
 {
-    sii9022_state *s = SII9022(dev);
+    sii9022_state *s = SII9022(obj);
 
     s->ptr = 0;
     s->addr_byte = false;
@@ -170,12 +170,13 @@ static void sii9022_realize(DeviceState *dev, Error **errp)
 static void sii9022_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     I2CSlaveClass *k = I2C_SLAVE_CLASS(klass);
 
     k->event = sii9022_event;
     k->recv = sii9022_rx;
     k->send = sii9022_tx;
-    device_class_set_legacy_reset(dc, sii9022_reset);
+    rc->phases.hold = sii9022_reset_hold;
     dc->realize = sii9022_realize;
     dc->vmsd = &vmstate_sii9022;
 }

-- 
2.53.0


