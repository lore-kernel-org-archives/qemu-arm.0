Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDAC1606A323
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:47:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=e94dnpBx
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKGM-0001YX-LU; Thu, 17 Dec 2026 17:47:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBD-0001z2-4y
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:41 -0500
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBB-00041l-GU
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:26 -0500
Received: by mail-pf1-x431.google.com with SMTP id
 d2e1a72fcca58-8dfbecb6b2eso583960b3a.3
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543502; x=1798148302; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=blbqz59DbMA2Fm5FApGDZtSJt9x9uPWy6bE75vXl3o0=;
 b=e94dnpBxBgTxCbpZoYnDumdqoHZuoDpv7aeFGAkr0ZYEaUe0zUpSCcApTHSgOr/ncS
 rqKT/Tl/IP4H5LwDstyDYmi7VbQhEeFcSb1bm2qMvJ6KNSApXgw53eF6uCX1j2N1naBo
 956asNz7CcBjZ3G3vDoNS2xnygNK1BO68HA6FLtnWzHwFQuqkqVQZQ6Ah0d9NDm7cras
 8ByHhEm/TCvGVRZJ6Ki+PU2Sb9h6oYqx5qzMGsH7ga/+z9aeTER4xUaISLxyrIK0CUg3
 loNK90zKz9KLd32VoK2rT6i3/3OjDA4pfkNadyuwIRh0Qo+syHfODhwEAx+vZScWA2mF
 srPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543502; x=1798148302;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=blbqz59DbMA2Fm5FApGDZtSJt9x9uPWy6bE75vXl3o0=;
 b=jdXTYDMjwYVMgL38KIMdsRIV737KP8vXrP5x4ipWeHfPhn5ECWFzhhzlPxooqbpu7c
 r5UnSvNHM/P0qkrqcAL1ZT5FgGgLo8lmEYVvzc41IyB31ov3KpnfEJGeKV168RCm1vKb
 YlqkN6Su56xDzShZKrWlsAMSKNA7yP9w/orXpxFYp9gpJB2b5dN+OyEZDFvk2NqcS4vY
 3zk01K/SuzGsNVJ+FsM0OEgMsAHKXranWXYXsaLu2qgBYZvkum/2CtL3DN0fOhe8rNGy
 yU9E8QxA9Hef4cth6ckfdFG00pp9Q2mrlXz0NGo/fCVHm+IKl2RN0uWR5Ya2c7OGKoiq
 0iLg==
X-Forwarded-Encrypted: i=1;
 AL+hErEyrBs03wp7dA3yBaUE+YRigzQFSTbE08jaIRqwfNu68jS3fmDDluuPBwGOcbMYOhpIKZlT4Ulu7g==@nongnu.org
X-Gm-Message-State: AB4q+uGsrDKUTVZ4jNxntZqUU+uikrqg0XY+P9VDt370iH76LjCl/Ic+
 X1ErqsmTNPDLzs1y5BKX+t93VmgkBuYChJgQwm4NJnUi4BG+y9le/bUubFvdqn7ToFg=
X-Gm-Gg: AZFdTZcUx778kRqlh2hmqwMvEuC5Htqq7v2hNc24vO4bRXG4UIXAH4xIkOCL8w9OHJm
 19yJLp1oNNBbRiFt7WaFaDd/xHivz5mHEhFmaXx1uQ42bAXHPdJTQ2btc6iztSIVvNL4FJpItU0
 sy0hbg3Vrma8YqrPBa1t/OWRzmbZZUxJioffko37MnEIqsYaiN3kK6wweE35RyLdwms10fLAQs7
 65X1fo+eD2e+EnKWezeBZgQL21yzK7638NRMIOyS9cjROMj6u3yk1RlHuJ3OLew2KDHkPaV0+nD
 eYfSnO8R7vR4h8b6GP5VustIJ8eyrLXA3YBLyTKHRLgnUgSQ0yC06DPB8KbQX2Hx+a5QyquOtt8
 uDUzshOp+o5jYCDbItZrCLqFLdhCFFpbpeLuFukzAvdgcaJE4Eeuc9qlNQ7OqY05IiuyO2hNynK
 8LzdbhVXrAiwQ+UaCdvt/S7EeKYn13fJh3PUa71fkTtu3ZKrtA82kxyKcXF/UCRduDJ1cglzQXf
 MszvkPNjmv6BBEHQkboLKspmIFPMM6iSOVX3y5lKWviknHeWoaNm7ItuUzbOCPTzb0VKf3VZ+xp
 Xokc2kN6a1N4ZzVrSLPV9iMNIKRly9Z+vucLtIVrNYWV4eI2RI7YS+DI3lwZomTDy0tmr19W9et
 R
X-Received: by 2002:a17:90b:3c8a:b0:3b4:d312:8fb4 with SMTP id
 98e67ed59e1d1-3b9701a4a76mr2278088a91.43.1797543502302; 
 Thu, 17 Dec 2026 13:38:22 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:21 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 13/24] target/arm/cpu: Don't read Realm registers
Date: Thu, 17 Dec 2026 15:37:46 -0600
Message-ID: <20261217213757.2945959-14-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::431;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x431.google.com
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

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

The host cannot access registers of a Realm. Instead of showing all
registers as zero in "info registers", display a message about this
restriction.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/cpu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index dde03ffdd6fd..526d277bc54e 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -975,6 +975,13 @@ static void aarch64_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     const char *ns_status;
     bool sve;
 
+#ifndef CONFIG_USER_ONLY
+    if (MACHINE(qdev_get_machine())->cgs) {
+        qemu_fprintf(f, "the CPU registers are confidential to the realm\n");
+        return;
+    }
+#endif
+
     qemu_fprintf(f, " PC=%016" PRIx64 " ", env->pc);
     for (i = 0; i < 32; i++) {
         if (i == 31) {
-- 
2.53.0


