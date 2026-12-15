Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 334A0606A33D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 14:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WooOYMhP
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdTLg-00044d-22; Tue, 15 Dec 2026 09:17:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLa-00042p-VS
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:44 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLY-0005Bx-3D
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:42 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bd8c5f3c53so5426625e9.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 06:17:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344258; x=1797949058; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=keuoGfaK5cO8RqXiVCr2izOlrNwI6H6iFJy1LQwLzfw=;
 b=WooOYMhPmven6ZUDjD7EtmgnzpWJ4UDNdKLF03qHsTwkWEDssL483n7/7iVJMJuM55
 Mcfcbwda3xLGu9l38Q6hZcl0io5C8yRtJAeNBLXtwtNObot7uUspyizfC04F3urLvdZC
 WNoJE9mdREpQsTbbpkKDM8rT3WPtTuSOhA1B8uIzrzqwFjCL92JuBZL6T6RO+DMJ/53Q
 U6Pn218npqQ5l5UWpAiyQ282sNpyO39O+oo41MICAmT2sNxP8ALrGcmBAPSeOekppDvV
 S1hwd7zIgrK/nUV3JVcssLcMpiNsctejwbadt3c6Jb98R3O1SnxWosKhGVLvAAi0XIiQ
 D6bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344258; x=1797949058;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=keuoGfaK5cO8RqXiVCr2izOlrNwI6H6iFJy1LQwLzfw=;
 b=Lg6f251EJphAlSRhVTglYytKCp3OhMkYTGCYATo2cq/S1jxp4VXGeD5rIsbhltf60y
 gMjDxcSJgXBdTCISjZe80EgBnNYqFCvm3XiMKCNVo3SR+hnoCXewG0PWwjCK4HdQ0Nq6
 IyT0IiEv2dVDsFzUqMQ3DGPA1/grC/WLMh9K+aECkEUUKTy6WxE7QuCqBJVhtbCMkged
 AF+fuopLH6o5br3da7jzDd2dOQavjb+ZJIgLnTQCUKB+qKcOIo+QkA3UjsqPdeMxi0G7
 flUh4fCmdE7xSGTTGsfTt+WuaKVqxHUX1MufMuo63eMWqO9+tOYl0Cvdk3VEbX6dBBCR
 LtxA==
X-Forwarded-Encrypted: i=1;
 AL+hErESJ8NqAbseEoozJYISa7Vj/y/0uGbonNh0hEMoL8sYWO9cNsTAhfwqjq9eSodEl7gmIlG+F0yAtg==@nongnu.org
X-Gm-Message-State: AB4q+uEplv6lnMRBd2lNSZ4E+fGG+1CQ34oufxzzJq1XjqC/gX9x4Zvh
 TSYDoCa8Le5IKxuj0wkGDa22kgGN/Eb34+LLZKIPE7AAciyIsGJzrA/gch7NRspvl5w=
X-Gm-Gg: AZFdTZenMuobhkdRTSTcHdUCzu1TRYeQKuntIAviXqd7Km42NSILSS2r9rVgDEvh6gD
 jOEmUSHBWWlHxZkWB6fY4HrMc82lAxlfad+2fm7ViVcVZQhWueqr+qxGxFXZR76hPoGKKEA+Jm9
 G/3brP0r4wNTf1gykUcJMbt5iWkBI6gn+aqdjSsmar8Pgt8QRyx8YGc/2tzXmBPNM0eOdcPuaAn
 uZnrUdtvFWmARuizSmd/IxZWulnp6WLwnfP9o+/U+xKgCzsXWE9AwWm/h/W6BzuawjoVnDSJvnX
 VEa084HV+GJKsMrJwOrC+tbA6VklLXKVbZGfbyggIfeh3Vx+B7JQwdPUrLuxSDOQP67Do+Eu8ws
 XWHPhc3GQNVnFcjbem29oN4xOBmluKNLBAJRCusU+BUanh7U2vn6Mu5kU4tRjgcTLe7VYNpVxB0
 8hDVZKlfMHk0I9EkanD0mW2J06C7Q/rr8VrjCcwdX1F6bYJCyNDyReW1RHECoNN98JeN4aIgFJq
 RWjThrn7E1a4Zm0+nqfiQ6kAdHfq00U3h8RN0vVjtcjvdjBh/X34j+DzPclbNEypLAJwTreS2AD
 nC32pyS1sxuUilM/PmSReQREV7HOewrFwA+Tsfxr9CmIMTkjcgflo6MAfMw6nNc2HD1aWPKiVd5
 kSjInVPThXPUcw61gC9vZuzFSQEJ6vFnkIumy2Ewm/MJKqq3iaI+cGjKw2vHVs/wWq7yaD3ZKBt
 s9sjI/sOOiP9/VKn13Nh3z3fJt9e5gxS1sswncwxZkRe/SNhp1+58=
X-Received: by 2002:a05:600c:698d:b0:4bc:549a:d5c with SMTP id
 5b1f17b1804b1-4bc549a0f92mr131725185e9.12.1797344258107; 
 Tue, 15 Dec 2026 06:17:38 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.37
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:37 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 01/10] chardev: char-hub: also consider r == 0 as an error
Date: Tue, 15 Dec 2026 15:17:25 +0100
Message-ID: <20261215141734.52419-2-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x32b.google.com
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

Preparing for having qemu_chr_fe_write return 0 on EAGAIN.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 chardev/char-hub.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/chardev/char-hub.c b/chardev/char-hub.c
index 05cf722b5b..6c4e620bd9 100644
--- a/chardev/char-hub.c
+++ b/chardev/char-hub.c
@@ -65,8 +65,8 @@ static int hub_chr_write(Chardev *chr, const uint8_t *buf, int len)
             continue;
         }
         r = qemu_chr_fe_write(&d->backends[i].fe, buf, len);
-        if (r < 0) {
-            if (errno == EAGAIN) {
+        if (r <= 0) {
+            if (len != 0) {
                 /* Set index and expect to be called soon on watch wake up */
                 d->be_eagain_ind = i;
             }
-- 
2.54.0 (Apple Git-157)


