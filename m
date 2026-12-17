Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E249606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 22:48:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bXVackOd
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKGT-0003Go-BS; Thu, 17 Dec 2026 17:47:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBZ-00029F-Pi
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:39:03 -0500
Received: from mail-pf1-x434.google.com ([2607:f8b0:4864:20::434])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xeJBV-0005vv-CV
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 16:38:49 -0500
Received: by mail-pf1-x434.google.com with SMTP id
 d2e1a72fcca58-8f0bb67c65eso998366b3a.3
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 13:38:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797543522; x=1798148322; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5441FuHsTE4+VNAAN9IpQ+nxMvPG4b0Qt/NjzEEnxOI=;
 b=bXVackOdXpcmtdssSPA/wAxNVkXAv6KSTimf97TKt9rGJqha2frNwbeyL2AmXOfxpf
 IlVNFk3vARt+im8jP/YR1RU95ePbt57oVJUhHD7mZ3IlBtiBF+TnZAK8VPsabqvbjZs0
 QVPrrqdqYCFpRhjrnTs1ok25jiKqILmqdgvzieTJMquXz3Ylh6cEVuGIi7qc2ppV/hmE
 HjhJaVfWdIs0iMke+F/hyk47oPDZx/h135UheQ2Pd/zyoYkBaohKLkDt+doxFKNP5HnX
 5GMzOoR7uQO/8Fket2xKikN5k8tvh2nR37ev1dnfoK+IcCJE9sTaUCxo2bY3IWogjtvI
 ROZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797543522; x=1798148322;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=5441FuHsTE4+VNAAN9IpQ+nxMvPG4b0Qt/NjzEEnxOI=;
 b=ev/qyR8bN8yr0NHNS5UNrLBy+/qYB/64bIK3a8486xo/vOck26GfBBF7SHkIA4Xp3F
 9C+W36BuLPQlSXQ+BO/ExB9oHRdSeVcEbUf6aA6nzJYnby+s4K7mvmLt6ddqagnOWPem
 AmOz3sNUqxI99h0bSC/0VfLAE/U6EjWvluHCn2j/qht2eUQB6WK+YucuSUz93RQ6k4/D
 UxDf2aA89UN5S5ZZcV02Cr9BryDdssMN4RRjtwjT8+1DGNbho74hjRr+8YI+rhM6lkyX
 jILIq/ZgOaVJk9k/06XMhjyriwakuZBOhVhleFERY5N01fX7u8MP3SZ+HSD0EayEGMRs
 BwbQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEIec1NMBOFr7yfjcq58a+aqDx6kY2Aumc9Bt/cMA5NokgIAUDHoZzf15655+C877uVd31cBy2JVg==@nongnu.org
X-Gm-Message-State: AB4q+uFRd86atOqKp0F97h09LgISDCZJ5jfyGrHDs6SDir7HKQmYcsGQ
 AFFOGyjFubL5z/++SKST+xQ2N0BLJzRD/QYaUZ8fhyBTPSWqjK2tzmHFD0WCvmHy0YSEKiiZUzk
 9MyAX
X-Gm-Gg: AZFdTZd7E7t0exAlvBdYfEdp0VC9OXcwtfbp8BQuFI1WWXvIvsJqVaVcNKP/Prxnin8
 d5RGURENcbBbxZq/1y68jWqdbKowdXRWoqKtXWMbv/X8zG+4DmVXLp52f7vJJPmNGJjQ1dkGBRx
 GY0glX5plTooJCl7U3YwE1OptQrYq6+vikay/4kb26P4xKN0eMzHrecFxNB3PV96vO6ORTSK22K
 SWI64jzvjybfvpgF5FHwFO3I2baE/LEPl0ikzlBOUFtmL0QLqd1tbmRKrlUEP0f1kUKDedhWNS+
 aT4b4zYBqMgl29/fi9QQljoLpjXalp+e1GDsy4mHTP/YTVdnFoN/BPMDj4f1ZNbxfo/LatpWVIh
 +mvpiEmgb6Lu/AIXB8oPpjj+vzU9DzKDs7gcnbBbBN4EPBBRIeAcf6Xx7UjkInucQKhz18x1Lyx
 VHdMd+2z3M4wJpe9kul13xtRegvnYt75FSxKYHsB97wjphcL7KGyb6RRiT6ftvCcglsVsFsg3eB
 2ZsYvCsW7GfADLAzKCjTwOVv99+sKi/Cn9dafu7S4oY3rHnXvSrnxaI+uuuJJeq9mLeZKFj6nSG
 HxeE/HIYNnsLFX+CFyD8aqVjrb4rewu9q8mD8VvRQehdB6AiI6gVn0J29KhKciF/f644v7WuRBY
 C
X-Received: by 2002:a17:90b:55ce:b0:3b5:a3:442a with SMTP id
 98e67ed59e1d1-3b9702534d2mr2689945a91.40.1797543521967; 
 Thu, 17 Dec 2026 13:38:41 -0800 (PST)
Received: from p14s.cg.shawcable.net
 ([2604:3d09:148c:c800:7411:473e:e9cc:6c79])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b98910b424sm609991a91.0.2026.12.17.13.38.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 13:38:41 -0800 (PST)
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com, eblake@redhat.com,
 armbru@redhat.com, enju.kohei@fujitsu.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com
Cc: qemu-devel@nongnu.org,
	qemu-arm@nongnu.org,
	kvm@vger.kernel.org
Subject: [PATCH v8 23/24] hw/arm/boot: Load DTB as is for confidential VMs
Date: Thu, 17 Dec 2026 15:37:56 -0600
Message-ID: <20261217213757.2945959-24-mathieu.poirier@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
References: <20261217213757.2945959-1-mathieu.poirier@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::434;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pf1-x434.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jean-Philippe Brucker <jean-philippe@linaro.org>

Load DTB without modifications when provided.  That way it is possible
for a verification entity to reconstruct the Realm's initial measurement.

Signed-off-by: Jean-Philippe Brucker <jean-philippe@linaro.org>
Signed-off-by: Mathieu Poirier <mathieu.poirier@linaro.org>
---
 hw/arm/boot.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/hw/arm/boot.c b/hw/arm/boot.c
index 1e8efada209f..9b3d3558bcbc 100644
--- a/hw/arm/boot.c
+++ b/hw/arm/boot.c
@@ -477,7 +477,14 @@ int arm_load_dtb(hwaddr addr, const struct arm_boot_info *binfo,
     g_autoptr(MemoryDeviceInfoList) md_list = NULL;
     Error *err = NULL;
 
-    if (binfo->dtb_filename) {
+    if (binfo->dtb_filename && binfo->confidential) {
+        /*
+         * If the user is providing a DTB for a confidential VM, it is already
+         * tailored to this configuration and measured. Load it as is, without
+         * any modification.
+         */
+        return rom_add_file_fixed_as(binfo->dtb_filename, addr, -1, as);
+    } else if (binfo->dtb_filename) {
         char *filename;
         filename = qemu_find_file(QEMU_FILE_TYPE_DTB, binfo->dtb_filename);
         if (!filename) {
-- 
2.53.0


