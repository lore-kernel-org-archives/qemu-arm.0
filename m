Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 505AA606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cXfNJm+g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxfi-00007k-6s; Tue, 22 Dec 2026 06:04:46 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxex-0005LT-7j
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:04:02 -0500
Received: from mail-dy1-x1332.google.com ([2607:f8b0:4864:20::1332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxev-0001yT-Ng
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:03:58 -0500
Received: by mail-dy1-x1332.google.com with SMTP id
 5a478bee46e88-386bd881d39so1330304eec.1
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937436; x=1798542236; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qrLGqKtfpEBxagMa8VozVy/Ssy8jg00jWxqY6VTYogU=;
 b=cXfNJm+g0d/f9Kz5+HAPUKWl0VUsigoVpQeIuQCM3xPClyeY/wX+W0+YBJCtVDKhYK
 FUGT/1baouUZYxKtw2KHAX4x//5q4zyj4XFY8lAdCOagMd/W5YZYHfGYOhjoJPwJNYRu
 F+Uiy2t7cAgxjH8DJSlGVawrffCzCYmbIlJg/d8psvzZcx/7G1TQSJDjS2mrQHRCgCp9
 T0Vy9Ts8G05fKxWEqa26Pqpn9yY9RdzGlw06jxw18qNQoIImNbdfyVtQ2OUT5pbrkZmq
 psZZgIaUl8yhM5DAyLJVJqIVk2FCphVwXnYeyDcR0cznKhvovAFkZFhQ/UdKAe66/Le3
 tyUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937436; x=1798542236;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=qrLGqKtfpEBxagMa8VozVy/Ssy8jg00jWxqY6VTYogU=;
 b=kdmV4qD17cpgVrrRnKcuosyS9KDgi7jP7iNGo1VmREVTnkQCA7eykRZlBzSWvMon14
 RYvAgCSabEhZ1ainQJDHJF2MXfyk8lTlIFR/vbDU95BDe+vHbwYrpYoWMi7ATWPw5a5s
 7ZdqDkWP1I7bQZQk7mMW7tOjIhA8hcX7bfRKbeK+qRZrnc0EPV49bGCvagmE++DdpwBm
 u9lkVq/XYSX+erZHOXjgATa/U5D0k/8pFqtOdE1xO44hEJnGUF+HUHkNghz+Fbv3206m
 sLtBPUR6wtL7R2uo0fOveVYaC4w/WQN53drOnZ51PVIdW/VtYXoYnIHYHrK8AI7MJGg6
 kbjw==
X-Gm-Message-State: AB4q+uFJbLxKCy+O1HU8WDbXwzpEuTRSALStAc/eoPaEcOFDQz7hrXSo
 +FmblOHO0AkQpJ+zeiy43bELofDFcOdPTY/2YZ3pM7kg6DO1ioneZk1NQGLTaVRUu3A=
X-Gm-Gg: AZFdTZf1ui3Cfo1ur3q+g3XlCtiAAFnSt20etbohZFXVTP0wmV2j+L/6UlerMSVIpA6
 5fXcm5JtColIqRcyUsQLUH2OOGyniRGAO28FpxxIb4/VuuKCruLTQVBPb42roj2g1wFKLdwt0qU
 CoJdXKEccu8NlWFbmb9cd74h9nRdK/4TUlnnr6PbIzAtyrNUvhrVOdfljOjexC/kccA77dpiehz
 2KYUqvVIBJ2IZC4KTJYD/D5JDyAjtDylj4qPkGsxD4gg2dbbz0aWb/m2EqqY3da0lIsWEoB8ddw
 n3x8pa+pNPHT53SlC2NiQ4rMbLgqCwAr84EaPVId1Nrjs75ZsfeoSMM3BEyh2KCx0vh5PVnmTvF
 aPDgK8kKWYQkRAVMr3Zwj71ktyQDZ6R05gDolEY2EnQuLC2WHNCp0p2i37wjEB8StbtkZrneFAy
 0ebimykiNmOE5oxD7VxR8lcrB4AUVTQW5etf6qPGlT+mC3ARuqXeLc1fsgEAMT+DiNQDLbKurjH
 5W/5y6RqZtyuE9OKjHZ4lOQj38G+VBME92Nn+fWZ/rnpwLeZdeiIphcfwaC1jiDv2WtQj7Q/i2o
 msd1LXn9se23U7gUwey4Z4KGIKU7ZGuJtUdnIbBaHPMA3TIUNMbt8MY=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-38b27906c26mr2187673eec.26.1797937436122; 
 Tue, 22 Dec 2026 03:03:56 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:55 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com
Subject: [PATCH v4 34/52] target/ppc: Simplify ppc_cpu_debug_check_watchpoint
Date: Tue, 22 Dec 2026 22:01:17 +1100
Message-ID: <20261222110135.3769238-35-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1332;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1332.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

We don't need to check either ISA bit, because that's already
done starting with SPR registration.  Replace target_ulong with
uint64_t, as we're under TARGET_PPC64.

Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 target/ppc/tcg-excp_helper.c | 30 +++++++++---------------------
 1 file changed, 9 insertions(+), 21 deletions(-)

diff --git a/target/ppc/tcg-excp_helper.c b/target/ppc/tcg-excp_helper.c
index b7cb813348..a2288bb625 100644
--- a/target/ppc/tcg-excp_helper.c
+++ b/target/ppc/tcg-excp_helper.c
@@ -354,35 +354,23 @@ bool ppc_cpu_debug_check_watchpoint(CPUState *cs, CPUBreakpoint *wp)
 {
 #if defined(TARGET_PPC64)
     CPUPPCState *env = cpu_env(cs);
-    bool wt, wti, hv, sv, pr;
-    uint32_t dawrx;
+    uint32_t dawrx = env->spr[wp->id ? SPR_DAWRX1 : SPR_DAWRX0];
+    bool wt = extract32(dawrx, PPC_BIT_NR(59), 1);
+    bool wti = extract32(dawrx, PPC_BIT_NR(60), 1);
+    bool hv = extract32(dawrx, PPC_BIT_NR(61), 1);
+    bool sv = extract32(dawrx, PPC_BIT_NR(62), 1);
+    bool pr = extract32(dawrx, PPC_BIT_NR(62), 1);
 
-    if ((env->insns_flags2 & PPC2_ISA207) &&
-        (wp == env->dawr_watchpoint[0])) {
-        dawrx = env->spr[SPR_DAWRX0];
-    } else if ((env->insns_flags2 & PPC2_ISA310) &&
-               (wp == env->dawr_watchpoint[1])) {
-        dawrx = env->spr[SPR_DAWRX1];
-    } else {
+    if ((env->msr & (1ull << MSR_PR)) && !pr) {
         return false;
-    }
-
-    wt = extract32(dawrx, PPC_BIT_NR(59), 1);
-    wti = extract32(dawrx, PPC_BIT_NR(60), 1);
-    hv = extract32(dawrx, PPC_BIT_NR(61), 1);
-    sv = extract32(dawrx, PPC_BIT_NR(62), 1);
-    pr = extract32(dawrx, PPC_BIT_NR(62), 1);
-
-    if ((env->msr & ((target_ulong)1 << MSR_PR)) && !pr) {
-        return false;
-    } else if ((env->msr & ((target_ulong)1 << MSR_HV)) && !hv) {
+    } else if ((env->msr & (1ull << MSR_HV)) && !hv) {
         return false;
     } else if (!sv) {
         return false;
     }
 
     if (!wti) {
-        if (env->msr & ((target_ulong)1 << MSR_DR)) {
+        if (env->msr & (1ull << MSR_DR)) {
             return wt;
         } else {
             return !wt;
-- 
2.53.0


