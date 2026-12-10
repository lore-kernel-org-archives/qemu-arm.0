Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1004D606A31A
	for <qemu-arm@archiver.kernel.org>; Thu, 10 Dec 2026 23:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=xXNXRW8a
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbnv2-0003ec-11; Thu, 10 Dec 2026 18:51:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnv0-0003e4-Lb
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 18:51:22 -0500
Received: from mail-pl1-x630.google.com ([2607:f8b0:4864:20::630])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xbnuy-0000rh-KZ
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 18:51:22 -0500
Received: by mail-pl1-x630.google.com with SMTP id
 d9443c01a7336-2f020d0169eso1396545ad.0
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 15:51:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796946679; x=1797551479; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=x5bTrxgXgcIko2DwAN9vM0tuFSXzydX64wNujmI91UI=;
 b=xXNXRW8axp+boYV1DwGYq3cF08Rzf0vF9cSIhLcUIWu4MbbZg+QyAn5a+FAONBtHjo
 G3lvG9lvxB/nRgOAS2BJXiAKVToeJVJ4TJa8drL85W5m8rG1VaoADhZZ13jS868S5WX0
 YrCCn0SQHE4fO0G5xkRjZpcVDiL+Ba5l57wNU1uIilpqX67royM5dhgLRliKhMQ9V3tU
 Vxd1GNW/bjdaYjY8CTeTRUISozR6XOvshRtHOvcKNzxjuqWKxYme5jjlJd+Uw4FzdkVb
 lQ42v3/mtXfas48ATtmKPCFwjsG7JaU3E1YOamTcrdhh6eXkE/s6z5Zm+Vhh1Ya7FxyE
 momA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796946679; x=1797551479;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=x5bTrxgXgcIko2DwAN9vM0tuFSXzydX64wNujmI91UI=;
 b=oAok5xf0b5XWoPEDjDMTEHllCgIPqjtsaDBvikFeYXQR11mUVjvvfYnk5LrHkTg/hQ
 mh7cmy9aGezRhOtLP2vhCD2NeRUMhOlx6DVF/lsLG3/SN9nuJsV7oVn6qSFPURuy2kZx
 11qfwbU4eO0SW1c/ec30ZHnlcRge9yBn51Gt35NUS0sd397LJKzPqJTy6CFm2muqXpIW
 JFVjh1CrqsV2myyrTmpv6+1XPS/QO2NWhgFrpAmbEIMlx6umBaHS7NkG19syod/yVcCB
 iw80B6CjYM2fBFJsFStkrlXDutQ4uvVXRDuN1Ov8gAOs3KMNCQi9Y4P2K59bAp9xuXA4
 5WRw==
X-Forwarded-Encrypted: i=1;
 AL+hErFQX1mUXvR0aN07jl0fFUVC7O6aEX7aXz3eP0Ex9DGrmpdd7o/txP2AKCTWV/lRA8SoC+XapUzLiA==@nongnu.org
X-Gm-Message-State: AB4q+uF5w9JQwhl1M30f5bOqvOQ4MBKaS+3fQASid1lJD+CfxBa3+muy
 JfgOH32SU23Dx54fnJxGeMOeXFRPgpaZv8D/8qTcmos2mvvyDjDU+kB7xL7MQIZvRuE=
X-Gm-Gg: AZFdTZc5ytDG5B0FAjmlb6GnLZHsm838qwtusFB+6KVQXMSG9ukazzIG8Fa0avxL6/D
 PWCRKYCeWAdq+jmf3u5QPNA8g1UEU++LqS2K8M/dhEybX9JLnNOLElkyMSkQyJ5bRtvgy+RKux/
 1X8jnzVYicNVZNC9isJof/UJ2dFlmxTAOR9XHKfP84osVvwX79GPIbzGUlOeBuKccOzC/Soemo8
 tL04AKbPLj/GjdfcQD78gBcb7u5i+LnpB6i0vjeRViEWnn95mHSBBVM8FacMWVSWuLMmDDRT40Y
 QyiPe4FhdMO4ZO+sKP1nRWcdzr1lhouJWNKhAO0ir0irn33HZMEFvHMU2TDGztnkqPzluM30hAw
 RhzpHNKMrpoUkQR5yHoxS6tb7mq9dOifbwsu0x7/C4kAhb4p0/G/Y67ra6jvBeW7xNMvUnmTak5
 Dt3FSjSP4dfq/MF3/CyGP9Anv5y4kkNIMOFH/hUEYTXdRq3h2kBsLDGgo9Agk9QwUmXgit3khXj
 9k8BQgsIw799XtjEgN8dbps29NvJxfzWTNgQzSYuU2/CUNGwIhAB81w3iWbcMy4u+Be+GaqU7XN
 kiX3uJDM1EzmWVsat+82jW0vSpi5WMF4NkUZIpsUXCJYfRGLY+SsfrsVpMbaF2qkCg5TAiQgocc
 OuYJCkg/XL73JWqAAVSYr1Y9wCOYVRQ==
