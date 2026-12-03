Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 000B2606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 05:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0FuM3jMF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYzJq-0006Bb-0n; Thu, 03 Dec 2026 00:25:22 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJN-0005vl-DN
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:24:53 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYzJL-0000Ov-2l
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:24:53 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso2578607a91.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 21:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796275489; x=1796880289; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sRAQL4TxpAYQ4cb1w3uI8BvG4xGmQ2AcLtL0TGP8sgc=;
 b=0FuM3jMFxQFBmGCx8L04XSKhNRmRMbMqRIP5v7LApbu+hxauyQ3BIPhjFjIBF+lqqw
 hjEALPd9P1u8HTN1dkdzOZjmd7T7SpFQ+EdBpdEp+r01g/dtJMQJC8IeXDBDNMHhMStF
 1iJqaoqJ9rzFubVT32/Y6aadz64jLIl/E13wNj7kO9QYFGXplDc+Mue84Bpzyo7RobTC
 GvkLdpAs0gNzxRlyPmBnsUuxjKTHW3oSY3TlPEygM90PuWK0TvCPVhqSjEKubjGiezXW
 zQtuWoXFrIRpeYvM2gemUn7k/yqufBImfjpFdGzVy4pyZ0/gf+mmUlXbiKjC3R2hT1bN
 KgrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796275489; x=1796880289;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sRAQL4TxpAYQ4cb1w3uI8BvG4xGmQ2AcLtL0TGP8sgc=;
 b=n0HacgPHxT6T6mnKUA6V3sCHE8UM0izFDSZ71ZAhKC7GiCENe1gphk+nNBKtyYFu67
 RXGmYJdVq5DITdzEkl3c2NsjCkeJr6YIYVcsnt75Hlk8PUEaheZpLQrR0aO++leWXoLB
 AL+8IqYdzayF4oIuTNUUyYhn5mbyBjiD4md8xojpgX+JEwRUdQcXNhWiXAAw+W/IJMHa
 SLFPcRAKj7TON/HingH8EQQH/LVrGCANhJlHA1n5OaYg7gV99INLFiVh/vi/RX3k+RJ3
 It9ExDXbG+KZTQvP2J/YjB1My8ic5aANhKJ6769tgNZM6Dw3Q0ikeUnr8zWCORd92GOi
 Fgtw==
X-Forwarded-Encrypted: i=1;
 AL+hErE+WolxrvAeFJBNI2w8+8ywDbewRtecZG+TB5y7NFjw26UWDHUjeziPD3ZyGufaMkK1Nsgro9Urqg==@nongnu.org
X-Gm-Message-State: APuU4Z+mJwN7hOyQL6M1ETyoD9RErJQW/Z9IIcJN0qID5EYLK1BS58Rk
 5yJL3C+e0o72URlTmt70FQ7T8HuEtmg9MbDG1mvFMmKVHKsBfQ4X/h/N
X-Gm-Gg: AZFdTZe98Dz19QG2zH9LzuMgrfPooP3uMx5q6KmbufwG47RBd2Xn/jhXFbU9qLDKu2H
 HO52NA1dsT6ovg95ysfnwW+6lPRGb90fS4idz2I5FoOD0HcZ2FGgBFo9GtnpIDPCHAml7q1b3fK
 N/X8qG3nEAOd5bWNQiwEm2E75X3tWARFu/7fnfSz4SuYSMujgsFjoyx5rGn25HZiedvVdTccOEX
 UvWmq83SBsTus8WyQ+m+8+IbIV6S0podnLTrkk71fkNBBAoTDVTbJpMIXwXXsZ5Qugy4oporrUz
 rysXEitjHJisVa2eG6LYgdUR+yniWGpGEGq5nRWtAqDwI2KAs0HBbn07uRJJZaH9DTxoGuGz8uD
 JyqucYmUoMykug1k2XChA5+kWdNqZH5RQGOMwoL2KErTdccz2tYSKG5humqLx/9FuisfkaR8gOt
 ieA/V2JMj8vKddt8G85lbLGhUNzKO0at9Y0tMe6EnVIZqcEzUF8TU7nc7A2bQavd/npGzjhCXOr
 3HQVx+Ex40NX2TL9jQHdrYJIad2qBJc5p8HHWrQBlG0XIWjmnWQQtj/ZZ3cYvk7gdobliDn1VJW
 /e6AyRvk1X50YhBbRMHfX+Rv6e2XhcfiwQn1IYA/CxCMuPtjfgRAq/LPmCEckFXizMBMY5f9CBR
 2Rgc2V7JIxuhR2kvIGcXp/PgN3+hM6K9k
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id
 98e67ed59e1d1-3b41c8d5a52mr40801769a91.17.1796275489420; 
 Wed, 02 Dec 2026 21:24:49 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d0818c1sm23170992a12.30.2026.12.02.21.24.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:24:48 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:24:43 +0000
Subject: [PATCH 4/7] hw/intc/exynos4210_combiner: Migrate from legacy_reset
 to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-soc-v1-4-3c31f8b48554@gmail.com>
References: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-soc-v1-0-3c31f8b48554@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x1029.google.com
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

Convert exynos4210_combiner from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/exynos4210_combiner.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/exynos4210_combiner.c b/hw/intc/exynos4210_combiner.c
index 8d1ed4a4bd..51249cb452 100644
--- a/hw/intc/exynos4210_combiner.c
+++ b/hw/intc/exynos4210_combiner.c
@@ -277,9 +277,9 @@ static void exynos4210_combiner_handler(void *opaque, int irq, int level)
     exynos4210_combiner_update(s, group_n);
 }
 
-static void exynos4210_combiner_reset(DeviceState *d)
+static void exynos4210_combiner_hold_reset(Object *obj, ResetType type)
 {
-    struct Exynos4210CombinerState *s = (struct Exynos4210CombinerState *)d;
+    Exynos4210CombinerState *s = EXYNOS4210_COMBINER(obj);
 
     memset(&s->group, 0, sizeof(s->group));
     memset(&s->reg_set, 0, sizeof(s->reg_set));
@@ -327,8 +327,9 @@ static const Property exynos4210_combiner_properties[] = {
 static void exynos4210_combiner_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, exynos4210_combiner_reset);
+    rc->phases.hold = exynos4210_combiner_hold_reset;
     device_class_set_props(dc, exynos4210_combiner_properties);
     dc->vmsd = &vmstate_exynos4210_combiner;
 }

-- 
2.53.0


