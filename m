Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAFA606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 10:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KLLGrMxE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xXyL8-0006x9-2j; Mon, 30 Nov 2026 05:10:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xXyL4-0006qH-0m
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 05:10:26 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xXyL1-0003Z1-1g
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 05:10:25 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-677bc4704cbso11686260d50.0
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 02:10:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796033419; cv=none;
 d=google.com; s=arc-20260327;
 b=ONzri6BCzVhIgxKmZre8GS8JtdexSWM6s4jfh+/6bM3vhPPVzMTyMbFjyxsodM4Dnu
 sVMGYBvGzJnhayTr8SyuCQFVUbGDGaqFAVK6TI+K9u0eFHN32O4aVRYKLjYF1gliTqbZ
 TaJsNwCnxfoSkAJaXVj5H5ynZHcBjSzQ8PxLy0cyCDJsJ/wKKaolkFNR+9qQ2waYeMGb
 gCHTXLa4B6TcJWL7ctL2xRFbUJV3tUO3f8ixZaIghM6SHI5lYVcfPsP0RFI48D1egY0r
 wN93h9IROShECstR7SCJP89XdOJBCcdQp7/tr7P3XxKbaOVt1tQ/hIb300HbRT466Y1w
 tjvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=CMBXxHPftUnlYIMwMgd1MSkg5YQE6M/Awi1HXnhTsiA=;
 fh=g/d0EL6KlqjMWnMpiEeTRsDx3B/9G/i5i15UbbJufwo=;
 b=RU8LhcEJb7Vop22c/Hd39FblSa5fHqVQNwHN0koj27qHHq9Xv7h6znY/wXlgYsVEkT
 Oi7310K8d1YyvWRthNYGByC+GWjVxRfOK7fHe6j7v5xuRTrHQLdI/8Q5fvHYNHjWL9++
 E8AV4Dq5j6ubtIfoqfQfMc3NldCne14ZTk8YsvV1J9DfFhhGv8TcL1Xx/T9aEaso72Hy
 Ea4X4+iyzVD62NlxSGMJjp8GsZ0JycJN11OFRo/WPQqMABjdTPjgIjz+dj+FH/oTvRtV
 VCzW3lmFtKS1GcNviXJ3UsBRB7cgQBGB9qOVRGfIyunxNvJmExxScSyNmDU00LIUkMQ0
 rHcg==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796033419; x=1796638219; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=CMBXxHPftUnlYIMwMgd1MSkg5YQE6M/Awi1HXnhTsiA=;
 b=KLLGrMxEMaH7QqzM5555O00vJUh7l+VxNFHgGJ7b0yuKUSUVHfZXyddGJXDp0qlPWt
 UI8cE4zWyfg9W91P7tUJo0Rdu350RS9xsePxw101IfPqmwgXhN5gA+G2uU0TbI2wS+dM
 PJU1fdT6m6p8uZ/0hWv2efDWeYO+r4seZGrlefnLjmXs+vT3Y2V+eba42kBCeoItdoh6
 63mwfKzYw6wdJGRtkqNb2GFBWNUrJolgQ+BOX9vzIjy2XeBz68bL1DrDBPFbew74fXJu
 xBua29u/BtFgZDt5TOBQLbVEtzZhgnkcCyTxivi5/Q5eIrjb/ewyJtTf5nNuZxQE+4bW
 R7Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796033419; x=1796638219;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=CMBXxHPftUnlYIMwMgd1MSkg5YQE6M/Awi1HXnhTsiA=;
 b=Lp3XY7g0ROis9gyPECU68WHMKLfWp65bDirllcMcUbJ36tL+1PNfIdTpmc7ZS/RJmu
 evxo2yuaABRRJ5tTvfzwop6g+SPl+xk/Ju2yHj7zLD6R58LedCH13l3bS6h7UDmNuaiH
 IxXMJeVU4ZFBES0LNnI1Zu0nfF6Xe8BQmBoitQxHf5XdDjcFKJFX5iNqKb7t5UWOruck
 sExLfQtwZVYLWguZ2JfLCEsDmIa5T1aV7ik6CL8HbPaaY6EFcLDYJRgW6+dUrWpclmFm
 SGDvh0XSwgUUEu/TqP3yQxIsJjZiemfy/oQAZHYF49Iq4eGJviZQf8nlr/gOFIhsgkSC
 euIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEC+lAms3pePEYHSAcuU6GyjLMQiprPgmH2pOhVvCQ8GBk4/Vbqkb9VdTI97RHvtjmv6pfvSLv65g==@nongnu.org
X-Gm-Message-State: APuU4Z86L2siciSRjb3oEAzL/QO0Sc8HewYSsuj43oIKV45eJ1TIqROZ
 UuO6JZ3ZQ+9iyIPuXeu0HZQOr+nCW84Ak+2X5QKZEZBj4Pjbr2NBvhNIQvaRlLDfmsm62LvpOZk
 JvrUyt0SOdM6ALe6lHzHEdpVFQ5wym42z/qlhRT88JA==
X-Gm-Gg: AZFdTZerI4B9PPMVKiJUwn7flUt2KeohkO+hn2S0uN2hzkkviDetJCiiF7Aup+CYRHA
 LqNMgOOm/g6qean2ar5naVGvEhVMAXE+t+eAvyKkp1RnNzbfCVcAUBFKzqUtIIp1CnHsu7+5LgL
 o+FiCQ0SpnDpFQ3aT9YqT3icsFKW8+vCn76Esn1Gpzmzoiur9BxZeOsawRvaq8KA9moSYaOsIbY
 Vsvc7dENsVmhDoCITyoOzp0JDZttxZHbBe87LmCa4C9GCAlQXsbk43/L0jjUsm3vb+oKV4q4QCp
 /ybrtTqAlKJa1dpnA7BizKdtNSiqTRWcTOMh7qr0Dtj+GBCUyS6JVBhCbqQ8U74PUMEO0Tg5lo8
 n+/id6P1S2KToTgZqTRMUZLGrX6cb74KIxHpeYwsYonaxPo78PSBBMxx/+b0gZ6lA+7rWDVZl7y
 JW8MoUfr1p7V1mAALDZIvP
