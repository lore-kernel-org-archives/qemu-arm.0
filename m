Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E28D6606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:09:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kIjWnaO6
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZLX5-0004tb-Bl; Fri, 04 Dec 2026 00:08:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWW-0004iR-K2
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:57 -0500
Received: from mail-pg1-x52e.google.com ([2607:f8b0:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZLWT-0002Fy-NU
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:07:56 -0500
Received: by mail-pg1-x52e.google.com with SMTP id
 41be03b00d2f7-cded697ba49so281404a12.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:07:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796360860; x=1796965660; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0AaRXaUikneGAOAL9SdJVp845OSLcEXh7SXz+QAtSSw=;
 b=kIjWnaO6/Juvjy1brnP8ZcevpuDFvJwF3p4KmXMSSHqSa1kj5x9aQ3xHGwxe+ml5X3
 njwUhDpzDKQCziQYbOIBepMU9G+HXwRltizNrQnPU9IPtb9acqMzN1z6jBPhaNZdtVTO
 J3HuaNmG5qydrpCKbeIFLHq/FPqWIHDuxDqFJVx1SuSSJeTYCouSCvHaqEHyki3YH0Gr
 fxPAGiirUlMwE1Uxj4ewXV7SWgVowyuSytI80L+uYNnz8JTBhZnsyiOEy3FiLs6/3Nl+
 skkuzRcVokvF10+ZRasdoVR2rr4DtKbBRcHO/xzX8RskbM8gdMo1CplufyMJWXMSKqDZ
 nyEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796360860; x=1796965660;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=0AaRXaUikneGAOAL9SdJVp845OSLcEXh7SXz+QAtSSw=;
 b=yGqdLJlE3UkTEXaCynWiI7DLgFaFr5TJzPEAyQGRH8F0l8AWwKO1jwYTJZo2iTHQae
 1XyIbaZ4kJEPAWAzjz1y1JkRhFcLumtTBTf8NjKaca0lD8BPbLG0Rcgsz74NEkdITPPw
 HPHx7oL4YkulMqWboZBukHnycgTBmy8bdE/j3z9+CCrnU5MMV9wrStdw21AoK/Gytbsy
 IyW72mQZSSV22Na5heylvdhgYUqYesZQXnqa+YQYdh+stXiskPWOWX3C0n1Tuik/3Jno
 jB/u6Z1uWnaNE74/5kHC4HrJXTWCVIqpJi8+tUoUEybshSC0qxlvNQSk1TMyG3X9g8zG
 7lDg==
X-Forwarded-Encrypted: i=1;
 AL+hErHwx9pPJRQVfYmRMBWvfbuSp0sR0PHN8OSwBV32G2Y1LrYx5Pvcy1wpT9WfpoqQtgnszHwci1vg5A==@nongnu.org
X-Gm-Message-State: APuU4Z8+xuA/7yuCOwUPQeBpSoML3jJOFwpMpbKTSbltsNLPd4ioUnrn
 Mqs+61O7WCT41av2FPYlvKjraXqpDBpzHVQ2fP8XMUgVi/yS6jig8vvWb+9iOFz1ndo=
X-Gm-Gg: AZFdTZeYUYijFxE/afKlAif09S3fpOCXGb36DdmmptsrEpieGnv5i9IkoWXuGFTaTja
 pWMOferfGk0UHXTHSL5ukbSCv9AHAzYM5nziyQuqCMxw6ZGAJuXjbC5+n3HwaSNmHMiXSWeb8UX
 Mvy/l5ONQt49WlSG/zvQcvu7fOskIwWXq8r67QZGBlwWAkhuitHjgP16+tSjtMY/Wbsc8mH+waH
 zI3JlwC2m7bdnzc9eilMA1pNOSIcG42934zIYQ84Y2VpuwaPSVkgqCZBacQDfukrDoYiREwVbi6
 Wii9gz1u4mQXMpTunrWDoMA6Scq2yFi7gOEJ6qiWkb/yDmEHsQ+3FWw5ksvtVkGqu10Ppi1eAke
 dWfqESpcIu7oubyTUq5x2uTKJhJBcEj//qo50JqYyOgdPyuxWFgwyfQgyvwawsdqdjNeCmlfhjm
 jxdmg6gvdd+tZVG8pTQiqIDadr1J28e7ld2kQkOlBRYlzI2G+ZnXicYY8/XvQh52p+0Kc1UfJYn
 ZYEZzUfzYiH58/BZom3uSEEDceH3PtXyJoM8WEWm5xEBLUXREaTbYWIiGzEV4EABsb5pHZhuOrS
 Svm/RCCIhW/MFwuQLauWAYD3CYNffUyO8/lu7dVtST/Pu9V4acybTe+/q9Mu2U3o7ZFmdGK5rsd
 L7IhqdDYTP2eRhXNqaCyD3nW34a/vDy99JDBJoChacvdb21E0GwWl
X-Received: by 2002:a17:90b:4fc6:b0:3a0:7261:d58e with SMTP id
 98e67ed59e1d1-3b5e0692386mr698767a91.22.1796360860382; 
 Thu, 03 Dec 2026 21:07:40 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5dfe8b44asm618263a91.2.2026.12.03.21.07.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:07:39 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:07:36 +0000
Subject: [PATCH 11/13] hw/misc/tz-mpc: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-arm-v1-11-7ceccd0579bc@gmail.com>
References: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
In-Reply-To: <20261204-misc-resettable-arm-v1-0-7ceccd0579bc@gmail.com>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Joel Stanley <joel@jms.id.au>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52e;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x52e.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Convert hw/misc/tz-mpc.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/tz-mpc.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/tz-mpc.c b/hw/misc/tz-mpc.c
index 02fe0bcb1d..a2280404e0 100644
--- a/hw/misc/tz-mpc.c
+++ b/hw/misc/tz-mpc.c
@@ -469,9 +469,9 @@ static int tz_mpc_num_indexes(IOMMUMemoryRegion *iommu)
     return IOMMU_NUM_INDEXES;
 }
 
-static void tz_mpc_reset(DeviceState *dev)
+static void tz_mpc_hold_reset(Object *obj, ResetType type)
 {
-    TZMPC *s = TZ_MPC(dev);
+    TZMPC *s = TZ_MPC(obj);
 
     s->ctrl = 0x00000100;
     s->blk_idx = 0;
@@ -595,10 +595,11 @@ static const Property tz_mpc_properties[] = {
 static void tz_mpc_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
     dc->realize = tz_mpc_realize;
     dc->vmsd = &tz_mpc_vmstate;
-    device_class_set_legacy_reset(dc, tz_mpc_reset);
+    rc->phases.hold = tz_mpc_hold_reset;
     device_class_set_props(dc, tz_mpc_properties);
 }
 

-- 
2.53.0


