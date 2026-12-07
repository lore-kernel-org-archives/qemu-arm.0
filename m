Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4549A606A338
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hlg5DQSf
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaav0-0000hc-Nm; Mon, 07 Dec 2026 10:46:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaaux-0000f7-Jn
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:20 -0500
Received: from mail-ed1-x52e.google.com ([2a00:1450:4864:20::52e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauu-0000Na-LG
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:18 -0500
Received: by mail-ed1-x52e.google.com with SMTP id
 4fb4d7f45d1cf-6b87a1a2babso7286989a12.0
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 07:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658374; x=1797263174; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dA9BzgmVtI7bWAUyx7mpARhY57JZi4ERbrr2SBGDNk4=;
 b=hlg5DQSfuyRN8XaZG/6VDkN81rvkcA/Ts3RjzHwPqDENoTwD5OzFIimck61lDLAF9K
 tnTAsFkJZOHbGLJrmObiRJQpS9YRNDBsV5Yewu3nXaB6bsUrJHBeMOBLNUMz79DnD9Jk
 ui4t9GySRH/iWDay92aVpBkWICALhYql/pyxNs5HS1Xv20ehUpKlthDMbJel543K/p4A
 R086G66OtY5dkp9hwTSAepXTxIgCASJ+eQb2UYYTBM8sNOtElR7efniyWx1JPp3IdZ18
 XGzWiYYaYGToQMbIRYZrWyY6oc8BlsK6y1Qtmm3EOFf7+hpI3uxWSX0R1k+Oo9VqaZru
 UuOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658374; x=1797263174;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dA9BzgmVtI7bWAUyx7mpARhY57JZi4ERbrr2SBGDNk4=;
 b=ScOPYR0bu28zJucB7ZCDWxMsB5dHB9qmo6TNhTxCD6ZW+vdwVf3JRZ2MtfZLoHXrMX
 27bxL4dMuenrq6owMtFmKvIo2XrZYlv7KoPPaUxK8uXz+T1EwhGnPs6X54X6tSw5oyW7
 YiCi/qblPrX5Zc+JVVRHWDw+7S012Lq519HmiycHBBnJHmu/GIrzIYAhd3dn47hx7Vrt
 aaKMoFpbVeqNS+Vz8xX1aBPRjwCLobbbY2e65VdghM3elcDne/bjB7vxoner6Sw0ddyP
 gECvgDZHZSJwPHRCv3kwNdfR/HsYDwE1SxKjBB+ZARdEUCDnFT7FLFT667edByZaBGJd
 c1Lg==
X-Forwarded-Encrypted: i=1;
 AL+hErFkgpmdDdN555KJcd+OrBPHLl6hF2IhR+DbsYiemZTbigFTGdnAGZ/VCHm5gm+xbnjW0sfmKz1wjA==@nongnu.org
X-Gm-Message-State: APuU4Z8bWCF1B+JCsF5drZBNYJk6zaMMGTHZB9UlaI4u6QIsOqR9XBd2
 MBwyodot3m9uD3JPwiROxxrLfGOv0yWaIhz10qnL5bv6rDunV0ZR/udRsHrc8HPJMvIytR6gIe/
 bPKVJgIk=
X-Gm-Gg: AZFdTZee7GZobk5nTAYb5/kfAhTmCtLxuh03iIsVlTKlV+aeEZj7ZZM9W3b1QElyAqf
 RMz+J7tb0fqJ5DRDUK8ypalQ0M0viEMo/PlbNmZRjW/yWnmaG89X/iyOWgyU8YH8b9uTqEdKSl2
 W1WY/rb3dGb8tPOebENw4n3SlZA8lvkR53Gr49hRLINAEZjl4O8TXdQ+b0GTzBoV5hO84+Oy1xU
 az826QttElMey64wqxdTeFZCa7G1lcR6iuG3qaX0J+sLb/7sbIx/SllqaOI4ikr7AJk0yg5nbcU
 csnOKDFfd+RwbAoYND6HHMQBWcs9tyyAf6ZvZ0xys5G2pbFL+Ini4basKVBqjo1Nxa5tjnwO9LA
 eX9BROpN3IHB6ieq1DP/9Lx2MZNAFggmwRFW8DvLho9wPxs7v4jlaXEgEC0wbdUv6nWTXW2tqae
 EGMynbI7SxvG0eDv+t7hgqhjo4AEXXqg37PrJaD93CImeBG9D36C3xjBNkoVegYuhO19vibJATe
 Ij33TKSzOiLe3IfjvKDxvSP8SPYFOAgmwaLy3+gsMHtBM81nkeWWoCF0wrxU3OVYy7iR5y1lk06
 bDy4xuxgxRzmDr55g59N2MzJZ0sXRdqy6WZqbvD3M4IaAeNacgDNgf6OCwYCDWPxRZjxaL3G6oW
 pIfZ2T21QDozshA9DtePCrWkTdZrEStEhTXtMQMkisRXi
X-Received: by 2002:a17:907:5ca:b0:c42:bc58:f21 with SMTP id
 a640c23a62f3a-c52622437ecmr726199166b.15.1796658374545; 
 Mon, 07 Dec 2026 07:46:14 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.13
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:14 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 05/10] target/arm: translate-a64: set btype on returns
Date: Mon,  7 Dec 2026 16:46:02 +0100
Message-ID: <20261207154607.18329-6-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52e;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x52e.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FEAT_BTIE introduces 0b100 as the btype on a return.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index 4c222e4128..ac1066ea00 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1943,6 +1943,13 @@ static void set_btype_for_blr(DisasContext *s)
     }
 }
 
+static void set_btype_for_ret(DisasContext *s)
+{
+    if (dc_isar_feature(aa64_btie, s)) {
+        set_btype(s, 4);
+    }
+}
+
 static bool trans_BR(DisasContext *s, arg_r *a)
 {
     set_btype_for_br(s, a->rn);
@@ -1969,6 +1976,7 @@ static bool trans_RET(DisasContext *s, arg_r *a)
 {
     TCGv_i64 target = cpu_reg(s, a->rn);
 
+    set_btype_for_ret(s);
     if (s->gcs_en) {
         gen_load_check_gcs_record(s, target, GCS_IT_RET_nPauth, a->rn);
     } else {
@@ -2042,6 +2050,7 @@ static bool trans_RETA(DisasContext *s, arg_reta *a)
         return false;
     }
 
+    set_btype_for_ret(s);
     dst = auth_branch_target(s, cpu_reg(s, 30), cpu_X[31], !a->m);
     if (s->gcs_en) {
         GCSInstructionType it = a->m ? GCS_IT_RET_PauthB : GCS_IT_RET_PauthA;
-- 
2.54.0 (Apple Git-157)


