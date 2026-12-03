Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D515606A322
	for <qemu-arm@archiver.kernel.org>; Thu,  3 Dec 2026 11:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zxqFDlO3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZ54f-0001rg-EM; Thu, 03 Dec 2026 06:34:05 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ54d-0001rB-RW
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:34:04 -0500
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <manos.pitsidianakis@linaro.org>)
 id 1xZ54c-0005a6-6w
 for qemu-arm@nongnu.org; Thu, 03 Dec 2026 06:34:03 -0500
Received: by mail-wm1-x336.google.com with SMTP id
 5b1f17b1804b1-4a207b02a2cso102931075e9.1
 for <qemu-arm@nongnu.org>; Thu, 03 Dec 2026 03:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796297640; x=1796902440; darn=nongnu.org;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=e2hwk/FC6BlGWIIuNf4mX+HjWCTQNJ5wREZL3Lo7H7c=;
 b=zxqFDlO3377+YQN8CgsIFqcBFo/UUHwaCACuf5px8tKLRCp94yHHRD82sxkaP5LZBv
 LFY8bqbS3oHcOrTPiuGMqB+v85L/zWPOsqa0hiZ4wnRlEdjIyHnHe7yBF5a0HHYEk3rW
 7NlewhdbM9eTjGM78WEtxbTp68Qn0yhkAykKaMSyzk4wSlHpXpIHixlXjznC8GWfJ8VT
 uSiHdh8VW1v0CJOnLenpQI3E3wRvgqVJ4CSXKWQJG0WLmcdnI9cIn+unyIt8DcgrvDQb
 B4ha8UArNqFj4iYmeAjv31OjzQaLsnGUf5iYdmolup50wWxh11J9v0T6smyB3te3sggm
 9EYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796297640; x=1796902440;
 h=content-type:content-transfer-encoding:mime-version:message-id
 :in-reply-to:references:user-agent:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e2hwk/FC6BlGWIIuNf4mX+HjWCTQNJ5wREZL3Lo7H7c=;
 b=azmZQO03Kc5f4tY3y10eHF5AccLa9tNOrymbD8c3Bs0E9iWy62MT4G0E+JrOK7pvrj
 ogxEff2ZKRAeq9a5y/oKHKK0yhzADp3wFhmOoo0TmLNR75AVYKii4r8+5LfwFzrMTxzb
 G+xCUBFCn6pOgn7XQWYKeUtTXFIn+CAyJ7VTKkHAmP2mv6KMgn4k2oUCHN+Dp5NnhA1R
 NT9DaXPCVoAS0Ivh2NUi8i1hyDnoVw5/Ko3rgdk6jY4V1hFInsxjX+KFQPqKb6MUVXy7
 c0Q+bPuCUVAeBB8B/tOMWPT9L0yFZoIHNzxiujTbUTld1TOIP75rOjj2tCp6H5PE9Qkx
 Uj/g==
X-Forwarded-Encrypted: i=1;
 AL+hErFIGH8TMcSCYmIWF1quSAndRReiRq1uk1xj92lPLQbZfiY1JenQQpqeTFeNhJn4NKLfDu1eC2roWw==@nongnu.org
X-Gm-Message-State: APuU4Z+A7qR3iZnznb7d0hwFaEw0BpVcPJ90EMtE3Gc2WvZhTm17epx5
 XTiqMtY/j/lZyBBtaJj0XTPDPIzSUjZ5725veHf7brTiU4uLBfxb+q190SDX+LE585k=
X-Gm-Gg: AZFdTZe7sGjj3gsPW4buNY4T0ASd5aCt8c+YsQwKdEcYrTOdPA/B8MxBoKaZYwcYt0s
 zTTCdnIbk0neZyT9uX/owK6Tzd4dbznoD1wvp1gArOESITdV+aCaKLzsIJWYKLb0Pd9SykORdBJ
 fdrUlSs8s2oh1Vftq8iDmwrfcPAAjHYXtEFXK+U/iVX3pzDWd2yvRy0VOtpHfyCYmmLw1ShxR7d
 p5Rp5pBCBG2vaxgIIKtq7BvG6Eaf1aRM9+MvAOhYU3JKVhJZZFixQed4vpxdAplaU5F67WODu68
 1p4jYJOoX6rSGvEh11kjT7yrqDkyopiB4Yo7tl8S8trAixpVMpKUoNQThfQXmvSkOQImwafIN+R
 HvHjnboVHy28k3ABLJAXLgsY/ZlP8C5pZZcbQFKahok+XvRRtnK+J/nurk5xfu1ybcT9wAuu5tU
 /fbvBA5AzCMHE/5H3Yo1IHNV2nlqe2i/hAhKLnn1v0+dgpKnRdWr0RDQwIQtM29kkG7rCgPTt8c
 vMUwnBN9ke2q7G9Zu2DZxUp3NU4ueytkS0UVaSDZ9cGhLI+kroI5Nwdvr8v2OqGpj/BKMUAMmXf
 UsTgVlqB1BeC/igSyhsUxD5TNPRlur4g/5cImravYC3LjNPzs5LbzW47yQkeJTMtG5PsBm8fRMQ
 rSMT4hHUvgWm3+XHE6rjLlMSL5vpT8wn+Hmn/cg0p2Wgz7zjV0ZpxU7aIK4vNR1q9Ihp1JqzvtG
 ShyzH1X9+8iSiGz+YNz6+JKuKeUcvTKu5qLqr05WC0DOrwVunDB3oN2WAJNI3a/QHqAhac
