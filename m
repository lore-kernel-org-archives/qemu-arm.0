Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A55E8606AC31
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 12:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VWHSbNu/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ4lu-0002OB-VF; Thu, 03 Dec 2026 06:14:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4je-00045p-Gf
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:27 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xZ4jU-00010c-8b
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:12:21 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-48e47347279so8750287f8f.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:12:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796296321; x=1796901121; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=et4NcfszmffEpAopOLWTAf5T64t39cDi2IukMBIcaSo=;
 b=VWHSbNu/SYUJzFXCXDhOKZy3AB/o86H42Xv5verKx/AdySESTP12YXXqpNzae5Lbps
 nAaq4cBLarZyCrIXGJuPw3SmOySd7NrI0otYAoyspzUeTmCw3i9sQ611xJyDiJ3dOiZI
 OdA0hImRjzinoLOEBwd6y5WlAzVGxR5Ed8wNTBC+2hTwsfF+UYXiWV2+9HTIEwVo2gti
 V+6+uwhiRxOxcz2Ek/asUP8yeuczoEZVfijDD/qtTclg8o0T4EwhA93Tel3Rp1Djd4aQ
 tUYDd/jTNwpLCSJbwpD/fmcIHXsu3kdtELkhKSHa5TwlQqXwo3Yk7Rc3ljzqv+Ae5COD
 tQoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796296321; x=1796901121;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=et4NcfszmffEpAopOLWTAf5T64t39cDi2IukMBIcaSo=;
 b=pttApv7wKdIMgqhD4XXGA36EbmLISFPyvQ7rISZ1l9AJ4RDF1leNp9JPXXzkvtxeI5
 kt2H/9kakd5T6qYA+o+WjxXOqy2BsDmw1Yq3wR+M0NIts1bnBVYYk0Z38pYuHBhhmbQg
 izYe4qQ3qvKqGxqWEkX3Npx6NErj/u+KJgwfoyb/e5W/x3C9yhgb4HGQYaSr6+RFru3P
 S8wT1e5uHIVOq3IpJI41Jbl3p3Wcn8eUhE9Qll23YA0ksdAmjkmXXLTe8YFQutVgSAev
 oyJZHVQMJxpFPCw74BOuX/yIOvckZUOA7ORYjTJ7wEy6qLWwl7omovUd4Gvf7tXaml7d
 RMYg==
X-Gm-Message-State: APuU4Z8RAFvQ8j8L66QcthegtNuw0RdAAC+GVYfMD2ivs29simB0z6R8
 u7fJY7RWMQsdnF7P5ypA4ingX2e79L7ivX4zvt2P1IZROdG+U4eQM/NCUKk5BHKlTQ17GJtutnD
 2hxi0
X-Gm-Gg: AZFdTZfrarpEm9bzYFdTnFJhih94EoqvUCLTgoNufoTm6IAuvA556F+RO/vVKWBg00p
 iI57hF0RlmZDr1GwotcMvQPsmSU5m0tP3T/EW2nAVIXMfwo3TSX27awhkyBHfXKTRYjvCqi3zcB
 ThBOyfhJJAQpjGKMQ6XFrxAuYpG3Lr8fhh4QfzQfP+IrUCnDDflonMhmEf0M4QVAIfiGvF7Iuj7
 soRs0yAdSfFrZamE+is+XQZwUWeZLefvd9kbXnKq7uJj4hc2vGBP2ivP69bS598MlQCfdQmRb74
 oWsTF8XC7cOrd50z1PhBlg/rnWUtZ+3MsdqMA7Ztjbb8sj4auCpQGm7j4ldfeCf0olYTsw7agVn
 26DgYanKAX+zdqcdFtEckjQ7pcNWEVAxNR1g90WlbkonWlo6/ZfjbjWKEfwaSLmI03G1S8A6623
 8ejYmpFQbYqSUVXIK6ZJ4V2eezxgLUmHp3uh12+fpmKZCScA7BlnEdGXk8/w20aI+dk+AoaSJUd
 +Ow500MbE+LPFYfcckXykt4jCcRrlhieoq3vLzTSTKXFcC9wni4ZgXyjqr2UXhY3EJ3pm136lQ8
 BUBvQMGdA1GCRbDCKMwRYICHmC57YWguGxA55OsPTJjGOZvX6a+F8aQ4aElC3uAhXDLh50XMzqK
 5BHpKLeFh+/j9h9jIQWJxx7Xq519VVWJvIE5i/yM4YSwIJ5iZgHiS9RY=
