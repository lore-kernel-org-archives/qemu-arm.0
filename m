Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20BD1606A320
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 20:17:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=sJmAiLqw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY7oD-0002RG-O8; Mon, 30 Nov 2026 15:17:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY7nj-000279-PT
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:16:49 -0500
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xY7nb-0003Z3-Uy
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 15:16:38 -0500
Received: by mail-wr1-x42e.google.com with SMTP id
 ffacd0b85a97d-492fcbfaa88so7441785f8f.3
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 12:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796069786; x=1796674586; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=9qIUxgJ+T4+1gQi0Gsi2y1we8bGX4X3ifGQ+Py0lkds=;
 b=sJmAiLqw1aa8c4jQLq+fO9yneU6X5ST5O43pxwsnK9Ls1zsaqo9vsmEcn/x6tYm7IO
 N0xalhITm3Y0KL7AvU4P7JRUVAwF43KuP9TWZ4efHYG2euaDOUY7lD94UIPA6uxLqS2j
 oQBYX0hzHDfF1wfxm5pzntcGsoUFbUauPK/Ta9EZCbDfUdaN8yvDaEVc9206o/SZGyc9
 Nqu7cVqbQ5kc5hXVxJr37O5Y8JqEg2dZpGUloFqZcYG5doIxJvDdhMjcTORMTmay0Y2z
 0Xcd6e4dHDIEj6qhQcOb3e8twbUip9Ypd/gHXDbQl+raPyYMfAh4QM/Yuky7xKAhgf8A
 jyZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796069786; x=1796674586;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=9qIUxgJ+T4+1gQi0Gsi2y1we8bGX4X3ifGQ+Py0lkds=;
 b=tvzER7Gik1Yykib93PmrLx1tEFDbk65jR1jbUBeFsNvHymQ5ZW/HumRzaPChiVTZDl
 h4KJ5JiL3N7FzeAHMBrmGRXLzYKz5cBuKUhSjvuvT+LBw+MNH9tR6Y8Oq3qPfLYl7e46
 TGv/IgdpygiFFFrN2paukWa+la9hNkfgoJ7e+7yFhXmpmpUowJJsxPxTzveKiMwJEW3T
 B73zFEtvWfemJQ4Mpx1np41jP53UgGC9DM4cgdQRqFuOgqBbqS8cqSeEyUcMSN58pQTV
 pzivOheivbGdSCqFIrdt6yGPGfYDqjps8l0865aiClXN6G22SbZG3ss0OTBAfRnX/RAN
 GF7g==
X-Forwarded-Encrypted: i=1;
 AL+hErFNgN0Grk7dFXF0zy99hlgyE30RDyQqr7rrKXDudKGU0iS49sZjrZ//zJFV6cYSsK+wdl/JDWnVOQ==@nongnu.org
X-Gm-Message-State: APuU4Z+a7iNlYb5Vtt9KSnVupd0HoDUSlieUtGwd0hsQgthAS1aGCMKO
 eqvWs/Dkdb9i+LWfNPXSEOX74/9KSkEVwkyMo/GJ+EkTQVl5DgoAjbTbKqTDxpVDrsQ=
X-Gm-Gg: AZFdTZc/dMt4PCQo5IUU7cIvURUingI5QHOoq2O4D7bOOstFuZjyf2wFi8fk64V62kv
 Y/BjxlkhXlFIsYqxHiV/EItBQxP+JBo+JwbvCZ4QMnwDZXc7YP9t3bLTok+m/9O68EH2sLkb0kE
 q8T9dNoRrqaoJH8qNmGc7EHweziWVcpBcbFh6dnbOy8Kv/bsXr8xartDuZYozadhMBLA0tQ/WHr
 v6zC6kKEx0guYAvDgepRB7pdi0v1Hhm5bgwkO5QuQhLKAC7f2TB4wEtrW5VXbr88+Vu0E/PzvlB
 cDbYFAiIEZhG4IhOlpxT5vGiHxuzbCuTkvYUbXLia9ewZBjlE7sZF/RdNaB61Khhg0fyjDG/Y3w
 zE4JanlOSKg6GeW4Q8fPgq7dCnwLvCT+V/jTxJR7MfvaWDG+mpUfXvYy+GkmJHPHY0rqAoF/Dk+
 vZbVbPnvumKXhmGYP3c695dcc6nC+KiRo/YjudmFESjbnfjnHoKFlSBHD2599Gl/lItHy0DJYvF
 +dQXubPbkwOA6ugBgBR34nhtPIcyNTfvmbliSsU7BmjRkWxyXsxk0PdEmcV+ezLJvQIuDSeGvmu
 GdEwIdzKR7f247J2CuveYv2cAum7Mj+44fwD2n3gLFYSL5LGfg==
X-Received: by 2002:a05:6000:4382:b0:4ac:a772:6485 with SMTP id
 ffacd0b85a97d-4aca77265d4mr68002486f8f.31.1796069785627; 
 Mon, 30 Nov 2026 12:16:25 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4b34e9c3ffesm52631918f8f.19.2026.11.30.12.16.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 12:16:24 -0800 (PST)
Received: from draig.lan (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 6D6145F8EC;
 Mon, 30 Nov 2026 20:16:23 +0000 (GMT)
From: =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Daniel=20P=2E=20Berrang=C3=A9?= <berrange@redhat.com>,
 Yoshinori Sato <yoshinori.sato@nifty.com>,
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, qemu-s390x@nongnu.org,
 Aleksandar Rikalo <arikalo@gmail.com>,
 David Hildenbrand <david@kernel.org>, Laurent Vivier <laurent@vivier.eu>,
 Song Gao <17746591750@163.com>, Jiaxun Yang <jiaxun.yang@flygoat.com>,
 =?UTF-8?q?Alex=20Benn=C3=A9e?= <alex.bennee@linaro.org>,
 =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Xianglai Li <lixianglai@loongson.cn>, qemu-riscv@nongnu.org,
 qemu-arm@nongnu.org,
 Daniel Henrique Barboza <daniel.barboza@oss.qualcomm.com>,
 qemu-ppc@nongnu.org, Brian Cain <brian.cain@oss.qualcomm.com>,
 Nicholas Piggin <npiggin@gmail.com>, Ilya Leoshkevich <iii@linux.ibm.com>,
 Alistair Francis <alistair.francis@wdc.com>, Helge Deller <deller@gmx.de>,
 Weiwei Li <liwei1518@gmail.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Aurelien Jarno <aurelien@aurel32.net>,
 Chao Liu <chao.liu@processmission.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Stafford Horne <shorne@gmail.com>,
 Glenn Miles <milesg@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 Chinmay Rath <rathc@linux.ibm.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Bibo Mao <maobibo@loongson.cn>
Subject: [PATCH 1/4] meson: expose MESON_SOURCE_ROOT to scripts
Date: Mon, 30 Nov 2026 20:16:19 +0000
Message-ID: <20261130201623.159433-2-alex.bennee@linaro.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130201623.159433-1-alex.bennee@linaro.org>
References: <20261130201623.159433-1-alex.bennee@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::42e;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42e.google.com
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


