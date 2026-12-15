Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB662606A321
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 13:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=roPI0l/j
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdSJq-0003lS-2j; Tue, 15 Dec 2026 08:11:50 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJo-0003ki-Qr
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:48 -0500
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mohamed.mediouni@linaro.org>)
 id 1xdSJm-0002HA-M5
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 08:11:48 -0500
Received: by mail-wm1-x32e.google.com with SMTP id
 5b1f17b1804b1-4bd81927addso6974665e9.2
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 05:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797340304; x=1797945104; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kXz0BmQ1/G+SEj2BSzASwRONThAKid6jtC84wdVQGjI=;
 b=roPI0l/jca6ck6LVRIyCAi17i/sS72k6mYqGN1N3tq5Stkf8yL9hD9ruMHbNaGSLfk
 TASCvuvR++DuM2zJwfA+TXtMXb//x1vjuoJLlPTaejQP6ecEtRuO3ALwiNMwcvr7zJfy
 KDpfSnQVv3IlhpZwOX9KyxYpu3OZC+wsvb+ZggiaSG4K94mkBXG9IT2VM6SjA4EfwZ+M
 mEoYqsNkvuq37neeuqRShW98kPY0yY5EB/qZDse294uuPqKuwLXl09vbwSt/GCyDhRBg
 FYDWoEHe2J0AHM/+oinNn0fk60pxIU31RpkGMwze8+hSTuF5M0YUaNmISbhmZ7Co9sbR
 NJ8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797340304; x=1797945104;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kXz0BmQ1/G+SEj2BSzASwRONThAKid6jtC84wdVQGjI=;
 b=HVsDK8S78VvRyNjJz3ThPxl9ceylFZWaNUHJoA1eF6P9cVDdO14pi4+BpfwyRMC0Xj
 jGOG5OLGxyRiDzFFgzeWklCXZSg7KIT81whX8oRMYBgecdboDDICViMarty62nrkW3vn
 b9rnc6ZV2p0alrAw7aiCplb1RF/EXNAbKEVEMLxp/Ahq/1Sy/pGwRjoEF5XEbERmdA+l
 Ciav0peLyyrcZ0EJwopBD6w+Vkoe/GJH5hnFWN8sTQ7mxfE5vNrUUUFMZdTE1UUC7lf3
 SPYB8BTJPFVVzR+w82DSoPt9EiLbgA2icReIVSc0s1eFb5FyXK2y5XQbYWWxyoUoFUcq
 tNLw==
X-Forwarded-Encrypted: i=1;
 AL+hErGp6ATkC2g6GmkGbDZDjEzJ4WV0ibG528MG5w8VxWLFxS/ucfIWnwdPhTsx00VnF9hiXtZl2l5ffA==@nongnu.org
X-Gm-Message-State: AB4q+uHlUMhDWeTDahC5OqzxXCteL3E73h6sEjJpkXxIQdOKWg9BoEJS
 tX/wjaqFAnSDN6/CztZca9PP33LKp7WGepet99PM5Yh2stovIf9yww6i1xb2x6KOgXA=
X-Gm-Gg: AZFdTZfkOsaMO3xu3jPXoe6WMKQQ99I84SOPxw2dGCger9qEHPaNBGl0gjltUtUbVSV
 KPaM2+804VeFPLDE1OF4g7JyJSkJ2P9umwCUjwWBlrE9T679QZXegcEQxFhBeiaabtIN4VUmvHh
 hciM4cuBucnKbMTEeIi+HTo5RG+4vGjH04p55NgmchUXYLEJ0CU5R5hIPEUAjAzBuwYTzveYpGr
 wRadVpIEg+c15Y+iqhJnh6TOf7ArAeBE1BOwNPpNsUQuA71zQnSENx7op+VDO8Tc8dHN/L6TdgO
 ImlUwLHKH1x9oV+CRXWPxAyvl+g858AI4xTWJtSxXFjXzaXl1/7tl6vyXNnEu7da677GgN29xQ3
 xu/68s1zU3alCQ7B4boZ/GZXaArhsAutfcAxGeC6wF2ulXOs7J14VAv9uNRhLrWvEIra0TrcCqX
 DPIA2gCFfS78EWXXqQs8nyOoeSfVvVmVqiFfas7Vifw8sgv6VwtDYwGz5p+DBpy42znnViepc/n
 Mt69EcT2hUDJv03IPE4yG27eM7WblUo9DdzRsCEsClImbLTvnQUXEA0SgyojXblPVu3rs7y1nkN
 kEPLJk3bO4g1VXEbNUj6RwoRlheg6CPotk2zIxpKiZhLuz1SovAbCM2+lsWE0WhQYlLRgjZzulV
 V7cNQAU8Zt12wY2L22O3Lm5+fLMTqN8bdUVYJ3/IUcA5Y8WqPDMLLGNfP0Nu7qiEJDgUI0TibmE
 Rozd2vq0WVD6A3tbo9Z63xfZ4sybkpXC8FFBaQ6oxCNpMpS/TNxqk=
