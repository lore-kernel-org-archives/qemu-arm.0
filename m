Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8DF606A331
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 13:57:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u+2PkLfl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY1s3-0000fz-7t; Mon, 30 Nov 2026 08:56:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXwlp-0003t4-FP
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 03:30:01 -0500
Received: from mail-pf1-x42a.google.com ([2607:f8b0:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xXwll-0000n9-IZ
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 03:29:55 -0500
Received: by mail-pf1-x42a.google.com with SMTP id
 d2e1a72fcca58-8b67f25e6e1so4967356b3a.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 00:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796027391; x=1796632191; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8XzAtO8JMYMnRgzCPvrRXCS8eMDd3/WolyRGrBRwasw=;
 b=u+2PkLflxC7+yX5Tj6klKtlRJPa2uf7ce3kgpukCseQwqcaKY3zmxYhovt6LX9fUC9
 BfzAQrzslBCkgfdRTlq7e/RZveR3TUZk++27Rpo9dfYSRgTTK3VRO01i9tGridZ9oIlF
 VcbiJgSDx0l2Hd/iMB+4mnwFPn1PVfAdSE0vbr82HMp/WVD7IcirLdgxlCnOqa6npbUr
 hmjxGpg9ioQ3ZeiT+VFtejwTwL4/qdRXPmPgBWgqaiMP6kaiFeHWPkFfdu1yYlZJDtQl
 ZkmmbiRu1Y1I+did3h4Au++EwycC3ZW2nUZKzVO6gD/H0h9mfZhNahph5UfHqVm3qxM8
 x3gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796027391; x=1796632191;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8XzAtO8JMYMnRgzCPvrRXCS8eMDd3/WolyRGrBRwasw=;
 b=YC/1JuFMofXRUh53RRJrOkRkvb7vZsL2SBYFEJgsC5Vk1mYHramK30sKl/0eb5tlBK
 lVjSuSA6NlnxuWhGE/YpJsUcUhCtBAxuq1kMIUgUWFhVg+qkvqhx4MObOxOfA1AgrMGN
 LRFO7VOl3FqiVLrtOqZ6g3w26wFcbSt5g2KKLlLRYn1eWeakLP0mpZbBA9DumdrpEZfW
 JY1wdV8m8lEt9oOPqEHoz67l9eBQOaQ28L/tKf9QirTltCSWNfx8uQ6mt1CGxCzYCKQr
 oY67HWMHCNodLm8uiGt5z+0NnIS0Q4dIj7iAE/rV+2rmcFkIc5fDjjziizoFQ+M+jNvU
 y64g==
X-Forwarded-Encrypted: i=1;
 AL+hErHe38OlxU5dbWrto8rCacoPZllHOPuFNX9VZ9Rn7sMaDKjBGZzUoA2FaY7TtvfKDLwPMwjtYyxZCg==@nongnu.org
X-Gm-Message-State: APuU4Z/ce53f1K/tA5STItN1IUzTrp0ysEkPXi0qI3gAugxvTlMgP9e8
 kQXW7hYDYHdnaJ+OYvYm1kr3Ai6x1BuZclWqnFuwcaUSrFrdjtAQ5qMy
X-Gm-Gg: AZFdTZdIGbxYE65vd+ID0iRtOVD2NfH4Y5Zfg51EWH0G251cd4z5tTaAALZZpBSeSzU
 xP8pBsZBs+yO3mGLoBqIqo/HFTTNr78o23t1d002dtSRpl8qqx+MzIU5CgQAaFR366/suQUWgnV
 ZqLYTrbrww1gts0zr8am3fcKakWHDYOFK8ANVTLVPW3hpB9AktahXl2wKr9BAAPUOxeUBfgRofR
 BuYHoq1x1ZsQx+VmtyzcY+7iQVRJDjY9Mgfs7izbMjfx8avSVtc2hGFqNhWFY/SIvPJPSOOatfv
 etc1GTqTJSYBydvbWAFpIFycQk6YXezykcqqKAL7fQ6z4l+kWy3l8mVNEhmCzFR35HQRvWULOuQ
 hmP+dxYJO/7QLH6BWyP0BCMq8NADYZQ3fxMeiIWXvS0XO6mRnb1CpQKvvtGzopZf1X9dnf7KjzZ
 HG44mU8uhvd12r7yEw5uoVTZbzRD8oGFgBjXp+B3/uFDdmOmV+nnWJQRtIYTfYNHywPMTQ0GL/M
 WVnfo0NuWTLYleC2D8fWyOJ4maD9jeAlcCIypj1lr3llsTppvJdMZ9UnqcmaA3boNee8tLZWXcF
 H3tBzMeHwtkLdtxERRpqlsu7OdBpLF6ImUpuzuGqi8GI8VI+fw1o/AE7Lv7oBUrfDsLR1/lm3bY
 TQP8JEjJGyFe8kw9kEM2k2hQB6KdQIywD93F2D2C06S8b+qV1OLQy
X-Received: by 2002:a05:6a00:3017:b0:8bf:d8f5:3c0d with SMTP id
 d2e1a72fcca58-8c87cb46943mr27036153b3a.35.1796027391426; 
 Mon, 30 Nov 2026 00:29:51 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org.
 [2605:bc80:3010:104:21e:67ff:fefd:7034])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8cdfd2d2fc4sm11533712b3a.49.2026.11.30.00.29.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:29:50 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Mon, 30 Nov 2026 08:29:48 +0000
Subject: [PATCH 1/2] hw/dma/xlnx_csu_dma: Use address_space_read() and
 address_space_write()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-xlnx-csu-dma-cleanups-v1-1-6a56557f5428@gmail.com>
References: <20261130-xlnx-csu-dma-cleanups-v1-0-6a56557f5428@gmail.com>
In-Reply-To: <20261130-xlnx-csu-dma-cleanups-v1-0-6a56557f5428@gmail.com>
To: qemu-devel@nongnu.org
Cc: Alistair Francis <alistair@alistair23.me>, 
 "Edgar E. Iglesias" <edgar.iglesias@gmail.com>, 
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::42a;
 envelope-from=aleszlucero@gmail.com; helo=mail-pf1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 30 Nov 2026 08:56:07 -0500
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

Replace address_space_rw() with constant direction arguments with
explicit address_space_read() and address_space_write() calls.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 hw/dma/xlnx_csu_dma.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/hw/dma/xlnx_csu_dma.c b/hw/dma/xlnx_csu_dma.c
index ea703dc..9031323 100644
--- a/hw/dma/xlnx_csu_dma.c
+++ b/hw/dma/xlnx_csu_dma.c
@@ -201,11 +201,11 @@ static uint32_t xlnx_csu_dma_read(XlnxCSUDMA *s, uint8_t *buf, uint32_t len)
         for (i = 0; i < len && (result == MEMTX_OK); i += s->width) {
             uint32_t mlen = MIN(len - i, s->width);
 
-            result = address_space_rw(&s->dma_as, addr, s->attr,
-                                      buf + i, mlen, false);
+            result = address_space_read(&s->dma_as, addr, s->attr,
+                                        buf + i, mlen);
         }
     } else {
-        result = address_space_rw(&s->dma_as, addr, s->attr, buf, len, false);
+        result = address_space_read(&s->dma_as, addr, s->attr, buf, len);
     }
 
     if (result == MEMTX_OK) {
@@ -232,12 +232,12 @@ static uint32_t xlnx_csu_dma_write(XlnxCSUDMA *s, uint8_t *buf, uint32_t len)
         for (i = 0; i < len && (result == MEMTX_OK); i += s->width) {
             uint32_t mlen = MIN(len - i, s->width);
 
-            result = address_space_rw(&s->dma_as, addr, s->attr,
-                                      buf, mlen, true);
+            result = address_space_write(&s->dma_as, addr, s->attr,
+                                         buf, mlen);
             buf += mlen;
         }
     } else {
-        result = address_space_rw(&s->dma_as, addr, s->attr, buf, len, true);
+        result = address_space_write(&s->dma_as, addr, s->attr, buf, len);
     }
 
     if (result != MEMTX_OK) {

-- 
2.53.0


