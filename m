Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F59606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 22:28:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=r8CIqQKp
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYWJh-0002qi-OU; Tue, 01 Dec 2026 17:27:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJR-0002dH-JU
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:27:03 -0500
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xYWJE-0001qd-Nz
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 17:26:51 -0500
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-498f5fa5103so7369363f8f.2
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 14:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796164007; x=1796768807; darn=nongnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3ppBvFwYQpWH3qdThkzYywdXxt7gtyDbOyT4LiH3KKA=;
 b=r8CIqQKp1uUmyVgW37QTCGNnCk8rnUNHyUjv3MuuLt7qNezLUJEPHpF3Gn+cU9xqnq
 uKyTAaoYCYzGZ4JtqdC3SaO8gKw08/YP76sbJ78GEykDMt9WEtYQrK4Ay0RiDEU9/ONq
 9+srHATJEQsAQI6E/WswHJY6SLXETnD8XHicmKvryFG6Sr1TzOKghtpZdVtufIxlE/6V
 4xV3lHLDqa45vvowo5oGo8OmV35gPCfjaRGm8aFi0kE9FOg9ZkzgikVnztkJb7yLucri
 fo5ywQTqsAHbTNlpXZMg9zP8E2QgNG8Bw4r9s6BYEWrPM9ID/h/rNJP+eTntAk8gGV9l
 b5Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796164007; x=1796768807;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=3ppBvFwYQpWH3qdThkzYywdXxt7gtyDbOyT4LiH3KKA=;
 b=FVI/GazfJ+TXpH/CJaTKD6PC+fQJWaJZ8SNIeaJmceutVsRxoIJ2G6r3d8KtEmNW4i
 NLF+UBHEKu/YgpV7rA3Qdbhny08I3xggJDepubIR6ufKpMcMGs7aAgdSSpLihIABl3NX
 Z5Q9CLDLUJZgMaZhWmACqGnqz9Cw+UhEzMmFgtjjgF4ig4ZK1qxF3bg4G4wjXwozEkj0
 uUJgaX0Yhk/MuLllROriDBclg52UkcFt5wQ4YG2sWSq7a2+RCYQCUBqztByoCpnqZqA+
 E/V35PY6MlWby4XI3Q076/0/QXyp2K7ZKsf9rDEB8Z+Sz0W4WjJy+JvfsvMU3+caMdvp
 JRkQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH31aN4SBNnIXbL9mOMdwyVNiEN3ECLh0R+++MCxwAV+0mt+t0cy6BstJQaeToDIvt/k2q/t0N69A==@nongnu.org
X-Gm-Message-State: APuU4Z9mMmOneNig8M/rL3pzdjXcvWUSgIjpc0uIncDalx1xK5S6b2Zo
 dTtyT8aEAibFEebkJKEM2/7GbN9/yi+ydhWx4Msgw1ewJrcGtt7H/9l1I+cg+TtKrEk=
X-Gm-Gg: AZFdTZeOkLSyHwp/LF9jjCTPWGXZTr4RmYJYJ834kMqsWSoSXlM2kFSkcL1R1sj0Jap
 AwPcSzuaYFYnkZU7GWKboInQ2HDKDhvtFwmG3LkedmPuRPgo4nhMtyF4QPRuLYT3Rw19KJHtrVg
 pG6HcTpPGkeP4hMmyredJScrWlxz8y7iJIgWOLK7JroeaVM6MB/fOIzyoTtXlE5JhPzSV5kQtne
 0e3k3D7cIWObILeu2gxtQsf7ZdJ5R8VlQ0CazYHerVb/MT8+2tNvTnSuVDQGRM0pTJt30xcCEBX
 nmVeQsrPnekpHQlL5FaAlY3siXEN8z6V97iGn+nSTGb0zE0Raj2G7TMkkK6tATVKEtJYbmyABPs
 TPtTmb3Zo4VAlyvJzU3t9BmKpR5PiweIMFyPc3NBFHaHA77kAhgpoCTJlAoWJUpMntuP93H0b+j
 R6oPQgokRjFc0qPV3IieF1Wk47o9ZuscOfvayV9EiROgsdHkfuqjGQmpyxZvDePPW4gCQztZv8p
 M6RDQvJJij7ZsDEzuLPXXsy4iiuYMzejsjBeBxK+BavcW/Vcg5MOqfc1dmIaa3IEfwsjm1B0rLK
 hpoMEfQucwBL1XUw50XI/AVwr2fxbSe39dgjMMKWnmri/hqPYcKeC1p6z0RjkPD6jrkFe5DGvsB
 KYQ11nRryoPF66bDq/qZs+VdRe0AhPwXp5GIB2D2hS1eB
X-Received: by 2002:adf:e197:0:b0:4a4:14db:233b with SMTP id
 ffacd0b85a97d-4abb3678774mr66184546f8f.12.1796164006647; 
 Tue, 01 Dec 2026 14:26:46 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6a67f1b2sm67977856f8f.25.2026.12.01.14.26.45
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 01 Dec 2026 14:26:46 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH v2 04/11] target/arm: translate-a64: implementing
 btype_destination_ok for BTIE
Date: Tue,  1 Dec 2026 23:25:36 +0100
Message-ID: <20261201222543.49402-5-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
References: <20261201222543.49402-1-mohamed.mediouni@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wr1-x430.google.com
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
---
 target/arm/tcg/translate-a64.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
index d5e4b3a8fa..f02c623d94 100644
--- a/target/arm/tcg/translate-a64.c
+++ b/target/arm/tcg/translate-a64.c
@@ -10987,6 +10987,34 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
     return true;
 }
 
+/* BTIE variant of btype_destination_ok */
+static bool btype_destination_ok_btie(uint32_t insn, int btype)
+{
+    if ((insn & 0xfffff01fu) == 0xd503201fu) {
+        /* HINT space */
+        switch (extract32(insn, 5, 7)) {
+        case 0b011001: /* PACIASP */
+        case 0b011011: /* PACIBSP */
+        case 0b100010: /* BTI c */
+            return btype == 0b110 || btype == 0b010;
+        case 0b100000: /* BTI r */
+            return btype == 0b100;
+        case 0b100100: /* BTI j */
+            return btype == 0b011 || btype == 0b101 || btype == 0b001;
+        case 0b100110: /* BTI jc */
+            return btype == 0b101 || btype == 0b110 || btype < 0b100;
+        }
+    } else {
+        switch (insn & 0xffe0001fu) {
+        case 0xd4200000u: /* BRK */
+        case 0xd4400000u: /* HLT */
+            /* Give priority to the breakpoint exception.  */
+            return true;
+        }
+    }
+    return false;
+}
+
 /**
  * btype_destination_ok:
  * @insn: The instruction at the branch destination
@@ -11006,6 +11034,10 @@ static bool trans_FAIL(DisasContext *s, arg_OK *a)
  */
 static bool btype_destination_ok(uint32_t insn, bool bt, int btype, bool btie)
 {
+    if (btie) {
+        return btype_destination_ok_btie(insn, btype);
+    }
+
     if ((insn & 0xfffff01fu) == 0xd503201fu) {
         /* HINT space */
         switch (extract32(insn, 5, 7)) {
-- 
2.54.0 (Apple Git-157)


