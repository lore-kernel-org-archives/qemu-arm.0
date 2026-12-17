Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87375606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=iqT4T/7j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKMO-00063V-KQ; Thu, 17 Dec 2026 17:54:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBB-0001vl-Og
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:36 -0500
Received: from mail-pj1-x102d.google.com ([2607:f8b0:4864:20::102d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJB5-0002Tl-MY
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:22 -0500
Received: by mail-pj1-x102d.google.com with SMTP id
 98e67ed59e1d1-3b40f4d4b5dso521660a91.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543492; x=1798148292; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
 b=iqT4T/7jKWclOHdcG1UPPt7PPDB1Lu4dOGjlIcFq8DOcdnkC0vgoNaIAodmznBUosZ
 /wYglu2oXinasJ08ENh8DNlciHUoZsVBN5DL++xB368jArgvcLm4ToanC9N+oj/IFtW3
 wXNROSw16NSRRcFaca407tUrczo112Cab8781MNJmtSKYXWlWTHokDuphE14IW68ELK/
 39AXZrgxIiVgOfBcWab2Z8URtOuB/1FOgSfvlEDg853Dv0raJTdIJzYCbBkrso42Y3TN
 vP27mf+MO95pzQ0TxW/79otkOMLU4JD1vShOHo33pxJPRdDXfsykLC30MGeOAKLyWYiZ
 Z7SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543492; x=1798148292;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
 b=C1l+8dFqwimi83193Qq3yo2NSjvGKcSc/N6djugKoLOzgKDpwhDKGMmNRrWfcJsWdq
 R7g5sbDJ84l4VqQnF0gwLdK/0C7gf9mkIvNfjk2w40B2fzq/mOHctPBMZfqoAWDXyboW
 UjT9PBABAie4z1n1pUF3ZZidloX8TcElnbMwKRn5KKuXi4WTsmVD6TtXcETa1zA+p7+u
 fCQ1r//IVw3Hqd9NAw9q9UGmwgeHT7l2j5SZrt8qSRgjcHz1tRlL0iNjqYUOFMXO3xFK
 Qztu6IyrU+NHxkZwb2l0TMFqzUdmaZ4QbK6GJNTmYWrXDBkMVe87xV2decdqoZz0nCT6
 rsXg==
X-Forwarded-Encrypted: i=1;
 AL+hErFevFN20iajmk9PtgCrM6LLjcMNHG6UQxa9HlrAg1e6v4uSTleTaDSOOkOoU0BdhDb3yBN1tCi5mg==@nongnu.org
X-Gm-Message-State: AB4q+uG7KxbRWteZ1/y5hqKkf/XK+MuqnLVIjfEhp0tl1us3r8av6vpA
 dRK2BuL0z3b8f4p1tgMUAbccddDhZyg5VvUVrfUBEDBgI4CAkaDeuWnHg+78zIPsEgr/6MP2gBp
 YVP2H
X-Gm-Gg: AZFdTZfMxx0+nnKbYsxaAEr5tm1sgy4yFDe/lBesvUrVjql82SI5q9zDC0WM3EeoEnb
 1dZBpZUrRd1y2mrnr+oiHiadd0xlwYmVGdARaxJyNOw4Wmmg67tdn/xhAI6/XinZrxACswIuF+8
 gm49doj7zyXUXiYjZ8k1T/vh7gPEFvxjGbAqa/uMWQzQ+HEmgMJQ7c6d5c9Mw7YWVRdDHR2UXLj
 S+Z0bAvMNfJuvLu/cGTuvg/jO8pOo4bT/g53Qs12wpivmIg9NmO1e3DCDt5c60eZkO0/pnY81K8
 O7ik6m1EZD4depy8hGpT4tzmh9gy98ppknol9fJ30iRd6pAyUZYCp0op1zWXlgSAaN3NJaLoN++
 KXaHMft5iZ/8L9PsqK92dF5A1juplfFpyZ5K8CQIVMtRwIwq2x/BBepX6ov0XVbm8SxG2eJauj6
 7HEA7OQOZG8iiEqdXEuqYPtcpWdlfr4wZT1sQHXu964MzHOtOrUqFyjl8PAg5mu0B6C7OiSuDA1
 9sh6OgTMijdaL6e21d6dL799jGPnuHIrjZlU3mQUdlrGe4u1Z9YvniVUM//RmQvuXPIyJFcSELs
 NL0xy8LOvDQujFzsbalqsZuSLlZ2ZML5W/jHNU7ezzRcWEh84m8N4Nv90c/EbEeXmGMdCKbYsrw
 D0A==
X-Received: by 2002:a17:90b:180c:b0:3b3:af45:6a6b with SMTP id
 98e67ed59e1d1-3b96fad0d2amr2603410a91.3.1797543492499; 
 Thu, 17 Dec 2026 13:38:12 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:12 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 08/24] target/arm/kvm: Add support for PSCI 0.2 to
 'features' flag
Date: Thu, 17 Dec 2026 15:37:41 -0600
Message-ID: <20261217213757.2945959-9-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::102d;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pj1-x102d.google.com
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

From: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>

Starting with kernel 7.4, hosts initialing a confidential VM are
required to support the KVM_CAP_ARM_PSCI_0_2 extension.

Signed-off-by: Lorenzo Pieralisi <lorenzo.pieralisi@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 target/arm/kvm.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/target/arm/kvm.c b/target/arm/kvm.c
index dc1004785cb0..80296e0a867c 100644
--- a/target/arm/kvm.c
+++ b/target/arm/kvm.c
@@ -390,6 +390,14 @@ static void kvm_arm_get_host_cpu_features(ARMHostCPUFeatures *ahcf, Error **errp
         features |= 1ULL << ARM_FEATURE_PMU;
     }
 
+    if (kvm_check_extension(kvm_state, KVM_CAP_ARM_PSCI_0_2)) {
+        /*
+         * Versions >= v0.2 are backward compatible with v0.2
+         * omit the feature flag for v0.1 .
+         */
+        init.features[0] |= 1 << KVM_ARM_VCPU_PSCI_0_2;
+    }
+
     if (!kvm_arm_create_scratch_host_vcpu(fdarray, &init, errp)) {
         return;
     }
-- 
2.53.0


