Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42FFA606A327
	for <qemu-arm@archiver.kernel.org>; Fri, 11 Dec 2026 00:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=cZI3f6q3
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xboBh-0008Rv-8R; Thu, 10 Dec 2026 19:08:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xboBR-0008Qf-Hv
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 19:08:22 -0500
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xboBP-0005qN-B0
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 19:08:21 -0500
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-cc758830601so296957a12.2
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 16:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796947698; x=1797552498; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=3bNhCIVCTRZsXduLWo+rDLf3Kf7QTKmghxx4QGFr3og=;
 b=cZI3f6q3r6MgwVhkB8qhwaDrCKZ2x/hqtgnL1a82EfhhVOcvufcJZysm00CryvyZc2
 oDanKXxvvgJPgkbhLfL0yzL41Vlk+eE3CM0XWwCNgrI32OekE18bJCRc17KEvgPQ3mbM
 pY5SBdamiLQ74nW7b+usXDp27UdOEQntGPy7FPztJaiLqlPWqaKe4EQ3Hr5CYvZo4d7J
 sXwSDo4DOe/D6OlrCBrzFpjTsqS1bgzIWv5Zl/OUgSoQBNzM3ixnd+cv6K8egHSe6467
 09txm14oIyUlSM1yA6wrHvLswibU5Y4Xu9rZlg0R4ErfJlFACC3TgfTTyDAXD8GqYziN
 uD/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947698; x=1797552498;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3bNhCIVCTRZsXduLWo+rDLf3Kf7QTKmghxx4QGFr3og=;
 b=b1xa98qx7lzoyD6i3VQ5+chFbYFULvexCt36QAYMcKO2YJCTFfu9ZoUHGeF/rr93c8
 +maLkDk1F59lsjshZPJN+hN76Q0CuNaBEAKenA/Wsl0tmpYMLWtQAXRk104riYBlRy2U
 PusD9b3hGWgl/6Uk2Z8HK6ujURpv3/NL2zCPXz16LDW6twOyhdCSy4OooB9XjMQVLYN8
 BIdHomhrJPks/SaP2A4yxO2dSTD3R5iZNw4uzDoZrDxDr8qn5Bf/l13JU+yRoEDQ+xJI
 uSMmufgAf/uI2vCFn4n1tLI5wtj+/ku47GgNLWutqlShltoGx3H3kusqosFCQIbkIpDN
 e6Qw==
X-Forwarded-Encrypted: i=1;
 AL+hErGUYmmFY5/DMFPJmlNV7m20RJ6rDfwvEloWt+iA6xYAao6YlADy8O/NgtwvVQ0ruieTaeFBitMXGw==@nongnu.org
X-Gm-Message-State: AB4q+uGVLZx3tED6tzDaq0rK6cU4RTid7A0uuBXCXAxX3v+b885t+1sj
 l596+Qm8kj17LsdCPNK4d28W8MiSUSfdWdKW78FEyOgfzb527V0O7ZtKl7/PLwOkcd8=
X-Gm-Gg: AZFdTZc6OfGjfPmQDyESco4KQLktUZTXJpn9niMForPvxSDicY6ESgic4utAy3xEvtr
 euHgBr78XkmePtvySIYLwKzeq77jyzbr2VVxMk2Hn0mslC/i6S6Y5jxokKYHTuOGzhQq4iOLJHo
 5uIldHZJTIY+XCTb5j4fXJFFpyOmBr3rDQtmMuEui/SC14smWf4kcJZwGTX5oRNk770Xv95ZuHh
 9FZAodTqhgxmAXgnyRPOIuZ6gtv7M3ovm1PzWLnxbAQVCURR+shXuusZ421ZSzZub8ZzYbZH+ZJ
 NN7+USpBXcvArnJxbqh3GjtrvTFmYqpVwrkQO56qz2GxGqud4VMzJILPsm8eJbR3LNYUVPkQZ0q
 tYRYlpDtxYdjB7trluOyEh+mE48yvMOwptrV09+0p782Vo8S4eqDc8L+4Vw1rkBW5ImFhaWUcyg
 nMD+MpO17nM9VMQ8cVDrjJWz6A8d/1ztOwP+/Dg3H5Q++bPi0WZGkr0v1Sz9YJjqbHCiG5NCNX6
 sM5yOiUlYdM6V2liFKdg2fjLcdDnHLyyV5YssWHlT5jVXHNoyYShLYYvUxCntZQQnzgI2ZorxCB
 4ULAuUXT2mQ90Luj629yPPHenfbvUCmCMEXFFQYgTPBBRS4UNdg6pRnajrUrTWK2Ad+9A4+HxC7
 vQzQW+kx+ImRUm0iE881kpvCRP8aoOA==
