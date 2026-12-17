Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C94606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 23:24:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LZXo+3vs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeKnz-00047b-Mz; Thu, 17 Dec 2026 18:22:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnn-0003zb-QL
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 18:22:25 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeKnb-0000Bx-LA
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 18:22:23 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so862197f8f.3
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 15:22:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797549730; x=1798154530; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dH81Az6sqOOPJVem72uPKeacXvf9MCfuCSKLKXahokM=;
 b=LZXo+3vs78/Ruy4QDqcVJzVjklQRLuSHfGvK9Ly7ctuBNjRPuI616oDBXjuzvm6epq
 JW9SM4FqteL+0QOskqWUnVJ1riAjvZybz2n+Z4gwsxRQynx/9+rTRm/OEjLoF2CjU32I
 JvG7iwue4x1FnczH6A7bBxf7H1tQG75+cMvVLoCzt/MFBTPBImR2KJH+Yt/h/CpVG/jV
 uEOS3aVjFmdE8mF5iMW8z2rH8vzZlxnAXud9GWLJI0qW1rL0Sb6F+0eYbtRNyYkAtErA
 ecKj9T7TKqCJa6saSTIaBFMRVQSHA5kWVbc5fjr4qzCeMb4F8MtP+U84kBcAuN/OPeJ3
 GXqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797549730; x=1798154530;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dH81Az6sqOOPJVem72uPKeacXvf9MCfuCSKLKXahokM=;
 b=0nBtLl0s+UPVFzn9A87The6iu+CmVNVbapoVrkwhSLqq7KC3eEer/jiXbQus5Vt/Jr
 uZFxTEMKU0jukEe/oF/ot7hHfBUlFYRuZNqYL2odtraeTjb9t1k0CgrZQWff+n5awm73
 ok6v1ahWHmVZDlpCBVVYf/bMavqksV7qyV9rXHkXxiS/kQh6SELKiSmJpY4mOoYL1YdL
 i0juvSsMsZv5+EesGUvOY5obYpmJtlCyT/pJMgsoVcnXdCJw5N+gyDa67e/hMIiSuLwE
 Pt+3e34x3vQ/NQcQmYsbhiW/NvNxYlDgtLolg3Ns1zF1AZDsDjpE24cgTH9NBX7u3sG5
 pQjA==
X-Forwarded-Encrypted: i=1;
 AL+hErFHp5m3Kj3pNns/MGLvSKt7g/Q3X81dw9L02rl1FfcIb+wQhNhoA3GLgMyYCSzywe2I4ptHchRDMA==@nongnu.org
X-Gm-Message-State: AB4q+uHDy62gJirL7xwis4VY1RTQigxvZ+Vss0SNuWKGOR3j3fE3jsWq
 etqZegJuNowsHWJ9LfR7yCxlxFnq4WoKCo3ZiFlqV9XvzadKoBBM9BpMotGekRiteKg=
X-Gm-Gg: AZFdTZdiVPXP4cZnqSG/V1PkEq+zz8yIWz+p/EBrgMZVspHezDmLuJgPmT5qJ3rbVVn
 Hy4kgoquMbO1IXRr9kSYfR8FLdQ8OBNz/MDXhz8b89sGE3SGGY+vPhigzLOkDjKiKdt92CzVEK1
 sgTBHmlzZRrsJa9mJgM6fi8ed2IKqUnJVAS4PgXFfvrz6oF/9EfpiExCbYV8EuyHF0ROLaHF/Ax
 i0bz+DCHkNf5CGeyDdnQMUKe4K5BRljYyhawcYUafZerj+dbEIvc9SH6O/YU7vjRPTkdIVUKpbc
 6tEOseJxIviXIGzy+IvVdik8eBhNEhpQKOOOHD+wbXUNkca5x2KMkfVDAf4y1UJse8n9ino+p96
 Nr3iZ8W7yjKArWKWI0XQ5nAUARNotfOi58vSVAIQMEGkeOXdt/bUzPmgslqcNy1oqGX0c5ceU3X
 fcDyB2EQm45k9foFoxjLE4w+By6mhSV5F5Icj496ky4I3BgZTSmLOCuPyyqcqqCU2TzrGZ5nlAs
 gHpfWFex3BPgMPdGAnzI3jf8FxgFtu80INWOtlOkgDKlG7ZJOtm/HpSE/Ga0FTonZSjxYvWepS7
 iKhWqSKVLMfzSrN6JNKza+qoAZav1wnsmAHmRvimeuEv6y41/Q==
