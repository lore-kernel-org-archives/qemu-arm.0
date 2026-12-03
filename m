Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68915606A32C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 00:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUclzRUe
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYukq-0001XS-Up; Wed, 02 Dec 2026 19:32:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukM-0001Q7-5R
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:30 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYukJ-0004Br-Qo
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 19:32:25 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b567ae3d54so2486320a91.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 16:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796257942; x=1796862742; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nEv5y28UpyHWFN3g9LEDvM0ZFkNEPB8Y+ABg8Oq/BII=;
 b=eUclzRUefCcnhp//ofjZBtfoXPZcSAUFZ9FDmK7G0PoRCAYW0Vnup6xOS8cm6Ia1oD
 bVi+DBNnc2c8Jv52BVt0Bg7RTLbadyKVyiVihLwXZec9gxfery07pj+5C36/HeqJLy7R
 YH0MWuGNe0B65hKMfHK84qy0tGlVM/K3q23s6jGKSBokSUobOhoLeWMcIf199GWkTebF
 78XGwXiDFKm0PePAB3PHT60UYo7l9s6vjh/lY70jNkPQV1GsESkAeu+cnIeEn8sG3yMU
 yUJxl7BZ0vU5oPA0BxMXOSKibgWXSqR6GVoRgC37QPolGhSfIKnuln/GMCILQIrWV2Sx
 EWZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796257942; x=1796862742;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=nEv5y28UpyHWFN3g9LEDvM0ZFkNEPB8Y+ABg8Oq/BII=;
 b=pNDAoTwHKhM0h/QxipCkvQ+Sf31816AMt5wF4Cf+pVYW3O8okS0haqXIZJUfqrasJd
 7IBhWE8D06ohoXn5X3vz4D3XyaJOEahko04DxpJZkgnl64J1f0V6UnCB9AaBCmXVB+lQ
 l/3Fezf5yY2XuL3LPF91Vy1qwTzk7Dd7BkA/vsnDVlRrETLDHrto2qnukdRngrGtfOYT
 z0iFsPbv1t5iq8EQBmXaI+rMceEN/w5Hgo+QWjV3zpAlgecZGCCRGKzRWZT3NiJNq1Gd
 6sWOTFIbHum9ZsQ+w5+gBxAw/7XMjOH9w7rhrNvH9RrlraA1W0vN/DXXtL835PyHa775
 QRrg==
X-Forwarded-Encrypted: i=1;
 AL+hErGoqqHhOf2fViGJX8sq51fjrWhRKsBOXDQmRV7OpcsFhbDjg4kSsOSU/WNTDaHJcIoTfeC6Ba5Eyg==@nongnu.org
X-Gm-Message-State: APuU4Z8dr3ax2jbkspbVhpJ34GnrFFyoB3U4yVroaLNUsOylaCaDDuak
 7iEHK6a7WEqMfxqkoi5ukvsmDVwF0zbt2fKZMaohl/kDnIaIThLkZKke
X-Gm-Gg: AZFdTZcUfUYaZuvuFVWQx7GiI7W+Toy7F826jXq6rtzni5rMvX2NlW4ECFBNDIiTUxz
 rbMiCnSG+9iimnm2hL1cXuWA5vkveA6EvuHtd5RBv9YrYjy566aUBSk37e/D6bneSsUsW6x4J2q
 afdQ6yQ89+pObbgb/+sxU8avzaCPI66PfVCCRG40klHQ29W/y70MzjBCuSBeJUzKquV+fIBjriQ
 6+K67QDXRKX94+E6e3nsY5hf9UOgN4z7hTQXyH0sR11FgT/NC7Eqk+jfoYIxkhXHahwkIt4lDgv
 LhGR5DUJwOszeq9A8TC/YhuZS11tCO7YCjH3ZdsUcAecCS8784t61Ny39EPhPjAATGgSY1ARze7
 wBnSqhT7e1RdZT5UqUdYyKwvKEX/yBleqbxVX7drsenq/51TF3zECLpN9fE6BSJE1a0Kk/rvZ9L
 VLf/intqlasEDYWVLIMWzLhBoMCuZqDBBirJRfP/zVhdMZ+eFgMWQRVgXTkvYuxIYXUmvjLtBQ4
 avVMW4jknwUuCsGtdPIAKPjjhRE9jEhhv6sB3w3lYRLDNBkPJGqdv5AeG2lStafNFK67knSqLXC
 djzH+hV/WSabaPZNUoZYeyhb+s3TJ+R81nUtyjd/vH9LxIYSAPwA2qeEzKw5IdYD01gJs71UeZl
 Aj1CN5k/sRPTkh2lLgXf5ApOcyiD1dcM=
X-Received: by 2002:a17:90b:2807:b0:3b5:7d1d:8829 with SMTP id
 98e67ed59e1d1-3b57d1d8ebamr13696703a91.52.1796257942457; 
 Wed, 02 Dec 2026 16:32:22 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b792474sm31825630a91.3.2026.12.02.16.32.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 16:32:22 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Thu, 03 Dec 2026 00:32:06 +0000
Subject: [PATCH 2/8] hw/net/allwinner_emac: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261203-net-resettable-2-v1-2-3c168a2b31e5@gmail.com>
References: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
In-Reply-To: <20261203-net-resettable-2-v1-0-3c168a2b31e5@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, 
 Jason Wang <jasowangio@gmail.com>, qemu-arm@nongnu.org, 
 Thomas Huth <th.huth+qemu@posteo.eu>, Jiri Pirko <jiri@resnulli.us>, 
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

Replace the deprecated device_class_set_legacy_reset() with the
Resettable interface by implementing the hold phase in
aw_emac_reset_hold(), and trigger soft-reset via device_cold_reset().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/net/allwinner_emac.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/hw/net/allwinner_emac.c b/hw/net/allwinner_emac.c
index 55d1b6a9a6..afa5b24daf 100644
--- a/hw/net/allwinner_emac.c
+++ b/hw/net/allwinner_emac.c
@@ -225,9 +225,9 @@ static ssize_t aw_emac_receive(NetClientState *nc, const uint8_t *buf,
     return size;
 }
 
-static void aw_emac_reset(DeviceState *dev)
+static void aw_emac_reset_hold(Object *obj, ResetType type)
 {
-    AwEmacState *s = AW_EMAC(dev);
+    AwEmacState *s = AW_EMAC(obj);
     NetClientState *nc = qemu_get_queue(s->nic);
 
     s->ctl = 0;
@@ -322,7 +322,7 @@ static void aw_emac_write(void *opaque, hwaddr offset, uint64_t value,
     switch (offset) {
     case EMAC_CTL_REG:
         if (value & EMAC_CTL_RESET) {
-            aw_emac_reset(DEVICE(s));
+            device_cold_reset(DEVICE(s));
             value &= ~EMAC_CTL_RESET;
         }
         s->ctl = value;
@@ -517,10 +517,11 @@ static const VMStateDescription vmstate_aw_emac = {
 static void aw_emac_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = aw_emac_realize;
     device_class_set_props(dc, aw_emac_properties);
-    device_class_set_legacy_reset(dc, aw_emac_reset);
+    rc->phases.hold = aw_emac_reset_hold;
     dc->vmsd = &vmstate_aw_emac;
 }
 

-- 
2.53.0


