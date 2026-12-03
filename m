Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6074A606A33C
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XX6Xzoim
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4jw-0004ZO-O5; Thu, 03 Dec 2026 06:12:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iy-0003ep-TA
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:42 -0500
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4iw-00086M-NO
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:11:40 -0500
Received: by mail-wm1-x32a.google.com with SMTP id
 5b1f17b1804b1-4bb69f5b161so93061965e9.0
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296297; x=1796901097; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=teCzdnr91U//PYnWhwEkLqbFeMGq73qk1u6j8NDlcw0=;
 b=XX6XzoimDoIXWSHC62CxSptZeSyFBW6vHjqwZ314N8ar7EWdpawb1ISVIcXmU/yEZg
 K1vHPRBoNTkzhnv1AnIXVfX215GrLe6vAzzMM0G+bLulUqUq8veJKvHHDr31qyp4FZOo
 86DFfzLn4+7JszGHrjnt9tW0vrWeX3FwTziXtQlMQSNRPetxa3dBR90DqNIuAvviinE9
 jBvF08fPZqQsB8I9SVfOzs8jwv1H+kQYqibphPm+T4sBZ5wvFAH9x7EwT05py8NSuhKe
 Ayct5tTR6IPngjKPD4na8u69+kB2lIs0CzM0zvAK3okbB9YF797jss0AY5dQUtXiEYRz
 PC3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296297; x=1796901097;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=teCzdnr91U//PYnWhwEkLqbFeMGq73qk1u6j8NDlcw0=;
 b=R0y9y/tFWWIFst/lDxlp5CWggcbqcyquZCdDKRabPC1rEc/MREw9S8WFpTUfiEE4nl
 l3bdEnhxAZtIvh9ga2ZT0jNKGE44dteTbS4o9K9Pu6+hili63vtKD5Kw2UfRIvGN9wkL
 6nY6i+KdY82Aw9D8XzBSMJ7a+8EsNdj5o+f8LplFjPfJocB5PWosIdVEprjwfPMQY7AJ
 9F8iBNsi3AfLZkB5uvgcjEWoM/71sz3nhftGrGD/Tdl6IAzOLUGQfXalZjdRC06RVWbE
 g6j+4GlMMj/SEqem447ceP+X8jFQGjIfIMoPyZMmwU5aNMT9j0M7h7rDi04EPTy8qANr
 gzQg==
X-Gm-Message-State: APuU4Z/F9H7/BuDYa3+kQ2VAxzmVzt/5SqphIGXFD/ee7xlFLPzQkREY
 kzwVyCt3uqaChTuQwcDUhonAz/PO+/7lyonfkIrBnD60sjmcqo7aLj6CELEH/DgknC7W+jh5Vag
 sVCW8
X-Gm-Gg: AZFdTZfQGtLcjgzX3s7BLt4cC9uWC58I2gZV/qSbOddm3oywyk7Afu8a+1wboApHxgq
 CDUtV48AAp4T2ttG/tuAp8he8WBs9R2QysiK0odGdWkM0JoMjn+mM76SpqTg0/vLRfGxVJa3/1D
 tyv9aVI8hSHBlayLSExKl82Tuh0jBJob3oUtaFhZy6OsQNE6i1kPQ9qKCVHZBL71x8mvDQuzdDx
 /OyZrQ+r6g3RLkgYxvDPRDfTut5J8LdKoYqRfuz05Vo4dkxokfdnH4qzFZuQ+NNQ+xGnoIL55Rv
 9x8QdjHJGDh/krOxRpYD/KMptLAKAjBxcuF08t9OOHAJKmKp004DX7OsjqhAwQzTmF6uokleiGL
 k+mAU0OiM9oiM+6zeCUiGHQk3uppVhweGzcbNhl4cZPAq0sd9fVMoYZGB3UFy0/RwNWrFqXLm3B
 p93QioTVtylWOuDMurdd7E5Zu0BQD9D4Lz3k2AKBPXnw4YjSBzM/rEsXM6Z+A3GU95RgarRfTuR
 wa4awFklFHCJsNAHu0uqx6pNSwTq6W8pGok5ff2FueoTJ+L/jafNcTSLucdicRvXtQeHWfwc9cF
 dRiqGyjsAlvsLyMPQ0oyc+akslE0Sr6j5TWwaJ1sL2RBqlHlCaw7lVF4z2r9k+xJpne5UgLD65+
 XyqaQLNUD2gfS7mnLR/g8s2/gZ9wkdlAn61u9kSNyA52egjOHBopqUqo=
X-Received: by 2002:a05:600c:1548:b0:4a1:e00b:a10b with SMTP id
 5b1f17b1804b1-4bb88800020mr910938225e9.7.1796296297212; 
 Thu, 03 Dec 2026 03:11:37 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.11.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:11:36 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 17/77] target/arm: GICv5 cpuif: Implement
 ICV_PPI_ENABLER<n>_EL1
Date: Thu,  3 Dec 2026 11:10:18 +0000
Message-ID: <20261203111118.1380524-18-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32a;
 envelope-from=peter.maydell@linaro.org; helo=mail-wm1-x32a.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Implement the redirection of ICC_PPI_ENABLER<n>_EL1 to
ICV_PPI_ENABLER<n>_EL1; the data for this is stored in
ICH_PPI_ENABLER<n>_EL2.

For the ICV access we need to honour the "make this RAZ/WI"
config bits in ICH_PPI_HVIR<n>_EL2.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index 6e7625b0537..8de0aeb87be 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -463,11 +463,28 @@ static void gic_ppi_spend_write(CPUARMState *env, const ARMCPRegInfo *ri,
     gic_recalc_ppi_hppi(env);
 }
 
+static uint64_t gic_ppi_enable_read(CPUARMState *env, const ARMCPRegInfo *ri)
+{
+    if (gicv5_icv_access(env)) {
+        uint64_t r = env->gicv5_cpuif.ich_ppi_enable[ri->opc2 & 1];
+
+        r &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        return r;
+    } else {
+        return raw_read(env, ri);
+    }
+}
+
 static void gic_ppi_enable_write(CPUARMState *env, const ARMCPRegInfo *ri,
                                  uint64_t value)
 {
-    raw_write(env, ri, value);
-    gic_recalc_ppi_hppi(env);
+    if (gicv5_icv_access(env)) {
+        value &= ~env->gicv5_cpuif.ich_ppi_hvi[ri->opc2 & 1];
+        env->gicv5_cpuif.ich_ppi_enable[ri->opc2 & 1] = value;
+    } else {
+        raw_write(env, ri, value);
+        gic_recalc_ppi_hppi(env);
+    }
 }
 
 static void gic_ppi_priority_write(CPUARMState *env, const ARMCPRegInfo *ri,
@@ -998,6 +1015,7 @@ static const ARMCPRegInfo gicv5_cpuif_reginfo[] = {
         .access = PL1_RW, .type = ARM_CP_IO | ARM_CP_NO_RAW,
         .fgt = FGT_ICC_PPI_ENABLERN_EL1,
         .fieldoffset = offsetof(CPUARMState, gicv5_cpuif.ppi_enable[0]),
+        .readfn = gic_ppi_enable_read,
         .writefn = gic_ppi_enable_write,
     },
     {   .name = "ICC_PPI_ENABLER1_EL1", .state = ARM_CP_STATE_AA64,
-- 
2.43.0