X-Received: by 2002:a5d:5d0a:0:b0:4dd:cb63:db6b with SMTP id
 ffacd0b85a97d-4ec1f2a1800mr6264275f8f.42.1797549729783; 
 Thu, 17 Dec 2026 15:22:09 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eb7a0f44a1sm10267884f8f.16.2026.12.17.15.22.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 15:22:07 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 2CAB25FA0F;
 Thu, 17 Dec 2026 23:22:04 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 Eric Farman <farman@linux.ibm.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>, Bibo Mao <maobibo@loongson.cn>,
 Palmer Dabbelt <palmer@dabbelt.com>, Cornelia Huck <cohuck@redhat.com>,
 Weiwei Li <liwei1518@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Chao Liu <chao.liu@processmission.com>, qemu-s390x@nongnu.org,
 qemu-riscv@nongnu.org, Matthew Rosato <mjrosato@linux.ibm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Xudong Zhang <boxzxd@gmail.com>,
 =?UTF-8?q?Ole=20Andr=C3=A9=20Vadla=20Ravn=C3=A5s?= <oleavr@frida.re>,
 David Hildenbrand <david@kernel.org>, Paolo Bonzini <pbonzini@redhat.com>,
 Song Gao <17746591750@163.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Alistair Francis <alistair.francis@wdc.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
Subject: [PATCH 6/9] accel/tcg: always protect code pages before we translate
Date: Thu, 17 Dec 2026 23:21:59 +0000
Message-ID: <20261217232203.679653-7-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217232203.679653-1-alex.bennee@linaro.org>
References: <20261217232203.679653-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x431.google.com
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

Previously when translating we would wait until the first block is
linked to mark the TLB for code. However this opens a potential race
for SMC stores to invalidate the code after it is translated but
before it is inserted into the lists.

Invert the condition and always protect as soon as we are about to add
code to an empty page.

Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 accel/tcg/tb-maint.c | 41 ++++++++++++++++++++++++++++-------------
 1 file changed, 28 insertions(+), 13 deletions(-)

diff --git a/accel/tcg/tb-maint.c b/accel/tcg/tb-maint.c
index 7b0af7b7b21..3db9cd0b1f8 100644
--- a/accel/tcg/tb-maint.c
+++ b/accel/tcg/tb-maint.c
@@ -351,6 +351,8 @@ static void assert_no_held_pages(void)
         abort();
     }
 }
+#else
+static inline void assert_no_held_pages(void) { /* do nothing */ }
 #endif
 
 void store_guard_lock(const char *file, int line)
@@ -452,9 +454,29 @@ static void page_unlock(PageDesc *pd)
     page_unlock__debug(pd);
 }
 
+/*
+ * Protect a code page before we read any code from it. Otherwise a
+ * store to a page with no TBs takes the fast path while we translate
+ * and is never seen. Once the page is protected stores go through
+ * notdirty_write, which waits on the page lock we hold.
+ */
+static void tb_protect_for_translate(PageDesc *pd, tb_page_addr_t paddr)
+{
+    assert_page_locked(pd);
+    if (!pd->first_tb) {
+        tlb_protect_code(paddr & TARGET_PAGE_MASK);
+    }
+}
+
 void tb_lock_page0(tb_page_addr_t paddr)
 {
-    page_lock(page_find_alloc(paddr >> TARGET_PAGE_BITS, true));
+    PageDesc *pd;
+
+    /* We never translate within a store */
+    assert_no_held_pages();
+    pd = page_find_alloc(paddr >> TARGET_PAGE_BITS, true);
+    page_lock(pd);
+    tb_protect_for_translate(pd, paddr);
 }
 
 void tb_lock_page1(tb_page_addr_t paddr0, tb_page_addr_t paddr1)
@@ -472,11 +494,13 @@ void tb_lock_page1(tb_page_addr_t paddr0, tb_page_addr_t paddr1)
     if (pindex0 < pindex1) {
         /* Correct locking order, we may block. */
         page_lock(pd1);
+        tb_protect_for_translate(pd1, paddr1);
         return;
     }
 
     /* Incorrect locking order, we cannot block lest we deadlock. */
     if (!page_trylock(pd1)) {
+        tb_protect_for_translate(pd1, paddr1);
         return;
     }
 
@@ -488,6 +512,9 @@ void tb_lock_page1(tb_page_addr_t paddr0, tb_page_addr_t paddr1)
     page_unlock(pd0);
     page_lock(pd1);
     page_lock(pd0);
+    /* a store may have unprotected page0 while it was unlocked */
+    tb_protect_for_translate(pd0, paddr0);
+    tb_protect_for_translate(pd1, paddr1);
     siglongjmp(tcg_ctx->jmp_trans, -3);
 }
 
@@ -784,22 +811,10 @@ static void tb_remove_all(void)
  */
 static void tb_page_add(PageDesc *p, TranslationBlock *tb, unsigned int n)
 {
-    bool page_already_protected;
-
     assert_page_locked(p);
 
     tb->page_next[n] = p->first_tb;
-    page_already_protected = p->first_tb != 0;
     p->first_tb = (uintptr_t)tb | n;
-
-    /*
-     * If some code is already present, then the pages are already
-     * protected. So we handle the case where only the first TB is
-     * allocated in a physical page.
-     */
-    if (!page_already_protected) {
-        tlb_protect_code(tb->page_addr[n] & TARGET_PAGE_MASK);
-    }
 }
 
 static void tb_record(TranslationBlock *tb)
-- 
2.47.3


