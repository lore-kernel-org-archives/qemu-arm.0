Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467DD606A329
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 15:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=M2Bt91kW
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY2rq-0001V4-9u; Mon, 30 Nov 2026 10:00:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY2ro-0001Uj-Vf
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:00:33 -0500
Received: from mail-yx1-xb12d.google.com ([2607:f8b0:4864:20::b12d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY2rm-0005GG-JP
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 10:00:32 -0500
Received: by mail-yx1-xb12d.google.com with SMTP id
 956f58d0204a3-67db0791748so11920247d50.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 07:00:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796050829; cv=none;
 d=google.com; s=arc-20260327;
 b=H7GU8wrouaO2kH3ce4zMVtNZzwybeJxz02zSw3+2bcBZYh85FfsIl/Nbp1m9nsrFeD
 x/eLpY2bf60Kr/mN27Q0o9Hd/K4lOubWK/0556mp2aYNq1qM9dUuDWHyI4QUo4n0ROyq
 6n4BDjm3C5cUyy0xD0sgf4rM5hEzsbzBrtM1mvWWW7unP1gHTB9t85S0lG5U3sLVu3ZU
 s0Ktnd6g3F4TTmD2z+yKWlMoEq6q24R+0Qr+Iwzm0GEhakZOUqLFx5KRNDm25Ftx92Zz
 JO671itOL5mnhwaPppaBHHckMVqU7MTkuyK5jhsYXwwIkd4lLcRqEg6p5vxYnHtFP4EN
 2GAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=NcwyUJE4UyRUk03I6o6GVQYi7zmdt9Nlzh2I7LNwhv8=;
 fh=qI7rJB8Dj7EgOq7N/dStn6+pKNwaOgrFj3RTxe2OfQc=;
 b=lK6KnXQtzToXaH0Nn0QnU8ZRHu/c2QGTwfk5rAmempM5k7FO/ReVIyQnTpJHUCbhZF
 7Q/jl/6NT+CtONwEQnHvYSxXrD2V/Sm7hhvwxmxrYfc5c124nxFK2uom2/sDFdKP8bnQ
 h9X7hPktYqQOxbFaqDTNSoh37QHwblCsEx/DKxztnitemTrrgZtS/KSdaTwgeaUc2lxF
 cmmej7Pt7uMjOxkQCPNWa2zY5NvugNQ3wiaLDJq1fv7HpMb6Kqt4Z9YFvTaWU7DQejhO
 F8Rpo9m+Yx66p3+8jVhGlPCD5I9Epy7qLt5t5tOHXpf/lMQqlxQB3tHFJewGes8vq/kQ
 lnYw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796050829; x=1796655629; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NcwyUJE4UyRUk03I6o6GVQYi7zmdt9Nlzh2I7LNwhv8=;
 b=M2Bt91kWGzW1/JhNFWCHeuqTirbq+BQweWTVC8w7nHDS3mFUEsYcoqMef6Lkiuc9zA
 d7ydC1OXVwfvxj2h4bkaVFgZHGzuHOM5NRBFKpMPv/w5/8xGfMf/Ye4HKugYU7OK46KV
 ZDb9AOOQF5bdHF2LrPZiO6Bas4OrIXmJKiMI/3VdiHKnhrfVuD0EUvvnpOLnmvRpRsmr
 9bKpun3BuUXYSwnDzlQ4161UKt1oeOcYuDTfayhPzBJwKnbAjX7psTNCCjWpuiINA+Zv
 TcxsB5IjICXb635zRBW7oAS8KZcOdykjZp9Ga3nhVSF6O2So3xiB/81XJzXzKuyqRgDw
 Lx8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796050829; x=1796655629;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NcwyUJE4UyRUk03I6o6GVQYi7zmdt9Nlzh2I7LNwhv8=;
 b=09pPcmd3cUkdDoOXtQqLYeov8juheCNUMPQs6g+7A3hSo4AYp2E5l6YAsECeY0XFXi
 8IC9GTSFiJJcwW5dCyhnmAdaZDq62qj6jrVKK3SngZ3g/hugHp3+zgUBKGnlHYETEh0L
 MktbR5AME2s/GyLj7eLJspUN6N0hRXCrxfmFzNIcFyzNYPlGQRY/swSw3wTuAnP9//P6
 gGvVS9msxCCeCmm12QAtZibb/XvgHnpS/LTQd63cJSiYkMyP1D/qGUKrfBS5+C+499pd
 /O0Gqhb0w0ODwM2NQR7SfLXMMu0piRo4Uohw/xkTKoNQKiaBGnLautEPYOYNgQCIKgLz
 Andw==
X-Forwarded-Encrypted: i=1;
 AL+hErGU2mPhKDpMaS027+CHzwaXBsWR78pSZ2koJ3ub/daK5T8EfJWLodJEDYyLKLjcKnJpcaDdBASO2w==@nongnu.org
X-Gm-Message-State: APuU4Z9cGo5T/pE+EpNDEwb+Z6JY+G75Ppac/Cr8BazS9AISKcU4znCw
 TAUfkx6gDsVS8sBKLqaYpDVph9nTJlom9i/kps+r4eAK0twXrxSSxdP6wB+YHD8BrSQPCIlMw5a
 IfQUKrxmTpfUvXNZwa3O0xQgaNTvFbkhckSbDuUmtgQ==
X-Gm-Gg: AZFdTZcUPU2SNHB69g7w6btfdcxMUdZGxviMiQY4Ictan/S3M5RsZJYY2w3NP11jbnu
 JqqspDyWQwKhGoeURRRr3O7Wvs8ElmP+7kqBVuemBnYJ2EZ4HSQ/Z1dihTmvW70q7oF401GpDA9
 Q/EguJv83yg+gYtp2R05gFbf4YLyzvyd73QNsk893gqDlbQ6R/+ULpm++Q/1yfUEitQvmoG66im
 Ol0PexP01eAovno4vfAPb3wZA3nvUE5171GVPcFfbuyvkfRcfsyKo5h6bE3UMF7rKKBeA5/c3uY
 v5rxBU11JSGCmlb8+EosinL/YKJIPUz9xC8mmRilSccu7EWKIlkQIz/6cEROBV9vgBBvoh+jNXM
 ZPu4vg1LmUA/ndYSQWepGfVBHfEV5DvCH1GAtf7o2kyBWo1ubCHT2BH7pYFsYQj7BbE5UPvehP7
 HIfpYhT9Lcz+IFmwfsk5Sv
X-Received: by 2002:a05:690e:1444:b0:67d:ab84:3bc4 with SMTP id
 956f58d0204a3-67df42bcd07mr14122572d50.4.1796050827264; Mon, 30 Nov 2026
 07:00:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126143258.1056688-1-frank.mehnert@kernkonzept.com>
 <20261126143258.1056688-2-frank.mehnert@kernkonzept.com>
 <CAFEAcA9hm7zA3cL-VBDevT5B6bhwOK18RgjDCnWfE3047mwzrQ@mail.gmail.com>
 <875wxe5sou.fsf@draig.linaro.org>
In-Reply-To: <875wxe5sou.fsf@draig.linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 30 Nov 2026 15:00:14 +0000
X-Gm-Features: Aa3M54oCgjYOXI7InsSZMaf6HW91_Lf3tAMORWyhNFB5hSvYoZ50pvgTSvwSzf4
Message-ID: <CAFEAcA_E4kgXJU7SeaH4SgZQ3LYUBXwPBj0qFYFPOBVNUeCHuw@mail.gmail.com>
Subject: Re: [PATCH for-11.2 v2 1/2] target/arm: set the event register on a
 failed store-exclusive
To: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Cc: Frank Mehnert <frank.mehnert@gmail.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, Frank Mehnert <frank.mehnert@kernkonzept.com>, 
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12d;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12d.google.com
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
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 13:56, Alex Benn=C3=A9e <alex.bennee@linaro.org> wro=
te:
>
> Peter Maydell <peter.maydell@linaro.org> writes:
>
> > On Thu, 26 Nov 2026 at 14:33, Frank Mehnert <frank.mehnert@gmail.com> w=
rote:
> >>
> >> Since WFE may sleep on A-profile, a WFE executed outside an exclusive
> >> region halts the vCPU until an event arrives. Lock code commonly
> >> branches back to WFE after a failed store-exclusive, for example:
> >>
> >>   1: wfe
> >>      ldaxr  w1, [x0]
> >>      cbnz   w1, 1b
> >>      stxr   w2, w3, [x0]
> >>      cbnz   w2, 1b
> >>
> >> The store-exclusive clears exclusive_addr, so the following WFE sleeps=
.
> >> On hardware, the store by another PE that made the store-exclusive fai=
l
> >> cleared the global monitor of this PE, and clearing the global monitor
> >> sets the Event Register (Arm ARM D1.6.1, R_XRZRK). The WFE then
> >> completes immediately. QEMU does not model this, so with interrupts
> >> masked and no event stream the vCPU sleeps until another PE executes
> >> SEV, which such lock code never does.
> >>
> >> Set the Event Register when a store-exclusive fails, in both the
> >> AArch64 and the AArch32 translator. A failure for another reason cause=
s
> >> a spurious wakeup, which the architecture permits.
> >>
> >> Fixes: 01b223f895a7 ("target/arm: enable WFE sleeping for A-profile")
> >> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4938
> >> Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> >> Signed-off-by: Frank Mehnert <frank.mehnert@kernkonzept.com>
> >> ---
> >>  target/arm/tcg/translate-a64.c | 7 ++++++-
> >>  target/arm/tcg/translate.c     | 7 ++++++-
> >>  2 files changed, 12 insertions(+), 2 deletions(-)
> >>
> >> diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/translate=
-a64.c
> >> index 49472f7d97..45f3b3df03 100644
> >> --- a/target/arm/tcg/translate-a64.c
> >> +++ b/target/arm/tcg/translate-a64.c
> >> @@ -3531,10 +3531,15 @@ static void gen_store_exclusive(DisasContext *=
s, int rd, int rt, int rt2,
> >>          tcg_gen_setcond_i64(TCG_COND_NE, tmp, tmp, cpu_exclusive_val)=
;
> >>      }
> >>      tcg_gen_mov_i64(cpu_reg(s, rd), tmp);
> >> -    tcg_gen_br(done_label);
> >> +    tcg_gen_brcondi_i64(TCG_COND_EQ, tmp, 0, done_label);
> >>
> >>      gen_set_label(fail_label);
> >>      tcg_gen_movi_i64(cpu_reg(s, rd), 1);
> >> +    /*
> >> +     * A failing store-exclusive means the global monitor was cleared=
, which
> >> +     * generates a WFE wakeup event.
> >> +     */
> >
> > We might add "Architecturally the wakeup event should have happened whe=
n
> > the store by the other CPU happened, but we do it here."
> >
> >> +    gen_event_reg();
> >>      gen_set_label(done_label);
> >>      tcg_gen_movi_i64(cpu_exclusive_addr, -1);
> >
> > The architecture permits the global monitor to be cleared when a
> > StoreExcl() succeeds as well as when it fails. Given that gen_event_reg=
()
> > is just a byte-store, we could also unconditionally do it after the
> > done_label, to avoid the branching around. Not sure which is
> > preferable.
>
> Isn't the global monitor subtly different from the per-vcpu event
> register in this case as we are modelling the effect of it being cleared
> without properly modelling the actual global monitor itself? Or does our
> messing with cpu_exclusive_addr count?

We're quite a long way out of spec on our exclusives handling, so
anything we're doing here is in the realm of "try to make the common
cases continue to work". The interaction here is that the event register
spec defines that the CPU's event register is cleared when the global
monitor for that CPU goes from "exclusive" to "open". Since we don't
really model the global monitor we're trying to patch things up by
doing it after the fact for at least some cases where we notice that
that transition would have happened. There will still be cases
where we should have set the event register and don't, we just hope
they don't matter in practice...

> However making the store occur always still passes the test case so I
> don't have any objection if this is easier.

Given that you're allowed to set the event register for any
IMPDEF reason, setting it more often is always safe. The tradeoff
I think is between "every store exclusive takes an extra conditional
branch" and "WFE spuriously wakes up more often". As I say, I don't
know which side of that we should prefer.

thanks
-- PMM

