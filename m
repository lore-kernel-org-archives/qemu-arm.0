Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E8C606A330
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 12:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GX1kUUTl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbdYN-0000oB-DX; Thu, 10 Dec 2026 07:47:19 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdXD-0000Wi-3c
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:18 -0500
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xbdX5-0001Ge-9U
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 07:46:02 -0500
Received: by mail-ed1-x52c.google.com with SMTP id
 4fb4d7f45d1cf-6b8627e0eb2so2799310a12.2
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 04:45:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796906757; x=1797511557; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=s3xIl489RQV+L+WkDevhaNMyEknnXT8SRBrOUkd9SiI=;
 b=GX1kUUTlQn5U8ctFLB3pPvrlR7GECWNXXeombXTE8JCM0c5oNk6ahLSwDBHb3e18o6
 REjGa7N6SG6gTftd+mYtzw2svfVAi8P0Rf2BXFiKbDnLMOL1UCItnrnGINNuk/Z1T4j1
 T65YoDNVtgr0r64YLNXEY9uZNekqLUXyc6o/qOCugvCdPM/yAW8C55izI7w2fIYnMfYz
 DBzwFBfEok8bS5gwaS1+y68iuRGCZtghEP6n0KdFUl4dtc2Om+ffovX5Ke/7gfUFuaeI
 LH2RvCQzH0zNKzBRXfZQVbSWHXYPV+dUORy1e9I1ReUzCPpWoWdVTDSLT2/TtBfYlUYz
 jMxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796906757; x=1797511557;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=s3xIl489RQV+L+WkDevhaNMyEknnXT8SRBrOUkd9SiI=;
 b=R4Hr1hYuSnEZEGOYmrNivDacOpTAWHfhcKXA6BJ6Gegc6sVjSQiO//5DsadLgYjYmH
 EYg0pIu4jFQG/ti1CVlD7ZUxA+CS57Ka4bEiig3uXiFP3cst5pxueQBSb3D5df/HN4QL
 qBGeOw1SrXvx5RdjaRayvwdCtxgPfm3IbxhUFTjxQnA6qGaEWwGuqgYXhYLKs06psp4n
 +NfDyNItuUGHaxqwmShqxRuyGDN2SDE9X0E/qeejdLxhuE3dIFeUMnKKYZSNRJOe85WK
 rMCZQtyDBKlSmzjrmWSn7ZcD1Vp32k4LOmWKYBFX7Nim6Rvp4zXhJDetPK02nuOV7Vao
 oaig==
X-Gm-Message-State: AB4q+uHs12bS0IXAcjQqldmKP4nCTsNwmVvTwJ8+Z7HAjsnZWS3oWLF9
 qgWhhxwlBePkPPwlaKSNjQUkMy61ExyRaO8GOG5Lia9kpHkl1ueuR7mxS61effBpSwA=
X-Gm-Gg: AZFdTZfeASZ18hgRdt1n9Pwly4BZW+GamJPVBiBSkpQgUVSzjY07+lAAfSeWwid5/b3
 Etcuv9JhUZqkOtjrZLkb9Lujr6QmE1+g3L1/HerbhV8J0exWOqNXl+HGmCORQOsSR7NabO7fQie
 7e2nHKdxuAyuSvFQwMv0Oj9Z9JlxHl0wLmJ6xXVcXuPBlvWReuOIPs+Bhb2+9Ky5QD7kY9AJ50y
 b/H9JZJhMDTZyp8Ftye+LGTIHT9rwVvKux3RNWFPH/DiFkCp+mk5ZocJKSuodGt5QMCFu7R8U8D
 512lAO1hchZfOzA1LJ+ZpdmB51IbuVIT+z3mXgl3mvFoBDogSTjEJL3uIICjprDySZfNpeUbBEc
 1rwElzT0m4LmiRnbaA7ECOIBGzjTI+4ccQ9U1QynMYm9I5gkXegMx7LxUczevDVYSrNx4LKiU4o
 BdQJSiDfUH6ahCmwwQ5lxuq/OWsCjRokJ3ef4PTFB251FfnhnSpFQGqZrb/uttzO3F4puR3plgk
 sREnVlj3Bn61G/QrooEFQ3k6n2hR4HDB20AIbTS6+zzxhmYsWZwZuouKqB+/SCgHlGC1TX3fN5c
 A2A++GxrXPOKXZ/usIcO04tvcGwhw6UTeGv3gL6h717yLSYlxD3RerngGLDy/bLnVyhrAfe6qy8
 oARMHSlYuARU2+kb9khaCF2GWOHy1Hm4peKD+9045tjhD
X-Received: by 2002:aa7:d595:0:b0:6bc:6dae:9b6f with SMTP id
 4fb4d7f45d1cf-6be65fc0511mr2895969a12.42.1796906757210; 
 Thu, 10 Dec 2026 04:45:57 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6be666408e2sm1702551a12.15.2026.12.10.04.45.56
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Thu, 10 Dec 2026 04:45:56 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 06/10] target/arm: aarch32: add tbflags_invalid
Date: Thu, 10 Dec 2026 13:45:41 +0100
Message-ID: <20261210124545.79727-7-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
References: <20261210124545.79727-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-ed1-x52c.google.com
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

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/target/arm/tcg/translate.c b/target/arm/tcg/translate.c
index b16f12518a..aa1723d350 100644
--- a/target/arm/tcg/translate.c
+++ b/target/arm/tcg/translate.c
@@ -374,6 +374,8 @@ static void gen_rebuild_hflags(DisasContext *s, bool new_el)
             gen_helper_rebuild_hflags_a32(tcg_env, tcg_el);
         }
     }
+
+    s->tbflags_invalid = true;
 }
 
 void gen_exception_internal(int excp)
@@ -1336,7 +1338,8 @@ static void gen_goto_ptr(void)
  */
 static void gen_goto_tb(DisasContext *s, unsigned tb_slot_idx, int64_t diff)
 {
-    if (translator_use_goto_tb(&s->base, s->pc_curr + diff)) {
+    if (!s->tbflags_invalid
+            && translator_use_goto_tb(&s->base, s->pc_curr + diff)) {
         /*
          * For pcrel, the pc must always be up-to-date on entry to
          * the linked TB, so that it can use simple additions for all
-- 
2.54.0 (Apple Git-157)


