Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19AB9606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PiMWww41
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLd1-00022f-GN; Fri, 04 Dec 2026 00:14:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLd0-00021Y-Ko
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:38 -0500
Received: from mail-pg1-x52d.google.com ([2607:f8b0:4864:20::52d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLcy-0007It-F5
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:14:38 -0500
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-ccca948203aso352925a12.3
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796361275; x=1796966075; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=4ltjHd92qeiEUerHzmYFi3ZoxcNZu/n9+Er2UIMQMq4=;
 b=PiMWww41++QwTXMe6K0/4d6GlFbn45zZGYAdnu1niH/nHj283stR6bWGagrRtAJL8q
 nWhXSCEyM0ALDnXo95l8ZcJhrVKSZNKlCBp3RP4IbG8MJoXiY5wV4fRbxra8ZKJXvMdd
 qteprR7ajmQmx7e2t8v8Zxx0Zs50VFQ0bb2oSMwo04VFtr4a3s3DHtYf9mu19aq0UePs
 Oqi09AEaHYCKrboTjn1oVbRp+BSNx99MG6roOhb/F5eIDlezwW+FwTdJIYctL2vZ/SRc
 cJj2dGOogyfLCCxAaXmhvrNSnrq/rlcWkjYXSw1ySm4U3EAkUb1OMCzIQvCqRukFNsFP
 Jklw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796361275; x=1796966075;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4ltjHd92qeiEUerHzmYFi3ZoxcNZu/n9+Er2UIMQMq4=;
 b=kF6WKb8T9ZOriBHg5uvjbF49IE/2S6cyCwGJhgaXPiN8OTcZ+VWf5HnfUthr/JxftX
 tolZcljrgpfAJMWbFpM4vE67pijK9rYLw6FPCz3qPZ1SbwDKSO6H4ci4z7GzHihShJSu
 HDO529QKkYBUVQhYdYdzL5pHTgQf3KOBn42RgMPRfnDkrmL9GrqGni/TOrC3YASpLJxD
 Sb8aIR/T6DfZ/w4N6byHlqG+KsJoox4+g0g2HOUupBfi83pKqZmGZJCqvPSRh6q7q1Zm
 DIhsvaCddF9DheIaLKzUD5D70XCX9Ju8nZyuQZL3Br0tsCgl5yst6rjblb5uS1CJe3Do
 /oUA==
X-Forwarded-Encrypted: i=1;
 AL+hErGn6dO4Strq4revIFT6AVfu49SjqNvdN6s/lnwHWfl0UXjsTbr+yacXqR8ih/CEvKdhh4EB0gcu/Q==@nongnu.org
X-Gm-Message-State: APuU4Z/BGZiFTUDm7VlrPYZG5GJefHJchuEXI0/SKcX7qO2nn+Iru6wZ
 gbebAS1jLdojX8SDXo239mcqXfLig6DK3AICI7Gqg6LNvuid8r++/2KD
X-Gm-Gg: AZFdTZdZjj7xsIYjUVwRLT+Eg6ZdxEzeGSltqlqG0vwEhSSfc7QQMoU8wiurD8QHFDd
 enWct5eaHwqk5wuAgdWgc3/9dlVNvhmoUBHZxg5VA33DX5PYyM2yhBoLMw1220X9zSAktNFsVVX
 AkAtSz50WQc76ji1NXZ5aoCA7jKGJ+jWvVpQPKw5FfA5ebJw/qgVQdpjLl6DRCn8+VNqfJSfZ/H
 jgas9wvlty777NGliBnr3aSEoHAfrJbjAPEqGNRoLHVXrMAiOCnKaZqbGITWayCcDj/94Ui2KZY
 9sSj+qtN2FB6yy+3LpU7r3st92gvnHfQoKJhk22izj9TYzDCT8S8dyySBkNG9x/jRPcrpO+2/n/
 BR3Kp3EGOB2pz3oC5HiHNL/ijV42gCpKXD9C6XKlFM9qboyZt9T4N7t32WL2R+Ek6ce0dIZQGxY
 fx8MZ8WjAxYwTgdkPtaka055tqAAu3R6ZTZ3IzfdJqkeRwdhUQo87vtmGVac+/VFwczuHHk/NgQ
 h9Qa/RHsbMbdSj9YEKhr9tXDmCZpi5OsJdnhSDHOee4maxugFZWJpL6et4gmmKrd/gG3IbptQNP
 cCw86vEAT4MT4asGj2Ac0tMOzLKMEhOS0mRnHjNHg7Ma9Bh5VQQXhlamPK+BT9Q5sIZNkhvZ2P/
 4tHXbrOVHWYj66TfoyQwZBDRJEtXc1fc=
X-Received: by 2002:a17:90b:5910:b0:3b4:a63:d55c with SMTP id
 98e67ed59e1d1-3b5e0652f8bmr725585a91.30.1796361275060; 
 Thu, 03 Dec 2026 21:14:35 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5ddc54cc1sm1900937a91.12.2026.12.03.21.14.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:14:34 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:14:27 +0000
Subject: [PATCH 03/11] hw/misc/imx6_ccm: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-imx-v1-3-d823041d98b1@gmail.com>
References: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
In-Reply-To: <20261204-misc-resettable-imx-v1-0-d823041d98b1@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Bernhard Beschow <shentey@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52d;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52d.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/imx6_ccm.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/imx6_ccm.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/imx6_ccm.c b/hw/misc/imx6_ccm.c
index 4a40fe08ea..2babb586a4 100644
--- a/hw/misc/imx6_ccm.c
+++ b/hw/misc/imx6_ccm.c
@@ -402,9 +402,9 @@ static uint32_t imx6_ccm_get_clock_frequency(IMXCCMState *dev, IMXClk clock)
     return freq;
 }
 
-static void imx6_ccm_reset(DeviceState *dev)
+static void imx6_ccm_hold_reset(Object *obj, ResetType type)
 {
-    IMX6CCMState *s = IMX6_CCM(dev);
+    IMX6CCMState *s = IMX6_CCM(obj);
 
     trace_imx6_ccm_reset();
 
@@ -768,9 +768,10 @@ static void imx6_ccm_init(Object *obj)
 static void imx6_ccm_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
     IMXCCMClass *ccm = IMX_CCM_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, imx6_ccm_reset);
+    rc->phases.hold = imx6_ccm_hold_reset;
     dc->vmsd = &vmstate_imx6_ccm;
     dc->desc = "i.MX6 Clock Control Module";
 

-- 
2.53.0


