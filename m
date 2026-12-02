Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1427D606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wU6uzVqj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYh3g-0005lX-DB; Wed, 02 Dec 2026 04:55:28 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3c-0005gF-5S
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:24 -0500
Received: from mail-pf1-x42d.google.com ([2607:f8b0:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYh3Y-0005ZQ-JB
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:55:23 -0500
Received: by mail-pf1-x42d.google.com with SMTP id
 d2e1a72fcca58-8b9c51097e2so5235808b3a.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:55:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796205319; x=1796810119; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GPeZYRbaNHeHQE09k7Mykvi8WMyssyWwTDIP41snf3k=;
 b=wU6uzVqjvJy7txHOgMpb3ceF6+xHOZhvEB4tHRe0+Fqb6xxijbipuBXFSW6aU+n1jm
 7zmNdaxIuX3XKft5dTWl4Mgf7pSl502GSmEFqDXVWQT2LHKG4ac6iE8KVNHU0CT7itLA
 g7VZVXcAorJR3DudqU8QozNocpc//bA1y2VWqJxyNfp1Lv55e3LMUSPzF6YafUXazGO4
 AN8Ru1VvGZO18Tu4kk8T7LWW2FVN4cFsZJsOL08ohpfSEwzIqAZ1bXmty8BcxZGvvhV5
 galnQP5NOKJQGBtBbaV5/rCZhG7LaNBnNm//hr0FEv2ei7uG0OaMhyX+kVSSjD71HhMd
 2Gxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796205319; x=1796810119;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GPeZYRbaNHeHQE09k7Mykvi8WMyssyWwTDIP41snf3k=;
 b=SMzJtL3CWne874ApaNwnR0A93Up7g42Bnecs6MJeenXSsNIbTILpAJZSfGzx07YkU1
 eiTkEAi9GOZgomnmP6kr9Fe1vnPz/U1NsEuWoIgVPYX9ZbRRWS/za1auFB+DVCqiwhMe
 CutrbT+73BBd1WRLwTH+MHalZsNU/iGGTJ9ae2S7QaO5MrukWBDEtmpxvXhOgF4KQNsk
 JUgKEi30BVmxNTnNMZ1SHlx2nFc5f0uQMONelihacuZpOcphaV/yWHyKlt9i/kwPXpzD
 VsD0M3BNLNvYmKMpov/E4gI4BDEhOVwaF4XEMBCU8s7lR8+QJ0pNPuLg9/E35pe8ftdm
 1TuA==
X-Forwarded-Encrypted: i=1;
 AL+hErF3ZgrgEqrjXMgNtreHHDKrKbAMZFhOoxvKXZ6GIdiq12oaIwEjRCqb/5C6WtAf3uTsif524coH3A==@nongnu.org
X-Gm-Message-State: APuU4Z8DCXwG7W9r66184zyn6dg0z0d66zNMstsMCtM3c3ifB3ZiVQ+X
 QhUeNzvDkYOmz6sRFuoHJBWWfh5d/3QBAs1pY2RTN0xl5Tq1Fzrh0Myq
X-Gm-Gg: AZFdTZfcdJstP8TFEVpe75vEQoMLEblMZnTvNGM74XDNQ+xkqRxrb5y1XQN2G3VSxnc
 4TEez9Oyj4uRz1j6FLwQWe3b1kpN9WIFiLh3R6wYCsTZgTO2s7CirJ0mvN2QDQb7UAIrN2/fVdK
 Wlq3nQiVeLn56ixa1QOnPNaShkXilmTAINbl4ko3p4wW+a27w4Yq2dkRgBpd/yzDy+Sp/sBfEDs
 K2eoRfWt1nuE5Jci+ZnYe5vxv9xvU2bl47B4Rky/xPkjZd/1ehhZlhWpTC/M/+m/MoKIgEU8g1d
 0+SwQ7pO264DYCtBLLe4GfilVs9XWp/VWevcGkXLyhz0dziZ87WruHvSKLKwZWfch7hptGq8l0O
 4jmhijng7VBT+252qFDFzcUs4JqK2qCGCgQd5FAx/aH5BXlmyT1SQswHQKfhpmOvAVk/aMNbXUS
 IyAsjl2+ABKE8Pa6oeC7lzA2u7M6yGXdFSW6SVBGnXYPw1fd2Cr4wFcZ/upRV+T3BtExD2Qz/Lc
 5FShYesnUHEDG85CkATtLQWpGWUNZbknXrYuzUCGW5q/j2jz827uPrwifvJxGKfh4Bj+mBGmpPJ
 fM25Ar89yn8PGTDweMY1TLMjw9PuiEuQlDqEVS4k8fo1It45WDdy1IXqBf5wIu59McPpNevhahP
 XAGIIk4TewbQ8vn+a3gzV/CWRupekvEQ=
X-Received: by 2002:a05:6a00:a118:b0:8c4:b4ff:45b9 with SMTP id
 d2e1a72fcca58-8c8793b91bbmr35980807b3a.7.1796205319225; 
 Wed, 02 Dec 2026 01:55:19 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c86d821637sm21969079b3a.0.2026.12.02.01.55.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:55:18 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:55:15 +0000
Subject: [PATCH 03/10] hw/char/pl011: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-2-v1-3-5e5744748015@gmail.com>
References: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
In-Reply-To: <20261202-char-resettable-2-v1-0-5e5744748015@gmail.com>
To: qemu-devel@nongnu.org
Cc: Conor Dooley <conor@kernel.org>, 
 Sebastian Huber <sebastian.huber@embedded-brains.de>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-riscv@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, Peter Maydell <peter.maydell@linaro.org>, 
 qemu-arm@nongnu.org, Yoshinori Sato <yoshinori.sato@nifty.com>, 
 Cornelia Huck <cohuck@redhat.com>, Eric Farman <farman@linux.ibm.com>, 
 Matthew Rosato <mjrosato@linux.ibm.com>, Halil Pasic <pasic@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Jason Herne <jjherne@linux.ibm.com>, qemu-s390x@nongnu.org, 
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
pl011_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/pl011.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/pl011.c b/hw/char/pl011.c
index 5ad9e73..f70ea89 100644
--- a/hw/char/pl011.c
+++ b/hw/char/pl011.c
@@ -689,9 +689,9 @@ static void pl011_realize(DeviceState *dev, Error **errp)
     pl011_set_handlers(s);
 }
 
-static void pl011_reset(DeviceState *dev)
+static void pl011_reset_hold(Object *obj, ResetType type)
 {
-    PL011State *s = PL011(dev);
+    PL011State *s = PL011(obj);
 
     s->lcr = 0;
     s->rsr = 0;
@@ -713,9 +713,10 @@ static void pl011_reset(DeviceState *dev)
 static void pl011_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     dc->realize = pl011_realize;
-    device_class_set_legacy_reset(dc, pl011_reset);
+    rc->phases.hold = pl011_reset_hold;
     dc->vmsd = &vmstate_pl011;
     device_class_set_props(dc, pl011_properties);
 }

-- 
2.53.0


