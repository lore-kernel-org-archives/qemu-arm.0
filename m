Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82207606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hBM/8Zg/
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxiu-0006eZ-GU; Tue, 22 Dec 2026 06:08:04 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxid-0005gd-Vs
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:07:49 -0500
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxic-0001wF-92
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:07:47 -0500
Received: by mail-dy1-x1334.google.com with SMTP id
 5a478bee46e88-38ab8092b33so1072851eec.1
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937665; x=1798542465; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hABGq+MTUQ1BnRvNym2Wh3UIaZgPtl+7qXr4BfbvMu8=;
 b=hBM/8Zg/nwEYtlgXcc9YTFcduCLk7APx6GWLCZFLOK9hfpuKsvXJc/NzwevHiDi/e/
 EWVVmhEPwg+q/spt0/iCCU5v6OrQyhSAV7nw45Ar22M38CzG8QaVzOnCgLn4iRaRnuiA
 PnF/fax+x44VPUKXkepsTchEKw7hccaOqQisPnOpc7TbGSy21bmgFfSonI8eMBUdvddI
 3D3nuCSOy8fjEHgzCHeYsMEnYQM9IaKIKxvOZzCozmRWl0plZBPjkykpX1wUEBMR3ARo
 +xcAgHkl2rxGVoP6CLLAdh35rxHrPJUYyW7E/KFwgiH6OhTFYSKS8niK4vTghg3zRhl8
 nJUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937665; x=1798542465;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=hABGq+MTUQ1BnRvNym2Wh3UIaZgPtl+7qXr4BfbvMu8=;
 b=BroXZF3aL9JscMyfGr33MLde5MA8RRKAqXL8TTX6MmZXxVjvwSfW3cyv1OjMCENq07
 wnMxjEAPxdmbjfFyhiQIda2ks3MMa38CCNO5tp1oZvpfi7pYOn32iuTLgWCJ6vfpuMHQ
 QBVsMAuCR/L6armSsaq6MDvKVkEthQeFpgll5OLX/UYUpXcIm19dP/T4Gb6PkLiRy0DP
 /g7iS4epss+ragZpczWAmJ7BjqZhF9Aw3p2AbcVQGMsRPuP6bgJkMZWHH9AxhlhTWCeV
 fXTNAvCvgeTqGdduzk7wO+Kj/7SE1Wqcz7Xec6/ehelXh0JZ7uujbQOCcj0CIy9Oo9Ch
 yFVQ==
X-Gm-Message-State: AB4q+uEYyx8PDKdy6WRaNBRlLIi7dJ20PeXegWXTWHE4YHcJ4rfRDSOz
 CAMmgK5lVE/Y+PuTvZo0KCALGgfPJzpjsjN8OiUhxgeC5CDLmQMDdYqISZOjru7VHx4=
X-Gm-Gg: AZFdTZe6NejfUrCHGVd/ZmCtJx7fWhNpvPToRaIaTZYwUpmoNwYBxjprJcMnIPgwO4N
 rgih5QjxV26U/yZMuMsf9Yg1Twz7VI39soBuyFK9OvpFhIPF5XHOohaB3Joz67n2y7q4wWcvF+g
 xu0I5z13pqnjUFLPGvimfOGQQ3eD+SHg9fIX0XuCLkbbvIam2sCJLcWH9aO7XlaqmEEj1USnpj9
 KLtCK9PHeaKv6EH/e8IlVjzDUloQDzQ1gXFvs5hRPTrzhu0PEYuTsPpLLQfjIoJGchEKgDQ8wWW
 jz0b8APaSOgakbeA+7W6st3nLqwcVzmNs0QDZyl/16NHGfBIs+foDNw8GfVawdnE5D8C1nbpv0n
 5JddGhH5MtjXnY7YJnaovzt3fTVLQq0LxwWG3KTlfuMnCT0InB6U1ZEyTcdyl7ssOuRYVAvc09M
 XQAlWHriPu3VGhrPlVXHOjs3a5fCPZGd2oIw8GqytT57+7GHBMW3bGsYzNgy54haPVuCVtixstu
 Mh0f0/53WrsRXtTE4b1kBPKtI3A5gw480q6aiYj6xjKjn6ZKNTuIEB/jl5npbaViBUJ4ba2MRxR
 ttGRRyQG2aj+xI618YWX8lnM7MSKboEXOoy/RIjtE98cSsrKM4zld316
X-Received: by 2002:a05:7300:d507:b0:38a:1ad7:f51e with SMTP id
 5a478bee46e88-38b145b4e78mr2671419eec.0.1797937664425; 
 Tue, 22 Dec 2026 03:07:44 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a36687fsm32552070eec.20.2026.12.22.03.07.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:07:44 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoshkevich <iii@linux.ibm.com>
Subject: [PATCH v4 46/52] accel/tcg: Remove TCGCPUOps.adjust_watchpoint_address
Date: Tue, 22 Dec 2026 22:01:29 +1100
Message-ID: <20261222110135.3769238-47-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1334;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1334.google.com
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

Reviewed-by: Ilya Leoshkevich <iii@linux.ibm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 include/accel/tcg/cpu-ops.h | 5 -----
 include/hw/core/cpu.h       | 2 --
 accel/tcg/watchpoint.c      | 6 ------
 3 files changed, 13 deletions(-)

diff --git a/include/accel/tcg/cpu-ops.h b/include/accel/tcg/cpu-ops.h
index ef46923ef3..c20c5554b9 100644
--- a/include/accel/tcg/cpu-ops.h
+++ b/include/accel/tcg/cpu-ops.h
@@ -253,11 +253,6 @@ struct TCGCPUOps {
                                            MMUAccessType access_type,
                                            int mmu_idx, uintptr_t retaddr);
 
-    /**
-     * @adjust_watchpoint_address: hack for cpu_check_watchpoint (used by ARM)
-     */
-    vaddr (*adjust_watchpoint_address)(CPUState *cpu, vaddr addr, int len);
-
     /**
      * @debug_check_watchpoint: return true if the architectural
      * watchpoint whose address has matched should really fire.
diff --git a/include/hw/core/cpu.h b/include/hw/core/cpu.h
index 7763bab6aa..a12f1f4cdb 100644
--- a/include/hw/core/cpu.h
+++ b/include/hw/core/cpu.h
@@ -143,8 +143,6 @@ struct SemihostingCPUOps;
  * to GDB. The returned value is expected to be a simple constant string:
  * the caller will not g_free() it.
  * @disas_set_info: Setup architecture specific components of disassembly info
- * @adjust_watchpoint_address: Perform a target-specific adjustment to an
- * address before attempting to match it against watchpoints.
  * @deprecation_note: If this CPUClass is deprecated, this field provides
  *                    related information.
  * @max_as: Maximum valid index used to refer to the address spaces supported by
diff --git a/accel/tcg/watchpoint.c b/accel/tcg/watchpoint.c
index f96ffc018d..b8a49b7567 100644
--- a/accel/tcg/watchpoint.c
+++ b/accel/tcg/watchpoint.c
@@ -68,12 +68,6 @@ void cpu_check_watchpoint(CPUState *cpu, vaddr addr, vaddr len,
         return;
     }
 
-    if (cpu->cc->tcg_ops->adjust_watchpoint_address) {
-        /* this is currently used only by ARM BE32 */
-        addr = cpu->cc->tcg_ops->adjust_watchpoint_address(cpu, addr, len);
-        last = addr + len - 1;
-    }
-
     assert((flags & ~BP_MEM_ACCESS) == 0);
 
     for (n = interval_tree_iter_first(&cpu->watchpoints, addr, last); n;
-- 
2.53.0