X-Received: by 2002:a17:90b:1646:b0:3b5:8f72:e47d with SMTP id
 98e67ed59e1d1-3b8ba7e28a7mr668802a91.48.1796947697605; 
 Thu, 10 Dec 2026 16:08:17 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf488d69sm273445a91.6.2026.12.10.16.08.14
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 16:08:17 -0800 (PST)
Message-ID: <fa50689c-928a-464a-bf04-fd30d0fd9e9e@linaro.org>
Date: Fri, 11 Dec 2026 11:08:11 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 07/10] target/arm: translate-a64: set BTYPE on
 conditional branches
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-8-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207154607.18329-8-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x52b.google.com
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 02:46, Mohamed Mediouni wrote:
> +static void set_btype_for_cond_rt(DisasContext *s,
> +    const DisasCompare64 *c, int64_t diff)
> +{
> +    TCGv_i64 btype_var = tcg_temp_new_i64();
> +    TCGv_i32 btype_var32 = tcg_temp_new_i32();
> +
> +    if (dc_isar_feature(aa64_btie, s)) {
> +        uint32_t small_disp = false;
> +        if (diff >= -32768 && diff < 32768) {
> +            small_disp = true;
> +        }
> +        TCGv_i64 pc = tcg_temp_new_i64();
> +        gen_pc_plus_diff(s, pc, 0);
> +        gen_helper_guarded_page_cond(tcg_env, pc,
> +            tcg_constant_i32(small_disp));
> +        s->btype_set = true;
> +        s->tbflags_invalid = true;
> +    } else {
> +        /* no BTIE: btype = 0 */
> +        return;

You're removing the reset_btype calls, but still assuming it's 0 here.

> +    }
> +
> +    tcg_gen_ld_i32(btype_var32, tcg_env, offsetof(CPUARMState, btype));
> +    tcg_gen_ext_i32_i64(btype_var, btype_var32);
> +    tcg_gen_movcond_i64(c->cond, btype_var, c->v1, c->v2,
> +        btype_var, tcg_constant_i64(0));
> +    tcg_gen_trunc_tl_i32(btype_var32, btype_var);
> +    tcg_gen_st_i32(btype_var32, tcg_env,
> +                   offsetof(CPUARMState, btype));
> +}

I'm not keen on this.  We're always doing the helper call and runtime 
check, even for the not-taken path.

>       } else {
>           TCGv_i64 pc_t = tcg_temp_new_i64();
>           TCGv_i64 pc_f = tcg_temp_new_i64();
>   
> +        if (dc_isar_feature(aa64_btie, s)) {
> +            set_btype_for_cond_rt(s, c, taken_diff);
> +        }
> +
>           gen_pc_plus_diff(s, pc_t, taken_diff);
>           gen_pc_plus_diff(s, pc_f, not_taken_diff);
>           tcg_gen_movcond_i64(c->cond, cpu_pc, c->v1, c->v2, pc_t, pc_f);

We only used movcond here because it was easy.
With the above, it's no longer easy.

So, with BTIE, we'll want to go back to using a host branch, at which 
point you've got a place to but the set_btype_for_cond_taken call.


r~

