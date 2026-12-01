Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797FF606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 18:12:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cb4n8V9x
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYSJh-0007c9-ET; Tue, 01 Dec 2026 13:11:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIv-0006cw-1K
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:14 -0500
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xYSIr-0008NH-ST
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 13:10:11 -0500
Received: by mail-pf1-x433.google.com with SMTP id
 d2e1a72fcca58-8b5e5e64494so6465153b3a.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 10:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796148608; x=1796753408; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6IGL9Llrb90vwqcqw36tBOYzMqAeQS0epyevktB1gas=;
 b=cb4n8V9x+rO3H8RTc4WzyZci/PbgCiuHitlrdhqxZE/4yk0+LrtCQJM2o5s05uN+0x
 4wqmwYxAeJHgVkRufe/vdh/zLyEnzPlyCS+j7xIL8GuFH+GhRCYBvR+10UZuL8YRXf51
 35yPD9kFG8Tezr0a68lBAzk8NmrHLU1T/gV/oMNHSP12aAjWCF1BiDWbiIilswQECfyl
 LH7z6MTCZItiZlC2KVWLEbbNX8zbmHYox6ZMH6b0gpI+D8JmomDdfVTWZ6vY/Pj2ENvi
 zHeNAjjtEdGzNZ5HhiZX/gFXpVizLBaDdPq3oaWroZRKUMcwjdOhgoHZbqBja0+tyaJ2
 lrpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796148608; x=1796753408;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=6IGL9Llrb90vwqcqw36tBOYzMqAeQS0epyevktB1gas=;
 b=EeV9ahoDp0SKVDU9tdiqz/w66/qQY3vAFE+zqCg/NF9xiyH2eHhJXGHAi0NK3EZ8Mf
 NMHCW5graBlVUC42BJSJBJFqQ6jgYmHtvWFnz70A1wsJaKrhZVX4ax+rFVecsSFqi2Mi
 pPPfHePo/vYw7pA9laSZgV6kq9ekSkIy56ZfC653pKBkNGVkEY6pMZ4wP/oMjSwm9dmd
 UcaJi5DpNt8WsXPVS/axwDisXpm39oNhSwqKxUkLdGoU8Sk0KT5mpYjyQWarg0E4ZjDn
 A0fKNtmYtWd9kJSF21DZfE0EOfmBn2RjlFh8nvNkUutCqHWkAPFIARxdJ5kue0vsVR5t
 dqfA==
X-Forwarded-Encrypted: i=1;
 AL+hErG09alhOH6uTy+2x/H8dgVe9guYguio41N2chKw4bWeA5e7xnh+oz+2vHYIP0hay5gfJcYlFmeoSg==@nongnu.org
X-Gm-Message-State: APuU4Z/XnublQPuNxNqLVcP6/WmsfXj/flHFmz4s0TCn9Q3+ttJPc3z3
 xsyyKZ/ArlsyzqGhBMubw8WQhWBf6IS+fWXyUbJxuMU3ToXQ1stJgdW7
X-Gm-Gg: AZFdTZeXFdMrh/nNOdl34d4u3cKRx2h5wzqK/kNo/FlmVwMhPCnD6HdSBWx/dyfywc3
 civAAcrHc+D7YZzgf00LaFc/eehirlh8dRn7fvJBBeAgfB441gFO+pZ5jBSa3IvrbMFGgITBID/
 HEHC2ujWoCu0Y9toH4x1g/BoPpam/8T/Z0hXEVHWt86ylZXeJhHpjogn9pqf2s+HpTFN3WjS/nH
 C8mb3MuBtbDGA1HF2hk3yjX5YUIsNFBrTHj1ecGENDbwkp0gIqVLWlHYK9+3/yWQLNtyc4PEfMY
 GC1iQA+NYlnN+/wPH4KjXG/2eMV9GUecvcAkZGLQSKYJ4o+bn5rvwP5lhrY1h5wuQoYkKaO5fn6
 bikneKiKZgm8CH5NEzI0Jffy5LST5h5CAinFVv8clKYgdNOEzv01gIvHLximpvhWotdDe8pD5Yx
 7twdj7l3LTRxlTM3awyMa1o5T+oMVO1MuDmHuQoiDvo/TxGiXwKCQupHsul2+10t7KG6AUG65za
 rs6k1ga1Pf0nZjHPPlIOYaQcP4GXJu9aqg4UebZioryNq80i+BRQWzU6YSFnSa426Mr+fOJRThF
 X2UrXA1S5HIbIS237p2YQ+r250usYL/uyP3Nz7Q8glEpbA07gANjde+D+9awkpP8+P2rQiggSez
 HJMKgnMby6dN+N4H+dOba1pbNuZzjF+ajh1XFA/wPjcIXmtAmaFmb
X-Received: by 2002:a05:6a20:db97:b0:3dd:a006:ed90 with SMTP id
 adf61e73a8af0-4014bc4e776mr42054052637.38.1796148608313; 
 Tue, 01 Dec 2026 10:10:08 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde797af60dsm18681806a12.29.2026.12.01.10.10.07
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 10:10:07 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Tue, 01 Dec 2026 18:10:05 +0000
Subject: [PATCH 03/10] hw/dma/xlnx-zdma: Convert to Resettable interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261201-dma-resettable-v1-3-947a4c5ec46b@gmail.com>
References: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
In-Reply-To: <20261201-dma-resettable-v1-0-947a4c5ec46b@gmail.com>
To: qemu-devel@nongnu.org
Cc: Mark Cave-Ayland <mark.cave-ayland@ilande.co.uk>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Alistair Francis <alistair@alistair23.me>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
 =?utf-8?q?Herv=C3=A9_Poussineau?= <hpoussin@reactos.org>, 
 Aleksandar Rikalo <arikalo@gmail.com>, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::433;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x433.google.com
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
zdma_reset_hold().

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/xlnx-zdma.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/hw/dma/xlnx-zdma.c b/hw/dma/xlnx-zdma.c
index 306c56c..ef46c76 100644
--- a/hw/dma/xlnx-zdma.c
+++ b/hw/dma/xlnx-zdma.c
@@ -701,9 +701,9 @@ static RegisterAccessInfo zdma_regs_info[] = {
     }
 };
 
-static void zdma_reset(DeviceState *dev)
+static void zdma_reset_hold(Object *obj, ResetType type)
 {
-    XlnxZDMA *s = XLNX_ZDMA(dev);
+    XlnxZDMA *s = XLNX_ZDMA(obj);
     unsigned int i;
 
     for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
@@ -819,8 +819,9 @@ static const Property zdma_props[] = {
 static void zdma_class_init(ObjectClass *klass, const void *data)
 {
     DeviceClass *dc = DEVICE_CLASS(klass);
+    ResettableClass *rc = RESETTABLE_CLASS(klass);
 
-    device_class_set_legacy_reset(dc, zdma_reset);
+    rc->phases.hold = zdma_reset_hold;
     dc->realize = zdma_realize;
     device_class_set_props(dc, zdma_props);
     dc->vmsd = &vmstate_zdma;

-- 
2.53.0


