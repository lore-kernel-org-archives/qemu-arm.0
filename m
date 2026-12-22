Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C8B606A333
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=l7QZhhMs
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxfN-0006C0-7t; Tue, 22 Dec 2026 06:04:25 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeR-0004QI-LZ
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:03:29 -0500
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeL-0001na-Kw
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:03:27 -0500
Received: by mail-dy1-x1336.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso1591479eec.0
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937400; x=1798542200; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ll4O9QTVZlf1n08ib4jfobeD12p5SxsxAmVAg/y6RnE=;
 b=l7QZhhMsIig369lBPwCdDu5rvOY9sXpGbGCakGS041iQDLaPCJwCS+GlDgBzo0+MRO
 fiRwZFl07hDalCkNw/8WKQARNhXGpX1YgzNOC0UsifYJ2eGNGAj+4rsGCGzCO6I289fq
 hLkNvgQdJbBircOYqdZjJyK4GKXNdSO4VDIUfpgr+rMBFCdOlM483pVbQO/gzSmsKyFN
 HVnb+iYAnLBWjmXorAuTSpWyD4eK/tq76TuO/Qdn97EFJA09O8AbjYxJ87UsMRJGw7Xx
 HAsgXg6F/ZewL4e/jXsyNaOJddRuOLbt4lW2u8DhJNSdPUbKUMQWMWyAfw01WflcqxfB
 EwDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937400; x=1798542200;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ll4O9QTVZlf1n08ib4jfobeD12p5SxsxAmVAg/y6RnE=;
 b=FO6b8vHdW601+NNOcb+uvQvAiwiNGR8WpV0UccfNZIYJngJ9wTdRY3XteSkZhqbFie
 f+79xe93d1kjnmUjduarAp2QdF9Gj84Ab6R3uPZQ3hzgTN0em1guoxw0p9cjOstP7AUG
 KRicxVIQWtAJVLEzqYtx2K+s0Db6Ty9gJRV5NlDSRMMwPkhirsd97cWzxrcsnOeGFrz0
 601iu0UNlS/D80c9DDoyo6N6ZhdDFlFInvojMz3uiAdWX+prJdSKWkOuDp5/1jclIaSK
 w0wb67gy6rmAJorWjfdkII8P5/sTP/fD7KvRzkrFk/hSd25K2tJbpU7tcUU1vjZURKay
 11VA==
X-Gm-Message-State: AB4q+uHHVhDjOmLPlKh1onq+ORjtnDKif2tpVRPoso0mLYwbGRS88fkb
 ggkhxlKiq38XMC/UWA4mZ1LCNQaiA6hRxYMuLe4GN8jHKkLAt8P+8jPbA2kzrfVsxd8=
X-Gm-Gg: AZFdTZcCEpp5fWGmSvV+Sr1mDAkHUfcJ4JF/4QxW5/pxbNzB3qkzqqDtWb7+mjVJUQo
 xaOOetgrvLfWDUSVgDb5won8mOZsjtH3w8seou/uOqEYgriZ7KR4ry9cpTG7wuC6X6i09AJxsqh
 RpO9yFW5XndM8C/gH44y16eLxIJ9WP1VQ2spstjZ3VYgZA4J4VqfnDh3C4ru/u+Lz7I8qxzKyc0
 wmpDCgnOry6v2TjAb+k7F2TKYbPprpyelij8RwDrnx2jKDkZrvRoF/fi1Pgq32m80bTFSg6dQ0e
 +7ESsCEsdH4OHVHRrtsQ598O7GcRIyy/zjVo+WUZot5BHoLuq83yCiExMFdVWkMSc2j1M7XdYIg
 LB7N6HOT3Dc264jNwwMS62zd29N1QQjRa3PghMESbJcVp241ct1Gvr9hvq904QBC/6tnegX/IFI
 U4W9XS2MIi3ATcyeiYY/d1H5cAUdccZUiAr6R41fMt6ymeQkhg9H0mQ+yRkoMawl1U0OHrOmhhl
 QufneUi3q4H/OO/Z4HnjYfI2nbmqfQsm3TPYqr/dfMaM/i8dPfTA/LFArGBMLScRj6de7steKYL
 crJvUBx3dsiSd9P7XL5WQHmh6paEOyMjtQpXTLNLUJ1Gm7U3rqqMTE0=
X-Received: by 2002:a05:7300:3084:b0:386:b3e6:e741 with SMTP id
 5a478bee46e88-38b27906c26mr2185262eec.26.1797937399555; 
 Tue, 22 Dec 2026 03:03:19 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:19 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 24/52] cpu-common: Validate flags in cpu_breakpoint_insert
Date: Tue, 22 Dec 2026 22:01:07 +1100
Message-ID: <20261222110135.3769238-25-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::1336;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x1336.google.com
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

Flags must specify GDB or CPU but not both.
Flags must not contain extraneous bits.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 cpu-common.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/cpu-common.c b/cpu-common.c
index fcc9bc77a3..80a4a191f4 100644
--- a/cpu-common.c
+++ b/cpu-common.c
@@ -410,6 +410,9 @@ CPUBreakpoint *cpu_breakpoint_insert(CPUState *cpu, vaddr pc,
 {
     CPUBreakpoint *bp;
 
+    assert(!(flags & ~BP_ANY));
+    assert(ctpop32(flags) == 1);
+
     if (cpu->cc->gdb_adjust_breakpoint) {
         pc = cpu->cc->gdb_adjust_breakpoint(cpu, pc);
     }
-- 
2.53.0


