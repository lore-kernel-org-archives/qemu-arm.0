Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74217606A322
	for <qemu-arm@archiver.kernel.org>; Wed,  2 Dec 2026 13:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9Xy46Qk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYknm-0006Q4-1x; Wed, 02 Dec 2026 08:55:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ralerrdirsardx@gmail.com>)
 id 1xYkng-0006KB-KY
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 08:55:14 -0500
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ralerrdirsardx@gmail.com>)
 id 1xYknc-00017e-My
 for qemu-arm@nongnu.org; Wed, 02 Dec 2026 08:55:12 -0500
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-c513a854320so1146497266b.0
 for <qemu-arm@nongnu.org>; Wed, 02 Dec 2026 05:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796219701; x=1796824501; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=D/+eDieVFTBtB++pEKrTf+qwjtcWt/pol8zMAtFq3WI=;
 b=T9Xy46QkeObh8+NvjCJZs3lneErvVv/2Dd9kfYd2pOtVnuw3KOOx0akeJv7++7GI0Y
 VwyEJ7N/cMEhGBjtEBZQuXEuIrHn220gQ34YZp7YbxyMKMc8IJEl/SSpp3csKbLrsShO
 L9QnQPPl7NaL/8gEnlcZo1qzg2y7/LgqO70okV7jBngbxVp4b8JOu8bb3vdiPJZPR2Ze
 34XVmPmSKj5J4246diD0+R9W7NQsMM0g0MslxmguwZMI7y6ESvW66U4ZExhEzLqainNo
 upPjnu5VZfDjSxwFzaIjqVuXNM6KWsxAdGKyc6Mc2goUgSyWDaY9ayDS21xCFAxf6pos
 2xlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796219701; x=1796824501;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=D/+eDieVFTBtB++pEKrTf+qwjtcWt/pol8zMAtFq3WI=;
 b=cR1m6XDQg8bxhl+w953j7lemwbvAEyZ+manJLkL2EUB+9aUWAxxH590W91zY9gEY/J
 OPut0D4xx+alrTHCDUdmvEBFQ8Hy/7rkIGFWhR6LergncPVp/99BG6vBCQvbJcWa4RNY
 Lx6A5l9trNuXgPt3dLRJxDiJ4dw7nVhNY5aXLIeDlyFuTwVldsVxZffI/9xJg4cTOvUF
 znlaa6zmrF6HbFGZEI1qtJXmxBaTwWRkMBCjHI4Ckg4a8y5F2X5a6xswKmPv+SM/jW3i
 0BH0JDDDJe77tvgeAu+dLo5sRatKu4nM6HhgLwbN03L4DlaJOiDiTQojPJJz6Ndlq2bG
 i0pg==
X-Forwarded-Encrypted: i=1;
 AL+hErHgQ1M4NgAhItoNNpeEO+uIDj3OvYq97KVVk1vn4e6fxtkMOM9rdFIOOBo/rY2/T5aXZvzPwInh7w==@nongnu.org
X-Gm-Message-State: APuU4Z/lPXidrpubFeruk6mWNi2XRwl+u08ws6eepnJZ3SFGHbCuNclX
 bh0MCU0jJnTnF7HL/bdTLVl9pRupdz/t2kIzkxgFIfdXIJwtQsKesyFa
X-Gm-Gg: AZFdTZeXUVJHzQQvY6+gAq3IzYQ28KsOAE6jVJWc4kBqV7w5rpJ5EBeAUfeqWTb4/VV
 z2y+zb8cV61wnhkoCfNXqkR3H+b4AkdiflcBMTGY2c8neiYrGGL+9tsI5VImoOXPSo7tSbj29k8
 PIHYs0prgNpEhl919+PS3MfHDHtlzBYwORRqUkQsqKH5hWswUrxe/nC0Je8Y70DjuF13V7PSkrC
 96dB+6mrI9Y66QGvVcgUmsQR4FZ8m11R9FDk1dKI6QmrMuLi/wNmxMQ3cUrLKDU3eq+Kkzb65TH
 IJfw2D7fL9zD0hlLcQ32qpFX79ksZ9s6B+kpeDAQ5FCC4+VXu1e05Er1JsnRXEbexe5DIrvBNfw
 b8B10fgmj+H1GkDpLFv6OcP7U28/7ZpoGqPYedmuIIIbc6qhnNO0FRbTQ0bZQDMULm6O2CSl1f0
 UDFlqD5S9LNxQe/WE6GFY1R+kRgNpC5yYpim8krn8ynGA6BiJqDjSuOKfQ9gVeMB/hoBIFn90fv
 f5WgKIWEgAQRa95oTxi7DyWwOy26l4x5gnHnOHvY3Zszq2SnuEoDWTuuuwmI//+R7Q0zXTWpUsk
 tLHCX0hgST9xHCwMWTqNdYKLBnjrNPwEXvWFt579anqVXoXA67gdpNbfCp2BMPWvU7AiUIzLIdS
 Tix0ADh4g9Zylu8nY
