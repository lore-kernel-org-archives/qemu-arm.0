Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6752F606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 23:33:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Ql1I81yR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYXLI-00066o-Nb; Tue, 01 Dec 2026 18:33:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYXLG-000663-Ej
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 18:32:58 -0500
Received: from mail-pg1-x530.google.com ([2607:f8b0:4864:20::530])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xYXLE-0000nq-Kk
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 18:32:58 -0500
Received: by mail-pg1-x530.google.com with SMTP id
 41be03b00d2f7-cd60c5da24cso7277726a12.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 15:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796167975; x=1796772775; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=iTrglnTwebfAtllBVgnwoFXxGukzESb9r/TfSrLwDXo=;
 b=Ql1I81yR/hTWIS8Q7bhf+0QCQCttHIVawjdzDFLjVezvOvM9CunHylVrndOuOLAkBW
 nKXBsTCJetUhnNFiKHRbRvMq55xX51L5W8wbisZo2xNfarzlTjatQ7s/7W/VgoF9CU92
 p/nEPEz4Dv254VCy5x/xWY091yk0YsMKYOvlI4REyJFBDogSJ5/PgMxOBbKbH+NteI/V
 O7FKnCfMAUsiW+l+CPCZ6sf+7PVML+2KfXKR1LWSj6T6tafabPn/A66Db3kdBbVTaHs/
 TOn+CHaD0B3MQGykTHIDftOzZF/J1tWCw9ct9xZDaxDrFSZEcVcheY9JSVy4hMtFHExB
 C2eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796167975; x=1796772775;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iTrglnTwebfAtllBVgnwoFXxGukzESb9r/TfSrLwDXo=;
 b=kH1z8xe9a9bjdRV80hFT0t6ZmcZxK/Wpq/WvmKJNDVaNoVDuM56vZzLaVtHWmVigtN
 nwBEU6CZKnWGzoVkY28uvkBeb98LM4oLEfwxhrw6YvQwLwoY+oZWARfkHsyNqst4l2Xh
 Jgx/4bgLbbfhey78Dthyzna9PpTb7QRtOMNBhi6BeZlWvA9IoMA4JM6nZ0fl76+oirt3
 x9mz7r05QEqOHFH1GMt8Hlc4W4AH7hQ9zkLZBfgMZkTHcBSsEmrwjn39a+lGCZbfN2fJ
 kBFX4ym6ZRdIq0sf1ptZPmW3ixMOKjPKk7C67i1E5Yi4DiuROpaR7P/Y5AaIO0Uam4cZ
 eGNg==
X-Forwarded-Encrypted: i=1;
 AL+hErGKmojZ6HhB0tHJK52iplEaP6hTedP6xV4q0i9j8iQSnmTF3brmMtccnamS58EvYTVmuQQmFOoGZQ==@nongnu.org
X-Gm-Message-State: APuU4Z/+239xiAMq0Q4gII/PY5BP/biGMA8pyjH0Udg+qCIVTSjVu7FI
 FcYXoY8tXk4dIyO/ZmCR5DNwcgwl76mZ0QOaHudsl/x+AzpfC8OKC4hs5MgSSyuUUpk=
X-Gm-Gg: AZFdTZekJHJsUAD04lCGVCDDCvYl519LEfWEW9CMDv48Cvyu8jKe+FQgvN4ltXuKTwl
 eaYWSJ4Yr8q3K/lRlXC7+GgoZnL6Ey0XapENAUVQKeKvmQpi5GAwLztIFiqPPOWKydP1Xd2oImY
 LIKyGH4xYCmPkNSAauSNWliHx8e43Vv9iCx9oW0dz7VHlpWnzu1FBiVqWyn7xelnkPfCk8mAhoq
 o7u+Z6cVO2QYgau5a74xFkIBkZa+o9yt4930OwDmtkZHa5TQs1t2l2tJKAeuA44pgmRSiGU9nHp
 TWLSDW2DQrNlE4RLznOSq01ek8bil7He/g/QEEeFipRWhIKysII1PGU+p0Iut8Ue6pKHBA5QQ4Y
 kcbLS1LUs6/4rYxCRFrm3dYeq9hw/tUmnOwWr/UIcnW/P34vVTGMHl484D3Zu9DUN9SKnxi7nk0
 wX1r+zyPdvrQi5drKC7eOxCjd/Lh8J37zDn/GlxPOffYmUVo9/U9M6rlAF1l8p8jgTrHyOFbXn/
 e47fekneivAysVWJOJ31Ub+s0lu+W4UU8+RuX1Fx12X3aQsuQXXDmT8xBqnjnmsNIo8iV8YJ6VC
 nKURzF4G/Gj1d3ybjyYfcarWSNn+fs2AyWNq8pwYTuwbgH7e2SgC5sUNqqar5s3GlUzXpw==
X-Received: by 2002:a17:90b:3ec3:b0:3b5:2cc8:23a0 with SMTP id
 98e67ed59e1d1-3b52cc823f9mr19515369a91.41.1796167975040; 
 Tue, 01 Dec 2026 15:32:55 -0800 (PST)
Received: from [192.168.0.4] (174-21-68-150.tukw.qwest.net. [174.21.68.150])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b4b0f482bdsm44314341a91.14.2026.12.01.15.32.53
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 15:32:54 -0800 (PST)
Message-ID: <0e61e0a2-9b6d-4a66-974e-58bf66517016@linaro.org>
Date: Tue, 1 Dec 2026 15:32:52 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 03/11] target/arm: translate-a64: query whether the
 page is an EGP
To: Mohamed Mediouni <mohamed@unpredictable.fr>, qemu-devel@nongnu.org
Cc: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
 Zhao Liu <zhao1.liu@intel.com>, qemu-arm@nongnu.org,
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
References: <20261201000426.84449-1-mohamed@unpredictable.fr>
 <20261201000426.84449-4-mohamed@unpredictable.fr>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <20261201000426.84449-4-mohamed@unpredictable.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::530;
 envelope-from=richard.henderson@linaro.org; helo=mail-pg1-x530.google.com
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 16:04, Mohamed Mediouni wrote:
> +/* Disambiguating between EGP and GP, for FEAT_BTIE */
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
>   static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
>   {
>       DisasContext *s = container_of(dcbase, DisasContext, base);
> @@ -11213,6 +11235,12 @@ static void aarch64_tr_translate_insn(DisasContextBase *dcbase, CPUState *cpu)
>   
>       if (dc_isar_feature(aa64_bti, s)) {
>           int btype = EX_TBFLAG_A64(s->tbflags, BTYPE);
> +        bool btie = false;
> +
> +        if (dc_isar_feature(aa64_btie, s)) {
> +            btie = is_enhanced_guarded_page(env, pc, 0);
> +        }

This translation-time check is incorrect.  It must be a runtime check, 
like gen_helper_guarded_page_check() or gen_helper_guarded_page_br().


r~

