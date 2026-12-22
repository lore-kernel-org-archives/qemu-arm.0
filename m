Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17974606A334
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 11:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=hL25nrsC
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xfxeu-0005B5-9e; Tue, 22 Dec 2026 06:03:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeI-0004Dw-O0
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:03:19 -0500
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xfxeH-0001lh-1d
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 06:03:18 -0500
Received: by mail-dy1-x132d.google.com with SMTP id
 5a478bee46e88-33bf40b0c8bso1591366eec.0
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 03:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797937395; x=1798542195; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ly//GgsZBF0Z909+aurgZJG6htWMxeLNbMajBHfYGxE=;
 b=hL25nrsCfu7TitXYzO0WG+N5hkzqzWgHSevmICfaz22HT/jYxi+GQF5RihJbcBEXrD
 G3u0GlKf+/9iJiRnzyoHujhQsBnO3OGfpcdur2aZdDqrANhOQoCEYEYxmzhfqE/KSyhr
 jAMeCtLPQDdJsUBUS5aFOYOgwYSeWumI1u55KCyXA5Lyn0xnplHO4zCwb7NUdf1dnXEn
 E1HvSPam7kHKK8XnmXBVd+PwvOjdTdQwE8kX4Q3wCdwOngzFs/aX4qoutcy+SkbZzamp
 Cah7tmUiM8kyjScYvZ9TWrQ33CtWVyEaYHllifa4tH6EcMsirn6wpQ1e0yf7egCLambm
 itIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797937395; x=1798542195;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ly//GgsZBF0Z909+aurgZJG6htWMxeLNbMajBHfYGxE=;
 b=o9jMKgHUTNiUtUSQdcncqT4a+9guUqzKLIsIxR6lmUJJx3Ayuup3yM5D8RKw4P//k4
 nFUTLKK4j+r19R7ENGIiZ78n3P52Aa9v3h7kzjHw5eD680PIFX8ip0VDrWeciQYS3dDv
 BtdW4ROjDB0HVOoyG9S3LpVEx02E4om4DNDQV/utinSnzdTZaU1yqCN6NJibW5s57ESG
 qu4Ib54RVEr+aOVBWjcDfDnRZ37YJeUeZw74GAMcB3KV4J2cqJbj/5y+a4BjeYkz5gsP
 z8EuyvA/+IXrSW5C40B1IAJ4BnVGLWXdxJDQYTMdWdN2jNOa2+uiMGxlBcO4S/r1s7+0
 vtgQ==
X-Gm-Message-State: AB4q+uE54prdhLOQ2f89/lMmtFDal4vvq4EybT//anHw3FA+hAjb7wy5
 pMJofqCXBWFLjUULVt3sJjRZRWQKHZ/slb23nM3ovHU3+VqJQRoNsz6pG0YbYkqi11EZitOL9TC
 HVVi+k5o=
X-Gm-Gg: AZFdTZcRP6knce0IWmNX+spVPygEXI7yunvv02p1+ACavXrBu/Rg17HboU8Ey1iOr2/
 bG73M0iq9WcbPPGuJIhsMlhgrT5mYyXXl5uB+2kkFQgfjf4OlS9rMldEvn/4BYnql2PruAZ6aYk
 1OKR/Nj75jo6qfv+TFEC6BAgVJbyXPzzVNq2xPN3Ly7LoixYtM1KxK6NKSmyF3XvvZD/vaboa32
 buq1zdki6gWHluD8qPplbcByRDCb+x2YGylGNHseq8QTZICr10+7/8fkbKSnhUDep/MHs0QiBqN
 3uFP8ligMXIop7l+NNQhALr4IzI+4IaRz1kFNwzJ7jQhvyYxwYJSOmOzd3GjjWfEMvEVJbkL7/4
 LLf/PwmMTWA3ryum/V2lNFVSL6qFgjXgE0I/4svC0OZCUfXmuZ1Mh2LNI6TCwHgWiBSjZNB3g80
 grrJZ1OxA4ThjQug4anl243LCRZvAVfI6kWaWjhoXr3nMti3tmXTw3Vcthv4J96xg0BlW09NLLX
 C5BgLguQpl8uJdagc3ICZ/GsH9OAhXU0PRIyxExNBO4SH4Vy0DuYKibGh5fT0PNmVPDdEu5p2aT
 hZ0ObHfc7cBSm16kaqcABvKrpnVodAZ3EMxTCJdXBZkB7sDGGHt7SfY=
X-Received: by 2002:a05:7300:50a:b0:38a:65f0:2bc with SMTP id
 5a478bee46e88-38b27918350mr2268139eec.30.1797937395454; 
 Tue, 22 Dec 2026 03:03:15 -0800 (PST)
Received: from stoup ([180.233.125.199]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a3927a5sm31650139eec.22.2026.12.22.03.03.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:03:15 -0800 (PST)
From: Richard Henderson <richard.henderson@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, qemu-ppc@nongnu.org, qemu-riscv@nongnu.org,
 qemu-s390x@nongnu.org, jcmvbkbc@gmail.com,
 Ilya Leoskevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
Subject: [PATCH v4 23/52] system: Validate flags in cpu_watchpoint_insert
Date: Tue, 22 Dec 2026 22:01:06 +1100
Message-ID: <20261222110135.3769238-24-richard.henderson@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222110135.3769238-1-richard.henderson@linaro.org>
References: <20261222110135.3769238-1-richard.henderson@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::132d;
 envelope-from=richard.henderson@linaro.org; helo=mail-dy1-x132d.google.com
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

Flags must watch reads, writes, or both.
Flags must specify GDB or CPU but not both.
Flags must not contain extraneous bits.

Reviewed-by: Ilya Leoskevich <iii@linux.ibm.com>
Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
---
 system/watchpoint.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/system/watchpoint.c b/system/watchpoint.c
index 74d634f25a..d865ce078f 100644
--- a/system/watchpoint.c
+++ b/system/watchpoint.c
@@ -33,6 +33,9 @@ CPUWatchpoint *cpu_watchpoint_insert(CPUState *cpu, vaddr addr, vaddr len,
 
     assert(len != 0);
     assert(last >= addr);
+    assert(flags & BP_MEM_ACCESS);
+    assert(ctpop32(flags & BP_ANY) == 1);
+    assert(!(flags & ~(BP_ANY | BP_MEM_ACCESS | BP_STOP_BEFORE_ACCESS)));
 
     wp = g_new0(CPUWatchpoint, 1);
 
-- 
2.53.0


