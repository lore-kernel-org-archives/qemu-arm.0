Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B41B606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 23:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f3dIp9YB
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKnb-0003sR-Pl; Thu, 17 Dec 2026 18:22:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnZ-0003rW-Hq
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 18:22:09 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnX-0008IK-Q0
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 18:22:09 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-4ed55f28ac3so60759f8f.2
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 15:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549725; x=1798154525; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=d/QRFhUcz4RnIhL+r/wjEBvW9u1hwf6/RqjY++VLmQM=;
 b=f3dIp9YBKtkJX8f8ecZu9Pfd8vb71M4LwESmhJinVcj4LO1i2P3NuXosUiYnxC5Otz
 VZ90/Og+frnuDrUkb+zWixAkqicycFuGSci0jqUnOoy1rPUbrni4fFbkw6Rxs6W4ddRU
 ZRsP8jd2GlUfi+/YthL/2OuMXAOscFIf0eUqRaJ5dLE43eu0YKU/CQnhyrpPgqXQ2hdu
 Z7egaKlgsUj/Ee+t0LSA4rQCaRNV/fdpuPBqOWWyZe4/LidV0JKxY1rrarfmAhG9UZjE
 7op48G6+9gZckzqDXQq4pY/mVOhfp3rkghaJR+TE9HrL80DI2vWmmyj2M+rFarIPeOmc
 uL6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549725; x=1798154525;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=d/QRFhUcz4RnIhL+r/wjEBvW9u1hwf6/RqjY++VLmQM=;
 b=SVsR6SKfgoVfRDbb/SHwD0Qe4M6EkW5qx1A1ag4AK3HBcoZCRi5lmZfAyJcdOqEJEw
 VyP6Rp0cKLf9yOssoKf5daBQmf6h4MbYaM3gbXgD8s0hPHpYTPYWLs0fFC5mvFRB32hT
 VY1l4CfPlLsdZtl2BkYzlXa3EsRnaaTjj9r0s78Ie2sCAZRr8rc2xtZ8pyQXTiJB4Nyk
 ofWvgrgdhVSKFGsTXJTsvPikfs/e/Ei4GLIw8M1L4/5ME8sXkzxHfoY4zsj/ku5uw3Q+
 9XWa2HskJqukHrp8TfAOd6LHSlgDm+v5u4INaHWDEZi4iXuIRaN/7lw/gj6nklxNRi85
 uhLw==
X-Forwarded-Encrypted: i=1;
 AL+hErECABqFzsTh1FBbvWDdCSzmz8dfLwYa+NTInNx/7EDEv1zONU3PUoO+3XQFap3YLFS3TmOndYNwbg==@nongnu.org
X-Gm-Message-State: AB4q+uHnLzpa8Nnu8Zj3TUaTLu6lttkmQK5fhfNb13fLe1QS5EcFNSYL
 WheOM0Sa7/3RKpL1REzvmZY5pcB0uXHozi44YTl5Dd2YmUULlNl4mxTIyS6fLkuXj78=
X-Gm-Gg: AZFdTZc9yhbn1RSCj8JfPf/jclKdnCzv0ZWQSAuXNcRJL2SGvEG/YqG0g2NFxI15X8N
 6CLb1bO2in1cVPqsM6gqb1RcG74H7qz/jIki4cluf3hTch9L5Z+caFCQDj4yxOcd7zxagYWAcMw
 yXaUOXEPmesIN5Jp/MKBQ2JarmSXnYQKB7z5huKnl5tcGD+Fw/GYN3TRo5FmFqSnWTUgorl3/yH
 n0Akg7GznWn39rigCh6junyBxwSg3ARukBWUYVaoYcxGgBi0Fypd+d9ieA9GGVEM3n1et8MJ/DC
 P4iD/loNaTNNUgeK42/93wLxbeMP4+GVFcF7b23a6eq/veOhmA96hfEf7WiDTFbBR2WgY7066fN
 L9Fxhu2M555sx8gdEkjWlx3OBwu4BPaFFAh4NwvKMg/HSfjXdun+U249WmOzDKvUSdZwgJ/YGTJ
 WvKr61x+CYVthj8a4nVUx/dSeLM+nuaJiMtk5uvSV81vbbTudeZUYixKZY6n+IMMRKPkMYLkG+9
 YOPXugStayotYTjlGIllWhDriBu7cR/goPLREbC2aXSFJLnTbqs/WCG00re7isAkJfajNDjSoXK
 N6T+O1RZ0ztyA30Ngzz9rpqEIcoDc3i/KwI0WFn3Rea0cIhV0sDMvryzzIbhLdegb1omOuY=
X-Received: by 2002:a05:600c:3e19:b0:4bd:813f:5585 with SMTP id
 5b1f17b1804b1-4bd9e0b0e20mr54854555e9.6.1797549725639; 
 Thu, 17 Dec 2026 15:22:05 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda3704aaasm23768295e9.1.2026.12.17.15.22.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:04 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id EFA905F9F8;
 Thu, 17 Dec 2026 23:22:03 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 David Hildenbrand <david@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Song Gao <17746591750@163.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 4/9] accel/tcg: match WP/notdirty_write order in
 atomic_mmu_lookup
Date: Thu, 17 Dec 2026 23:21:57 +0000
Message-ID: <20261217232203.679653-5-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x431.google.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Under the new store_guard regime we could end up trying to lock pages
twice via tb_check_watchpoint()->tb_phys_invalidate() which would
assert. By dealing with the watchpoint first (which matches the
behaviour of probe_access) they can be released again before we go
through the SMC check.

This still leaves the cross-page mmu_lookup potentially causing the
same issue due to processing both checks in page order.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 accel/tcg/cputlb.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/accel/tcg/cputlb.c b/accel/tcg/cputlb.c
index d79eae58df8..a9823b21216 100644
--- a/accel/tcg/cputlb.c
+++ b/accel/tcg/cputlb.c
@@ -1837,10 +1837,6 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
 
     hostaddr = (void *)((uintptr_t)addr + tlbe->addend);
 
-    if (unlikely(tlb_addr & TLB_NOTDIRTY)) {
-        notdirty_write(cpu, addr, size, full, retaddr);
-    }
-
     if (unlikely(tlb_addr & TLB_WATCHPOINT)) {
         int wp_flags = 0;
 
@@ -1854,6 +1850,10 @@ static void *atomic_mmu_lookup(CPUState *cpu, vaddr addr, MemOpIdx oi,
                              full->attrs, wp_flags, retaddr);
     }
 
+    if (unlikely(tlb_addr & TLB_NOTDIRTY)) {
+        notdirty_write(cpu, addr, size, full, retaddr);
+    }
+
     return hostaddr;
 
  stop_the_world:
-- 
2.47.3


