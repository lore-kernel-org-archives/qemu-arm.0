Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B771606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 13:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AknXUSik
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdSJz-0003sJ-UM; Tue, 15 Dec 2026 08:12:01 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJq-0003lU-8z
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:50 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJn-0002HH-8F
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:49 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4bc39f8eb98so5921585e9.3
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 05:11:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340305; x=1797945105; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=i4kGyypo9szfeykU7birAl6t3Bp0A6Xx1QJmFvFvi9s=;
 b=AknXUSikBRD6M7TPofSUe46KOFPJdjSwluAgVrJ5Gy4LDUTPYMb3+LNi1CuCEK4XUe
 tBFZcg6gEm7vAxXIbPpCjcB15+3yTDaNcw131US7Dd5FeVo7aF21ujfdvI7DrssCUDsO
 VlL4BHXrcxFKRLSiz2uvSO7y0zbaCi4dD/OtUX51SAab1M5LW5qoRqFh+csNGfbO0g2h
 XMOasHD31YPgzBZOVGo6cUY4wi+izwMm7+pzmTA8oYH4C1GPcFa+b8NmP6IutyQ8cew1
 EQ1i9tzigGNlm54E4mChb1WoR215T8E/B/i96nKh3i/uIl1pSO+nZShutM/9drdOUxTb
 QKzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340305; x=1797945105;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=i4kGyypo9szfeykU7birAl6t3Bp0A6Xx1QJmFvFvi9s=;
 b=qSpDj0N59xXdXhZ/8vPPdwONhsrDmb1UiZFeDrwTucUi8m1mzXy7pedYhcIMTgxu3x
 a2tZ1HCIHDTfUIIDfnIaN7Xo470gdY58CLxlCZNOqweHij2x78xrkGjXuYKPw9aMBCcQ
 bAki3DHvHg1uNX25rDxmDjMw3nMg2drbPdZfoiZYjV74p3TiPVSTwMtmBvSw+n/mBHNy
 k83nDf5wDL6SiJwi4jHE6wwI0y+qp7VkdllP8WnKzSkGm6UnLvuI6y7X3UjKou1MXvAY
 wUhkWu0x2Oo7e01l+s7ShfhtukTUGNN1aFfepEyVr+gDCQp/EHV6B6GUC1Cjy1CEYJow
 74yw==
X-Forwarded-Encrypted: i=1;
 AL+hErEj8qK6ZokibNo6/ZgEL4+jzGmQL6C8mjVKfB8lpsb3RFvol5P1vRzJmBz/oTK0MIC7etKk+A0Agw==@nongnu.org
X-Gm-Message-State: AB4q+uHFv1y3i2hNbMilsVjURJmFuY8S8t5qgiGb9AR1CaNI1Mz/9YSV
 YyFURK9s1zPBcDqCJ10Nzc2+1hr4s/anbcYdWr6Wl86Jag7NVHoKwdXi326Ydl/feQcz6jmlsFg
 vk9EmXLU=
X-Gm-Gg: AZFdTZeAOfhqtE81bJ1a6UCJ9U3t/3EeCtxcC7ASGiJAbYbZyv382OAgYAYlHcoHkG6
 wjh7QozSfw3YsWyJsjiwj2lk5sk4bRcUEXxNSrKnA1KjiI1PfDp3nHBzS0c3kdC4Ah/o/WiT4mc
 xTV9CckZoXgkwVLgS8SMcYV48ItOs2zqmrcwzD+CBR0ZvZcqHcKxTfnII0pXwehBXE51PzFAp3W
 cbc/eHCW0TvKKpQYygYHgfbDQlcntJziaGjkBO2vTRhtvKUOwkO1e0bMcgsnwAozmBtl34e3YZz
 xSJQIV6WdOBdb1uWLKO6jnTbUI8fYawG+wKv8/rzT6PhoyWmfks++kUTQccT1mbXJvEexWZIgq0
 gHv59ZlrYr/n68nR0CZ7ASlPT0zKAVq9SVFyVnCRGRQdrMhDtLEEQxxaXOkFUQ6TPWQn8ly/wsM
 TJYy5t6Yz4qUNOi95EKM+ZDUUqmUGSIyE4rRQTOfyz73/E4fLSAEZ77ycLuarpCEl7kiuuSkPT+
 yfBqoJJBkFpxGLz9c5DrpKZaaXlUI1TB6ZNegVO5HIIWLhmtMFTyOr3Vkf4p2ICaH3Bmb/+sin2
 vvDuqqXfh0wuShlcI7kMqI4aDjAfde2ogfYxHotLh+DY71KRcRih0EIaaZcxwmW4X85yLqemjji
 zdb3qQaZ0ArnR1I215NteRYWbzsOb7MAhk3yMBgrZtDbBE2sVzUyqm6RKhM64c3jsGQwQW4qxZ/
 M0+kPUL8AveOU2fg3veq90BA2DpOU1rRKylh2+YaqPfPlNwJ/hhrQ=
X-Received: by 2002:a05:600c:37c9:b0:4bb:e306:b046 with SMTP id
 5b1f17b1804b1-4bd8c4fbe41mr31790615e9.27.1797340305377; 
 Tue, 15 Dec 2026 05:11:45 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.44
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:44 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 1/8] chardev: qemu_chr_write_buffer: return 0 on EAGAIN
Date: Tue, 15 Dec 2026 14:11:34 +0100
Message-ID: <20261215131141.45430-2-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
References: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x332.google.com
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
 chardev/char.c | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

diff --git a/chardev/char.c b/chardev/char.c
index 972550ba1f..57609690c7 100644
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
@@ -164,6 +179,9 @@ static int qemu_chr_write_buffer(Chardev *s,
         }
 
         if (res <= 0) {
+            if (errno == EAGAIN) {
+                res = 0;
+            }
             break;
         }
 
-- 
2.54.0 (Apple Git-157)


