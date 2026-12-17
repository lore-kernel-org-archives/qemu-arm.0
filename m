Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3997E606A68B
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 13:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=v93FhIgE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeBZ5-0006dG-Ng; Thu, 17 Dec 2026 08:30:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBZ3-0006cO-Rv
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:30:33 -0500
Received: from mail-yx1-xb12f.google.com ([2607:f8b0:4864:20::b12f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBZ0-0000tj-S1
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:30:32 -0500
Received: by mail-yx1-xb12f.google.com with SMTP id
 956f58d0204a3-67db763cec7so579613d50.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 05:30:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797514229; cv=none;
 d=google.com; s=arc-20260327;
 b=H1Se2tE55UYQgKQi4L89QjbitazxhWL2tY5TtLUklom1HKga+1QoPFIU7F1YCoSnZK
 kW6zjzHB+YMQnWessBW5D7VM3OgaQEg2BuTMq4CUhNdTkiVoIytvY7in/Rj3qRL3h8fy
 +MJ9TaACf1+AoecB4uFBeekp8MVojiEtWJuIYoV7MW0znxUHSZYhzskeIC9ifZkcLGO9
 m5zb4wwY4YJnYlq5rZxA+ipO9FF6+C9pxcvuyH7lRCsoEp7Btvesz9elLojlKk6q+NT0
 LBKkr82qoBFpFI85n5cmkuFp+ZCuh5BktZY2bfkJgEIpZ8J4bXEl9CpqleM9hwBdnE1Q
 XeDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=rYilQq3RZJktaz8OKHrMS8XbLZCREcIWd8wl7xPK5pg=;
 fh=0OXAvnxwJHX51UlXugrcH+S09NmuuV4iTXqClWqpYRA=;
 b=gd2K2rhbxwaZAgvvtNFDUnq3fSnWbu3AjsFeWTN/72ZIdJC2eW7kenGzEHI0gR1hsX
 8mIlnCYQTT36o3GYiicfL7+eHZr4JQN/AUcwpU+HhtFLU4MwJBkA7iH6X+pBO3gNLSRz
 Nr9YxtXsj+lrsj8/f8yead+q5wnl7ZkYtt4fyhd51k2ed3TleHxDbBEw6cWDWS73pK37
 1vN8DzrMgYZcnbzlswDg+VSFzB8M+0AzkBknueUmMDREHwMLGz+sOX1Sq3zlUyXNNkzr
 gOThAwFZ7TTn7SO5BqefWJuE+YUwDmjZQYGhoA8GqOGqReci4wJKrmIVOicyLvOBeQig
 Go3w==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797514229; x=1798119029; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=rYilQq3RZJktaz8OKHrMS8XbLZCREcIWd8wl7xPK5pg=;
 b=v93FhIgE+nwydX1i7H/+rXoFsB5Uuid6tRq+GqIzbAOc1ZQL/yEKsy2C4LpmZTXpxi
 hD0MfQFHQHy/+kXLz7J2u7g27hbOwt7zQbqeQkVLSlBmNE8zzhUbWHhaEHeWAvVcxiWK
 kfSwL9CkjHKou9UW2ZHH2eC9wuMx1aIzF+BupEFWch/A6r+C0xgMqKR9YfN20BKWHqbC
 yyoPRmBY1nakhtBRx3gbWDBLeD+9fqKdSsc7v1CHnyUi/AMhgfaR52vATbo4xIRveI5V
 u4aO/rXDS4iPW9QIgPGK9YFrmy2VVPTUDa1GPSOCctNWSmZoaSy4ALfgKvDNGa7DU2vO
 NUHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797514229; x=1798119029;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rYilQq3RZJktaz8OKHrMS8XbLZCREcIWd8wl7xPK5pg=;
 b=BpmouuOmEfpcUWsjdpXC6+8vcJGjE9tkelDpMMVpEpvxnqn1E68Cxdc4RB9UqWxJez
 azdtkLwx+Dj+6WJ3pGctUYEhV5PKc0mltA09D01dTLAeXaMg3wlO92AwBb/mSdowSklq
 hTLNqtvGlw9Psok27QwX9loXHcsPZcEF99p9ggzrJNqZBZC77gSYhw6t/YM3q0Fpkp4K
 DaWWFbtfUS0iBdlY9p4hDYmW+YAntIu1kamUZ5feEk5qDxk9iQ9XiqZKkNVBgGfcmONq
 lFXgAsYuOt/AP+NwLQWGnTEoQ1VXhWWVUEBHKSuQkY8lL2N4A9XAHQTAAkXiymQPyodQ
 HJvw==
X-Forwarded-Encrypted: i=1;
 AL+hErHTIszAogatwCX4SCOAcIb5Mn2Br4gMywAKNjBMGJeKtMOtO5jCoPcDkx9JRjL1SDsz74lOyxvYxg==@nongnu.org
X-Gm-Message-State: AB4q+uFndZSlGvNW4mp6YVh2/xp9zQRYGH+PttxanEzi5c9NBsXWVFw0
 cdiLi/5aQRxnOG5KKrvhEL7qmqvvLdW+/Wp0rtq2WsIPBDOZscYGvSY+QyXIjhNiELl1MdG9eP3
 N7eCo8qnYtKOPjmmslFyRgp72WuORaDjcwHaozipmIQ==
X-Gm-Gg: AZFdTZdR85AVAyJgaBdBW0w6W6h0ofgZKbSfkzUfDqj96nkAly1dJNFT7xD+A70Qzou
 68+zphZjMZnY8f6BeyyObrgmzYOFtVl+q0Uup0MnubSBO0boKxO6exLLsZtFZFZYPCkTAxRhtER
 rtNSsYC/lUTCOcbEtSLfiWWP1UZ+DL7HMJz3QGIKdQwJUFm9V5PPCB8upBvtC8y1I0YiUkFcNwB
 XWKQ02rtqANnY9CpQx2g0GNaJDwRnB+BDIDQrqhcaprhP9xK231zmZwuGsN2ddnrpDplqeRPIpH
 3W8cFcFRXYYPnyfAsBBrBJArF5hneV3gcDVlgf6Qxa4VeJNA+a5662p8y0Hk1C5WyjZkbXGDnY3
 9haFfDQWNH50cm54FKXUfZXyQ9qaPhTIx+ymrHxStgMuNc4FpnQ9wcx0R2q4Ho1xM/MJSTEBbix
 Qz2HBUT0sQpyPN1zjsnpIR6ONC2+c0KoiP7B+3HiGvcA==
X-Received: by 2002:a05:690e:138d:b0:67d:a49a:5ff9 with SMTP id
 956f58d0204a3-680bd5b5731mr568307d50.95.1797514228955; Thu, 17 Dec 2026
 05:30:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203174507.165714-1-boxzxd@gmail.com>
In-Reply-To: <20261203174507.165714-1-boxzxd@gmail.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:30:17 +0000
X-Gm-Features: Aa3M54p2xffQz3btGL28MnLSScrvPF1_ssyDbu248g1JrMAZDQc4CCpj0jRKQsg
Message-ID: <CAFEAcA_tKrUGDHg2o2yeQhyw_qwoeKDVXcH7HZQ=4n1E5GMOqg@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gicv3: Enforce RAZ/WI on Non-secure
 GICR_WAKER accesses when DS=0
To: Xudong Zhang <boxzxd@gmail.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12f;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12f.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 3 Dec 2026 at 17:45, Xudong Zhang <boxzxd@gmail.com> wrote:
>
> Guard `GICR_WAKER` reads and writes in `hw/intc/arm_gicv3_redist.c` so
> Non-secure accesses are RAZ/WI when `GICD_CTLR.DS =3D=3D 0`, as required =
by Arm
> IHI 0069B =C2=A78.11.26 (Arm IHI 0069H.b =C2=A712.11.42).
>
> Reproducer: https://gist.github.com/canxin121/dfd77677accc15c852d8e8a69c0=
3919c
> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/5098
> Signed-off-by: Xudong Zhang <boxzxd@gmail.com>



Applied to target-arm.next, thanks.

-- PMM

