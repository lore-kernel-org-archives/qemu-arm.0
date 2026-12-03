Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52C3606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 05:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGIyLVWF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYz5A-0007Iv-2G; Thu, 03 Dec 2026 00:10:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4p-00076t-9I
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:09:52 -0500
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYz4l-00066D-JG
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 00:09:49 -0500
Received: by mail-pj1-x102c.google.com with SMTP id
 98e67ed59e1d1-3b542b4d7bcso2574121a91.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 21:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796274586; x=1796879386; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=E7ulhpFVIgtQR32yVLk29Fg5IYxgHM358EkfH/asLBs=;
 b=TGIyLVWFFxwjbNlWcFI2pgJvYAuAvJKSQ4IL6MOZbjUMNZvTaTX+VJMQGP8Hahv/b1
 QTCzk3XRuKPoXzsqronvFFqcyS3mShyz8k2gRnNXIevFl54MGlIEZpRhg8wbOgGEBN5O
 e2Lm0JYBbiUhJskecRbkkzIHtAwYqTi5WJSnAUCVYjR13/sBOjCzTbmQftJTgkE/JGmG
 VfcYQ1nYMlIj1puVU8l88I8aMMLlfSVqdczfkEPGyIxJovZDA3O0Pw9JkmcOpPWvbhk0
 wCSauC/EMuoMFG/xMZUGRmi/JlyUVezamlbUxUQssZ6ZI3Lr1Ia11kzhYeDx7/sMQWPv
 kcRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796274586; x=1796879386;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=E7ulhpFVIgtQR32yVLk29Fg5IYxgHM358EkfH/asLBs=;
 b=Z+IwluxKofKF1OFQzQimPX3vXUoMOMHtDn6vz3QClN3rkNR9ZYawj1Dxisdod1vBl2
 BhIDbf0pM9ucshyklUIIMI8mXj73txsgP0Kw3N+kNN/aRpOJr4V+spe/5qjVAP3fhUiH
 l4m18Qa513y53ytNjSauTYyaKY18tm8vtvP5Kd6cOS8TcfBZ5DljGIfzbz7JBQS/Pb31
 N7kPA2knVecbsT+XVw1Oc/O7K5lykLA7pkpyc+9hKq474yCkwaIHMQz6L2iQ/6W3impy
 HYVcynNeoAYg9qur5btC5jVLCrpDO/JZM89mxx6PQ9phBzWBwuR5PN4vS81PyHSWepK3
 tCvA==
X-Forwarded-Encrypted: i=1;
 AL+hErGzIEUxm80PY0bhT2m6z8FDFMstLXQsibbR6yOmMH/QBJ279NOYW2/s0oYg1tQtXs/2aLL4EKn73Q==@nongnu.org
X-Gm-Message-State: APuU4Z/UK7EHMpt+Q2bHbJCOicFgxP5Gnm41+eq3pVzngR3Ho73kiQPw
 bGeah3YC1Bq43heMGhwhGfaEkX1dYMTxN1R/HHBwjZy54LBDnWVJWiJlYZfvgOWy
X-Gm-Gg: AZFdTZfxADm/NsfLPbN7jEyrKm7pncmZEcws+a1NTxBamcggiKog6p0dWn0lUDe5rW1
 aAkntBbBJbxs/DMKhecyMlg5fRocY8k8BH6kOSwWLkPYEFoh8VdmrEKB4+ycbuBEpsCbgt2/p4C
 NQySAYmMEC1xH+TgIzlzVhGO9r/xeIB1AE5VC6bW95eN8b2Np6CO7pibv4/L4WGzvLFOSHYHyXm
 adLVrMeZ13TaZaegXtTEKJsV5QPy3qt1eaba5Ai9Tn54hdaTyPAS9fLGRxjQBw4vuv+vvbIEYp1
 RjVa2Pd5PKAfdsKA7l24pzK2fJjo22Bx7UEO4+b0vTqHo+scniozccLpUKF1p6FjFzU0RNUhjv7
 AG0XZ6SvPVyWKJThRdi/YmMyKONgA+xLKKXJ02P1j5r6tRL6iPRSUUHkmI4rP95Oa+x+IjSqD3K
 tg6n3R85/NS235NPkJJJVXfEYkifblL4ov234iyPIPtJD3X6kfFl0QUMT9mU6g7fgluV/pOBwWQ
 nm1zqnbc7sOCZKvoUxUeKmXP4Mn4JNs57Qr2aPMQvrclSQ8rXEEuor/6Zg3OnqCGi5UfTajFtg8
 FeaifJLxnTcVNXaFcsFT8SzAzRRvCVigHzob5jiI+cYz2F5EenYbn0tv2qwYAR3SiSaQlvbIDUk
 CHMB/VTBVL+dkUGzzkITHLz6i9/72RVk=
X-Received: by 2002:a17:90b:3c11:b0:3b0:9deb:d994 with SMTP id
 98e67ed59e1d1-3b41c97acb5mr41962071a91.64.1796274586166; 
 Wed, 02 Dec 2026 21:09:46 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b50234fb25sm18063867a91.2.2026.12.02.21.09.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 21:09:45 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 05:09:43 +0000
Subject: [PATCH 2/4] hw/intc/pl190: Migrate from legacy_reset to Resettable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-reset-intc-arm-xilinx-v1-2-678098a4b557@gmail.com>
References: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
In-Reply-To: <20261203-reset-intc-arm-xilinx-v1-0-678098a4b557@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::102c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pj1-x102c.google.com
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

Convert pl190 from the deprecated device_class_set_legacy_reset()
interface to the three-phase Resettable interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/intc/pl190.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/intc/pl190.c b/hw/intc/pl190.c
index d53292d15e..a903db421a 100644
--- a/hw/intc/pl190.c
+++ b/hw/intc/pl190.c
@@ -226,9 +226,9 @@ static const MemoryRegionOps pl190_ops = {
     .endianness = DEVICE_NATIVE_ENDIAN,
 };
 
-static void pl190_reset(DeviceState *d)
+static void pl190_hold_reset(Object *obj, ResetType type)
 {
-    PL190State *s = PL190(d);
+    PL190State *s = PL190(obj);
     int i;
 
     for (i = 0; i < 16; i++) {
@@ -276,8 +276,9 @@ static const VMStateDescription vmstate_pl190 = {
 static void pl190_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, pl190_reset);
+    rc->phases.hold = pl190_hold_reset;
     dc->vmsd = &vmstate_pl190;
 }
 

-- 
2.53.0


