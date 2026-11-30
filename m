Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB56F606A31C
	for <qemu-arm@archiver.kernel.org>; Mon, 30 Nov 2026 16:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X06KadBk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xY4AD-0002ZD-BE; Mon, 30 Nov 2026 11:23:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY4A7-0002WP-Gp
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:23:33 -0500
Received: from mail-yw1-x1130.google.com ([2607:f8b0:4864:20::1130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xY4A5-0002tY-6T
 for qemu-arm@nongnu.org; Mon, 30 Nov 2026 11:23:31 -0500
Received: by mail-yw1-x1130.google.com with SMTP id
 00721157ae682-8b4d6981c67so70501767b3.1
 for <qemu-arm@nongnu.org>; Mon, 30 Nov 2026 08:23:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796055808; cv=none;
 d=google.com; s=arc-20260327;
 b=dRjV77Ea6rZZ6rWgCBPnUkwf8nDqQ0HBTjk+ogy91iWLVFHl7uUUmV6XBK91gWbFuL
 QL5wIgZgyqyBU0vnMpILnbD7VTTrRnLG7hUA9gpGDJw10QwZvsJAU/+xVw3lvH/h2VA6
 titBoB3zeh1HZ1/+U6SnDXYTgNAdIIue6l/Gyh3zR5aSEA7hX8lsNUFHJwXbBaolzvAS
 5C4trjP8W5rzpDhwdzN5r7G+KiBabq7LiYvIxs9by32RKJKzNF4+e8h86GLvkukEi1IA
 zRGAtb16VBHTUIuYfZlC0BZ97kFoZPxSyyba5HnH4GBFVTsR8PhptUIFLknRlCTfiRou
 4otw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=jKuext0i6j49OlCTohK0VGO679vhQ62Ehdk0e53uHSY=;
 fh=9mSndnjvuSX0UvIWAMhl1O55rh9ODgw23D2PH/agssM=;
 b=TrsDACdNUJt/WCb0u0iy4q1w3IKBrSxIu7uARbosPP0gIpUPzGlSzXceRUyV8eFNu/
 XmxaIBiYt/Vhpon/JjppVvGMlI46LKRtdLBxy4r5FaHfxBNdJ3M/jSeCRWJERZImiTTM
 tHU4sHVv5B2/GfCvkp4jyqbT6zTv+y/QuqyBYmjjEBFYWmJU6No3i+c4lWtQ1trCGVlY
 hiNcFQq6Se/4ln/+eyfpBk/TpNNZTd8Nii6GBaQ3teGNWIMpCEPjbkjyRc6WRM31la5P
 cL7tXEqvm6gnFT2OL4rTZYVbrNJXBtpdMwQuO7gAFUAS6boPplR0+i3pnEhNrjumeEIk
 FsMw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796055808; x=1796660608; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=jKuext0i6j49OlCTohK0VGO679vhQ62Ehdk0e53uHSY=;
 b=X06KadBkeJnkuTnSGEll3Pj3Pgty92Rv7Tf2rQOSBECM2P3VgohI9UfhtmGr3Qt+6s
 WnJrrmzcC/rNYxO6E3ZWybLyudaJMl+40ToMWE/1rpqZ1UZEo8C7jWg/BtrJqz5qNSxA
 B0YDO9/DzGLhdtU2zBRGvyw7BIhTA+Ro1AFSJyqu9cd+xXoFgqb7NwhSMwx3Qk5oAsUC
 iuLa2knrsvJDxm8uSY4KUAubOzNMck1mHobJIGuzq2dPtChuypDT9qbrKSixsK4V2CtF
 78IxT1mOo7CQRdeRDYbDWURY+tz56lTobT5qoPOLbbcU/MCOdTPbbVTU80pUKp7fZ7kR
 RSsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796055808; x=1796660608;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=jKuext0i6j49OlCTohK0VGO679vhQ62Ehdk0e53uHSY=;
 b=EKOM3OANz5OzmxVRr3mq4OjMC8Gku6kxTrpLPECuJc/f3Qv/xyPlfWPN6SoGKYZz2x
 ORhdcUCazH0m/YueSZR2X5qXss4IEtcghcDC5Vy6F/3G+LUQYcBzCWveXp2uqoNoRjDo
 wvykpO24DA55BcwQ+hFDW5n2iIIuV0LH5M3qZ4ivnAI2fIHoy2aqLGoD75zB+du2zeJ0
 kGga8rJuX3H2M0JAkM54LdMHdgl8bKAfAVBujjsHmObGi+Gd/LbsgXomycJCuruR5msG
 7NeF8jQzz6gWZi2sqNDvcrbmiawbwBeL71Ws8+7anyPY4LPBOvcz/5P+Vsj4euMJmkAT
 uoGw==
X-Forwarded-Encrypted: i=1;
 AL+hErEQ91zKWa5ZKtcO1WDDoo4jHWUUKsi2kokigsJm+yCxlD5xXIgYpMAp1ZYhxrrM3iE63z5T5tFPag==@nongnu.org
X-Gm-Message-State: APuU4Z+NcIUcgFwYQWNP7A1GsAYiiMm30JmTfnHyOjy8ZuylrxYWwhCg
 KkRY5VaxkLsTcavkMKTuM/cJjfvZmF7r0BUIAoMviuxiadYxELYuILfY2PsGMLnLqWw3HD92/g5
 7/r/G7AAX+bkpU1ECY/0SCwRRA8EFvw+jZ+3EGTcbeg==
X-Gm-Gg: AZFdTZf0+fL2LqxQIWaxf6oZMR9tizAJHqlshm9704rsArB5EiMfweaOlF/N7oEEGJK
 etQIn++kv6OeCzh1Y7axE3l/Epx8PVzN1jmiUYBPJVj8/O1nK6fRsbpwWLMdx5HN7oFkgUKI0F1
 63wbp6RJ4Lvs8zxkKTFIFzDkJVaBQyrLSxRHDwRPSFDGv5J4fM90lJs4cbUyNq+b9MZJiCbQJZJ
 wOThQYsEHOu9u6jKUSC8ksrLwFXMLNyiQ5fMqbjtue5KnyQBW4qe7FLlBDxWW2zIRBD5oy6aAqQ
 /ACGothgkTpm16CD+CNLeFVx3iSqQa4Iif3uU0oOsht99KqLaPlQ+UZadFINRxyTL9DJRyTFpXr
 pwwR+5c3FKOaPfhoOOJeI4GreHDGrp//1x/k4B8g8HUcS3DMF99y2FiQtSBU/f0fdz8xXDQjbYZ
 elJMUQ8elsAAYRShM1aRH0MUhFG7Gg+naFIfRxA2rJA20=
X-Received: by 2002:a05:690e:1917:b0:67d:c878:7df6 with SMTP id
 956f58d0204a3-67df4457ca8mr15595274d50.49.1796055807569; Mon, 30 Nov 2026
 08:23:27 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126143258.1056688-1-frank.mehnert@kernkonzept.com>
 <20261126143258.1056688-2-frank.mehnert@kernkonzept.com>
 <CAFEAcA9hm7zA3cL-VBDevT5B6bhwOK18RgjDCnWfE3047mwzrQ@mail.gmail.com>
 <875wxe5sou.fsf@draig.linaro.org>
 <CAFEAcA_E4kgXJU7SeaH4SgZQ3LYUBXwPBj0qFYFPOBVNUeCHuw@mail.gmail.com>
 <87zeuq48pt.fsf@draig.linaro.org>
In-Reply-To: <87zeuq48pt.fsf@draig.linaro.org>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Mon, 30 Nov 2026 16:23:15 +0000
X-Gm-Features: Aa3M54qv-p_CQXgvUa3eoo5P10MJNFpOoFk1T5GK51hQJxowFLj54DfScRxwces
Message-ID: <CAFEAcA8XCnHrhsFbdkQT_ta_YV37AAthVE6Cpc-E3GQhZPDWVw@mail.gmail.com>
Subject: Re: [PATCH for-11.2 v2 1/2] target/arm: set the event register on a
 failed store-exclusive
To: =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>
Cc: Frank Mehnert <frank.mehnert@gmail.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, Frank Mehnert <frank.mehnert@kernkonzept.com>, 
 Richard Henderson <richard.henderson@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1130.google.com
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 15:53, Alex Benn=C3=A9e <alex.bennee@linaro.org> wro=
te:
>
> Peter Maydell <peter.maydell@linaro.org> writes:
>
> > On Mon, 30 Nov 2026 at 13:56, Alex Benn=C3=A9e <alex.bennee@linaro.org>=
 wrote:
> >>
> >> Peter Maydell <peter.maydell@linaro.org> writes:
> >>
> >> > On Thu, 26 Nov 2026 at 14:33, Frank Mehnert <frank.mehnert@gmail.com=
> wrote:
> >> >>
> >> >> Since WFE may sleep on A-profile, a WFE executed outside an exclusi=
ve
> >> >> region halts the vCPU until an event arrives. Lock code commonly
> >> >> branches back to WFE after a failed store-exclusive, for example:
> >> >>
> >> >>   1: wfe
> >> >>      ldaxr  w1, [x0]
> >> >>      cbnz   w1, 1b
> >> >>      stxr   w2, w3, [x0]
> >> >>      cbnz   w2, 1b
> >> >>
> >> >> The store-exclusive clears exclusive_addr, so the following WFE sle=
eps.
> >> >> On hardware, the store by another PE that made the store-exclusive =
fail
> >> >> cleared the global monitor of this PE, and clearing the global moni=
tor
> >> >> sets the Event Register (Arm ARM D1.6.1, R_XRZRK). The WFE then
> >> >> completes immediately. QEMU does not model this, so with interrupts
> >> >> masked and no event stream the vCPU sleeps until another PE execute=
s
> >> >> SEV, which such lock code never does.
> >> >>
> >> >> Set the Event Register when a store-exclusive fails, in both the
> >> >> AArch64 and the AArch32 translator. A failure for another reason ca=
uses
> >> >> a spurious wakeup, which the architecture permits.
> >> >>
> >> >> Fixes: 01b223f895a7 ("target/arm: enable WFE sleeping for A-profile=
")
> >> >> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/4938
> >> >> Reviewed-by: Alex Benn=C3=A9e <alex.bennee@linaro.org>
> >> >> Signed-off-by: Frank Mehnert <frank.mehnert@kernkonzept.com>
> >> >> ---
> >> >>  target/arm/tcg/translate-a64.c | 7 ++++++-
> >> >>  target/arm/tcg/translate.c     | 7 ++++++-
> >> >>  2 files changed, 12 insertions(+), 2 deletions(-)
> >> >>
> >> >> diff --git a/target/arm/tcg/translate-a64.c b/target/arm/tcg/transl=
ate-a64.c
> >> >> index 49472f7d97..45f3b3df03 100644
> >> >> --- a/target/arm/tcg/translate-a64.c
> >> >> +++ b/target/arm/tcg/translate-a64.c
> >> >> @@ -3531,10 +3531,15 @@ static void gen_store_exclusive(DisasContex=
t *s, int rd, int rt, int rt2,
> >> >>          tcg_gen_setcond_i64(TCG_COND_NE, tmp, tmp, cpu_exclusive_v=
al);
> >> >>      }
> >> >>      tcg_gen_mov_i64(cpu_reg(s, rd), tmp);
> >> >> -    tcg_gen_br(done_label);
> >> >> +    tcg_gen_brcondi_i64(TCG_COND_EQ, tmp, 0, done_label);
> >> >>
> >> >>      gen_set_label(fail_label);
> >> >>      tcg_gen_movi_i64(cpu_reg(s, rd), 1);
> >> >> +    /*
> >> >> +     * A failing store-exclusive means the global monitor was clea=
red, which
> >> >> +     * generates a WFE wakeup event.
> >> >> +     */
> >> >
> >> > We might add "Architecturally the wakeup event should have happened =
when
> >> > the store by the other CPU happened, but we do it here."
> >> >
> >> >> +    gen_event_reg();
> >> >>      gen_set_label(done_label);
> >> >>      tcg_gen_movi_i64(cpu_exclusive_addr, -1);
> >> >
> >> > The architecture permits the global monitor to be cleared when a
> >> > StoreExcl() succeeds as well as when it fails. Given that gen_event_=
reg()
> >> > is just a byte-store, we could also unconditionally do it after the
> >> > done_label, to avoid the branching around. Not sure which is
> >> > preferable.
> >>
> >> Isn't the global monitor subtly different from the per-vcpu event
> >> register in this case as we are modelling the effect of it being clear=
ed
> >> without properly modelling the actual global monitor itself? Or does o=
ur
> >> messing with cpu_exclusive_addr count?
> >
> > We're quite a long way out of spec on our exclusives handling, so
> > anything we're doing here is in the realm of "try to make the common
> > cases continue to work". The interaction here is that the event registe=
r
> > spec defines that the CPU's event register is cleared when the global
> > monitor for that CPU goes from "exclusive" to "open". Since we don't
> > really model the global monitor we're trying to patch things up by
> > doing it after the fact for at least some cases where we notice that
> > that transition would have happened. There will still be cases
> > where we should have set the event register and don't, we just hope
> > they don't matter in practice...
> >
> >> However making the store occur always still passes the test case so I
> >> don't have any objection if this is easier.
> >
> > Given that you're allowed to set the event register for any
> > IMPDEF reason, setting it more often is always safe. The tradeoff
> > I think is between "every store exclusive takes an extra conditional
> > branch" and "WFE spuriously wakes up more often". As I say, I don't
> > know which side of that we should prefer.
>
> WFE doesn't wake up here, the event register is local to the PE which is
> currently executing a StoreExcl - it just skips the first attempt to
> sleep after the StoreExcl.

Yes, which is WFE waking up spuriously (it could/should have gone to
sleep but immediately returned instead).

> Only SEV broadcasts causes the other PE's to wake up.

Other PEs doing stores can also cause other PEs to wake up:

 * the state for CPU X in a global monitor goes from "Exclusive
   Access" to "Open Access" if CPU Y stores to the marked address
   (i.e. to an address that CPU X has done a LoadExcl on)
   [fig B2-5 in B2.12.2.1.1 in rev M.d of the Arm ARM, specifically
   the "Store(Marked_address,!n)" transition]
 * clearing the global monitor for CPU X sets the event
   register for CPU X
   [R_XRZRK, section D1.7.1]
 * this event is a WFE wakeup event for CPU X
   [R_KBMFC, section D1.7.1.4]

So architecturally a sequence like "ldrex from addr; wfe" is supposed to
be wakeable by another CPU doing a plain store to addr.

Actually that makes me wonder; in the quoted lock sequence in the
commit message / Arm ARM K11.3.4.1:

     sevl   // make sure first iteration wfe doesn't sleep
  1: wfe
     ldaxr  w1, [x0]
     cbnz   w1, 1b
     stxr   w2, w3, [x0]
     cbnz   w2, 1b

and its corresponding lock-release:
     stlr wzr, [x1]

aren't we missing this case?

This patch sets the event register when the stxr fails, which
means we won't deadlock when we go round the loop from the
second cbnz. But there's also a branch back up to the WFE for
the "ldaxr load was not 0" case (i.e. where some other CPU already
holds the lock). Architecturally the thing that wakes us up from
that WFE is the fact that the ldaxr means our global monitor
state is "Exclusive Access" and the other CPU doing the STLR
into the lock address will push us out to Open Access, setting
the event register and waking up the WFE.

thanks
-- PMM

