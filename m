Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035A6606A6AE
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 14:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lTwaKPFG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdTLs-00047n-5Y; Tue, 15 Dec 2026 09:18:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLd-00042w-Pt
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:45 -0500
Received: from mail-wm1-x333.google.com ([2a00:1450:4864:20::333])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdTLc-0005D4-39
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 09:17:45 -0500
Received: by mail-wm1-x333.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso7661155e9.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 06:17:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797344262; x=1797949062; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=R8+D3ugAMRZlnAv4G6C0LTSO/tS8YgXKvBG0CYmPTbc=;
 b=lTwaKPFGGhovg1m/s4NRNqGe9FFyC/KcZlLV/hP8j4864w9/8D8t4W/a8IIoSk+D9M
 Ls5QxqmTV0ymTAKF8PiZwqKKm3ykXupdOPJrYFeDqvpoqMZyRn156BKrnqEQYghT/qvf
 1Tz2+srVWgsDe/qdNIdvCoGo0AEdmeLbkDgIAm0sy83UHF/VOD0jDJEk0y9dqNQ8xgmp
 25s2tHxJBezx9oxn3c/c4Q0xxjv52B8fSU7/tMtGxWenxS2AS+uWGNb3TNC0ZbYGHAxs
 kxvmRW4b9I3U66cgsgVe9cIr15szbWpWIFznQnE2MRhLLWL1DYz9U8kdSx4nuJAEo64d
 Q6Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797344262; x=1797949062;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=R8+D3ugAMRZlnAv4G6C0LTSO/tS8YgXKvBG0CYmPTbc=;
 b=zGTjKW7UZDsEbXIeM1wx/oNyXmrtupb0pgh//fkHvB35I6/p+F4AcoeBrgPm5hbgRo
 eZvGyC4OCbHJyQtp9Q6X2/Iubif7IhzuhZ1HQlc6b497xh18lutWpBFVn/ugb9IxPBTg
 5yPII+ovgvZh1hKms6F85CVWH5PUVJ6dHn4oW3qhkNqLHgDWKoANGMP+r8PPS7+ZdzG8
 lBxBnSimbdn6i6wyEho36NSYSHnSGRpQCwNhgiLU1k5hR89xAzGscDyV6+xPtDnJ2hQg
 Pt2XZ4HuBuybXquQ3s9RdcuX9xNzN1ceNGRlX+iy4A9SQTYVYCsgkYVleD8EFu5X1ClU
 0SzA==
X-Forwarded-Encrypted: i=1;
 AL+hErHHMic83Dgp0qRiMJ3cLzZbDACLQ3Mhk6HmGGCxnc8+HjMIUzQOLcGFd6y19ysbrLFuu8RCAKDdlg==@nongnu.org
X-Gm-Message-State: AB4q+uFxhbTCXgnD9jB5OzV6SGDGOaEyTD6Ngt/g+y2vBkMFXpYyJZT5
 l+H8SL6OZ22Ag8FCx1gxdfBUAPFvti4Iw0Ufi7Tuzbnd/zjZimTHVe36jXaTx05ECbU=
X-Gm-Gg: AZFdTZd+Cu9aS3P14YaSubg9ly2t4G/0uMwdF2n6zhc6byInzpXgV0+O+hG57R+4sx0
 /PTV2o2tXEvYtJzLqLOHbOH6uEnGyrbQ6pekrFw+NUOjD4UBMRLOzhLPbmu2dsx9LN8FyB0hPnK
 VhPkCyKUKPcjQXrGEjiQZxRRbZPAXUBDMe4RJfsSh67XkH0kUsvo6Nl4uzS+tUK2vxBEmwmrDoY
 tjcxYr9wmi6DWs052V5aPjQmGIIMQqjp5fF9/w32v/WNHI6tyhkliBUNIw+iSs27pn4f0FyNXjz
 cBfhNPH36yiqeUa69bMy2YYWh9Pdu1xn2KaInP7U7iITT/LQhK9n8vf6T45OwQ97xy6YMClO4wJ
 wf/y0wx5epnI2QP6XAdWM+GTzUPC1DKSfZn/J9xVb4YERWeHevOq3otOVHVBbSzUhJMNPUS00Bk
 9YcM3YEl3+8VXAq1XMo9ps5G19Jrg8Rr5nK7KGH5wb7hneSZzJg31puxrJv5VvIsPbZyxIie3W+
 1y4fMu98vkWxWcg/TBPfiwF/fbKnC1fhaEEqtoZcvE5EngOt6GL9d9dAzB1PF+GfjsWKcvK6wyZ
 QpGg+H2mgL/vJanQrZ8dX+RC0wlQAm06aMpzvUEiro1GW8Ce8AySjnb4EvZM8fWCo1ch/ibgvCt
 T+5AcuRb1M64XyOEWr2FkziyUO26eEINMd6ySJJArqSyaoOuz3GvQ9q/4OHst9SETw4zsoKUKLF
 Pc9im/4zPHesglxlJhEfsSf+Kj9k1LyNVD0jtJSkhVD/CSyWDyaK4=