X-Received: by 2002:a05:600c:4584:b0:4bb:6c71:b269 with SMTP id
 5b1f17b1804b1-4bb8881fbd2mr856532225e9.28.1796297639940; 
 Thu, 03 Dec 2026 03:33:59 -0800 (PST)
Received: from meli-email.org (athedsl-4431069.home.otenet.gr.
 [79.129.140.205]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00792dasm70221535e9.5.2026.12.03.03.33.59
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 03 Dec 2026 03:33:59 -0800 (PST)
Date: Thu, 03 Dec 2026 13:32:28 +0200
From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 qemu-devel@nongnu.org
Cc: Philippe Mathieu-Daud=?UTF-8?B?w6k=?= <philmd@oss.qualcomm.com>,
 Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Subject: Re: [PATCH v2 02/77] hw/intc/arm_gicv5: Fix type of "id" in hashtable
 foreach fns
User-Agent: meli/0.9.0
References: <20261203111118.1380524-1-peter.maydell@linaro.org>
 <20261203111118.1380524-3-peter.maydell@linaro.org>
In-Reply-To: <20261203111118.1380524-3-peter.maydell@linaro.org>
Message-ID: <tpgw4m.2pwvzj7s2ul5k@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain; charset="utf-8"; format=flowed
Received-SPF: pass client-ip=2a00:1450:4864:20::336;
 envelope-from=manos.pitsidianakis@linaro.org; helo=mail-wm1-x336.google.com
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 03 Dec 2026 13:10, Peter Maydell <peter.maydell@linaro.org> wrote:
>lpi_cache_get_hppi() and irs_clean_lpi_cache_entry() are both
>functions that we pass to g_hash_table_foreach() to iterate over the
>LPI cache hashtable.  They both get the interrupt ID with "uint64_t
>id = GPOINTER_TO_INT(key)".  This isn't the right type: interrupt IDs
>are 32 bits and the gicv5 code uses uint32_t for them as a general
>rule.  The use of uint64_t here has no harmful effects, but we should
>use uint32_t as it matches both how the hash key was set and how we
>use the variable within these functions.

Reviewed-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>

>
>Signed-off-by: Peter Maydell <peter.maydell@linaro.org>
>---
> hw/intc/arm_gicv5.c | 4 ++--
> 1 file changed, 2 insertions(+), 2 deletions(-)
>
>diff --git a/hw/intc/arm_gicv5.c b/hw/intc/arm_gicv5.c
>index 5a923eae6cf..28ef3e71e3f 100644
>--- a/hw/intc/arm_gicv5.c
>+++ b/hw/intc/arm_gicv5.c
>@@ -389,7 +389,7 @@ typedef struct GetHPPIUserData {
> 
> static void lpi_cache_get_hppi(gpointer key, gpointer value, gpointer user_data)
> {
>-    uint64_t id = GPOINTER_TO_INT(key);
>+    uint32_t id = GPOINTER_TO_INT(key);
>     uint32_t l2_iste = GPOINTER_TO_INT(value);
>     uint32_t prio, iaffid;
>     GetHPPIUserData *ud = user_data;
>@@ -1260,7 +1260,7 @@ static gboolean irs_clean_lpi_cache_entry(gpointer key, gpointer value,
>     /* Drop this entry from the LPI cache, writing it back to guest memory. */
>     CleanLPICacheUserData *ud = user_data;
>     hwaddr l2_iste_addr;
>-    uint64_t id = GPOINTER_TO_INT(key);
>+    uint32_t id = GPOINTER_TO_INT(key);
>     uint32_t l2_iste = GPOINTER_TO_INT(value);
> 
>     if (!get_l2_iste_addr(ud->cs, ud->cfg, id, &l2_iste_addr) ||
>-- 
>2.43.0
>

