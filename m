Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C056606A31D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 15:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KRFGVVUD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaavJ-0000ny-Md; Mon, 07 Dec 2026 10:46:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauz-0000gY-AR
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:21 -0500
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xaauw-0000Xb-Tk
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:46:20 -0500
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c516a574bffso551491166b.3
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 07:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796658377; x=1797263177; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SMY+S4rGSOGyXY8j+lsLJTMgN/dW0XYZ/LwrBEsRi/g=;
 b=KRFGVVUDyVSyAlMRbG25p7ijZlBCuS4RSGG4Esmjl59p2mIo16+sX3KJZiS2tG6UN9
 KlNLZYVOLmgm1IfxuW6RSSNbPzzC9pXydmEk00BB60W2LqA8R5IZ2XH93AcEU6+OgzNG
 jn6xNXeAJCwMPPSCytPrQba8GTcdj5vQPONkuyfTwjqu2A0fn+Wy3gYaXkauFRuMji8D
 0EcY4+ddyJbIt3h6ly9EhenpRbLsPhsVkIudSl+0jAmnu2RicEObEsQa8YAAB1tWFkAA
 d0fMsDFIvYhxIGYUOzSh2h5L9LbcRCXkNxFxHUK1d3y5Zcs5smgLrl2O0xXVCCFGbuGb
 rCuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796658377; x=1797263177;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=SMY+S4rGSOGyXY8j+lsLJTMgN/dW0XYZ/LwrBEsRi/g=;
 b=2CgossMxPXf+IrwG5PZRYFYxlCK4H3Ki79tpyMg0aaXVTPGuxx9f+kUV08ynuAHQIs
 YSbhPF3bVB4Qh5byl3CFjikT8Yy/LoWqWFrHTp2KgJNGp3spgdSKmABwQsEyTGsL3447
 E/6aLHxTKXNz/VvzP01QirLuMVvj2mihu3TVJEmxGK1Ps2uIWyVoaK4b/tTEMRS/3vLI
 6ibpmQlwijrVJ7Jutb6es2tbR7waB03fBX5schEs4ZXy3Vb/ftOBk8dWE8PicdyM8rqW
 lmGzszJlt67pYwNVwkDVITwGyaknnlSkSNgFZ+7En3ebK1WSX4v761yKJL+wgLYfxUCX
 E06g==
X-Forwarded-Encrypted: i=1;
 AL+hErHmxw6Z/FbKofdia4k6R0+uOCb5kuIvr9q8XHO1WAWHE2ZCxz2xXo8/6ag7OatvZqd/BvkxFB/UWQ==@nongnu.org
X-Gm-Message-State: APuU4Z/mswlbxCYkT4VnCX14OHVAyOpSGpUPnzu2mufop/1o1SeKUEnG
 L6gQflSdcw1rxV5BHoPTTBmnwORGgBkK+cdq1buXRYZ66AG2c8MnDT/TedIuFgbWeNmrQBJLrhP
 KZCdFOKg=
X-Gm-Gg: AZFdTZcvdjOV2zJe6XsZlVW//ztHoutv0ScYLfVbUlIyeM0lfPOfb7cc0Klh/Eo6Rki
 s/ehJ0hNdViPrG0vS9DxT+4MxrwkgBWttQpgW0FwTLdhVoMnSLSksPM7w91BuamC6Uqw0t52Vpn
 g+uPLqiqVVYeP8Q4B5ZyxPUgCeLn1T5nCMWyIuUQFNQJEUdRhd9bkV2Osr7IDBTC/o1tA2dqsCK
 R4WVo01hx/S58Seay48VJ+Tu4IrEdVIHUQguk+8iLrfaSP/4XRCclKdGAMn3q5B+rHGNaNE1nLP
 u0ka5iKES/at09Sm4Oj1jLW923oWOJTYqjTKkAxABjstghtu/8+wiLxlR+tu00kM5hAbTfAqYuQ
 j9OoIWWhS/22ev+SgeDjqeIieJCpJg1QfnZQ+9pjlGFg++aAP+JfKPeI8a3rhzYKhCI30vh0PNb
 1V/FsFBNaCYob3FBC5HUKSylnUQf8rhRvX5fg9mu0UXmhPNQBDx93ZMmAPLx2mCAPkBh5igMNc2
 D6ThquNr/+QL3dsbW5VyBZX4YCDLrT4R/+lCAIO+O1fytDXeaRIUyb/ATRw+5pVqgKtTDbLNTvV
 qa/ilVB4SgbfDgMGx+skavT+nkmtlgbnVySx+DTSJ5DonKucuoeJuvlYy2UiFxoUkT9NhN+62Pw
 MrbVs2JmjFHyj5rPXWIf2f2sgbIzQyq3nU0y3BIAscVkX
X-Received: by 2002:a17:907:8e08:b0:c55:5db6:a65d with SMTP id
 a640c23a62f3a-c555db6a796mr246950866b.41.1796658377019; 
 Mon, 07 Dec 2026 07:46:17 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c5573342b0dsm2352066b.47.2026.12.07.07.46.16
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Mon, 07 Dec 2026 07:46:16 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v3 08/10] target/arm: translate-a64: set BTYPE for an always
 taken B.cond
Date: Mon,  7 Dec 2026 16:46:05 +0100
Message-ID: <20261207154607.18329-9-mohamed.mediouni@linaro.org>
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
 target/arm/tcg/translate-a64.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index bed377a6c5..624b12c786 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1942,6 +1942,7 @@ static bool trans_B_cond(DisasContext *s, arg_B_cond *a)
         return gen_cbranch(s, &c, a->imm);
     }
     /* 0xe and 0xf are both "always" conditions */
+    set_btype_for_cond_taken(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
-- 
2.54.0 (Apple Git-157)


