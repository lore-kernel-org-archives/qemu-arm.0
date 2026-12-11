Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF701606A31A
	for <qemu-arm@archiver.kernel.org>; Fri, 11 Dec 2026 00:12:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VDuN3gEg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xboFW-0003FG-Rj; Thu, 10 Dec 2026 19:12:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xboFV-0003EY-AU
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 19:12:33 -0500
Received: from mail-pl1-x629.google.com ([2607:f8b0:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <richard.henderson@linaro.org>)
 id 1xboFT-0004NB-9Z
 for qemu-arm@nongnu.org; Thu, 10 Dec 2026 19:12:33 -0500
Received: by mail-pl1-x629.google.com with SMTP id
 d9443c01a7336-2f0414c1062so500075ad.2
 for <qemu-arm@nongnu.org>; Thu, 10 Dec 2026 16:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796947949; x=1797552749; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=DbsphOdJVDxnwwOSiGNFGrP/5S5zzr1ySByzt6KWiR0=;
 b=VDuN3gEgxZ+SzTbj8wgWbi4yuLMFBuKhzVCUK2k1bHyM50Aj4gmdxnMRy65IZJmYPN
 KSFS0dtu0zvjg3p1WS6FfGBo2ijwFcACsqLAaKp2XNiIYDXwB2lIqwRGfL5gAUYJxf+/
 tcvVYSX8hAZT/dty07fY30m6zaamwxosZeaJaEt7Gf0aEKuIBnveCrBlKRMuWRJDatuj
 1OV489CdDuJBEyVv3a/v9v4ukVI3PDPHbFTUEJDqaTZ5lHLatmMebf4iBZANri4tOowv
 Nbskr4VLXl/IthY+zJwPkkS0cjy0MNW5VNaRQjWjDIuuMdAe3a5iZpRe0khXbnZboKnz
 PQ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796947949; x=1797552749;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DbsphOdJVDxnwwOSiGNFGrP/5S5zzr1ySByzt6KWiR0=;
 b=ENaHuTtd1bpATytJw8pAxiwnrk1BffliABrkUXQoModT/VDjpM5Bx1PwG27Ipb/8p5
 BLEWW1rQBWRQ8iJa/IyAjFON/YGwzeGdgF9qHBKE7APZQeW66i6FSOCEWTekBK/kap8D
 kFPJKHH7lwDOd4PcFSxAuMDBJj49wpk9mqkZnnrESBITZ7kMFwzYekgf2eCyIXkWvwiM
 nfHMPvvCNxVaJ1px8VFscTqJY9TlX3c7ymAOuFldyBLEa19INEfp1MVKEQr1GDnxFuKu
 4fUtL5imcyGtej4jz4eC3xCYsouXAORAQDbc2vVdXkA6+k7m7UZClSRRPaavHO+bSR6n
 IIRw==
X-Forwarded-Encrypted: i=1;
 AL+hErHiN7Gs0BWx+UzQf8jpCxNjSDO9ehl7Kgm8XmhliP2VzJxtp5B1rsAz+KJtdp3lZ19YnuJ+Yvot3w==@nongnu.org
X-Gm-Message-State: AB4q+uEljXvvMkFWuvLD4TWQHVpMNu6jMNb2OxpRie5X5uIT3bOFs2Sp
 Z30JE7rMYr5BBnfzylheF3lhlqqYL3JLRz20pfOLeZnrcss5vg89719sVYIZw/RSS4Y=
X-Gm-Gg: AZFdTZc/b1jjpyimFRkyWroCSU1BLf+/sHq+heSrpzwygSprof8r+3XQLqbshpRHLWL
 TwiD8WA+aGWx3lAGS49aNJ9Sp1OIS4kOIAHO1SCFcc5ZJ4b9uZhpqcahZGU1klVWWp1gIzV3iga
 4kmZZ/NLrRn+oq8cmyaJwA+mNGpMZFx1jDCL86M4TU+cpnkhQUuCO8luXRHlYgLJ6zteClTXYeV
 Z3nbDjZ1Wlvyl2cBU9fgvtTStZI+6WPF6yCyoEjjNj0goEVr38B4qGGE0H/4UeLgo7gVlF2TF7Z
 s1tZTxImkmz5GJU9QcQS6t7lWw3+gB+qCGV/szLNmzmbsd4khbU5eCeydhtqgddHRJVbksP2Raq
 gYQRgckGBT2BqQzOd2WZL5mLt/GuzJGWN6BeeIpJrF2OVgY0N+4puy5DemgRC79VxNHlaaeGOOP
 iTWwFod/XHHwuC+KcrKol/PcWZULoYo3PtAI4I5a5ZKtdvSINgaARGqb/f986l5mq/8iIp8Hri2
 D9UizMasArViKXpm4iEGi+QhUETvBOGzQeSEOrMoDZrskEMqqzMtuia0A4LjQDj6vozhQiD31hK
 8lyhuWIFZQsA91RdaGWcbH/P8UcOepC4hKB9Kb/aLiZN86++uW6pm3xg9suE2VpAWi3lsub3W1d
 TVhyJh8bf9w==
X-Received: by 2002:a17:903:468e:b0:2e9:7ff5:5462 with SMTP id
 d9443c01a7336-2f47bb2043cmr7980985ad.22.1796947949315; 
 Thu, 10 Dec 2026 16:12:29 -0800 (PST)
Received: from [192.168.0.15] (n114-77-82-54.mas2.nsw.optusnet.com.au.
 [114.77.82.54]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d8d61bfsm3435725ad.11.2026.12.10.16.12.25
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 10 Dec 2026 16:12:28 -0800 (PST)
Message-ID: <43ea940f-8ddf-4b14-9850-7ad6c5f31cec@linaro.org>
Date: Fri, 11 Dec 2026 11:12:22 +1100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 06/10] target/arm: translate-a64: set BTYPE for b/bl
To: Mohamed Mediouni <mohamed.mediouni@linaro.org>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org, Zhao Liu <zhao1.liu@intel.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261207154607.18329-1-mohamed.mediouni@linaro.org>
 <20261207154607.18329-7-mohamed.mediouni@linaro.org>
 <9026f4d1-246d-4b3b-a211-a07d1271584f@linaro.org>
 <CANB4M1i8t4d3_fj7KTkuFqUfVzyqRSDmu1VpQSV8n-n=vO=RLA@mail.gmail.com>
From: Richard Henderson <richard.henderson@linaro.org>
Content-Language: en-US
In-Reply-To: <CANB4M1i8t4d3_fj7KTkuFqUfVzyqRSDmu1VpQSV8n-n=vO=RLA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::629;
 envelope-from=richard.henderson@linaro.org; helo=mail-pl1-x629.google.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 11:04, Mohamed Mediouni wrote:
> On Fri, 11 Dec 2026 at 01:00, Richard Henderson
> <richard.henderson@linaro.org> wrote:
>>
>> On 12/8/26 02:46, Mohamed Mediouni wrote:
>>> FEAT_BTIE has BTI on PC-rel branches, add support.
>>>
>>> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
>>> ---
>>>    target/arm/tcg/helper-a64-defs.h |  2 ++
>>>    target/arm/tcg/helper-a64.c      | 31 +++++++++++++++++++++++++
>>>    target/arm/tcg/translate-a64.c   | 40 ++++++++++++++++++++++++++++++--
>>>    3 files changed, 71 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/target/arm/tcg/helper-a64-defs.h b/target/arm/tcg/helper-a64-defs.h
>>> index a64bb67d00..c3e793927f 100644
>>> --- a/target/arm/tcg/helper-a64-defs.h
>>> +++ b/target/arm/tcg/helper-a64-defs.h
>>> @@ -131,6 +131,8 @@ DEF_HELPER_4(cpyfe, void, env, i32, i32, i32)
>>>
>>>    DEF_HELPER_FLAGS_3(guarded_page_check, TCG_CALL_NO_WG, void, env, i32, i32)
>>>    DEF_HELPER_FLAGS_2(guarded_page_br, TCG_CALL_NO_RWG, void, env, vaddr)
>>> +DEF_HELPER_FLAGS_3(guarded_page_b, TCG_CALL_NO_RWG, void, env, vaddr, i32)
>>> +DEF_HELPER_FLAGS_3(guarded_page_bl, TCG_CALL_NO_RWG, void, env, vaddr, i32)
>>>
>>>    DEF_HELPER_FLAGS_5(gvec_fdiv_h, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
>>>    DEF_HELPER_FLAGS_5(gvec_fdiv_s, TCG_CALL_NO_RWG, void, ptr, ptr, ptr, fpst, i32)
>>> diff --git a/target/arm/tcg/helper-a64.c b/target/arm/tcg/helper-a64.c
>>> index 7e96f25033..2d60f6efee 100644
>>> --- a/target/arm/tcg/helper-a64.c
>>> +++ b/target/arm/tcg/helper-a64.c
>>> @@ -1796,3 +1796,34 @@ void HELPER(guarded_page_br)(CPUARMState *env, vaddr pc)
>>>         */
>>>        env->btype = is_guarded_page(env, pc, GETPC()) ? 3 : 1;
>>>    }
>>> +
>>> +/* These are only reached when FEAT_BTIE is enabled */
>>> +void HELPER(guarded_page_b)(CPUARMState *env, vaddr pc, uint32_t small_disp)
>>> +{
>>> +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
>>> +
>>> +    if (is_egp) {
>>> +        env->btype = 0;
>>> +    } else if (small_disp) {
>>> +        /* Small displacement */
>>> +        env->btype = 0;
>>> +    } else {
>>> +        env->btype = 5;
>>> +    }
>>> +}
>>
>> Is this correct, that btype is always 0 with egp?
>> I'd have thought !egp would always be 0.
>> But again, where are the docs?
> 
> Hi,
> 
> Quoting from the Arm XML (in the earlier email):
> 
> BL:
> 
> if IsFeatureImplemented(FEAT_GCS) && GCSPCREnabled(PSTATE.EL) then
>      AddGCSRecord(PC64() + 4);
> end;
> if IsFeatureImplemented(FEAT_BTIE) then
>      // Value in BTypeNext will be used to set PSTATE.BTYPE
>      BTypeNext = if InEnhancedGuardedPage && IsOffsetShort(offset) then '000'
>                  else '110';
> end;

That's more or less what I expected, and not what you've coded in 
HELPER(guarded_page_bl).


r~

> X{64}(d) = PC64() + 4;
> 
> let branch_conditional : boolean = FALSE;
> BranchTo{64}(PC64() + offset, BranchType_DIRCALL, branch_conditional);
> 
> in ISA_A64_xml_A_profile_FAT-2026-09/ISA_A64_xml_A_profile_FAT-2026-09/xhtml/bl.html
> 
>>
>>> +
>>> +void HELPER(guarded_page_bl)(CPUARMState *env, vaddr pc, uint32_t small_disp)
>>> +{
>>> +    bool is_egp = is_enhanced_guarded_page(env, pc, GETPC());
>>> +
>>> +    if (is_egp) {
>>> +        if (small_disp) {
>>> +            /* Small displacement */
>>> +            env->btype = 0;
>>> +        } else {
>>> +            env->btype = 6;
>>> +        }
>>> +    } else {
>>> +        env->btype = 6;
>>> +    }
>>> +}
>>
>> Long displacement is always 6, which is detected at translation.
>> But again, seems wrong.
>>
>>
>> r~


