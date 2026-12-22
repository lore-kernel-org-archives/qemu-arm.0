Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 968A5606A333
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qeEHvmLo
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxff-0008Hk-OK; Tue, 22 Dec 2026 06:04:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxev-0005FG-9X
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:03:57 -0500
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxes-0001xJ-Bd
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:03:57 -0500
Received: by mail-dy1-x1335.google.com with SMTP id
 5a478bee46e88-3282db206d3so1410497eec.0
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:03:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937433; x=1798542233; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=TsIUVCfP3UXd8UdGyUNzhffgFbGWHbBzsI+8sgUY1/M=;
 b=qeEHvmLoSmI4VzCWS4FE1umtY2b7FTOKne9WyJh0s8eYzMEgAYOiEE5IfvlD9YrkJz
 GXQrFP26Qb8CZZFbhM+NCYP90IMWdU8upzHYdxP1myhuB2xLVcx7rE7l3N7tV1LKLU6V
 ZtRspV/KOwafVZzQfVslrEpyyz5125lsW8HiVHTgBYPez/fExq1pJlVt1nKvbA4VBPYi
 0/FxvcGoTuR/CDuMnSG0UIh9alrI/Q5CB6nvYzVXX9ibMTBWRr2q0l/A2KPnSQsczlem
 EthXjOb4iaHRdppG3K8jGgFqhExzn1WL1/tZsrID2rBwuZhWOqt6UEFazmPn2su07qYe
 5A0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937433; x=1798542233;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=TsIUVCfP3UXd8UdGyUNzhffgFbGWHbBzsI+8sgUY1/M=;
 b=M1bW9jy8tYGsxS6eJvmkVjgtD4A+Jz+zWEAmYp3gGEgWGi5f8VVm8UVtZWAp19YhUV
 bz3LkeTdv+LNlCr0ptAg3cAf2xJ2It+iOpLUfXmtDVMp4k9kB+xPkA9SNcoJAYmFOwFA
 JjnrVf3HUAbcb+PnBbeMiueEljsZpm6ir6s2n+BhQ0TtpnnCHvvhq7p0TSEvGYWXMFOI
 1pmL03ScCYWwTnOwsjPoxb3yvrgIJLBV3mwpSRQnPSHkrFugVgbX+8LciutSATz4oNE0
 Fbs5bBueMlWKBjHv6Oh+1dVXBssHfOGKpEp2Nxx+XnZuQqbAd648CSYK/J5NwRLAnQqj
 JQJw==
X-Gm-Message-State: AB4q+uFiChIs68tg+QZxP6bq4n/gq4py26TywJo1P7Asn4y6X8datdJK
 A3/vIT8luhtjGpMBsXT5h5kvzgjKGlKk2mwl7FWJqTCVxHY13F3oEVT15hsn3Dzazn+PETnJkqJ
 uCLyrxT4=
X-Gm-Gg: AZFdTZcT/dhdhQNpbPKk9OkqpoUPawGsJW6xQ5mBd5NtY2nCKpbtAFIxg3An2tzgFqO
 2fX4SV3CkPdXWtKoZXmEyqg9lPhI/5/aPjq6ROga7wSiP+1cFKyXQo2b0rBUvetwVZ4Zp38edRn
 EtImkuLOUq5cNqZYkJ8tOCDnpJ0bYGNZrq2zpqzMyhFEorw/h3s9/CDyND0sOcnFIVcmI8kU71A
 uA0PNWd8ORMeo8+XhKDEalWVm4KGsF4GwkoI3IO2DXTxgKD2nYE/eSN1zjob47/DfY5hz+B4+/N
 3FnuHcxGtSq9axV69rC2QwMRLEG5Y9cJ7dvF62Dj7RUp11HHgUiXdlhFG+vKB4h1uHMSE2u6Jjt
 RuT/cxWDheRHzdlrHDfCSOvnIBk6WP3WBqmkozSMC6c1bs2hTkUIrVecoqKIejF7qK99oGu1vfK
 jpQuXth8XwcPTvQ+fobo+wuPuot+72bccxEyYd10Oj5VvkEqZEhh21mMe7df/UcV5eD3y39D3f/
 lOPKgvWf0gSt6srtI89y8FMbJI9tP0PhhdyTWk5DgTxeFYW4wTtAAnGoNSUj3yg8qxBgjPRBOMp
 mnoA/HjB5pXtP1mpVCRxDFmftDDNm4lDjqMhpmu63+DJJ9L6rMaZTTs=
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id
 5a478bee46e88-38b278d06afmr2580957eec.8.1797937432641; 
 Tue, 22 Dec 2026 03:03:52 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:52 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 33/52] target/ppc: Simplify ppc_cpu_debug_check_breakpoint
Date: Tue, 22 Dec 2026 22:01:16 +1100
Message-ID: <20261222110135.3769238-34-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1335;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1335.google.com
X-Spam_score_int: 4
X-Spam_score: 0.4
X-Spam_bar: /
X-Spam_report: (0.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUSPICIOUS_RECIPS=2.51 autolearn=no autolearn_force=no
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

We don't need to check PPC2_ISA207, because that's already
done starting with register_book3s_207_dbg_sprs().
Replace target_ulong with uint64_t, as we're under TARGET_PPC64.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/ppc/tcg-excp_helper.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
index 02289889ac..b7cb813348 100644
--- a/target/ppc/tcg-excp_helper.c
+++ b/target/ppc/tcg-excp_helper.c
@@ -331,23 +331,19 @@ bool ppc_cpu_debug_check_breakpoint(CPUState *cs, CPUBreakpoint *bp)
 {
 #if defined(TARGET_PPC64)
     CPUPPCState *env = cpu_env(cs);
+    uint64_t priv = env->spr[SPR_CIABR] & PPC_BITMASK(62, 63);
 
-    if (env->insns_flags2 & PPC2_ISA207) {
-        target_ulong priv;
-
-        priv = env->spr[SPR_CIABR] & PPC_BITMASK(62, 63);
-        switch (priv) {
-        case 0x1: /* problem */
-            return env->msr & ((target_ulong)1 << MSR_PR);
-        case 0x2: /* supervisor */
-            return (!(env->msr & ((target_ulong)1 << MSR_PR)) &&
-                    !(env->msr & ((target_ulong)1 << MSR_HV)));
-        case 0x3: /* hypervisor */
-            return (!(env->msr & ((target_ulong)1 << MSR_PR)) &&
-                     (env->msr & ((target_ulong)1 << MSR_HV)));
-        default:
-            g_assert_not_reached();
-        }
+    switch (priv) {
+    case 0x1: /* problem */
+        return env->msr & (1ull << MSR_PR);
+    case 0x2: /* supervisor */
+        return (!(env->msr & (1ull << MSR_PR)) &&
+                !(env->msr & (1ull << MSR_HV)));
+    case 0x3: /* hypervisor */
+        return (!(env->msr & (1ull << MSR_PR)) &&
+                 (env->msr & (1ull << MSR_HV)));
+    default:
+        g_assert_not_reached();
     }
 #endif
 
-- 
2.53.0