X-Received: by 2002:a05:690e:190a:b0:67c:1b55:8b28 with SMTP id
 956f58d0204a3-67df441503fmr11935043d50.56.1796033419245; Mon, 30 Nov 2026
 02:10:19 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126143258.1056688-1-frank.mehnert@kernkonzept.com>
 <20261126143258.1056688-2-frank.mehnert@kernkonzept.com>
In-Reply-To: <20261126143258.1056688-2-frank.mehnert@kernkonzept.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 30 Nov 2026 10:10:06 +0000
X-Gm-Features: Aa3M54ryMRNg7ykHtmh4s7Znevn-0eZFAaloVlAaZWVtBST38SqXngdIdYutKmI
Message-ID: <CAFEAcA9hm7zA3cL-VBDevT5B6bhwOK18RgjDCnWfE3047mwzrQ@mail.gmail.com>
Subject: Re: [PATCH for-11.2 v2 1/2] target/arm: set the event register on a
 failed store-exclusive
To: Frank Mehnert <frank.mehnert@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, alex.bennee@linaro.org, 
 Frank Mehnert <frank.mehnert@kernkonzept.com>, 
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb135.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 at 14:33, Frank Mehnert <frank.mehnert@gmail.com> wrote=
:
>
> Since WFE may sleep on A-profile, a WFE executed outside an exclusive
> region halts the vCPU until an event arrives. Lock code commonly
> branches back to WFE after a failed store-exclusive, for example:
>
>   1: wfe
>      ldaxr  w1, [x0]
>      cbnz   w1, 1b
>      stxr   w2, w3, [x0]
>      cbnz   w2, 1b
>
> The store-exclusive clears exclusive_addr, so the following WFE sleeps.
> On hardware, the store by another PE that made the store-exclusive fail
> cleared the global monitor of this PE, and clearing the global monitor
> sets the Event Register (Arm ARM D1.6.1, R_XRZRK). The WFE then
> completes immediately. QEMU does not model this, so with interrupts
> masked and no event stream the vCPU sleeps until another PE executes
> SEV, which such lock code never does.
>
> Set the Event Register when a store-exclusive fails, in both the
> AArch64 and the AArch32 translator. A failure for another reason causes
> a spurious wakeup, which the architecture permits.
>
> Fixes: 01b223f895a7 ("target/arm: enable WFE sleeping for A-profile")
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4938
> Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> Signed-off-by: Frank Mehnert <frank.mehnert@kernkonzept.com>
> ---
>  target/arm/tcg/translate-a64.c | 7 ++++++-
>  target/arm/tcg/translate.c     | 7 ++++++-
>  2 files changed, 12 insertions(+), 2 deletions(-)
>
> diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate-a6=
4.c
> index 49472f7d97..45f3b3df03 100644
> --- a/target/arm/tcg/translate-a64.c
> +++ b/target/arm/tcg/translate-a64.c
> @@ -3531,10 +3531,15 @@ static void gen_store_exclusive(DisasContext *s, =
int rd, int rt, int rt2,
>          tcg_gen_setcond_i64(TCG_COND_NE, tmp, tmp, cpu_exclusive_val);
>      }
>      tcg_gen_mov_i64(cpu_reg(s, rd), tmp);
> -    tcg_gen_br(done_label);
> +    tcg_gen_brcondi_i64(TCG_COND_EQ, tmp, 0, done_label);
>
>      gen_set_label(fail_label);
>      tcg_gen_movi_i64(cpu_reg(s, rd), 1);
> +    /*
> +     * A failing store-exclusive means the global monitor was cleared, w=
hich
> +     * generates a WFE wakeup event.
> +     */

We might add "Architecturally the wakeup event should have happened when
the store by the other CPU happened, but we do it here."

> +    gen_event_reg();
>      gen_set_label(done_label);
>      tcg_gen_movi_i64(cpu_exclusive_addr, -1);

The architecture permits the global monitor to be cleared when a
StoreExcl() succeeds as well as when it fails. Given that gen_event_reg()
is just a byte-store, we could also unconditionally do it after the
done_label, to avoid the branching around. Not sure which is preferable.

>  }
> diff --git a/target/arm/tcg/translate.c b/target/arm/tcg/translate.c
> index 442c34ce84..2eef2ceef2 100644
> --- a/target/arm/tcg/translate.c
> +++ b/target/arm/tcg/translate.c
> @@ -2137,10 +2137,15 @@ static void gen_store_exclusive(DisasContext *s, =
int rd, int rt, int rt2,
>          tcg_gen_setcond_i32(TCG_COND_NE, t0, t0, t2);
>      }
>      tcg_gen_mov_i32(cpu_R[rd], t0);
> -    tcg_gen_br(done_label);
> +    tcg_gen_brcondi_i32(TCG_COND_EQ, t0, 0, done_label);
>
>      gen_set_label(fail_label);
>      tcg_gen_movi_i32(cpu_R[rd], 1);
> +    /*
> +     * A failing store-exclusive means the global monitor was cleared, w=
hich
> +     * generates a WFE wakeup event.
> +     */
> +    gen_event_reg();
>      gen_set_label(done_label);
>      tcg_gen_movi_i64(cpu_exclusive_addr, -1);
>  }
> --
> 2.55.0

-- PMM

