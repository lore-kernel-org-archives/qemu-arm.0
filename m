Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC50606A322
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SpMLFY8k
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaavF-0000mj-0k; Mon, 07 Dec 2026 10:46:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaux-0000f3-4t
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:19 -0500
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaut-0000FL-S1
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:17 -0500
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c553eed3da8so217135666b.1
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 07:46:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658373; x=1797263173; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=NtquZlqTTeeByfaT2uKvxXI1QxEcpiu7ef28Gqzkecg=;
 b=SpMLFY8kCDV8hEFx3RXnhegx/XtUvWvUBafkNx5O2TxADTBMoIgYe3/U9kSbCyx75y
 teGdfs2Ei3kPj1Nt02xAti0hiruD0FU1pzwOUHwX6kyQdT+Nm8YZIZGwGOdukaGNEJnM
 KDfxv29uEJWOM4I8s4/g2qktuo2u9aSlgnElPgdFOtlAa6ZRVkAOCR2oFqpxilwTLik5
 BEqq1cxn/rAaBuXkLQq04ZuyQhtKxT/xJTkbVymGjurX69S2ukbukK+YLOKD9cNhLb3L
 rGdqQKmMVf0oPBiTfz/8t8XOh66PzVfn7tJw9LfqeCAVGJJXIso4NB5gqs2vJ4LUy7gw
 41IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658373; x=1797263173;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=NtquZlqTTeeByfaT2uKvxXI1QxEcpiu7ef28Gqzkecg=;
 b=qrktZ34q4eh3KgPOu+MJPDui3mE2f9uH3Hc6Rs/neYldH3XeaUuFctEZueXpUuWBN+
 Tvv9Htu1h+hYXDNG6fRDZLSw0ibMQiecgnd87vuw56eu4P60sMowk9810O73jER5VA5S
 FACs+gfWvxc4fu279LYrDhrT1sX+VqHcGJVatFRQ5agGDbmVsXxiz9zOpZykqVl9/H3E
 WnTB6rpFpAJ9+FIRCcykfRTdpr/8FnlV1QY0MJE4oYV2N+3oFKYI0OoXNCvtAA8nKmIk
 fGbIJ5DYiTesp3oYagr2btnANkdYRtvjjStxP3VTnNDFNurYLr7UAbZ5JALJ09Y5qSOv
 sP4w==
X-Forwarded-Encrypted: i=1;
 AL+hErHAawOh/2/73OGzyxSwAkGv3M43/6txjWDSqw0B+Gik8iGAmXdW3xxxOoU4eOo+8ecr1szDrwVrlg==@nongnu.org
X-Gm-Message-State: APuU4Z/BITHGIVWuU7LjJZR3GsN/JFPScu48I3bsI8kkIw2BSXOO3QcL
 rGy0aUDOJR/PW7SaOaONGeBXeWmE6MSkpo8pf6Tj7TpAe9fHViWOfBk61mAvyefKLz8=
X-Gm-Gg: AZFdTZeKPpbqjzimhCOUkob/veCHXjAwMzbKXrRZ12as0Sz98aiSdC1JDZGVsBEwUg6
 U+EtVrgAJ9CyLaNJcW5toKPN/muHetn8+hnkCYHlZV1F+ehoEKxMNAU0damjxJaZn8CNTb0fvdD
 Xpcn5ArgwtcDGpNm+uYsnk5os4rkLJ79GMZNF1lHZDRhfkFmKSDqkcLBkH2ttF20cZ+qx89E57b
 MEEXnHdFnKVbmC7cyjdpjsYktgKnEQtkT7eqhJIF9ieAsaMs8CnGdq3DYt8U8ahyKb0/4u3Wlf/
 F56BuxDP9mASfc3uIx68rBS5r2EaAAB2ny68/CDKIqy6enfzWPTloV4zUYBmWMxIKhOy1ltQEt7
 +qK47jENwSC5k6AD/WIOpQsKmvc3AK90IJsMvMMPvOGKXJZuQY/KPiRS5RiHVpIKG9+IyzMljMy
 VOTV8CnxEiW2JTuS0kMk+vmYVo6z7MTf1n4qqUvlwC95xAHL6WvWJmgU5uaIdCJwrJ9apsq245A
 rWZ29RO04AzDlUYuRbZJNWMJICzfjX6gSfQ++zV2lSrKvtZjESCDqfbYCaudcaO/+2WnQuGDfhO
 rhS423c3g6gExbwusC0ce7bohqNXVTpfrRyiW8NZfOX4Rbls7LhY2IWaK0X42GZPvNDNgQqg/JI
 n2Khe2h2GOM+s99Owm/fi84cp7RGUeMRTYy5fW0ECYRLp
X-Received: by 2002:a17:907:fd17:b0:c46:6a50:40c2 with SMTP id
 a640c23a62f3a-c52624b710amr697452066b.39.1796658372861; 
 Mon, 07 Dec 2026 07:46:12 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.12
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:12 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 03/10] target/arm: translate-a64: implementing
 btype_destination_ok for BTIE
Date: Mon,  7 Dec 2026 16:46:00 +0100
Message-ID: <20261207154607.18329-4-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ej1-x629.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 79e10bec28..851dbb7817 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -10983,6 +10983,34 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
     return true;
 }
 
+/* BTIE variant of btype_destination_ok */
+static bool btype_destination_ok_btie(uint32_t insn, int btype)
+{
+    if ((insn & 0xfffff01fu) == 0xd503201fu) {
+        /* HINT space */
+        switch (extract32(insn, 5, 7)) {
+        case 0b011001: /* PACIASP */
+        case 0b011011: /* PACIBSP */
+        case 0b100010: /* BTI c */
+            return btype == 0b110 || btype == 0b010;
+        case 0b100000: /* BTI r */
+            return btype == 0b100;
+        case 0b100100: /* BTI j */
+            return btype == 0b011 || btype == 0b101 || btype == 0b001;
+        case 0b100110: /* BTI jc */
+            return btype == 0b101 || btype == 0b110 || btype < 0b100;
+        }
+    } else {
+        switch (insn & 0xffe0001fu) {
+        case 0xd4200000u: /* BRK */
+        case 0xd4400000u: /* HLT */
+            /* Give priority to the breakpoint exception.  */
+            return true;
+        }
+    }
+    return false;
+}
+
 /**
  * btype_destination_ok:
  * @insn: The instruction at the branch destination
-- 
2.54.0 (Apple Git-157)


