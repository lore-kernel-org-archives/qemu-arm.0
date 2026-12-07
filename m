Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF52D606A68D
	for <qemu-arm@archiver.kernel.org>; Mon,  7 Dec 2026 15:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GmbAhQt+
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xaae0-0005NE-FL; Mon, 07 Dec 2026 10:28:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaadx-0005Ms-DQ
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:28:46 -0500
Received: from mail-yw1-x112e.google.com ([2607:f8b0:4864:20::112e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xaads-0006mI-U1
 for qemu-arm@nongnu.org; Mon, 07 Dec 2026 10:28:43 -0500
Received: by mail-yw1-x112e.google.com with SMTP id
 00721157ae682-8b4fb5d96b3so45218437b3.1
 for <qemu-arm@nongnu.org>; Mon, 07 Dec 2026 07:28:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657320; cv=none;
 d=google.com; s=arc-20260327;
 b=ToB/mQpensOUTtIjC1nffHlEeY5QGKMeC9D3WVi/8kwWqUIuRUFxLuBrLxFaeGzXEj
 6QqMhNvP98hb0FZpsr9vKVmF/s8LFKPiH4SUut+rrGIlrfDvUwiPvbasnD9rTgvEeTOu
 pA+0D84AHdfBJPQ3YAZAyNOF9JqX1TecZi4TPtOTeS1KQRmlKlxbg61Vz3jKAhuXPw8h
 wENFqE4yX86VyOVcS1K7qrtFmvllOc59hiHFMQsSD72XJ2BFvMsX9tBbF6NXwFkykfzf
 7aHW571m1qKqwp8JL2Rqm3/aGXlK5mwozyEF3mgTeNC4ToAdvTmiTHF2zbcbwMaSt2da
 O/oA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=9lK/xPkpScenuJIp0IHGzevxH1sgs3MSvhGo/Nx6+AM=;
 fh=2CdE+tFj+46SepMEtaJvG4VZcmJjh0+PHVhkqHe0Frc=;
 b=pcceH1c/gnIKpEcKk+flIruVNgP17oMmUmKcrmKQ+PHMlqMV3E0CFb8Lyit3p37dTz
 8cRzOuS17UIRgjvf1hY6Ae8FaXFw7szqhTLKUb/L0yrOUxgLXOmP84Sz1/a0wY0fmB8o
 K11YcKI4FDj7AwcojfjHxLN9i5IZbuYt6YpLePrsXNBt2YZPNntyzp49y8sAZHozfuUa
 wg3LlPN8Vg8y4YJfXFV01nwYZGhAwgtt4+NbmLHHPjUxTTsY02pHk5iYxaEANEi/rrtx
 DS+bA8d+4LBetIaZdYhbiIo6O3YuBGjcHj0s9wxFDk8LCHBzPA20yG8l7HIk291pT3Is
 Vweg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796657320; x=1797262120; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=9lK/xPkpScenuJIp0IHGzevxH1sgs3MSvhGo/Nx6+AM=;
 b=GmbAhQt+IZi+yMlpRF5acSIFg+eDocWOyAhk68uETuRWWWwHInQgPPirl6IdZDGHEd
 DSR6AjeoSadmuiYfnuqwVIdRRpj4tzd5ZCPZEDqAZBFI7JrS03VUpNkHRV7DTGYBtCve
 nrwsYwzdGdjzpv5Rbux09PI7Sp7YoaL8RkQXJBkPULlg5m6t2xGAmFmnLrBABiADX625
 8N/0MDkzDEdthOIOHKltosYius+E1jMMLRRTTZS3I1R4YkvAeYpneio1YCbRGfeZ+o4u
 ETre8jji2+LE/hFeBtdalCUlc1JVVx0PGvdNxNiaoiaSSDxF8p0J2WP6jaQuhHoycVZF
 uSow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796657320; x=1797262120;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=9lK/xPkpScenuJIp0IHGzevxH1sgs3MSvhGo/Nx6+AM=;
 b=df7aPQEZE1Y3z2PPlt8VOCovqrF31RK42Ejrc4uP1lrqGjScNNkFa1pRTk1dyKVHVB
 iQL+utAd//FzJAPpihumA+W6KqVPOCwga8BC57z9thtuiw7c3fnwpeeh1A+vhlGHXGk+
 fUD2sEcJXM2N2DN0Cbm6uKOFc7s4fcV4PQyFVhwx07LroEc5Btu2YzkVt3bgLEw4sFnI
 T7YLD/39mmU+jVljr0VGa/PRL9f7i/LYOL1Z0A5v1SIBvc/wE17scrTpu19yUZ+tKO64
 k8b0XhdGqSIGjS1U7/VfxDURerTxqq3jXbkt2hTX/fXVh9kKMv0DDobBg3/Q42aUNcdj
 ojEg==
X-Forwarded-Encrypted: i=1;
 AL+hErGZMPwFobjREO44QNzM3Bt9VKj3TDfZziDjvhJi0GuJIDsCsc6wDr0SkuxolOgZ83igVz4+9HJEVw==@nongnu.org
X-Gm-Message-State: AB4q+uF5tlyvexPgWlXKWU/16KDvnkG4grceG6N3MLWHKvWLQvQT3bOA
 XqFlBZANUtNFUw6PMa8f2Nli0r3JEbAahvt2tGlrCcmoYHQpaTauWyXzjZ7XMQCr33A0b+i2kot
 LosSxvaMTN/shSuEBkZUwYafwF7cXMSCzPRY+LGh5dw==
X-Gm-Gg: AZFdTZethFhb+HH5OcbmHrSz77+4tU4lUH5/79ZiWEyFNTwefc1vwJr/7Kr7ulbWkHo
 hNkyeUfIwBW0YSNPyPcbbDB1flTK8DWWUCn1VJRmFVJw6IYT+0QVLHjKc0zDBmaoRAT7CuYwb04
 6clbnpD0IBJ7BJ5uVFQT/l89DuhGbRYqLwUMQu0iYZ+CtXlBpP6lpNL1Gu1oFDjadGm5g79iPrJ
 msf8y2zLXjMVYa7NojtCJ9rqSDID69DDAFK/WO+RlS82yvrZNS7AXplY8R5E9uFbhPKYjCbxaDF
 Vv94/kkmKAkDeGZTD+CV3cEWdCgrC/xyaV5NsgP8LWbBUSG79696Y6c/zvmfrRNZO0M4V5Pjce1
 so5nODieVG6EWXD8KACV+2ROoMmltL1ZOX41lp3Fua1doa4j8rXRUV8UMQDiOZSb+KzwtgMiPgy
 meDZ36yWy1dipoWcYiJ3jFDBT7u4AkXdZPiTE86gez6Q==
X-Received: by 2002:a05:690c:698c:b0:895:8474:3c6f with SMTP id
 00721157ae682-8b658c04ec9mr50002397b3.0.1796657319425; Mon, 07 Dec 2026
 07:28:39 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-feat_haft-v2-1-dca67710a28e@linaro.org>
In-Reply-To: <20261203-feat_haft-v2-1-dca67710a28e@linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 7 Dec 2026 15:28:27 +0000
X-Gm-Features: Aa3M54rMNj680AhKW5CCztd5MArcMA5F_VtT3WbnX2F0Z1GET9aoL0tFWTZNgBE
Message-ID: <CAFEAcA_JFdPqCt2bXUtSGu1ke_JnNK2gR2JTZSeYnZYQefXHFw@mail.gmail.com>
Subject: Re: [PATCH v2] target/arm: Implement FEAT_HAFT
To: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
Cc: qemu-devel@nongnu.org, Richard Henderson <richard.henderson@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::112e;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x112e.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 09:15, Manos Pitsidianakis
<manos.pitsidianakis@linaro.org> wrote:
>
> We already have hardware access flag management[0] so it's just a matter of
> get_phys_addr_lpae() setting the access flag bit in the table descriptor
> if necessary.
>
> [0]: added with FEAT_HAFDBS support in
>   <20221024051851.3074715-1-richard.henderson@linaro.org>
>
> Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
> ---
> Changes in v2:
> - Correct TCR2_EL2 case (thanks rth for pointing it out)
> - Link to v1: https://lore.kernel.org/qemu-devel/20261202-feat_haft-v1-1-eda8a1a90816@linaro.org
>



Applied to target-arm.next for 12.0, thanks.

-- PMM