X-Received: by 2002:a05:6000:178d:b0:4bf:2f91:dc71 with SMTP id
 ffacd0b85a97d-4bf2f91de3bmr48678730f8f.42.1796296321053; 
 Thu, 03 Dec 2026 03:12:01 -0800 (PST)
Received: from lanath.. (wildly.archaic.org.uk. [81.2.115.145])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab69bf630esm85714755f8f.16.2026.12.03.03.12.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 03:12:00 -0800 (PST)
From: Peter Maydell <peter.maydell@linaro.org>
To: qemu-arm@nongnu.org,
	qemu-devel@nongnu.org
Cc: =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: [PATCH v2 39/77] target/arm: GICv5 cpuif: Update VFIQ/VIRQ when
 direct-injected PPIs change
Date: Thu,  3 Dec 2026 11:10:40 +0000
Message-ID: <20261203111118.1380524-40-peter.maydell@linaro.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203111118.1380524-1-peter.maydell@linaro.org>
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=peter.maydell@linaro.org; helo=mail-wr1-x431.google.com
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

When a physical PPI changes its pending state we usually don't need
to update the virtual PPI state.  However, if the PPI is
direct-injected to the VM then we do need to do that update.  Make
this check and call gic_recalc_virt_ppi_hppi() where we update
physical PPI pending state.

Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
---
 target/arm/tcg/gicv5-cpuif.c | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/target/arm/tcg/gicv5-cpuif.c b/target/arm/tcg/gicv5-cpuif.c
index dd40a0c23b6..ec4ee9825e8 100644
--- a/target/arm/tcg/gicv5-cpuif.c
+++ b/target/arm/tcg/gicv5-cpuif.c
@@ -606,6 +606,28 @@ void gicv5_forward_interrupt(ARMCPU *cpu, GICv5Domain domain, bool virtual)
     }
 }
 
+static void gic_recalc_virt_ppi_hppi_for_dvi(CPUARMState *env, int reg,
+                                             uint64_t mask)
+{
+    /*
+     * Called after the physical PPI pending state has changed for the
+     * PPIs indicated by the mask and reg arguments.  If any of these
+     * PPIs are direct-injected, we need to recalculate the virtual
+     * HPPI.
+     *
+     * It is possible that even if the DVI bit is set we might not
+     * actually be direct-injecting the PPI (e.g. if HVI is set, or if
+     * timer-PPI redirection means we're ignoring this DVI bit), but
+     * if so the recalculation will just do nothing. These cases are
+     * "the guest did something valid but odd" in that it set a DVI
+     * bit it knew wasn't going to have any effect, so not worth
+     * trying to catch early.
+     */
+    if (env->gicv5_cpuif.ich_ppi_dvi[reg] & mask) {
+        gic_recalc_virt_ppi_hppi(env);
+    }
+}
+
 void gicv5_update_ppi_state(CPUARMState *env, int ppi, bool level)
 {
     /*
@@ -631,6 +653,7 @@ void gicv5_update_ppi_state(CPUARMState *env, int ppi, bool level)
         env->gicv5_cpuif.ppi_pend[0] =
             deposit64(env->gicv5_cpuif.ppi_pend[0], ppi, 1, level);
         gic_recalc_ppi_hppi(env);
+        gic_recalc_virt_ppi_hppi_for_dvi(env, 0, 1ULL << ppi);
     }
 }
 
@@ -899,6 +922,7 @@ static void gic_ppi_cpend_write(CPUARMState *env, const ARMCPRegInfo *ri,
         uint64_t old = raw_read(env, ri);
         raw_write(env, ri, old & ~value);
         gic_recalc_ppi_hppi(env);
+        gic_recalc_virt_ppi_hppi_for_dvi(env, reg, value);
     }
 }
 
@@ -929,6 +953,7 @@ static void gic_ppi_spend_write(CPUARMState *env, const ARMCPRegInfo *ri,
         uint64_t old = raw_read(env, ri);
         raw_write(env, ri, old | value);
         gic_recalc_ppi_hppi(env);
+        gic_recalc_virt_ppi_hppi_for_dvi(env, reg, value);
     }
 }
 
@@ -1433,6 +1458,7 @@ static uint64_t gicr_cdia_read(CPUARMState *env, const ARMCPRegInfo *ri)
             if (hm_edge) {
                 /* handling mode is Edge: clear pending */
                 env->gicv5_cpuif.ppi_pend[ppireg] &= ~ppibit;
+                gic_recalc_virt_ppi_hppi_for_dvi(env, ppireg, ppibit);
             }
             gic_recalc_ppi_hppi(env);
         }
-- 
2.43.0


