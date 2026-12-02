Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDD9606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 09:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S1+I52GM
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYgv3-0006j6-Nw; Wed, 02 Dec 2026 04:46:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguY-0006Yz-Ry
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:46:06 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYguT-00050z-0a
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 04:46:00 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-cd6acc50b8dso6513133a12.3
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 01:45:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796204744; x=1796809544; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6SBpV1Iot6WwMplJmSV5VMneSNuTnGvsjeinkcIZEik=;
 b=S1+I52GMcGr2QH/QchfvuLyKuquPUBJETSB9gA+PhRkoFVXtVYk3oX6bn4Zv4+VZi4
 fuGYq4gDeafbdED4EshCuAIkeJEVRCpdkGLksL8jL1weFUUmVw+5Zh4b5iYt0fk/LaCO
 ToaTjNe3UNjI1UjiD/k6arDD1BeBHuccgkb7FiiaSMv1IZ0oFYDrdnrIjT9QBFy06Agn
 SiXw0Tia4siR5eFUew9t7mCKMl9wSYW1kDVIW6gkEZPeew1Qs95PVgeSI1BJr467vZyo
 SGUanVv2I+vlSK76E9WcUfoxCrkGYDwC1JUiPJE3fk397rLXU4j5R3IlVybD/spCPE/J
 T3Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796204744; x=1796809544;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6SBpV1Iot6WwMplJmSV5VMneSNuTnGvsjeinkcIZEik=;
 b=H+zoP8IS/bfhm5aWMB+/JksRkOBvqKXpjvRdCw53ZOiSQ4EYWZS339tNg1qSPCYI0N
 4nTK7HvGaWuCuXsw7pw36AQf0/HG+47ziXs9xNEUH8MUaKrMntSiEUECVbMPpUPiLeiv
 tfKwLx584TSBLOWfJdVQ6vRUpZNHZRu0+wY/OIjXWfdiF9C/DOgZNQmxix2xOU/jtjX/
 UgWtUoATIDGdKMAiB4EqtMvcXe6okD/5pSvhFaXdas6UW2PJ1AP0pnqSzaKTQViWYxGF
 pNkfoJqVjZ5/VGueteEs/a+68lIQ1iCZXuTTWw3YeDD4yXDJDeAj34gqdISxahasnE6Q
 ZubQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEYIpjDDytCPCzmQZB6JetQiIOSQ+uCflqmPXKv/2oD68O+MSQffS7wvrOQTEIK+n4LWZvqwAdoKw==@nongnu.org
X-Gm-Message-State: APuU4Z8HqVbtH+/ou3iReCI9x3Ly7u64GuhzLKjZp9dH44dj0/P6lI4p
 tWVi+qfCiXHIs/aylCzUDhg3rMvI0oTOmRFQHtp5lN8HGYZcFvdPUYD84HRawWDh
X-Gm-Gg: AZFdTZfoJf7hpe3z/4YxNZIahdPCxTYhFGLY+9+0UbRh2PboLeu26DSdCXsxGhRQQAw
 cmaTBwTW+TCZgwgW3iHqHOuAAYHwfCHObNiyijCegEuM7D5hcUY/Vz3Oa4cYqF92fpVKdkr7iRB
 BDfiuGSdWhiikGuDFitYuQbKA7D788z7C8yAbLPEDY3D8dJ+aCnDmVHFl0NXvdFWR7am4H7fzNv
 ru1yWmBp6djaKaDebTIX3I/9CJD95w1BJbF6EerZQ4LalgD1CSMMPtQ6r9g4VMd3VmWIKHU14N3
 Y5hLU9tqb36UXq/76GiPvDgI7T/29LpiC005PkvO1eqfldYl/LqUEh5FrfnwrvqTigW0s6ssvA1
 SD++0zLS74c1uvmIvasCB3Z6N4iPDR5pSXz3rrGzWeAO3WgMACZ2/y4JRGG1458XNiJV/RoU2t9
 jAtWzdkastuied0VHS3uGMaKXZyQMjHNg1DCc82M64Va4ziNOZekV5AOn/Y/Y4WFjn81XY1uhaS
 hFz1IbC4NfMNzE/POAJ4LXBhARThh181UYEJq8hwR7PEfueqpX2etSZj2Hqdkb2iYJV0H5mavZk
 miJHZxsxpW52LZj4vEMJr5NeVjsWaK8KUYSvF3cJQNK5p/HKYBvGBxuz4/8nOIW0mC2FrYXhgG6
 HnXP7JXOQsTl3XB6whAerAzznemECzxY=
X-Received: by 2002:a17:90b:3d4d:b0:3b4:1ada:3c81 with SMTP id
 98e67ed59e1d1-3b41c9080fdmr39398138a91.34.1796204744642; 
 Wed, 02 Dec 2026 01:45:44 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b21e19fsm24414884a91.0.2026.12.02.01.45.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 01:45:44 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 02 Dec 2026 09:45:24 +0000
Subject: [PATCH 06/10] hw/char/goldfish_tty: Convert to Resettable
 interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-char-resettable-1-v1-6-4c01e5a91154@gmail.com>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::52f;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52f.google.com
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
goldfish_tty_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/char/goldfish_tty.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/char/goldfish_tty.c b/hw/char/goldfish_tty.c
index 8e1e922..b94dbb7 100644
--- a/hw/char/goldfish_tty.c
+++ b/hw/char/goldfish_tty.c
@@ -190,9 +190,9 @@ static void goldfish_tty_receive(void *opaque, const uint8_t *buffer, int size)
     }
 }
 
-static void goldfish_tty_reset(DeviceState *dev)
+static void goldfish_tty_reset_hold(Object *obj, ResetType type)
 {
-    GoldfishTTYState *s = GOLDFISH_TTY(dev);
+    GoldfishTTYState *s = GOLDFISH_TTY(obj);
 
     trace_goldfish_tty_reset(s);
 
@@ -259,9 +259,10 @@ static void goldfish_tty_instance_init(Object *obj)
 static void goldfish_tty_class_init(ObjectClass *oc, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(oc);
+    ResettableClass *rc = RESETTABLE_CLASS(oc);
 
     device_class_set_props(dc, goldfish_tty_properties);
-    device_class_set_legacy_reset(dc, goldfish_tty_reset);
+    rc->phases.hold = goldfish_tty_reset_hold;
     dc->realize = goldfish_tty_realize;
     dc->unrealize = goldfish_tty_unrealize;
     dc->vmsd = &vmstate_goldfish_tty;

-- 
2.53.0