X-Received: by 2002:a17:902:ecc9:b0:2f0:8965:58e0 with SMTP id
 d9443c01a7336-2f47b58a4c8mr9276185ad.4.1796946678917; 
 Thu, 10 Dec 2026 15:51:18 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d976410sm3062525ad.17.2026.12.10.15.51.15
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 15:51:18 -0800 (PST)
Message-ID: <840ef546-ac3e-4447-9af9-0eeeca967e49@linaro.org>
Date: Fri, 11 Dec 2026 10:51:12 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 04/10] target/arm: helper, translate-a64: BTYPE check
 for BTIE
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>, qemu-arm@nongnu.org,
 Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-5-mohamed.mediouni@linaro.org>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261207154607.18329-5-mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::630;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x630.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 02:46, Mohamed Mediouni wrote:
> Implement a runtime check that incorporates
> enhanced guarded pages.
> 
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---
>   target/arm/tcg/helper-a64-defs.h |  2 +-
>   target/arm/tcg/helper-a64.c      | 30 +++++++++++++++++++++++++++---
>   target/arm/tcg/translate-a64.c   | 13 +++++++++++--
>   3 files changed, 39 insertions(+), 6 deletions(-)
> 
> diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
> index c1e5d86b27..a64bb67d00 100644
> --- a/target/arm/tcg/helper-a64-defs.h
> +++ b/target/arm/tcg/helper-a64-defs.h
> @@ -129,7 +129,7 @@ DEF_HELPER_4(cpyfp, void, env, i32, i32, i32)
>   DEF_HELPER_4(cpyfm, void, env, i32, i32, i32)
>   DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
>   
> -DEF_HELPER_FLAGS_1(guarded_page_check, TCG_CALL_NO_WG, void, env)
> +DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
>   DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
>   
>   DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
> diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
> index fdfa220574..7e96f25033 100644
> --- a/target/arm/tcg/helper-a64.c
> +++ b/target/arm/tcg/helper-a64.c
> @@ -1750,7 +1750,24 @@ static bool is_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
>   #endif
>   }
>   
> -void HELPER(guarded_page_check)(CPUARMState *env)
> +static bool is_enhanced_guarded_page(CPUARMState *env, vaddr addr, uintptr_t ra)
> +{
> +#ifdef CONFIG_USER_ONLY
> +    return false;
> +#else
> +    CPUTLBEntryFull *full;
> +    void *host;
> +    int mmu_idx = cpu_mmu_index(env_cpu(env), true);
> +    int flags = probe_access_full(env, addr, 0, MMU_INST_FETCH, mmu_idx,
> +                                  false, &host, &full, ra);
> +
> +    assert(!(flags & TLB_INVALID_MASK));
> +    return full->extra.arm.enhanced_guarded;
> +#endif
> +}
> +
> +void HELPER(guarded_page_check)(CPUARMState *env,
> +    uint32_t btype_ok_bti, uint32_t btype_ok_btie)
>   {
>       /*
>        * We have already verified that bti is enabled, and that the
> @@ -1758,9 +1775,16 @@ void HELPER(guarded_page_check)(CPUARMState *env)
>        * the beginning of a block, so PC is always up-to-date and
>        * no unwind is required.
>        */
> -    if (is_guarded_page(env, env->pc, 0)) {
> -        raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
> +    if (is_enhanced_guarded_page(env, env->pc, 0)) {
> +        if (!btype_ok_btie) {
> +            raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
> +                        exception_target_el(env));
> +        }
> +    } else if (is_guarded_page(env, env->pc, 0)) {
> +        if (!btype_ok_bti) {
> +            raise_exception(env, EXCP_UDEF, syn_btitrap(env->btype),
>                           exception_target_el(env));
> +        }
>       }
>   }

Per comments vs patch 1, guarded_page_check should have exactly one page 
lookup, not two.	


>   
> diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a64.c
> index 851dbb7817..4c222e4128 100644
> --- a/target/arm/tcg/translate-a64.c
> +++ b/target/arm/tcg/translate-a64.c
> @@ -11257,8 +11257,17 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
>                * We can check all but the guarded page check here;
>                * defer the latter to a helper.
>                */
> -            if (btype && !btype_destination_ok(insn, s->bt, btype)) {
> -                gen_helper_guarded_page_check(tcg_env);
> +            int32_t btype_ok_bti = btype_destination_ok(insn, s->bt, btype);
> +            int32_t btype_ok_btie = true;
> +
> +            if (dc_isar_feature(aa64_btie, s)) {
> +                btype_ok_btie = btype_destination_ok_btie(insn, btype);
> +            }
> +
> +            if (btype && (!btype_ok_bti || !btype_ok_btie)) {
> +                gen_helper_guarded_page_check(tcg_env,
> +                    tcg_constant_i32(btype_ok_bti),
> +                    tcg_constant_i32(btype_ok_btie));
This is becoming ugly enough that it might be better to pass the whole 
insn to the helper for verification.

This might simplify some other things as well, requiring only (btype != 
0) in tb_flags, instead of all 3 bits.  The pending goto_jc patch set 
might be helped by this.

I guess we'd still want to filter by the complete set of insns that can 
accept any non-zero btype, of which there are only a handful.


r~

