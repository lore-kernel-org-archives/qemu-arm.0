Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DC9D606A322
	for <qemu-arm@archiver.kernel.org>; Fri,  4 Dec 2026 05:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VY3lBgsY
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZM50-0007e8-DA; Fri, 04 Dec 2026 00:43:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM4z-0007dH-2m
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:43:33 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZM4w-0001Zk-HR
 for qemu-arm@nongnu.org; Fri, 04 Dec 2026 00:43:32 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cdb684859cbso401723a12.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 21:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796363009; x=1796967809; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+h+zmPlkU6rrYWUsMLKlz7alcEHnacfdyAJ/Pwx3GLE=;
 b=VY3lBgsYYrWFbxgE1ikb54/uQfzhasjnOQvPVANvtq7o8jEMgifmhe0CV3edXhOF5W
 4xPKnJXSFZbGWMAQOQCs8vkfbajF7zFfnFzwzMl7AAG+4beHXcL9/2LAx8rCH80NZQ5p
 iuJXEqenF3ZXBok++zMcF850U6eVWmw4eCpW6bVpMPnWdXaIk99nyWkGsDx9DRFySQkJ
 aw2DcgfhrNxq3kEvch1+NseDS/q9rJlhhz9DfwZ59plk+tfwKvdetWKpB1AZSX9TbLUy
 VpW7HFy8joa/SwRQof/FPanL0ttFyd1TX1rYxF7MZYlKcfkhP+aIQLP9MHQI7P/fPjQ+
 hlxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796363009; x=1796967809;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+h+zmPlkU6rrYWUsMLKlz7alcEHnacfdyAJ/Pwx3GLE=;
 b=KO6XyUAltWxbENP8gjip5SOFGvCM8T9ezbGp6Esr/SJJ9MG2D8so9db5AY6Pv8tFOR
 PCDM9sIzn2NHXAN9bfijPTCe9ZPZCAHkVO68vpX/45/1yZtLIj0sw2P8ANUzEM4bvAOr
 WaaytkfG7wGJBZsDQOilriw0Plp+yb5c3dgz8asOsFdYIaYzBYjm1PIEBPPGXY7n3Wyc
 6FOi8oBQAdFqnN0nUDRtv9E27edYXUKmasjDBJI/m8tIs7u8KegCX0V9yeJcy+FWQaxf
 cmhEHFZZZTbiZKEybC4l885h6Aeh/u6HVYu/qrqGzciRgakjWQDIVF6iQMdmyzthDeuF
 87tQ==
X-Forwarded-Encrypted: i=1;
 AL+hErF5dvflMMdGDF5NtuQx95ss6GPmXtdzNY9mzhi+xR57LpK17QYj/6wgVFU4jnbAlhwjPSVRWOM57w==@nongnu.org
X-Gm-Message-State: APuU4Z/kAKC5i6n2QmtefQFqqkoT1RBJ1BGggERpGJm1/8qKbZOVYrHr
 BijOHbG41zDI2B1wXHUpWwkCo/WmaCLlOuHg5yjw4s2PqvbG62i7CHdg
X-Gm-Gg: AZFdTZdEEHIXIB3yCY0pEBoge6ft7eVS4tjQTJomccAo+O0Ntd/nNHSUN24fMQ4KS2Z
 2LQkEEWPqYup+CBuPRctCQO2nunj97SIey339S3oxc7bwTpvLe7wNdjgi/BikYqXa5Eb/oZAR8H
 QL1XoKhMZ5aBWAUgPlI7/1Ch9Eb/mImdTYmwGbxWnnrzq5klmlk5TWTlSrrLzE1xUpupJafoDV2
 hA7LcrH7+efxvUzjqv85IjcIdRmGcu7XiY9bjED6lvn7KEZYwL74AZq6aAYt+mFTh+sqEIgIWUo
 +SMZqBvT0tkZrKEN53fbgw00V05/KHbuy7Rc1DVyQfgTeX72eAJPquV62HN0iSGlNSZ/xnEsxxw
 iCU7x8UxVBL0PGGEhi+zACjeUTHeaNxzZqQ2n2BE1Fc7q6kD6CGF7cYuRT2Wyrzuf+DIE+vbzIN
 yuKJOlqBH5GgMOxObrHxF7FZjO2JtUQ18WdgjW+Ez+PXFqCC1FyP4uDvwFhPVwDKO+499OWCCk0
 n4rNeG60CiFDiQZYSNF3ynuQ/fYkr11iBl0j+Z6tYO5t/ZLl7ZAn59VT9Ijc4D4A8T9Y3kAMbRH
 c4okt1BR+cX9o06IS4nzCxRnchOc3TMzCxh4ignPK+MjdDYeyNXjB3INI+xXidCKWSWcXKXueeL
 MY/BBJd33BM3FRRru/+/QLBaKGNp5hwc=
X-Received: by 2002:a05:6a21:3d8d:b0:3f9:5b4a:5b82 with SMTP id
 adf61e73a8af0-41563ddfdb1mr943709637.67.1796363009129; 
 Thu, 03 Dec 2026 21:43:29 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce1237e1730sm613639a12.23.2026.12.03.21.43.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 21:43:28 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Fri, 04 Dec 2026 05:43:24 +0000
Subject: [PATCH 1/6] hw/misc/xlnx-versal-cfu: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261204-misc-resettable-xilinx-pci-v1-1-570848db8663@gmail.com>
References: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
In-Reply-To: <20261204-misc-resettable-xilinx-pci-v1-0-570848db8663@gmail.com>
To: qemu-devel@nongnu.org
Cc: Francisco Iglesias <francisco.iglesias@amd.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 Tao Tang <tangtao1634@phytium.com.cn>, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=aleszlucero@gmail.com; helo=mail-pg1-x530.google.com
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

Convert hw/misc/xlnx-versal-cfu.c from the deprecated
device_class_set_legacy_reset() interface to the three-phase Resettable
interface, implementing the hold phase.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/misc/xlnx-versal-cfu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/misc/xlnx-versal-cfu.c b/hw/misc/xlnx-versal-cfu.c
index 86df37d6e8..2432b89665 100644
--- a/hw/misc/xlnx-versal-cfu.c
+++ b/hw/misc/xlnx-versal-cfu.c
@@ -159,9 +159,9 @@ static const RegisterAccessInfo cfu_apb_regs_info[] = {
     }
 };
 
-static void cfu_apb_reset(DeviceState *dev)
+static void cfu_apb_hold_reset(Object *obj, ResetType type)
 {
-    XlnxVersalCFUAPB *s = XLNX_VERSAL_CFU_APB(dev);
+    XlnxVersalCFUAPB *s = XLNX_VERSAL_CFU_APB(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -499,8 +499,9 @@ static const VMStateDescription vmstate_cfu_sfr = {
 static void cfu_apb_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, cfu_apb_reset);
+    rc->phases.hold = cfu_apb_hold_reset;
     dc->vmsd = &vmstate_cfu_apb;
     device_class_set_props(dc, cfu_props);
 }

-- 
2.53.0


