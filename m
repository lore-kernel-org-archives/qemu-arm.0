Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD28606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:39:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LStKhFVV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr5k-0001AD-MP; Wed, 02 Dec 2026 15:38:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4x-0000hc-4V
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:27 -0500
Received: from mail-pf1-x436.google.com ([2607:f8b0:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4r-0003fw-31
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:25 -0500
Received: by mail-pf1-x436.google.com with SMTP id
 d2e1a72fcca58-8a0880a46e7so151231b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243837; x=1796848637; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vFRGEsKaSll/PhKko0jyy97IGlFUVjVVdmqlsXUgrag=;
 b=LStKhFVVJdAZCZbfTb60cmr8wrIfaMLOC01fw1mVMce1pyBELZKlvNf6T4w/XGSNpF
 pHGwOZYbX6mvZ7O3OGErmXhWEIAhO4aMTukS9iHhcHM16/nRBocOHXFEwsQb/FHCVncL
 To8cwwrWBMD//jTfmdMg4PgJJI6mNYPNYKQSDsqqAzGmLEa8wnBisEYuNeJ14WJSCkOr
 Aht6VilFFm68DrGvpwaq7Xd9LrQarbwGrCVHu0fxgs/rOgXF5TVesnzUTMc5ylH1//7E
 E/BP6+oQfzgN1XdmVdeUfWJTcN6BQK5JMX5ng7jMT+Y00BYyPJE5EfbEyVFHZDrSaBZ9
 EpMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243837; x=1796848637;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=vFRGEsKaSll/PhKko0jyy97IGlFUVjVVdmqlsXUgrag=;
 b=UqrPpbsFq9MR0W8hPWrdoCqSiEh4CCz2kGUMtdUwbmfd6fCXlOn8vf6GN7jwS/hje9
 M3otdGg/95omH5R9L4o1G1AE7fzzTZq9VhcqyRbijCfT/xkL2fjob2ws49gT4YAj+TZq
 jI2gTl485prTzn/ChuuFY2RMiub4hlYVZhVWkYhMaB5pZoS0rdnpPIs2zUJMepSESEZA
 ZgygopQY8NDpkPTkdt2oBWAsOzqrY6R7wzxjst854NLc67fA4UYmSH9He35g+/j/peHG
 41rowJjY2Otp55UaCM4YkOo7buvFIj39JMkXQrc7Et2G4f0VcPxMcHnKBLkZH+nNAleg
 kBRA==
X-Forwarded-Encrypted: i=1;
 AL+hErF/LwoMk/aff8Aw+v/qeyIl1k4zJq5D8H4Z9BSeC/2iCs8c9ouswGzagrGZhy4gGpjzscULSOGzdw==@nongnu.org
X-Gm-Message-State: APuU4Z8vrIDl9qwY02iUpHbRJmBXf/6O3caippuzYETAIiRDhTJvhALb
 18dNsGPVz4nXVbn9pKltEmZ42PezgSwh1yNFrP1Fjd8SGGnYbtbwRPRvzaE7calT
X-Gm-Gg: AZFdTZf9jfEH4vbBxdurB5heHMYJaZSUlF4hSKFEJ46fMyMcR/scPN89k5xISAIM6yH
 5t+Cu2jZcszO7UQtbKMKMXPi4QwGz+FEDsD/OvwterLqcBGTzZKL6P5lE7I5Zdba9rEW/fEaUTO
 M0UqNP7aPDsWmQo3rvun77m4fROwkH760oaMzpQvBf/9CYN5t0SLFvWrQyS6uJOlNoSEG6aZcg7
 tnbmjTANc5MwRMnpTyV2xFgTFvgwdp2czd5GA+OdmDrNgmEHNl6Dp6lq57jxnoqtL5ggtmFYpCN
 JCj3uW8ScnqIbZk8mnqPH7mInDmAfqo35z+4a5t/SWFjoSsDmANPi/Jn4LlIfYzluL72Ick+ffK
 W+u/SVrgCMmCjI5V608edHLOAtzKUHQrbyhAa7003MPb/OkzScwD6WImPI44YUgpTBP/b0Sih7k
 bixvc+5Im10ryfmENQrcfejNKh0RPh68bd6rcPKrOEm0IRtgXew6sRTL3UgMxJ9m1qoGc7WY0EW
 Q71hd7kUiQ0Z8G71v948Xbh/kKbTcV299/foKGtKjjlndNg8xbnSxjXpnFNch9igbpiA/EdfzKp
 9s7o7RFdQTJVzgNLaVTlDmlpTWzeNlLBxC1FJAfBXv/IlGn878KytIo/+mjtl8iQeW9/KnmtbIP
 aBRk+I/unYebR7orDrrt4qT+ZCNowYDGrYx/aAJSStk/7OYjz3oBC
X-Received: by 2002:a05:6300:404c:b0:3e2:26fc:2e01 with SMTP id
 adf61e73a8af0-4014ec3e2f2mr31396257637.40.1796243837019; 
 Wed, 02 Dec 2026 12:37:17 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.16
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:16 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:11 +0000
Subject: [PATCH 06/15] hw/display/imx6ul_lcdif: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-6-5a38ea0f926c@gmail.com>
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
imx6ul_lcdif_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/imx6ul_lcdif.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/imx6ul_lcdif.c b/hw/display/imx6ul_lcdif.c
index 7b5be2b5a7..3c8ee2853d 100644
--- a/hw/display/imx6ul_lcdif.c
+++ b/hw/display/imx6ul_lcdif.c
@@ -353,9 +353,9 @@ static const MemoryRegionOps imx6ul_lcdif_ops = {
     },
 };
 
-static void imx6ul_lcdif_reset(DeviceState *dev)
+static void imx6ul_lcdif_reset_hold(Object *obj, ResetType type)
 {
-    IMX6ULLCDIFState *s = IMX6UL_LCDIF(dev);
+    IMX6ULLCDIFState *s = IMX6UL_LCDIF(obj);
 
     memset(s->regs, 0, sizeof(s->regs));
     s->regs[IMX6UL_LCDIF_REG_CTRL1] = LCDIF_RESET_CTRL1;
@@ -431,11 +431,12 @@ static void imx6ul_lcdif_unrealize(DeviceState *dev)
 static void imx6ul_lcdif_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = imx6ul_lcdif_realize;
     dc->unrealize = imx6ul_lcdif_unrealize;
     dc->vmsd = &vmstate_imx6ul_lcdif;
-    device_class_set_legacy_reset(dc, imx6ul_lcdif_reset);
+    rc->phases.hold = imx6ul_lcdif_reset_hold;
     dc->desc = "i.MX6UL LCDIF";
 }
 

-- 
2.53.0