X-Received: by 2002:a05:600c:4e16:b0:4bb:7347:d5df with SMTP id
 5b1f17b1804b1-4bd8c2de040mr33864665e9.13.1797340304358; 
 Tue, 15 Dec 2026 05:11:44 -0800 (PST)
Received: from localhost.localdomain ([46.189.47.18])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm45105065e9.5.2026.12.15.05.11.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Tue, 15 Dec 2026 05:11:43 -0800 (PST)
From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
To: qemu-devel@nongnu.org
Cc: =?UTF-8?q?Marc-Andr=C3=A9=20Lureau?= <marcandre.lureau@redhat.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org,
 Peter Maydell <peter.maydell@linaro.org>,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Subject: [PATCH 0/8] hw/char/pl011: Implement TX (async) FIFO to avoid
 blocking the main loop
Date: Tue, 15 Dec 2026 14:11:33 +0100
Message-ID: <20261215131141.45430-1-mohamed.mediouni@linaro.org>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2a00:1450:4864:20::32e;
 envelope-from=mohamed.mediouni@linaro.org; helo=mail-wm1-x32e.google.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

This is picking up again Philippe Mathieu-Daudé's previous series at:
https://patchew.org/QEMU/20250310012825.79614-1-philmd@linaro.org/

with some changes:
- adding a patch to return 0 on EGAIN for qemu_chr_write_buffer
- changing the TX FIFO implementation to create a watch callback
dynamically when it doesn't succeed the first time

--
original cover letter:

Hi,

This series add support for (async) FIFO on the transmit path
of the PL011 UART.

Since v6:
- Incorporated Peter's fixes in corresponding patches

Since v5:
- Rebased (few patches already merged)
- Do not forbid disabled UART/receiver (Peter)
- Use fifo8_peek API for wrapped buffer (Mark)

Since v4:
- Rebased (loopback)
- Addressed Richard & Juan migration comments
- Split in smaller patches

Since v3:
- Document migration bits (Alex, Richard)
- Just check FIFO is not empty in pl011_xmit_fifo_state_needed (rth)
- In pl011_xmit check TX enabled first, and ignore < 8-bit TX (rth)

Since v2:
- Added R-b tags
- Addressed Richard comments on migration

Since v1:
- Restrict pl011_ops[] impl access_size,
- Do not check transmitter is enabled (Peter),
- Addressed Alex's review comments,
- Simplified migration trying to care about backward compat,
  but still unsure...

Mohamed Mediouni (1):
  chardev: qemu_chr_write_buffer: return 0 on EAGAIN

Philippe Mathieu-Daudé (7):
  hw/char/pl011: Add transmit FIFO to PL011State
  hw/char/pl011: Introduce pl011_xmit()
  hw/char/pl011: Factor pl011_xmit_cb() out as GSource
  hw/char/pl011: Trace FIFO enablement
  hw/char/pl011: Consider TX FIFO overrun error
  hw/char/pl011: Drain TX FIFO when no backend connected
  hw/char/pl011: Implement TX FIFO

 chardev/char.c          |  18 +++++
 hw/char/pl011.c         | 162 +++++++++++++++++++++++++++++++++++++---
 hw/char/trace-events    |   8 ++
 include/hw/char/pl011.h |   3 +
 4 files changed, 181 insertions(+), 10 deletions(-)

-- 
2.54.0 (Apple Git-157)


