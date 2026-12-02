Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337C4606A32C
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 20:40:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=geoGR34y
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYr5s-0001Vx-OS; Wed, 02 Dec 2026 15:38:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr55-0000mI-4d
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:36 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYr4x-0003hV-27
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 15:37:30 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8b2382bf051so7110059b3a.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 12:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796243842; x=1796848642; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nV21kI1kzVo84TBSoJxzOkusa4k4oMjE9PMaEyMDFj4=;
 b=geoGR34ynJoH33SbiGs/I0H8j+6MK+6CMNOBqzDUGjqoClLl0qngod7EoNhNPP5InS
 nfDGhJfkd5f6LNJbMeqLYCYincnfe28crB8hTlAo27LdiH5r7/fMp68X4Z9hD1UNqswl
 SAsyhYciOvP87rcQkq0VXVqdEdcA5d1tPYvJ3f4wFqmRcRX9rE62cKQ+k0rOaSYqYi8S
 XvngmdX7z9lImIKM1uMrSUTd9XXBwhqksTtVsa8VxQAZ9RWEs2ID5FMR6GvIS0gAl0z4
 UJPU2xYxqarBKE08GRTfirZkxScdXst6t7XlZb38Lu7qdV8arz/oIySw7RTdXFh6pa+4
 iSPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796243842; x=1796848642;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nV21kI1kzVo84TBSoJxzOkusa4k4oMjE9PMaEyMDFj4=;
 b=reO3T8juk7RsL8/kSSFv5WpQxQF2e04x6DVD6CxwFAsAxkXxUlLmSDRu8oX7KxBQiv
 h9SOjVNWetr5tY+5tUhCkPdwz/Iu9oq20tv8flMa+zy6nnyL2D46R6+ZvA+s2ZDboNzm
 poPMB4WWTswSr8V6Qk9utZfNR5dRsbYWCJMuv9mevmW5SHy7CW3ct8+bwUND1TgoDNEK
 jh0Za5AkHxTGp0kk/sbiYvVPLGe3DZoiN5Lc7ybiGOszk8ZNUCgsoAJRfewSl+ZRHLBw
 mO6X/13DZ8bHUhGFQH9pBIExVZ1jDLXT+2PDP9LhYlQCP218K/17KjK0iWYu6TuZrBe/
 I+8A==
X-Forwarded-Encrypted: i=1;
 AL+hErF+Tx4lpJxp274/7R91fAB+bXgu47481KH42oAA79COG3xngJWmlyNWv5Clmz4VNmeSm4oZuAQ9Eg==@nongnu.org
X-Gm-Message-State: APuU4Z9NcK8HXIAy1Wwl+lcxB1kUAmyUSE4vWnuePAlvmaKRJ/Z5uN3M
 tvXueeJzOnoUNwXraIGoOL+/MHJ+pisVz2s2AXsMzOpudnGpOJ4iMBMPLP0NCphX
X-Gm-Gg: AZFdTZdGn1Hq1DS/Fa8/xIKt+baYXSKyWRyq/op0TybmhSXp6jxzUQkuFlA6JE+UUHR
 A08AtXSXxwyEw5YC79zF67zsFkOk9EZ8eSD9zF07PmxgIa9LHatDBWY/W3stXquPZbWjbTWbzux
 Y8hF2p6/bONBPUE1kU1BvhQdewFHE6TlO3r81GzKxwiNui9Az4GaWzG6HfaTaMn9Vpqw6ggMIkr
 CFRbMVYGAFlznxDMz2G+AATPUge3g9T13saE3HFqF953TltAMvaS2Aopuy89U8bxatNEnXB3IUf
 lVo/lstNGrIdOVV8hXdPaCifRmYDeZoiwHn7U4LHTdDXME2kL6geN7Ikq3DmaqovE/3Wu77uLEI
 2rNoDV2gvfp4QcYkoEHkutvnD1kLxw1PAbmUTSoG6DhZeBApDHfBcddoJwcelfcqxb8oq9h/fnx
 ZAs9s8gG3l9NMLNSPOLUS8apXeqktccX8ak/Vl40a7K0+uK9EeHqMpYsfYPcRraLaJAIoBZI6Wd
 rL4qMskN0iSbH1TzSq7TPaHj0bhej9aF6dAf53Di93/1gR4Kky/8kK/2wKrszWTte+pw3r0Zcs6
 Xr5/IbBLYYNIkRBgMsnxqLxJDX+3NlOo5Xyaxzkh5SV/pAutYixGaa6LBbqhAt+UQoX8cv125Eq
 tvSJDaJsLfWRVeW7n9PZpE2j4b8O7UXg=
X-Received: by 2002:a05:6a00:17a8:b0:8a0:76ea:36a2 with SMTP id
 d2e1a72fcca58-8c87d3223f6mr40307273b3a.54.1796243842138; 
 Wed, 02 Dec 2026 12:37:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm16732891b3a.49.2026.12.02.12.37.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:37:21 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 20:37:15 +0000
Subject: [PATCH 10/15] hw/display/tcx: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-display-resettable-1-v1-10-5a38ea0f926c@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::42d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42d.google.com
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
tcx_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/display/tcx.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/display/tcx.c b/hw/display/tcx.c
index 2c33a9c4a3..9f8683606a 100644
--- a/hw/display/tcx.c
+++ b/hw/display/tcx.c
@@ -355,9 +355,9 @@ static const VMStateDescription vmstate_tcx = {
     }
 };
 
-static void tcx_reset(DeviceState *d)
+static void tcx_reset_hold(Object *obj, ResetType type)
 {
-    TCXState *s = TCX(d);
+    TCXState *s = TCX(obj);
 
     /* Initialize palette */
     memset(s->r, 0, 260);
@@ -879,9 +879,10 @@ static const Property tcx_properties[] = {
 static void tcx_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = tcx_realize;
-    device_class_set_legacy_reset(dc, tcx_reset);
+    rc->phases.hold = tcx_reset_hold;
     dc->vmsd = &vmstate_tcx;
     device_class_set_props(dc, tcx_properties);
 }

-- 
2.53.0


