Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F147C606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rmYqXyT6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYukk-0001V4-IS; Wed, 02 Dec 2026 19:32:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukN-0001QJ-7w
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pg1-x52f.google.com ([2607:f8b0:4864:20::52f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukL-0004CE-1d
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:26 -0500
Received: by mail-pg1-x52f.google.com with SMTP id
 41be03b00d2f7-cdd9d0c9bbdso7768355a12.1
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 16:32:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257944; x=1796862744; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=om4V0vYPPFbXFVpxIF6bWN2gliCdL66ZYFwzmclBO6c=;
 b=rmYqXyT6P3GQfVR8G4XGfzGOSpL1IZCxczndrdevHapTpxa2ngvK5NGtMDnusoI4AW
 KsYkBUzf2Dn/3q45TrqljPgfbnlaIay1NiSJmZeizRx/+Ap7bK/PNLvlhe/DWLxgBaud
 NN4YFftvWeLa7Xsudbv7N9l6B0HESUpalnCSISZVz2JtcD7YLcllDFAfndRzciU0dB2K
 f/qB0ZA9A62DUO+1ijub+4fsr9ksd4topPluOib0UACnoSG4fVsNFqKHF8Bq2KBu8Ahc
 jjfvIZs7JM4xPghK+h5J96UyPYUdXVk8rumTaX9vEegD49qJbPGeNnPKnl7ezp7k6kwR
 GiPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257944; x=1796862744;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=om4V0vYPPFbXFVpxIF6bWN2gliCdL66ZYFwzmclBO6c=;
 b=GM1eL+CEge/3fPtVQU6zSGPWHFTbz4Usmq2gax1ZmLVJOO72tcU83hmsi9/m7LPAzl
 nP78r0hR/ZYp/B31Zo9ROBpS/NnJXDKGKNKZHdNRuK+ap+1Iai7ah42P1yB36Y4O2re8
 RqsGx+5Wmf36HzjQwvjdzsp865IZdCYikjUNGgI/kjJ7kmA3PK6XXLy8+kQNcBmjcuiz
 vZQW2UqZ4jYlVL/mLZz8WbpiBRa1VM3DXBXUecRnse0gS/AFz/ZWWWVUhdxH7rsDmEyB
 arwNbbyHphef0SpgSmljJFQceNyI+Y1o0ew2z/Gebh2/G2fmqSw1rG2Z8IlUayB6BL+d
 pCmw==
X-Forwarded-Encrypted: i=1;
 AL+hErFnLOVJyoNAv/UJiipMLY423lpqtChZOJaqi8rbK708vOPnMHvMdrwJujJSSQqBYbNjVS7VNyyKCA==@nongnu.org
X-Gm-Message-State: APuU4Z9BcF3W9Om/OYWCN4klRbgNKl8Z7Bnjn0qmQLDb/sgtUNFRtKig
 Ls4zq2I+YIWBz1VFBOKjijGlj2qi0rj/UJfsfxg0B6pdF6P00/5Btidb
X-Gm-Gg: AZFdTZcf5jjtC5HsZEhH+Qxf8WFztQrisYmoAXo2kaNMvDSzuREFeQ6Uj2Din66jSdM
 haifOSEA0AJCDsJbFrhgUaxAp+C9+RRX2LxZzKO4NlgnsrxrMECmKsJSlj4yc56A/m/u+SKPVuQ
 W5d9fJqODwXufnBfsVq8n/cbWrG/bVoB5wZfFRzytlM0zsvxEAdOvDwCnMNj/y0WylI5JkeWEK9
 u4saxNPT0CcyDPrvmP/1t5IvG9cXddPtmCUr93g9Zy2/jSCMzvbOqH0LW98t8go7SeeUbfq+aTN
 oATlipEgCsA6coCHxIQSAYKDOvwJx5OtUe7+v4v9JNZjA6CtpcstUWVdA+1E5B+pt5AL8JyTbbC
 JHqr3SXgXYU5gsRYn8aju7wtvO0BETIomAZMXRwt5YABOtuv0AoHpC7sH0Hmso4kw2jwB1Go7nt
 DVP6jEtzYiTuA+tH32Hc2DZ/66Oj9XucBmkh7jyEIXrnGCMMWxQARU/AI31syg0BbBj11iLBo/8
 Op/Kh2sDTCvdynCtCQ6/2kF3fhxD9TYRERmfG/ekIAe+hH82g/qUfN5Xbb166UQHCBPJmFo9/EZ
 BWxn8an0M+fkOLYjloKdJFnMTxxQTHr3iHP7rCD94a+WU+pjp4qIZ2NtxbnkW9z0zN8AIDayd9e
 B7DepoTV19unHhvgPnbO+/VUpBx6Sl7g=
X-Received: by 2002:a17:90b:17cd:b0:3ab:3384:1a44 with SMTP id
 98e67ed59e1d1-3b41c8fed6cmr41349522a91.12.1796257943446; 
 Wed, 02 Dec 2026 16:32:23 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:07 +0000
Subject: [PATCH 3/8] hw/net/imx_fec: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-3-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
imx_eth_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/imx_fec.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/hw/net/imx_fec.c b/hw/net/imx_fec.c
index fb8bcd52d2..047011e67d 100644
--- a/hw/net/imx_fec.c
+++ b/hw/net/imx_fec.c
@@ -527,9 +527,9 @@ static void imx_eth_enable_rx(IMXFECState *s, bool flush)
     }
 }
 
-static void imx_eth_reset(DeviceState *d)
+static void imx_eth_reset_hold(Object *obj, ResetType type)
 {
-    IMXFECState *s = IMX_FEC(d);
+    IMXFECState *s = IMX_FEC(obj);
 
     /* Reset the Device */
     memset(s->regs, 0, sizeof(s->regs));
@@ -805,7 +805,8 @@ static void imx_eth_write(void *opaque, hwaddr offset, uint64_t value,
         break;
     case ENET_ECR:
         if (value & ENET_ECR_RESET) {
-            return imx_eth_reset(DEVICE(s));
+            device_cold_reset(DEVICE(s));
+            return;
         }
         s->regs[index] = value;
         if ((s->regs[index] & ENET_ECR_ETHEREN) == 0) {
@@ -1235,9 +1236,10 @@ static const Property imx_eth_properties[] = {
 static void imx_eth_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->vmsd    = &vmstate_imx_eth;
-    device_class_set_legacy_reset(dc, imx_eth_reset);
+    rc->phases.hold = imx_eth_reset_hold;
     device_class_set_props(dc, imx_eth_properties);
     dc->realize = imx_eth_realize;
     dc->desc    = "i.MX FEC/ENET Ethernet Controller";

-- 
2.53.0


