Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C1C9606A327
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 11:30:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Yg08dcaa
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYM3n-0004Tj-Gj; Tue, 01 Dec 2026 06:30:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3m-0004Sg-P1
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 06:30:10 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xYM3l-0000LF-0t
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 06:30:10 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4bb72b44a97so100982115e9.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 03:30:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796124607; x=1796729407; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=bYl/Qv0npCXI1B7ezVkIEaP2SuNycC28Hntwy9cqgio=;
 b=Yg08dcaauTSIFqnoj25+qxHcLvIWd5hi1mf9d/TlsvW+AYDtKWYCLkuiIp29fgfucg
 Fsr70mUN8CRyw3kjPSOjOXCUy9LEQxGy/iKkZxFgkCzz5dnkcAD/Icl2XrPJVPL85xZS
 iPqG7CTthE7l+Khu9hGTgOSJP+HrcCVfeo/9opdf50NOPzgaQGieHg+LuzxEcPATLFqo
 IJqqmNQhCgFFSRL6OuXz2rlsEWVoiX6jPtTkhd6ooE7ZS/tbvu+b4o2QOSpeJvxplIZ+
 ZNi884lPS3O4NuaAEgFsBCoNHOuWMWMdu7RyNQcH/xyCHdTmYMvumNKkmR09CJ6bEqVs
 JMug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796124607; x=1796729407;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=bYl/Qv0npCXI1B7ezVkIEaP2SuNycC28Hntwy9cqgio=;
 b=rsBB07N1hYyUNg4A1vXE7d+2d1fwtST083blnpOK0NbjVO8PPePDSTHzqDrnlPzEYU
 Mc7ctgEUzTYCwWjFt2GFGKayvxGk8vuPezQTlQLj6KK75lVoxVjQuOUYXPh3Xjgisj+D
 OHFdlc92FLhDe1mxMVW/qBYx3uZ1lvniFcy5g98rJAR3zkVHDkMrlxwpAFZOpJ5igSLc
 4fO0mIC0NaW4r73z1+iL+OvQeev+XPoPsIe1f//JFlFKmAzZ2YSJalybluQvTmc43Am1
 dySZvDTzhZFu9p23jwTbV0wZyzz09z2l1UKz7WKF0Im68IMUtoeH7A8F2MYGyDLwkbXs
 43eg==
X-Forwarded-Encrypted: i=1;
 AL+hErHARvTtn7a3B22GTI1Wb0t2aij7KTTrSUEWDdWdMgDYwKd5/s/SLTmDgg/Fj5VmYhxX9268AlbDew==@nongnu.org
X-Gm-Message-State: APuU4Z/oLbBP1PdBFNOR+u7WPFkpDwc9zxqdmrCYqKJdKv3N4RAcyfCP
 PoZvJBUxEudbru0XLQrfKKmjJbeluO4SXqpoEAOg4BDSf6WVZGF8XGKTF3k7dbE4Gd0=
X-Gm-Gg: AZFdTZcjtafGZAiarSTUbVtkDjcteDW52Wyv3kWZa2kf1P2KUsOrQgWkEFNnpZmtMvc
 06QGiKOiosk6aq6ztMuAupJhd/f79OUvh7WXabWEv4tE4fO+ukfBXW/Irym1lUVpO2FMqqMCGXm
 JPv0umQCRepxbKn7yXlL0pJg1nb1ReHXWHftzAAPpJs0NrgxrLjtKFQW3ZBMHbnUtjRu0LW69Yi
 NDpToJ/lKOBXJz07kD+a6IeVQMmTfVNpZFlVleyPLcY80X71wJF4lif41kI0A3onw1vgZUc3P5E
 J6JmmU1igLJBsBmjEugt+iLWqsD0QhD8INeFcul2d029i+jcCqTXMAwxSXIaQE7GpoSsLz/7XXs
 bb/u70mUYxNamrZwv1quFAPQkjtNvnRcg5mbLavz+HnVqLMlrLlHt5kfuULFeru7lB5Oh9F+erD
 7SEneNnjVyh5pz2gTAWrFT8rozmY2bFaQSIPY6p+AG6E7m+FybopYXD+tBtxTsT5WNkC5R3t3a+
 fxK92yD7SKatKlCt+eOPLPwuSbNKD6dGeDLP7ThBUzTYOfJfsOzJx9dB3+ZzlrwzqXyeZ6G5l3m
 fYpFawqao/FqEvHC8XcRoOqRrute
X-Received: by 2002:a05:600c:c8c:b0:4b7:6942:39bd with SMTP id
 5b1f17b1804b1-4bb88820e06mr736906675e9.26.1796124607332; 
 Tue, 01 Dec 2026 03:30:07 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbab390cf5sm582048355e9.7.2026.12.01.03.30.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 03:30:06 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 842EB5F915;
 Tue, 01 Dec 2026 11:30:05 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: Aurelien Jarno <aurelien@aurel32.net>,
 =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Helge Deller <deller@gmx.de>,
 Chao Liu <chao.liu@processmission.com>, Weiwei Li <liwei1518@gmail.com>,
 David Hildenbrand <david@kernel.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 LIU Zhiwei <zhiwei_liu@linux.alibaba.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 qemu-riscv@nongnu.org, qemu-s390x@nongnu.org,
 Brian Cain <brian.cain@oss.qualcomm.com>,
 Alistair Francis <alistair.francis@wdc.com>,
 Ilya Leoshkevich <iii@linux.ibm.com>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Song Gao <17746591750@163.com>, Palmer Dabbelt <palmer@dabbelt.com>,
 qemu-arm@nongnu.org, Stafford Horne <shorne@gmail.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 Yoshinori Sato <yoshinori.sato@nifty.com>, qemu-ppc@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 Bibo Mao <maobibo@loongson.cn>, Xianglai Li <lixianglai@loongson.cn>,
 Laurent Vivier <laurent@vivier.eu>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 Nicholas Piggin <npiggin@gmail.com>, Aleksandar Rikalo <arikalo@gmail.com>,
 Paolo Bonzini <pbonzini@redhat.com>, Glenn Miles <milesg@linux.ibm.com>
Subject: [PATCH v2 1/6] meson: expose MESON_SOURCE_ROOT to scripts
Date: Tue,  1 Dec 2026 11:29:59 +0000
Message-ID: <20261201113005.394788-2-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201113005.394788-1-alex.bennee@linaro.org>
References: <20261201113005.394788-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=alex.bennee@linaro.org; helo=mail-wm1-x336.google.com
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If we are mandating using the ./run wrapper when calling scripts we
should also expose the source root to save scripts having to jump
hoops to find it.

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Signed-off-by: Alex Bennée <alex.bennee@linaro.org>
---
 meson.build | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meson.build b/meson.build
index f8dd3926dd8..a74e82222c9 100644
--- a/meson.build
+++ b/meson.build
@@ -3501,6 +3501,7 @@ config_host_h = configure_file(output: 'config-host.h', configuration: config_ho
 genh += config_host_h
 
 devenv = environment()
+devenv.set('MESON_SOURCE_ROOT', meson.project_source_root())
 devenv.set('MESON_BUILD_ROOT', meson.project_build_root())
 devenv.set('VIRTUAL_ENV', meson.project_build_root() / 'pyvenv')
 devenv.prepend('PATH', meson.project_build_root() / 'pyvenv'/ 'bin')
-- 
2.47.3


