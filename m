Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5B9606A325
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=uwlFt/xF
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO6H-0005T0-OT; Wed, 09 Dec 2026 15:17:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5k-0005GG-QV
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:46 -0500
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5i-0001h4-RG
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:44 -0500
Received: by mail-pl1-x62d.google.com with SMTP id
 d9443c01a7336-2f05b465cd1so9776135ad.3
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847401; x=1797452201; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
 b=uwlFt/xF5CbBuHzAaKak9vORPNknF7t9YQw7NiEL5oyhw6bNifNxa4sBdK38c7ex9g
 AW6BQu4jFrgGyEoUIURBVqSI6Vvn8gQcCBcf18sZOUGhYeFYu2Cz2jc8FJZWJ0DGgsr3
 ZyHzbbQ4pUuFUOM9psc+8CLAeuIohTbUm1zfG90eQAcONUCZgWyAHMErrq1SLDEVBYrs
 6czo32yxD9sMWzL132GD848v5yMXR/4jT2ZEi+AT4Dy/6xXWKWmH7Sci+zLiRyDQJ1En
 L/QVAeZprdbReS+Ux+eUk0T+4tzKOyotKNGs0dkBAzWEeZhdNXuoXY+AvS8jLdNkS3jw
 6n2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847401; x=1797452201;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dpKkV3dUzsFB7q79rXzQWVH/sr/9fyjU2C+7DXlAe6I=;
 b=zhvrMfUEnnDpIsrm3VxCoiP/jqLoFPhE84S43AY+R0FGpvEmEUDGO+/MbVabBD/SE+
 FZnyrOnTbr/71t0lh/Xt9Wbw/7OklJ0xhrTtty0r1ylXJRShgtNYnm7ANVC31bOMdVRn
 ItfaX8ydh37yRfZRjuMQONxwIKo9wCih5fT3xQIBs7OzgZcZKSZxUrLwMykd5UueYOFe
 LdgzDpvWPfbBWZ7mf3JFr3IwlUxUnQ5QZIn4x2SdpsRUUJtXUauZEDjeznZR1RURSXqt
 3+Eo3OaPxbkn3zB3DE2VCXRzxFenqO+5jNLDIUtCwTGpT5DLcD6NeVrRzAsk3ip0s0A/
 LcEw==
X-Forwarded-Encrypted: i=1;
 AL+hErF6F6YorqCbLzDfufxop3b2i4RwJ/wQWimwAtINQ8yWrJcszExuM6hc4B9nUxzLMq6iXhxuOmG+cw==@nongnu.org
X-Gm-Message-State: AB4q+uEJDMhF++23KnP6wI7O3FWZhXgRa0Ye4XMey/es3/BnOAs4FpYU
 QzitQwKPJUDUfLvrGFZUcbExC8myp4+IZtwXTW0zHny8EHBnKjKrOkwaRqvElvVMsjs=
X-Gm-Gg: AZFdTZfjNHaLKTRwKlyQ47LPpQFAO6tXgSsA4zz1Hf5+eaR3T6MGbsqKMAvj0FphOuC
 webIBNYUqUdoorhJvP0OkTA3rmpY1errDEoY5uB13tmERc4Nr+befbi1NUtZm2ElfBXQOYpqXhO
 t5vTzxYqc7Q5mh+Ob+ACgZU+Z2g4prij/GnKqhaSeqFU3+CuQioeUdld8GcTFagUq0zEpsoCfKn
 gT59T/jUKMRcqzipM7DhgcP41SmbUZt/5ePzHl/rDUkeBFcWUAGi/QRulNusZPRNkB/8illsPAh
 iFIVxhXNQdFE1ZEKEUjKkjkgnCrzy1ILDzBtJZX59+rt++L4kHtqKwlSARv2PuVXcTm2rUEjdll
 aoAW5E5qwKfs6abW6dalbiUnLBsVEka1q6WhWNdFYkxGJSjdp1oksunCQ71rpkndgeZoSmo779g
 5tlLrwdWaxImBw6ezzFo0Mxr12RtzSsLTU8OSLKxj0o0AgwfizMCcx8LEksdCKf5swte3phgiqd
 xckBdJy93sgGVC5Y8HxQCj85h8JPbmfB/MfeaJB3AsgDXNhzFSPincsfWaOYexI83p3PmlOTh2Y
 50b4qPHTdlBxMPQISyW0THMJavI0XYzmON9bbsCU1OzrnuPgcLDPo8g=
X-Received: by 2002:a17:902:d50f:b0:2ed:ef1:f78 with SMTP id
 d9443c01a7336-2f42c3f6ef3mr39049615ad.21.1796847401594; 
 Wed, 09 Dec 2026 12:16:41 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:41 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 08/24] target/arm/kvm: Add support for PSCI 0.2 to
 'features' flag
Date: Wed,  9 Dec 2026 14:16:11 -0600
Message-ID: <20261209201627.358877-9-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62d;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62d.google.com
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