X-Received: by 2002:a05:600c:1d06:b0:4a3:5991:718 with SMTP id
 5b1f17b1804b1-4bd8c2d96acmr44802385e9.16.1797344258949; 
 Tue, 15 Dec 2026 06:17:38 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb891csm53949185e9.3.2026.12.15.06.17.38
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 06:17:38 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Paolo Bonzini <pbonzini@redhat.com>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 "Michael S. Tsirkin" <mst@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 02/10] chardev: qemu_chr_write_buffer: return 0 on EAGAIN
Date: Tue, 15 Dec 2026 15:17:26 +0100
Message-ID: <20261215141734.52419-3-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
References: <20261215141734.52419-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::333;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x333.google.com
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

In the specific case of an EAGAIN, 0 bytes are written but
that's a transient expected state instead of a failure.

So in that case, return 0 as the count of bytes written.

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 chardev/char.c         | 20 +++++++++++++++++++-
 tests/unit/test-char.c | 11 +++++------
 2 files changed, 24 insertions(+), 7 deletions(-)

diff --git a/chardev/char.c b/chardev/char.c
index 972550ba1f..b402ddfa73 100644
--- a/chardev/char.c
+++ b/chardev/char.c
@@ -142,6 +142,21 @@ static void qemu_chr_write_log(Chardev *s, const uint8_t *buf, size_t len)
     }
 }
 
+/*
+ * qemu_chr_write_buffer
+ *
+ * @s: char device
+ * @buf: Buffer to be read
+ * @len: length of @buf
+ * @offset: Offset
+ * @write_all: Retry until the write is complete.
+ *
+ * This function returns a negative number in case
+ * of an error, or the number of bytes written otherwise.
+ *
+ * EAGAIN isn't considered as an error, but as a write
+ * of 0 bytes.
+ */
 static int qemu_chr_write_buffer(Chardev *s,
                                  const uint8_t *buf, int len,
                                  int *offset, bool write_all)
@@ -154,7 +169,7 @@ static int qemu_chr_write_buffer(Chardev *s,
     while (*offset < len) {
     retry:
         res = cc->chr_write(s, buf + *offset, len - *offset);
-        if (res < 0 && errno == EAGAIN && write_all) {
+        if (((res < 0 && errno == EAGAIN) || res == 0) && write_all) {
             if (qemu_in_coroutine()) {
                 qemu_co_sleep_ns(QEMU_CLOCK_REALTIME, 100000);
             } else {
@@ -164,6 +179,9 @@ static int qemu_chr_write_buffer(Chardev *s,
         }
 
         if (res <= 0) {
+            if (errno == EAGAIN) {
+                res = 0;
+            }
             break;
         }
 
diff --git a/tests/unit/test-char.c b/tests/unit/test-char.c
index b88b557133..dbc8b05fec 100644
--- a/tests/unit/test-char.c
+++ b/tests/unit/test-char.c
@@ -668,20 +668,19 @@ static void char_hub_test(void)
         g_assert_cmpint(ret, ==, 0);
 
         /*
-         * Write to frontend, chr_be, until EAGAIN. Make sure length is
+         * Write to frontend, chr_be, until ret == 0. Make sure length is
          * power of two to fit nicely the whole pipe buffer.
          */
         len = 0;
         while ((ret = qemu_chr_fe_write(&chr_fe, (void *)"thisisit", 8))
-               != -1) {
+               > 0) {
             len += ret;
         }
-        g_assert_cmpint(errno, ==, EAGAIN);
+        g_assert_cmpint(ret, ==, 0);
 
-        /* Further all writes should cause EAGAIN */
+        /* Further all writes should cause 0 */
         ret = qemu_chr_fe_write(&chr_fe, (void *)"b", 1);
-        g_assert_cmpint(ret, ==, -1);
-        g_assert_cmpint(errno, ==, EAGAIN);
+        g_assert_cmpint(ret, ==, 0);
 
         /*
          * Add watch. Non 0 indicates we have a blocked chardev, which
-- 
2.54.0 (Apple Git-157)