X-Received: by 2002:a17:907:584:b0:c46:c3ad:e1ca with SMTP id
 a640c23a62f3a-c513a84dcf9mr2539130366b.9.1796219701063; 
 Wed, 02 Dec 2026 05:55:01 -0800 (PST)
Received: from qblck ([163.245.50.18]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c513afc42easm1340479566b.60.2026.12.02.05.54.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 05:55:00 -0800 (PST)
From: Artemii Mashanov <ralerrdirsardx@gmail.com>
To: qemu-devel@nongnu.org
Cc: Artemii Mashanov <ralerrdirsardx@gmail.com>, qemu-arm@nongnu.org,
 laurent@vivier.eu, deller@gmx.de, pierrick.bouvier@oss.qualcomm.com,
 peter.maydell@linaro.org, alex.bennee@linaro.org
Subject: [PATCH v3] linux-user: retry ignored ELF load hints for PIE
 executables
Date: Wed,  2 Dec 2026 16:54:44 +0300
Message-ID: <20261202135444.34994-1-ralerrdirsardx@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261130225027.115785-1-ralerrdirsardx@gmail.com>
References: <20261130225027.115785-1-ralerrdirsardx@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=ralerrdirsardx@gmail.com; helo=mail-ej1-x631.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On x86_64 hosts that cannot map the preferred AArch64 ET_DYN base,
mmap() may place the main image near QEMU's host mappings, causing
subsequent brk growth to fail.

Retry with lower page-aligned hints for main ET_DYN images without
reserved guest address space. Add an AArch64 static PIE regression
for heap growth, memory access and restoration of the original break.
Allow individual TCG tests to select static PIE linking.

Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4645
Signed-off-by: Artemii Mashanov <ralerrdirsardx@gmail.com>
---
 linux-user/elfload.c          | 24 +++++++++++++++++-------
 tests/tcg/aarch64/brk-pie.c   | 28 ++++++++++++++++++++++++++++
 tests/tcg/aarch64/meson.build |  1 +
 tests/tcg/meson.build         |  8 +++++---
 4 files changed, 51 insertions(+), 10 deletions(-)
 create mode 100644 tests/tcg/aarch64/brk-pie.c

diff --git a/linux-user/elfload.c b/linux-user/elfload.c
index c188fa0..f45326a 100644
--- a/linux-user/elfload.c
+++ b/linux-user/elfload.c
@@ -934,7 +934,7 @@ static void load_elf_image(const char *image_name, const ImageSource *src,
 {
     g_autofree struct elf_phdr *phdr = NULL;
     PGBRange range = { -1, 0 };
-    abi_ulong load_addr, load_bias, error, align;
+    abi_ulong load_addr, load_bias, error, align, mmap_hint;
     size_t reserve_size, align_size;
     int i, prot_exec;
     Error *err = NULL;
@@ -1073,12 +1073,22 @@ static void load_elf_image(const char *image_name, const ImageSource *src,
         align_size += align - 1;
     }
 
-    load_addr = target_mmap(load_addr, align_size, PROT_NONE,
-                            MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
-                            (ehdr->e_type == ET_EXEC ? MAP_FIXED_NOREPLACE : 0),
-                            -1, 0);
-    if (load_addr == -1) {
-        goto exit_mmap;
+    mmap_hint = load_addr;
+    for (;;) {
+        load_addr = target_mmap(mmap_hint, align_size, PROT_NONE,
+                                MAP_PRIVATE | MAP_ANON | MAP_NORESERVE |
+                                (ehdr->e_type == ET_EXEC
+                                 ? MAP_FIXED_NOREPLACE : 0),
+                                -1, 0);
+        if (load_addr == -1) {
+            goto exit_mmap;
+        }
+        if (ehdr->e_type != ET_DYN || pinterp_name == NULL || reserved_va ||
+            load_addr == mmap_hint || mmap_hint == 0) {
+            break;
+        }
+        target_munmap(load_addr, align_size);
+        mmap_hint = (mmap_hint / 2) & TARGET_PAGE_MASK;
     }
 
     if (align_size != reserve_size) {
diff --git a/tests/tcg/aarch64/brk-pie.c b/tests/tcg/aarch64/brk-pie.c
new file mode 100644
index 0000000..a3736ad
--- /dev/null
+++ b/tests/tcg/aarch64/brk-pie.c
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: GPL-2.0-or-later */
+
+#define _DEFAULT_SOURCE
+#include <assert.h>
+#include <unistd.h>
+
+int main(void)
+{
+    enum { SIZE = 64 * 1024 };
+    void *initial = sbrk(0);
+    /* Keep heap accesses observable to the compiler. */
+    volatile unsigned char *heap = initial;
+
+    assert(initial != (void *)-1);
+    assert(sbrk(SIZE) == initial);
+    assert(sbrk(0) == (char *)initial + SIZE);
+
+    for (unsigned int i = 0; i < SIZE; i++) {
+        heap[i] = i;
+    }
+    for (unsigned int i = 0; i < SIZE; i++) {
+        assert(heap[i] == (unsigned char)i);
+    }
+
+    assert(sbrk(-SIZE) == (char *)initial + SIZE);
+    assert(sbrk(0) == initial);
+    return 0;
+}
diff --git a/tests/tcg/aarch64/meson.build b/tests/tcg/aarch64/meson.build
index 2033356..a9a21c5 100644
--- a/tests/tcg/aarch64/meson.build
+++ b/tests/tcg/aarch64/meson.build
@@ -8,6 +8,7 @@ tests += tcg_tests['multiarch-linux-user']['tests']
 # Base architecture tests
 tests += {
   '../arm/fcvt.c': {'cflags': '-lm', 'expected_output': 'fcvt.ref'},
+  'brk-pie.c': {'pie': true},
   'pcalign-a64.c': {},
   'lse2-fault.c': {},
   'test-2248.c': {},
diff --git a/tests/tcg/meson.build b/tests/tcg/meson.build
index 01c0aaf..32e09a1 100644
--- a/tests/tcg/meson.build
+++ b/tests/tcg/meson.build
@@ -35,6 +35,7 @@ tcg_tests = {}
 #           'exe_name': ['provide an alternative binary name'],
 #           'test_name': ['provide an alternative test name'],
 #           'cflags': ['additional cflags to compile test', ...],
+#           'pie': bool,  # compile executable as PIE, default to false
 #           'depends': [meson_dependency, ...],
 #           'cc_feat': 'feature name, must be present in cc_feat_cflags',
 #           'qemu_args': ['qemu command line flags', ...],
@@ -324,8 +325,8 @@ foreach target, plan: tcg_tests
       # return a clear error if user misspell a setup entry
       foreach key, _ : setup
         allowed = ['exe_name', 'env_var', 'expected_output', 'cc_feat', 'cflags',
-                   'depends', 'gdb_feat', 'gdb_test', 'plugin_test', 'protocol',
-                   'qemu_args', 'test_name', 'wrapper']
+                   'depends', 'gdb_feat', 'gdb_test', 'pie', 'plugin_test',
+                   'protocol', 'qemu_args', 'test_name', 'wrapper']
         if key not in allowed
           error('unknown tcg setup entry \'' + key + '\' for test ' + src +
                 ' (possible: [' + ', '.join(allowed) + '])')
@@ -438,10 +439,11 @@ foreach target, plan: tcg_tests
 
       # build executable if needed
       if exe_name not in built_tests
+        static_flag = setup.get('pie', false) ? '-static-pie' : '-static'
         exe = custom_target(exe_name + '.test',
                             input: file,
                             command: [cc, '@INPUT@',
-                                      '-o', '@OUTPUT@', '-static',
+                                      '-o', '@OUTPUT@', static_flag,
                                       '-MMD', '-MF', '@DEPFILE@',
                                       '-Wall', '-Werror',
                                       '-O0', '-g', '-fno-strict-aliasing',

Interdiff against v2:
  diff --git a/tests/tcg/multiarch/linux/brk-pie.c b/tests/tcg/aarch64/brk-pie.c
  similarity index 100%
  rename from tests/tcg/multiarch/linux/brk-pie.c
  rename to tests/tcg/aarch64/brk-pie.c
  diff --git a/tests/tcg/aarch64/meson.build b/tests/tcg/aarch64/meson.build
  index e3aeb81..a9a21c5 100644
  --- a/tests/tcg/aarch64/meson.build
  +++ b/tests/tcg/aarch64/meson.build
  @@ -8,7 +8,7 @@ tests += tcg_tests['multiarch-linux-user']['tests']
   # Base architecture tests
   tests += {
     '../arm/fcvt.c': {'cflags': '-lm', 'expected_output': 'fcvt.ref'},
  -  '../multiarch/linux/brk-pie.c': {'pie': true},
  +  'brk-pie.c': {'pie': true},
     'pcalign-a64.c': {},
     'lse2-fault.c': {},
     'test-2248.c': {},
-- 
2.56.1


