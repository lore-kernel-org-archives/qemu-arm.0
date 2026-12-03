Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14AAB606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 17:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sk/Gr0Xj
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZAs6-0005o1-3m; Thu, 03 Dec 2026 12:45:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZAs3-0005lo-Tz
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 12:45:27 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xZAs2-0003yh-8R
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 12:45:27 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-385d8a00598so25162725eec.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 09:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796319925; x=1796924725; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=Dufpqp+Ty89KZFl9BQpBbtiBJEPnpCh/SqwiRlnvwmI=;
 b=Sk/Gr0Xjc1u/RuSOWsnxRBxdLoWoYNb2l1DsN8wASZkwwziNeLi92BAAyNUNvApBRA
 oTdiyfXbqn/UTD/ZZ1vPVe/s8XWGC15HsMPYcr6Ae9JNleXE0VyaBgUXkRvPoQCjpktq
 LhJOWkwduC65Xk+McuuhjU870pdKQjSYQCqOhcAGPKCI8She0nJHM/pPgNZD0TfCZVDj
 cWgoGfGe7wkZ233qiyZAgBahEXdJuxZOn65fxij3vetLt/vrei+pzKJz0wwgcp1U+5cV
 HD0TFuwBMM/ngm5ULSnX6JPSDHgkpncvPlYAq6fNGzxmmH/OWozdXA8T2+2NEJ3P1rOW
 hVyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796319925; x=1796924725;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Dufpqp+Ty89KZFl9BQpBbtiBJEPnpCh/SqwiRlnvwmI=;
 b=fSYSIMunFmWr61VUjdR4xVk7975iJGKy17S19q7JdBaPBA0J5G65GnCTgDlTM6R4UU
 hYL127UGHKUQZByqW8O4gX34HfK5/s2B1BwNKqmpkp6KP0JLurh1OG2OUfr9B1neuEsz
 5k9GD4Wma4LztlkbIva0AFQUn6F3NeO+qRsfxaALvxUw0DOeX9yz+Wuw+BE7cH0SCZwT
 lm0IZvCNVwCI6jb2GlNWxnVtv6orQQJPZTkMaWoKj7CiZHiT3L7X7ZiOcbyE2L5CBIDa
 xNWrndJRiCegSRXe/f/M7EmmFjMAaSpJ3ZbbPhfx5jmUSUkGgBBGaQse6Tek4T10wPvo
 wWdw==
X-Gm-Message-State: APuU4Z830WIS0P5fyw+wozN9/fyhWvC0Bfrcpmh1TK5ZN6TG5CPMZiXL
 ceIuPYg8ooivF9cldyZpvMmbktC2nkszk1BaLFzmuzBym85YI15CwBIx
X-Gm-Gg: AZFdTZfYP0ZVZJWsg5xuAEgwCPWhapjs2jt3H5TBjzZr0mD4G5uw2slzrejnksax+7K
 Y+C3BKB/J/IM5P6swlzOx2euns+yE97fimm9xIdGDKN8Hlq5BRqwRAtN5MuVlniEeVMquEdYhmc
 Ossigl9IWXRi3znOgWNWOlbeJj7KUiAfQ4eGdWMS1hlU4Fihn67LMfh8wO0ur3DjrHMr24SBQet
 kQx7lgl5TzDfRnNWEceJR2RbugCI7kZQsQrv650x7Vv0DZ7YrHAOCXSeqLbBZNoZENVHxDMtKpJ
 DWy5OmV6ZaH3xt/DJNyAQ//nRqIsDXvqZHtoOUdRwKiVM4DsY1iRI7kYPeE41pyl18/x+HNRDOE
 Mnv0VdA8LFyuPFsX6Q6JqUW0JWqeSoRWQAK6e/yxsed28gt3tzUx0eE+v/dDrF91E5/BuR0uvHz
 bJrenXZFtIKE0iJr262Rf5/S2OnaF2lj2obVtZ5exjCAmFmw7piQr4Wy/v9HudPq+J/kpMagGj2
 PHiLfrPjdpG59hogRZGjqZfwAsthi/EFsf982wGFlToGVbTwi8GleYej2kU3VfC9eSwcFGR94QE
 v47wVh1jWIHW3Iic0XSm2coac12wr/LZBuDGtT1/dViL0YlaQmdRiu4x+EW9/A2ETNc6qItHG/b
 8Eao=
X-Received: by 2002:a05:7300:51f6:b0:384:7b4c:8564 with SMTP id
 5a478bee46e88-3857131a749mr48085646eec.41.1796319924576; 
 Thu, 03 Dec 2026 09:45:24 -0800 (PST)
Received: from canxin-Standard-PC-i440FX-PIIX-1996.lan ([45.59.186.47])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386c7c62a91sm93764297eec.17.2026.12.03.09.45.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 09:45:24 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Xudong Zhang <boxzxd@gmail.com>
Subject: [PATCH] hw/intc/arm_gic: Filter GICD_SGIR targets by security
 attributes and group
Date: Fri,  4 Dec 2026 01:45:19 +0800
Message-ID: <20261203174519.177013-1-boxzxd@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=boxzxd@gmail.com; helo=mail-dy1-x1332.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enforce GICv2 `GICD_SGIR` security and interrupt-group filtering per Arm IHI
0048B.b §4.3.15 Tables 4-21 and 4-22 when `s->security_extn` is enabled.

Reproducer: https://gist.github.com/canxin121/14b3145235683801f21323d69b1b24a9
Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5100
Signed-off-by: Xudong Zhang <boxzxd@gmail.com>
---
 hw/intc/arm_gic.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/hw/intc/arm_gic.c b/hw/intc/arm_gic.c
index 0236f45c3d..9d7b22421e 100644
--- a/hw/intc/arm_gic.c
+++ b/hw/intc/arm_gic.c
@@ -1522,6 +1522,21 @@ static void gic_dist_writel(void *opaque, hwaddr offset,
             mask = ALL_CPU_MASK;
             break;
         }
+        if (s->security_extn) {
+            bool nsatt = (value & (1 << 15)) != 0;
+            int filtered = 0;
+
+            for (target_cpu = 0; target_cpu < GIC_NCPU; target_cpu++) {
+                if (!(mask & (1 << target_cpu))) {
+                    continue;
+                }
+                bool is_group1 = GIC_DIST_TEST_GROUP(irq, 1 << target_cpu) != 0;
+                if (attrs.secure ? (nsatt == is_group1) : is_group1) {
+                    filtered |= (1 << target_cpu);
+                }
+            }
+            mask = filtered;
+        }
         GIC_DIST_SET_PENDING(irq, mask);
         target_cpu = ctz32(mask);
         while (target_cpu < GIC_NCPU) {
-- 
2.43.0


