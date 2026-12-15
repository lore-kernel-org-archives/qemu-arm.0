Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8297606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 16:39:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgHiCIO8
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdVYZ-0006ng-AY; Tue, 15 Dec 2026 11:39:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYT-0006mV-Eb
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 11:39:09 -0500
Received: from mail-dl1-x122b.google.com ([2607:f8b0:4864:20::122b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <boxzxd@gmail.com>) id 1xdVYS-0006pD-0o
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 11:39:09 -0500
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so1262970c88.1
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 08:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797352746; x=1797957546; darn=nongnu.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=dgHiCIO8h6ZXDYYb34QghnXfzP+Fjyt1dQEnMm798RYyK0XGEBWNRkafUOlzlZcWJH
 SA7inmxEZ+1Odbuyj+9/7gRuQJqPB5JWVrIlotXGWqXeYkdfM140tY9rFYDr4Doack/Q
 pIvFvtbsEneke2niIhFKCX0/jwrO9P4GwlGRyGHC7MIwB77iZ6qPNpXu0A6hWpQQyvV/
 ywDBC6GeQB5Ltgx0b/HtAor/0dwRVWypJfCRBE4CHArboXJtfk2Th3tGIY1vgb3lYgoV
 4aHTD6n64Qi4xFFIS79yG11IRxCoa+AGDQWd6II+Tg4Vbe4J7I3ts6Gx0keKji9rm2XK
 RD0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797352746; x=1797957546;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FmKg/U5+k06cAWNTuKpuWbfysL7lSvaDrnTnIuA1zcw=;
 b=TeGOst36+3+6SaJI3CTvzt2MMaikM2AZ1f6sltR1pFfi+8bCPWSFocF/GxTmAAgskc
 ws9KjyV5HsuS64LDEt67YE10aPBkRTSTKcIBW0xQ49gOqGX5lty3u/7p09RnGWnjOtiG
 whcGfFkrg13RK+0wF7PUXnjJ8ATfnWiOP2vD3nC7WV4nRyeUTbDMvA8LhcQlpS3GPcpP
 cEjrH30ynVjn29CW/AJiGFqGZEXwdUHCsgZezY2sAbAjI+9UA0uVT3pFvl5+HxQ3DiQi
 E6TZOyEXnv2nHkyHtdWEOt6MUlpzcOT8pKCqFE1ry+8KzZJ+SS38120uWBXDp4ZsWYEf
 pOEw==
X-Gm-Message-State: AB4q+uGDC0V+BdFnDVe/x71T47oFtwSV8Lm3yIvW4dijI0cs1SlD+5kh
 TnGMKAIrxhFek2EwsX3iuh8pKtpXAl7IgbmJCFT1oqBmLdHvW8r66gHA
X-Gm-Gg: AZFdTZcgTfNUERVzTlxavy2PutUFpEy+cB6eQ2m/o0I5KN+HMVpnQpoy+osiqLp/fPD
 mkEoLB+Dj3TY5eNiENEAtkH+1FxbMQ1O8nGbQSRqxHFiz/zgk/6sJlRG47nlwojkfEPvAwnOnWV
 OxJ0849Scc8OL7H1HUG/DwkxpkQoQ69o/7Bd2PmdvVVzhKPKBp1NxXS6H3YglHjRCG4z7w1awFY
 /GA03399goT3c/PpZZLIUL6t7mQ+guRsCvcmXQ4G5bId0fbm7rmbSQWTZqkEHBgGLWCnGs5kvQz
 GhfwteFYLMBsRQ34HBGtDlOdmojvBJGLkhVqkSlGPHb9dC9dGYl9McgZVBSBDnJqVT7vk7J1mNp
 MXBeThVSADxhyto3qAENBIJZsO7gBL2eoiBHejufnmta20yqbDhsRUUEyaytrn3NmnjTDO39Skc
 lOCcHKAQQtoQhwz9rSOAxsjkTNFrEZiL7PbkgYJoEN0aHNeqUYDDfuEHZIcO97Pm/2wYPgR8DWL
 mk8i7mBmfw1vf2vse/AdL15z4m5XCTeqyURX0orfV52zee9YxG3u1AzTGoTHzPOcrbamQdBnjeB
 lzTntBnwva7lE9fb6w995+dCqg==
X-Received: by 2002:a05:7023:c9ca:20b0:1b2:42db:8a54 with SMTP id
 a92af1059eb24-1b85d8cf40fmr28789c88.23.1797352744818; 
 Tue, 15 Dec 2026 08:39:04 -0800 (PST)
Received: from [127.0.1.1] ([144.225.124.35]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b7841a6739sm4772788c88.6.2026.12.15.08.39.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 08:39:04 -0800 (PST)
From: Xudong Zhang <boxzxd@gmail.com>
To: qemu-devel@nongnu.org
Cc: qemu-arm@nongnu.org, Peter Maydell <peter.maydell@linaro.org>
Subject: Re: [PATCH v2] hw/arm/armv7m: Register reset handler for all CPUs in
 armv7m_load_kernel
Date: Wed, 16 Dec 2026 00:39:03 +0800
Message-ID: <179735274360.3405724.16892102199589932935@gmail.com>
In-Reply-To: <20261204173333.2007543-1-boxzxd@gmail.com>
References: <20261204173333.2007543-1-boxzxd@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::122b;
 envelope-from=boxzxd@gmail.com; helo=mail-dl1-x122b.google.com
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Friendly ping for 12.0 when the freeze lifts -- happy to rebase if needed.

Thanks,
Xudong

