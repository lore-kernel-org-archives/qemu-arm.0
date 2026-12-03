Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F4F606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 04:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er/s+BJh
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYyrx-0006hi-PL; Wed, 02 Dec 2026 23:56:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrH-0006MD-Nw
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:53 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYyrC-00073e-Cf
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 23:55:49 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8ca6a12efd9so5527441b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 20:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796273737; x=1796878537; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DrulKuFeS3LH9lkOvro4pmLFqd2wFdgVZ6N8rXCEzOM=;
 b=er/s+BJhjRLLGkDxsUXw85G9CM+gDyt2zmZFCzI5GQGTcbyoPZnNZ9GprNhEs5VVGk
 1SeWE+elEMUsBoEiVLnp1+FXbcLon3aZkYm/4IemNTCCmFst4dOz2sW7lHKMN9wquBiK
 lweXVMTvoP9Gb9XG5YwF5aAjKou279CQtPLItWIjIkvpW0XsESvtsYioI6kgEgVnWOeO
 MgGGw7FaSZkrkKlVVQ7r3TXUT73gWP9nxd7C6IVJRERxmbsUrL660Q4VSli4bpm8xld/
 2LZB0PZcLXTWKuD8BSIpyeyeSaWOWWkyGMopbKx20YlCKf6cabwYP+qnAK0EcY+R2IJw
 8a9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796273737; x=1796878537;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DrulKuFeS3LH9lkOvro4pmLFqd2wFdgVZ6N8rXCEzOM=;
 b=IANLeaFuc/yampKyE/Cr7a+Ys9mdwSB3nl/opieaZ301AzGOCzz9Qp8GrFcDcuq2co
 qYOh4JpcByTnuRueZYCBwhFolG/e5UcQQsjh2iMdyk6TtYwyKqFi61ph9e2nM+ZjF8o8
 IeRKDLYmUILLwPtppI1gT3piFCJe/LRvUQ8HhHwDNcTiLvazLhZ0FSxcibGFMsTSJTu1
 11+dIaY+BSqUuVQ79+sbqjR55KarBL7sEuYBXpjtZ8eq60mEl91z+lH4EU+f3l9Wp54z
 fk33zdt7JVlGQKtxpKiaS8gY5tEBQV7T/qB2RjKVxNoamKo+/sLItwNdJCZ+7pYZiaf5
 2OHw==
X-Forwarded-Encrypted: i=1;
 AL+hErHTLPJx4vjGwiVbeU9Iw+jlR3Y8H0PLsUoqJNEFAZUJ9jfUNbkS43KvSslxeLSG9FnktmGoZLglkg==@nongnu.org
X-Gm-Message-State: APuU4Z/WigCM9qAkCxssFrnMvC01+LKjFo3sTetQKikEOf8T/6BD/gmi
 8S+CXRhjA4JwK7eg4pHAcejKfNalab3Eihj04jq6vU6j5KHKgTck2/Mz
X-Gm-Gg: AZFdTZe7sba8apDCgm9k0f1EXlMzijOT1Fd4cXNn4Sz7b8xmjScqGIcz0tJTlIQi7h/
 gn/TfIDyWetFcJWD3qX/zqVtgNIbKPcLTmymvrxE8BZoE+uaslg6F5VyaaBHi22WAW1agQXrwI+
 9Gysn8oVWOE4fJRQzQTJybB8skcpZISUxjtmrhkn0f5sz8OH1xFfVF6h776ASf4PBAKEbGXKUwJ
 B5JAJ91WERFSYuT5VH2r5FGiWNVxKqefv/Q08OIxcNY1ejX/5L8cwSPhmlujptejRtg/32Zl6TH
 cbAVJfCoFHoOi3RImdcTWjHuVOnAsBSyQPiZWZwJg4rVGkOE7o41dgZkSDc+lBfVBX/d8PrdojC
 kN+vZYkdOzjx8SU48dMaBSx1qD80YqxZdyFdeka2IesVIkNHEMUsbwlFoLxwqRE0T3oYzQ2ljaE
 escb85EgodxboQxxTyPC6/GTml1YLEuGHPMQWocDbUBERnPJXuHeD7yB/eNor5tgNJQ2Hr9mbV9
 GDI3mfhIPYT/vu7NPfCXr8TrTScCuAfcs73OVSglMTTgLGyw0W4PaZUhdKR62oWFZ/Pg4GZ4+hU
 MXEx8xTDro+5JDUqchiLhA2d8v3zo74/dcRAfyiuIflF2iN/V9PvxLZ5QWpVLaBgx88D3BwpSzK
 CbvQCstK85YZcftFAS3jmNBj0/NJaDXA=
X-Received: by 2002:a05:6300:2288:b0:3e2:95fb:8d03 with SMTP id
 adf61e73a8af0-4014dd60233mr42123639637.69.1796273737133; 
 Wed, 02 Dec 2026 20:55:37 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c872e4aca2sm23022489b3a.32.2026.12.02.20.55.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 20:55:36 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 04:55:34 +0000
Subject: [PATCH 13/13] hw/timer/stm32f2xx_timer: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-timer-arm-v1-13-b93988d6d1d2@gmail.com>
References: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
In-Reply-To: <20261203-reset-timer-arm-v1-0-b93988d6d1d2@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 Joel Stanley <joel@jms.id.au>, Alistair Francis <alistair@alistair23.me>, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert stm32f2xx_timer from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/timer/stm32f2xx_timer.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/timer/stm32f2xx_timer.c b/hw/timer/stm32f2xx_timer.c
index 09c30f7af1..3a4de0ccdb 100644
--- a/hw/timer/stm32f2xx_timer.c
+++ b/hw/timer/stm32f2xx_timer.c
@@ -111,9 +111,9 @@ static void stm32f2xx_timer_set_alarm(STM32F2XXTimerState *s, int64_t now)
     DB_PRINT("Wait Time: %" PRId64 " ticks\n", hit_time);
 }
 
-static void stm32f2xx_timer_reset(DeviceState *dev)
+static void stm32f2xx_timer_hold_reset(Object *obj, ResetType type)
 {
-    STM32F2XXTimerState *s = STM32F2XXTIMER(dev);
+    STM32F2XXTimerState *s = STM32F2XXTIMER(obj);
     int64_t now = qemu_clock_get_ns(QEMU_CLOCK_VIRTUAL);
 
     s->tim_cr1 = 0;
@@ -360,8 +360,9 @@ static void stm32f2xx_timer_realize(DeviceState *dev, Error **errp)
 static void stm32f2xx_timer_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, stm32f2xx_timer_reset);
+    rc->phases.hold = stm32f2xx_timer_hold_reset;
     device_class_set_props(dc, stm32f2xx_timer_properties);
     dc->vmsd = &vmstate_stm32f2xx_timer;
     dc->realize = stm32f2xx_timer_realize;

-- 
2.53.0


