Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672D9606A31F
	for <qemu-arm@archiver.kernel.org>; Thu, 31 Dec 2026 21:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=QKEvAUDV
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xjO8U-0002a4-N6; Thu, 31 Dec 2026 16:56:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8T-0002Zl-2n
 for qemu-arm@nongnu.org; Thu, 31 Dec 2026 16:56:37 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peterx@redhat.com>) id 1xjO8R-0004gM-IQ
 for qemu-arm@nongnu.org; Thu, 31 Dec 2026 16:56:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798754194;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=OIyX8WwWxTtrCH8xdUtJ00pjZmUeNlTj8k1eOP+y44M=;
 b=QKEvAUDVXfTqz2nS7dsmCzaxlhgtkY6K8ogEsRrnEuXo8cYl5Mw0x37DKh4OcPt8GFdDSC
 LW5SJCIkZ4NWjAUTZXxmjUfeC/MSHLfm/anRUH7uBrC753fd/rRX7XOGaamnaOlYUbH77R
 NHJcBs8qHy11r5mMRUAyHGF+VDQ7JLA=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-166-LPdDt20-NHuK-OiQeAIYRA-1; Thu, 31 Dec 2026 21:56:32 +0000
X-MC-Unique: LPdDt20-NHuK-OiQeAIYRA-1
X-Mimecast-MFC-AGG-ID: LPdDt20-NHuK-OiQeAIYRA_1798754192
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-5607df72d09so163312931cf.0
 for <qemu-arm@nongnu.org>; Thu, 31 Dec 2026 13:56:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798754192; x=1799358992;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=OIyX8WwWxTtrCH8xdUtJ00pjZmUeNlTj8k1eOP+y44M=;
 b=pMJQCwVJTfXZrgczVZnroMwRcbew4Hr6jvXMCYKLpj/6iokF8MOJ/IQqkTvTe6z1Xv
 dSTBT5TnVZ6WM/wFrDb8edMADXEKuwMLa/eN5Jhqs/fgA6hMxXduX6vFaJzQIz3BdNPf
 NZJjBcxzjMvTla66h072O5OYJ6++HuuJhO6ogBYWq0/pCZe/9OERXtcLIl91+YO9KnKb
 3aDUgCtfh1GKHzl22jB5gdCLfiZ23iqndmjvdqwJJEsL9/twcLQqOXUNd5WnhmK4vOWx
 kzLCXUodU8mGvSiJGLoRfCPCl629ypAXLzxXupecdgmpMdMTRjkNMaSLJK2NUGvtmBIg
 bHlg==
X-Forwarded-Encrypted: i=1;
 AL+hErElgviCI059g4r0xN1mj8d5FFwjmMXeiDn4s+G8xRdKzp1Q2FJNS4iyqHZr7RBSEYmRcDI2Jz2ITg==@nongnu.org
X-Gm-Message-State: AB4q+uEfhIhQTyH6HhQXmK91mYzT801V8aqQQq87k/jOdj1Ra/plTmD+
 xvQnDwqU7bYndNUMWuTDQtoa5jEwoQG7PHPE25646m8tk1LDCC8iB1xiOr6L79oDj57/Qrc/CYF
 t83BwjnnYeoGs09GL1Ekrys25fk3r/XXHT7U1B2KFgW7cUpIouB/a9KkE+9JELg==
X-Gm-Gg: AZFdTZfXL3cgUmnReLCiW++W2WHv7cQ94/7mbG666rv6J4rleXtM3g02Lch+txtKZL7
 43Ynkn4UHDvE1u/t3mZNzyCELeSmJEB/7uaRl1vPa4BC4+gy6XxP8Ua/ZZocBajU1PXfTyOidO9
 JWAoRnnB9sohvlGo5OZEvrd6ptgif7CuoNEiyeWfGxv1WNqQo4teKHDU2KLXMP1ZPsVc5XXqMoA
 1znVoLJXRDX3V70+cXpMF2D+9yqWs5xiTCXp/UMEjDD5YiBV3UOea1kRbKqlY06wVfGaleAs/On
 aKhaUZ48HbO+p1a4DdQ8F/1FKskDXwyu5n4pIX1GRPN2R0YY7MdaOIk0/YItM2HU4x5CHmz4/0l
 irmWhrIGGyAvHvDFLCLLJMlj9Tk21ZYn8Pyh964/VFmkyGU5h6tiUzM4=
X-Received: by 2002:ad4:5c64:0:b0:926:4ff3:14cd with SMTP id
 6a1803df08f44-9264ff3160emr465751576d6.2.1798754192117; 
 Thu, 31 Dec 2026 13:56:32 -0800 (PST)
