Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90DC606A322
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M7aXpF+1
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYWK3-00032B-25; Tue, 01 Dec 2026 17:27:39 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJU-0002fN-C0
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:27:06 -0500
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJR-0001tq-GX
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:27:04 -0500
Received: by mail-wr1-x42f.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so7369411f8f.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 14:26:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164018; x=1796768818; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=RDBz3+L7AC4T0k0nIjziwLo2D/DfiXqjHeBGWekm4jk=;
 b=M7aXpF+1pjpsrSNDRtuGRDuFCgybZtb3oHLE3ivu4Q9e3s4bQTBcmmnshM8Z2MDyXx
 EzVZGa/chc5qBLkJBGiNpKNuH7m1iv3hkHsvU7mqYJJSV0GeDRhwjkFeKLrYm22YlGDH
 2l+lFcHIwPRJ3oF0MiGY6nlq8Wk5SdQrZsppjARvoe0+Nsz46DbGYWDHKnE93aFaTPj1
 9d3gbVKA/H5epjVWKdt99GaVYidEFj+0pUvMuz9wvY5QM0ii/vnGYEo6sfIjBbu9lwVK
 LC4sRo2NAHj+zm7s0TfqGMbS317b5vRNmMD4R2M2vJF3anBtol331kpgltG/wPJltVs0
 uTGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164018; x=1796768818;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=RDBz3+L7AC4T0k0nIjziwLo2D/DfiXqjHeBGWekm4jk=;
 b=D5SdFYQ7Z0B2m+O5ovSIV19+AzmwDiy/fT7D1KjtQ9JyM0j2+L8muoeObL4JDT1+Z1
 LrT0uxa0MzXAeaAuUhI3RSgDKrrwBqJJaFoxA6XoaOTkwBQbFNh50e3hQqs2RGNTf/E3
 67qd7tNzQFo/z1UN3KLvpSaYY4U/vHtR29p/A1cwVHlYrlb58+OwURTjSpaWDckgsYIz
 qNHWU5gKAALalNxIrEjEn84aCs+o7Gz94voeM8Fpu9M9mxj7Ck/E6QGVar/Mg1f4KY3O
 rmeyU+bg6Avr8NxK0SFAiMEwKvziz3d8mVNU8jbnD/7JneIfPbCULyiJPl7FpPBps6Q3
 hz1A==
X-Forwarded-Encrypted: i=1;
 AL+hErEvtjJMdbEwRvDl4ErgYt91atn2rCXBYfI/VP6dWZP32aXz9B8N14/90GNAeVCRjZrxX3jgApAnLQ==@nongnu.org
X-Gm-Message-State: APuU4Z9L7p8vP3XFmOcwNmOaSdiL1JeQ2BmrI33RHMbGSttjqtPUc6co
 eRm0gIZc6nRKb+jGpJRwzJDcQWLIwXzvZxwGud1+pWLaxcGzGy+nGqw1PAPFPU6xrg8=
X-Gm-Gg: AZFdTZemWrQx2pmiEk8W82tPSiRZA4ZfTbHr+jEAOUraUMQQYwa4Jg87GR4wvHU9eZi
 h1KA1MI7G8+aY8GYrDHnIw1+0pIT65kImaJQzuOMeVSKKID9cH71FXs6VHJXmr4Wpoj4W461ydN
 PCruuerkk/usMDf3oQCtNnx6CnM4DmMQ8SyjJPlf06k3IUSvJm/fIUe3JhzKiLz/x5hOyfTMbf0
 a3B0CGvrARfGds/WvtZdbuP2F8FB1haErs5SSytVGssUS5naT00jmxKobOFSMIyxX6tJ7Hkeeha
 xx3YTDHxt1PTyt3qT6P8aiVS9ZiUGPAuCZ35rAaCTpK/sgHbHlMmxRr4Hc+ywNNwONgfzeDBLzn
 p/6rVvTdPrepXECJv6BxRct5a/r/jPIg9urhJNOjutWaod1fUxmARq+BhjrobIcWya5kjqW7RXk
 WfTw7Ok4vLSWZMVE1YgxJCYzIjgvgeXaLzohLDHolUCb/ZazNnGfGJOOktf+QZIIy8l1S/6rkV8
 78peneTikcyj/gozpozoHyWe3SLliqsLTOWQ6NidFShflv1zP1wzE9JeKUhAzJLIOQ2uNeR0R5L
 NExWI4Zs6dB1uNmCdtCrXjB8JTB/4S4+34P+iAc2vtZIOPUd/4G9fFzcFcYt6P//sbRzY3zx85U
 hwHPOmqdjRdQsufGsF5di2lAjNFDrFK7LnQiiP2pN3anR
X-Received: by 2002:a05:6000:4310:b0:4a7:b365:19df with SMTP id
 ffacd0b85a97d-4abb5eabd28mr73583043f8f.35.1796164018228; 
 Tue, 01 Dec 2026 14:26:58 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.55
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:57 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 09/11] target/arm: translate-a64: set BTYPE for an always
 taken B.cond
Date: Tue,  1 Dec 2026 23:25:41 +0100
Message-ID: <20261201222543.49402-10-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42f;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x42f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index bcc32dbe0e..c1959d055b 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -1936,6 +1936,7 @@ static bool trans_B_cond(DisasContext *s, arg_B_cond *a)
         return gen_cbranch(s, &c, a->imm);
     }
     /* 0xe and 0xf are both "always" conditions */
+    set_btype_for_cond_taken(s, a->imm);
     return gen_direct_branch(s, a->imm);
 }
 
-- 
2.54.0 (Apple Git-157)


