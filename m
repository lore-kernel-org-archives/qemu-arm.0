Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38FBB606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 14:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oJah21fp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2EQ-0004VZ-Sk; Mon, 30 Nov 2026 09:19:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EK-0004Nx-Tw
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:44 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xY2EH-0002NK-BQ
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 09:19:44 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f04ad2c46dso63390865ad.2
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 06:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796048380; x=1796653180; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+hySlBhIfvXDoPJVjGffHd15KnmRTIEjQ7+NP8bF0Wc=;
 b=oJah21fp2xYTMDI4M3RkB6EgJo8Zf/PLi3/3LPJ9S7mhk2oLJofqY7OKLQ6qXpbNuW
 GKIpEaqSuWaeAuhytUnZEasV4EPC/htd/MYLxCoEKm0Jok5N2LFwe6WRqZM68G7YSPbE
 Na4RaeMcBOUwvyvRlCR3iX/tru+NzPRHsqQkRteUStwpgm9VIX5tnbErXYGhbsquJKP0
 kfdVhb+bxi8ic8orOSaea6itnvBLcMAi/PBNzh/LTC7ZKEFkvFeHKZ4+/39a33JXfl/o
 4z1ua0mf+6W7lh3dgjQ225ZxeAF4bzIWI9NAKrr8Je8nC6/1uoKmiZ9rvFrIBwEJTOUd
 9XHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796048380; x=1796653180;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+hySlBhIfvXDoPJVjGffHd15KnmRTIEjQ7+NP8bF0Wc=;
 b=up7+8wWr5M9G1YPBan/TxEQ6TVw/wce053u1o4JXrNxQq4puWDeMeaoCqWXWOS9BDm
 RFp3D9CD4alO9d87cEftbvpD6SkG0JVKcbs7cf2bUX/wmO4N+BxTGdlaWk57KQX2y8EN
 FOtE+v6EBSAMHszreFtioyvDB5BycIfgS7KGc2lAo7qw2ffjkbzYi1YoJsjPa7RtmwRY
 OWS5cZbV1XYXUBJ0SedbUxkld27heR4inJXi1LZBo3CqS51Bc9t9FGzMSM63r+76MMfI
 8kdqnmCeV5pHCnyKvDQxukltayazwI6+9c/V9B6bHjSP3BK1kH45mBXDWt9le6J2ii9z
 +fgA==
X-Forwarded-Encrypted: i=1;
 AL+hErEtNDSPm587Zrx77ZbgxXcjCO3ywixD7q88egckK3N2PZbFp1ew9p/wnBaCSamH6gi/6X91PQP+Dg==@nongnu.org
X-Gm-Message-State: APuU4Z8I2i3o4Fhe/56E+RSH7nceGq9gws7kaiT1140lCV9ItaYEnfnO
 7ZkeGpLJEVt+JaDCzpkZFFoXd6Kp8o9UaZMACZa1pzqgiiYT+fY877uz
X-Gm-Gg: AZFdTZfaSQbh2l3kL7KM+Gm3FIf4MGIL0/1+Mg/WM8WSoyGBso21/uT4Z1IvwDIZXVi
 XV4CQ8wVNSLugEo3iistWNDnvxKhYIeLLRN4a9ZgnadYnmFn2mZpk0faGPeHbVsqVnNyNeKv0ZL
 Av9ytMWWtuJpqqj+og/LNRuxt7T+mXjNf8lx9hIxiF4QFbYw69drTIDjusfgdebPuvRgmBXMwyI
 lxCQ6zaPOT/AuegQSTbCRGDqNamKMVByaL/pvMqO2Y6cM/moNzvb4K8fhTk10/CxfDu0isv127o
 COfPkd5esVl6y8znKSquaf/jsP7j/TpxPsQ7QahwblcLJlZHnaFy/08Nxg/Lnr7iAB/IB6dbpFj
 aoIF1tiJ8LiU212ljOUrqCGqM69Q79yVQSHsNBTCRDm9fPEfWEaku1D2GMXqmtOHnYvqQhoShyP
 Srfjx5cyDWWAPvBa9yLs4bViuZg7b/tbhGWwWgRlus7wN2mqbnm+LU/eIWdX1IeGZMi0hFwpfCy
 Xe/RQxb7vdGkedPFVrTFOmUjodTFSn/5V/+Spld7vtVuwhtuAiF5lL1Xcsaw3RJwNXdrTE3FSaW
 SCuZwjiSN5q+xG0474I66oDXrZXh69G553xqsgHYvGapfhNNdFUjQbL5rpJrApn2z9klyAY+h52
 vsIDUZaghRF993vxTuv2n5MmlRSfevoI=
X-Received: by 2002:a17:902:e806:b0:2f0:2ff0:12c6 with SMTP id
 d9443c01a7336-2f03f1a495cmr343239865ad.33.1796048379941; 
 Mon, 30 Nov 2026 06:19:39 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f03ee84027sm166407645ad.7.2026.11.30.06.19.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 06:19:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 14:19:34 +0000
Subject: [PATCH 4/8] hw/sd/npcm7xx_sdhci: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-sd-resettable-v1-4-363b45b4769d@gmail.com>
References: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
In-Reply-To: <20261130-sd-resettable-v1-0-363b45b4769d@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, Tyrone Ting <kfting@nuvoton.com>, 
 Hao Wu <wuhaotsh@google.com>, Bin Meng <bmeng.cn@gmail.com>, 
 qemu-block@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=aleszlucero@gmail.com; helo=mail-pl1-x62c.google.com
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
npcm7xx_sdhci_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/sd/npcm7xx_sdhci.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/sd/npcm7xx_sdhci.c b/hw/sd/npcm7xx_sdhci.c
index 0233d7b..cc99572 100644
--- a/hw/sd/npcm7xx_sdhci.c
+++ b/hw/sd/npcm7xx_sdhci.c
@@ -127,9 +127,9 @@ static void npcm7xx_sdhci_realize(DeviceState *dev, Error **errp)
     s->regs.prstvals[3] = NPCM7XX_PRSTVALS_3_RESET;
 }
 
-static void npcm7xx_sdhci_reset(DeviceState *dev)
+static void npcm7xx_sdhci_reset_hold(Object *obj, ResetType type)
 {
-    NPCM7xxSDHCIState *s = NPCM7XX_SDHCI(dev);
+    NPCM7xxSDHCIState *s = NPCM7XX_SDHCI(obj);
     device_cold_reset(DEVICE(&s->sdhci));
     s->regs.boottoctrl = 0;
 
@@ -152,10 +152,11 @@ static const VMStateDescription vmstate_npcm7xx_sdhci = {
 static void npcm7xx_sdhci_class_init(ObjectClass *classp, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(classp);
+    ResettableClass *rc = RESETTABLE_CLASS(classp);
 
     dc->desc = "NPCM7xx SD/eMMC Host Controller";
     dc->realize = npcm7xx_sdhci_realize;
-    device_class_set_legacy_reset(dc, npcm7xx_sdhci_reset);
+    rc->phases.hold = npcm7xx_sdhci_reset_hold;
     dc->vmsd = &vmstate_npcm7xx_sdhci;
 }
 

-- 
2.53.0