X-Received: by 2002:ad4:5c64:0:b0:926:4ff3:14cd with SMTP id
 6a1803df08f44-9264ff3160emr465751336d6.2.1798754191452; 
 Thu, 31 Dec 2026 13:56:31 -0800 (PST)
Received: from localhost ([142.188.212.246]) by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-9248204e122sm299798106d6.20.2026.12.31.13.56.30
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 13:56:30 -0800 (PST)
From: Peter Xu <peterx@redhat.com>
To: qemu-devel@nongnu.org
Cc: Fabiano Rosas <farosas@suse.de>, Eric Auger <eric.auger@redhat.com>,
 Juraj Marcin <jmarcin@redhat.com>, peterx@redhat.com,
 Gavin Shan <gshan@redhat.com>, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Subject: [PATCH v3 5/9] hw/gpio/zaurus: Move VMSTATE_VALIDATE() check into
 post_load_errp()
Date: Thu, 31 Dec 2026 16:56:16 -0500
Message-ID: <20261231215620.2067480-6-peterx@redhat.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261231215620.2067480-1-peterx@redhat.com>
References: <20261231215620.2067480-1-peterx@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: inWffx3LMIROZODWVI2oAY1crochVDfATV4k-40QBpA_1798754192
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
Received-SPF: pass client-ip=170.10.133.124; envelope-from=peterx@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.751,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

To pave way for removing VMSTATE_VALIDATE(), remove the use in this file by
moving it into the post_load_errp().

Cc: Peter Maydell <peter.maydell@linaro.org>
Cc: qemu-arm@nongnu.org
Signed-off-by: Peter Xu <peterx@redhat.com>
Reviewed-by: Peter Maydell <peter.maydell@linaro.org>
---
 hw/gpio/zaurus.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/hw/gpio/zaurus.c b/hw/gpio/zaurus.c
index 3cf626a550..ede28f0929 100644
--- a/hw/gpio/zaurus.c
+++ b/hw/gpio/zaurus.c
@@ -23,6 +23,7 @@
 #include "qemu/module.h"
 #include "qemu/log.h"
 #include "qom/object.h"
+#include "qapi/error.h"
 
 /* SCOOP devices */
 
@@ -188,12 +189,19 @@ static void scoop_init(Object *obj)
     sysbus_init_mmio(sbd, &s->iomem);
 }
 
-static int scoop_post_load(void *opaque, int version_id)
+static bool scoop_post_load(void *opaque, int version_id, Error **errp)
 {
     ScoopInfo *s = (ScoopInfo *) opaque;
     int i;
     uint32_t level;
 
+    if (s->prev_level & 0xffff0000 ||
+        s->gpio_level & 0xffff0000 ||
+        s->gpio_dir & 0xffff0000) {
+        error_setg(errp, "irq levels are not 16-bits");
+        return false;
+    }
+
     level = s->gpio_level & s->gpio_dir;
 
     for (i = 0; i < 16; i++) {
@@ -202,7 +210,7 @@ static int scoop_post_load(void *opaque, int version_id)
 
     s->prev_level = level;
 
-    return 0;
+    return true;
 }
 
 static bool is_version_0(void *opaque, int version_id)
@@ -210,27 +218,17 @@ static bool is_version_0(void *opaque, int version_id)
     return version_id == 0;
 }
 
-static bool vmstate_scoop_validate(void *opaque, int version_id)
-{
-    ScoopInfo *s = opaque;
-
-    return !(s->prev_level & 0xffff0000) &&
-        !(s->gpio_level & 0xffff0000) &&
-        !(s->gpio_dir & 0xffff0000);
-}
-
 static const VMStateDescription vmstate_scoop_regs = {
     .name = "scoop",
     .version_id = 1,
     .minimum_version_id = 0,
-    .post_load = scoop_post_load,
+    .post_load_errp = scoop_post_load,
     .fields = (const VMStateField[]) {
         VMSTATE_UINT16(status, ScoopInfo),
         VMSTATE_UINT16(power, ScoopInfo),
         VMSTATE_UINT32(gpio_level, ScoopInfo),
         VMSTATE_UINT32(gpio_dir, ScoopInfo),
         VMSTATE_UINT32(prev_level, ScoopInfo),
-        VMSTATE_VALIDATE("irq levels are 16 bit", vmstate_scoop_validate),
         VMSTATE_UINT16(mcr, ScoopInfo),
         VMSTATE_UINT16(cdr, ScoopInfo),
         VMSTATE_UINT16(ccr, ScoopInfo),
-- 
2.56.0


