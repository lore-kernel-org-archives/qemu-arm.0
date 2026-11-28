Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E12606A31C
	for <qemu-arm@archiver.kernel.org>; Sat, 28 Nov 2026 16:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=KC7SFF4D
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xXLRC-0001eK-MH; Sat, 28 Nov 2026 11:38:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXLR1-0001Zs-MV
 for qemu-arm@nongnu.org; Sat, 28 Nov 2026 11:37:59 -0500
Received: from mail-yw1-x112b.google.com ([2607:f8b0:4864:20::112b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <asrinivasan@tenstorrent.com>)
 id 1xXLQy-0002Fb-Bx
 for qemu-arm@nongnu.org; Sat, 28 Nov 2026 11:37:59 -0500
Received: by mail-yw1-x112b.google.com with SMTP id
 00721157ae682-8b51389f58cso97578257b3.3
 for <qemu-arm@nongnu.org>; Sat, 28 Nov 2026 08:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1795883875; x=1796488675; darn=nongnu.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Meb7fIYlWwvLLnhadWjh4JtDDK0c6uZgWQakFhNQxgw=;
 b=KC7SFF4DgdfC9MDV+P4GA+oW2QG+/sANT+IkPpu+3vvm+YK1HNYULDyaeIG7pEywGx
 u/G9pVTZo3nhW896wrLiRb9rFayoDBFuWlgT9r8fQfWT1oE9bF20T1EYs4AMYQj/H+7I
 3IUB0/jWH1eDeAUKwWAfqZp/E0p0MXbSC/WfKqUtrzpi9OnTui90ZVinN/88BmBG34JR
 U6Fhzw5EifbkxNg/HNzs7h7u7Kf9tc5/1bIdJyTba3eRO05v3luRJVC2qNSpIji9VAup
 hSq6iHwIUBjCKtffCZVWktPqCWGx0btpNAf+zi/6k4tGlJhvDQ3aW2q5LSjsLqnY6UnO
 fzxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795883875; x=1796488675;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Meb7fIYlWwvLLnhadWjh4JtDDK0c6uZgWQakFhNQxgw=;
 b=cWPKq/ewghrZyEm8bBLo4ZPy0s+df05ygqcW+fIv8I1zHQd9tuXiXn7b2UGEKFHLdG
 MU+ScXUx2riLT83npTyIJ6gNXm2PRyVMvEFolz0ZLNw6hM3psZuEDmCeYnoWgH/p6/3I
 GQiIa5VZSj0zpiZvfqSSHf6VzVcg7JRy22diHH0EaTVrjauPikvHiuoePIA2Lt9uAD22
 QHUWtDVQphc1NZFnCxVkLLdwStPMqCTCmJADh3UJXG2/FycGCfxWbKX+ikCpgDngrV2R
 8e9oyZVHsohCFOAYIxfl/+uB93nAmcwgLl+sR/p+NPH0pooNh8s9b8rjQ2G9n3/ndQk9
 0DOA==
X-Forwarded-Encrypted: i=1;
 AL+hErHF/S0s2jGR4x/eMTgskLPLJk23cMKtKfOY9zePx58CGcnc8WCsPaB1R1REJL5NfLZgRXCymN6e2A==@nongnu.org
X-Gm-Message-State: APuU4Z/wExZSQNHvjt2jKg47bmZkt7qN/wIdA5RlQ+laBKKH3ijGl62I
 wwcm3yeKgjfpMIy0dR1yifHdEBdYBakJkkm4GqL/tDbfgyXqGT0osPBzUzOMl8lHxhA=
X-Gm-Gg: AZFdTZd3FajkOYolG7GZMbYNwyfKvSwjjHwmLiqoPNgboApxUpw4zQO4VZZoYTS/6TT
 bU7yU+z6ry0Ou2+PpwMxZEY48/AvkyF6xq8+eNdRrlricvYQmHlea/wj3ApMvnDiU4DJRbwvjnc
 KPCfwchmC8jH9TBdVLeygtBjVdemx8XhgPEC6DiGAwQqbIOwMtjMUgYT4uo1VyYOMYlhYHbIjuG
 Ojoc22tj6amj5F7nk8yy9La9/djFqjOalbSMnuhxP11qLjwsRjypAyV99x/4Mzngmm16Os0h5Dn
 w2/4432LfqGrgfLuIUaQU9qU+NExvCUbMWyt6N5Kt1NZje+g7xyL8AqGMW8SiwyPT85BbqeqXPS
 6dKcVdHUqUt7X5manW6AK+ZqUgpl8iK1xt+vS2K6E56/HBWbocsxwlD1FLyGKWxl1ejd/uvaNlT
 wLa64LmqlWviamWFzLaaHo3EPC+RV7LCuQBlB//lwvJ9nLC+/zuZyfpab215tPRPnVcQCv8mZ30
 mtdoeM3xAdet9BCnec3iM4UFf5PmHsqHxAtaj6/mvZR/AAROZtgq+M8PJ3jjqvf2rXnTsig0SuW
 Vo1qLWGUc3hv4R8hIQ5u8qQqKqQgemspulA7hiWpmm8VRA5+KtdfUqBT1FNE9LJ+fFKSILjWlZv
 Ohmli0/29
X-Received: by 2002:a05:690c:445:b0:8b5:9d75:1855 with SMTP id
 00721157ae682-8b59d751d05mr10123987b3.28.1795883875242; 
 Sat, 28 Nov 2026 08:37:55 -0800 (PST)
Received: from [192.168.2.129] ([2600:1700:220:59e0:5675:77c5:ae62:545e])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b5201ba5c1sm108442047b3.3.2026.11.28.08.37.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 28 Nov 2026 08:37:54 -0800 (PST)
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Date: Sat, 28 Nov 2026 10:37:38 -0600
Subject: [PATCH v3 1/2] test/qtest/aspeed_smc-test: Send write enable
 before each page program command
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261128-m25p80_write_enable_fix-v3-1-3868feabf9a8@oss.tenstorrent.com>
References: <20261128-m25p80_write_enable_fix-v3-0-3868feabf9a8@oss.tenstorrent.com>
In-Reply-To: <20261128-m25p80_write_enable_fix-v3-0-3868feabf9a8@oss.tenstorrent.com>
To: qemu-devel@nongnu.org
Cc: =?utf-8?q?C=C3=A9dric_Le_Goater?= <clg@kaod.org>, 
 Peter Maydell <peter.maydell@linaro.org>, 
 Jamin Lin <jamin_lin@aspeedtech.com>, Kane Chen <kane_chen@aspeedtech.com>, 
 Fabiano Rosas <farosas@suse.de>, Laurent Vivier <lvivier@redhat.com>, 
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org, 
 Alistair Francis <alistair@alistair23.me>, Kevin Wolf <kwolf@redhat.com>, 
 Hanna Reitz <hreitz@redhat.com>, qemu-block@nongnu.org, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>, 
 qemu-stable@nongnu.org, Alistair Francis <alistair.francis@wdc.com>
X-Mailer: b4 0.15.1
Received-SPF: pass client-ip=2607:f8b0:4864:20::112b;
 envelope-from=asrinivasan@tenstorrent.com; helo=mail-yw1-x112b.google.com
X-Spam_score_int: -19
X-Spam_score: -2.0
X-Spam_bar: --
X-Spam_report: (-2.0 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The M25P80 specification [1] dictates that a write enable (WREN) must
be sent before a page program (PP), and that the write enable latch
(WEL) is reset at some point before the PP command has finished.

The current tests that make use of page program send WREN only once at
the beginning, before issuing multiple PP commands. The m25p80
implementation in QEMU doesn't deassert WEL at the end of each PP
operation (so this isn't an issue currently), but real hardware would
unset WEL at the end of the first PP command the second PP command would
fail. Update the tests to send WREN before each PP command.

The current m25p80 model does not reset the WEL at the end of each PP
command. This is a bug, and a subsequent commit will fix this.

[1] https://www.alldatasheet.com/datasheet-pdf/download/22807/STMICROELECTRONICS/M25P80.html

Fixes: 3e62a32ddb89 ("test/qtest: Introduce a new aspeed-smc-utils.c to place common testcases")
Cc: qemu-stable@nongnu.org
Acked-by: Alistair Francis <alistair.francis@wdc.com>
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
---
 tests/qtest/aspeed-smc-utils.c | 24 ++++++++++++++++++------
 1 file changed, 18 insertions(+), 6 deletions(-)

diff --git a/tests/qtest/aspeed-smc-utils.c b/tests/qtest/aspeed-smc-utils.c
index 146332240d..d83fe92153 100644
--- a/tests/qtest/aspeed-smc-utils.c
+++ b/tests/qtest/aspeed-smc-utils.c
@@ -221,9 +221,17 @@ typedef void (*read_page_mem_fn)(const AspeedSMCTestData *data,
 static void write_page_mem(const AspeedSMCTestData *data, uint32_t addr,
                            uint32_t write_value)
 {
-    spi_ctrl_setmode(data, CTRL_WRITEMODE, PP);
-
+    /*
+     * Direct mode (AHB) writes deassert CS after each PP,
+     * which clears WEL. Re-send WREN before each PP
+     */
     for (int i = 0; i < FLASH_PAGE_SIZE / 4; i++) {
+        spi_ctrl_start_user(data);
+        flash_writeb(data, 0, WREN);
+        spi_ctrl_stop_user(data);
+
+        spi_ctrl_setmode(data, CTRL_WRITEMODE, PP);
+
         flash_writel(data, addr + i * 4, write_value);
     }
 }
@@ -465,13 +473,17 @@ void aspeed_smc_test_write_page_mem(const void *data)
     spi_conf(test_data, 1 << (CONF_ENABLE_W0 + test_data->cs));
     spi_ctrl_start_user(test_data);
     flash_writeb(test_data, 0, EN_4BYTE_ADDR);
-    flash_writeb(test_data, 0, WREN);
     spi_ctrl_stop_user(test_data);
 
-    /* move out USER mode to use direct writes to the AHB bus */
-    spi_ctrl_setmode(test_data, CTRL_WRITEMODE, PP);
-
     for (i = 0; i < FLASH_PAGE_SIZE / 4; i++) {
+        /* Send WREN before each PP as WEL is cleared */
+        spi_ctrl_start_user(test_data);
+        flash_writeb(test_data, 0, WREN);
+        spi_ctrl_stop_user(test_data);
+
+        /* Switch to direct mode to execute PP */
+        spi_ctrl_setmode(test_data, CTRL_WRITEMODE, PP);
+
         flash_writel(test_data, my_page_addr + i * 4,
                make_be32(my_page_addr + i * 4));
     }

-- 
2.43.0


