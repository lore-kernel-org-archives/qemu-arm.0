Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CF9606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 20:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wsR8TeB7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbO6o-0006H7-64; Wed, 09 Dec 2026 15:17:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5t-0005JF-Ev
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:53 -0500
Received: from mail-pl1-x62c.google.com ([2607:f8b0:4864:20::62c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xbO5q-0001jB-3V
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 15:16:52 -0500
Received: by mail-pl1-x62c.google.com with SMTP id
 d9443c01a7336-2f0426a65e0so8373945ad.3
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 12:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796847409; x=1797452209; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0b6HKx3khhheivO0aRWRtEEFkl+KdmVojGQdS/EcMmA=;
 b=wsR8TeB7zelHW5y2jeWQggujTlRJ2FFUwsC0qzVLU43yz3R6BPpO8tc9sCiheJwfBn
 zRsF6FfUcWgxUXrRmaNPcyz8uodgtvjS69DmqsJOi4RIX8/7TwsRaXOoYbT3yNThlOwg
 od38dooe4GyM4oPSfEUS77v88apm4C2j912Sngd7WkLvQIcc/O7cysa1M0ZiGrMTuslp
 Gm7ii5cVr+ew8UlOIAp6KA7M/WXs2I9o8r4ZpjE2qHjv9HB5ZmFN2IUkOH53gmkBGU/I
 FVZMxFQnPIpExCQFmri8BQqKc4gVSHJLeIrinYW70ep+dU7ckh69B1Y7+W1u+qsTdCeR
 exfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796847409; x=1797452209;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=0b6HKx3khhheivO0aRWRtEEFkl+KdmVojGQdS/EcMmA=;
 b=bIj9eNATZyKgBDoHIkoKWVPKuroDzXdhNLlw+QNA3ZZqkBd+2a/kBW0o6M4KdJcLLe
 jyWLg7O4wrRj1bbmSf63xgrkFJKDACA77gd5/9DhjZdpap3kr/n+zZzg/wfsXnq7/YZo
 TkObICVjaMii6IGbjORX4Qs5U8TWzkMNvczBYboATQ+ZYKp1eeY8j7Aa5D+9Fz6smJQp
 ZGUHegb9nATw4WddukwwU1lJ3/2Q7c7A105l7LfhuPgLg5Mz9e4HC3bQeUisT4co5rJe
 fQEXLSQ8QgCpoZq9Rjl4pydFablf80LdfoXcJj69x3Jmt4esPBg+xRLk2atb6/FEWCDe
 CLmg==
X-Forwarded-Encrypted: i=1;
 AL+hErEKWnCvG/L5FJtdlvC7klpbju/7xAKZxq/o+l8gGNBh9juvoskN+b+Qc7NnyIko+t76xpV0aQVWRQ==@nongnu.org
X-Gm-Message-State: AB4q+uHhooHUFyiBnJwH279ixRR6ixPd7ckFhrH6JIXBkE6blTJqddDE
 EJjNbMPBa3fYMMZjUMK0zWeBGKkFrOECH/IiYYaKiycseZJ6/IhAGz5Xucxm9fhdvmGDBiUcmd9
 XgDuj
X-Gm-Gg: AZFdTZfgpHbG1Cbx7MDPIc/gEpxsYgH06PHMvvsT+ljANF4VqLF03XGhq85DjSmbyL4
 P+5pAdE0xbIBRQBijcrS/vqO7g/wMODK0CPLpBMrhHpD09f+/34kcsedWeyztm4L98rEYfG3U0R
 qz0SnyO/MwZyv5Cf3/9EHbA5fZslSJAlhdcEv05Df3a3398TsfmmG1o/eJXxYQeOrCHobJBfZh3
 aeAToX4VZSQyKOWn+v2KuUTMddjQNo64lc9qdkO40cN1v0Xcs/zGfr6Cl9KgCZ4/mVrSTvBb0ko
 GTQAPGPlRAq4CVbA2Bp0ScQQOv3RTkjCb5ADXBpvT0R4wfR86N3ZAx0ON19INp4Srrm0qWPor/l
 ZcZX2gB7jp4jSRL2PT7HeuNXIfGYADpTs+QBMUGnMh8Am6Y4UrPfUFmos9W9Fa4YqRHgHNxkKPs
 bAlBIiHvooqtYEL2I8r+izzo1jUAjmEGhDAiNBorSPGEzTcXDZayAZvS+DRoHTyogQs0OB+VAjx
 01AeQuUL+3nz+5AYh4T4ZkCHaYXHKVRbgpCOlwViuo9WgB6uVOZ0fyOE2or44zmG8xMXinkcRGW
 0EIKgLAhF6dloXPPnmBS/mlxGIFgXS5usDobqbte8n9n1LciW0U9TVY=
X-Received: by 2002:a17:902:ec85:b0:2f0:4dea:d2b9 with SMTP id
 d9443c01a7336-2f42c53835amr39146925ad.28.1796847408824; 
 Wed, 09 Dec 2026 12:16:48 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:e9f1:78b2:5f84:ec43])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f42c331a4dsm23896295ad.6.2026.12.09.12.16.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 12:16:48 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v7 13/24] target/arm/cpu: Don't read Realm registers
Date: Wed,  9 Dec 2026 14:16:16 -0600
Message-ID: <20261209201627.358877-14-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209201627.358877-1-mathieu.poirier@linaro.org>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::62c;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pl1-x62c.google.com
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
 target/arm/cpu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/target/arm/cpu.c b/target/arm/cpu.c
index dde03ffdd6fd..9d0bd8421e69 100644
--- a/target/arm/cpu.c
+++ b/target/arm/cpu.c
@@ -975,6 +975,11 @@ static void aarch64_cpu_dump_state(CPUState *cs, FILE *f, int flags)
     const char *ns_status;
     bool sve;
 
+    if (MACHINE(qdev_get_machine())->cgs) {
+        qemu_fprintf(f, "the CPU registers are confidential to the realm\n");
+        return;
+    }
+
     qemu_fprintf(f, " PC=%016" PRIx64 " ", env->pc);
     for (i = 0; i < 32; i++) {
         if (i == 31) {
-- 
2.53.0


