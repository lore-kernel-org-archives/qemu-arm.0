Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23623606A33B
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:48:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KkeVIBpv
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYOD6-0005LW-QN; Tue, 01 Dec 2026 08:47:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOD0-0005Dv-JK
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:47:51 -0500
Received: from mail-yx1-xb135.google.com ([2607:f8b0:4864:20::b135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYOCy-0004Mi-VY
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:47:50 -0500
Received: by mail-yx1-xb135.google.com with SMTP id
 956f58d0204a3-67db3a48dc6so14257657d50.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:47:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132868; cv=none;
 d=google.com; s=arc-20260327;
 b=W6DODOHNux21BI0GBBNDOeln5kJDH6/qRh76rurksFNaYlWX5SvyNTnS9J2K4LGkOa
 s/ClL18EIQMz/7GLQyn5lhWSdKMXkI3skwbQYrkZAoyNz/S1xy+yunAi5Eyluo1iTuhM
 A33W/bjE8PDUWDDY2cPlbCGK4BRIC/FC8WcuIjhaC/UzzYZUZPXQoSk7Rnttcf2lnPnB
 BTtYdfBg5u0KMm3XCiq88QPamZZNag5kvm26To352f6BQD1Kn6G51qYxxjyYlmN0yR/+
 jdGuP2U3S+311OTrdUoYk7g5V+UMw128TDN+dSyTZYjRjjH5Balp9BrjfVKDjGfifLyg
 MJPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=TXpOjD1SzKh7DG80si0wyM7xQ4UjVWcI9gqohfU+vC4=;
 fh=leIC80Ttci4bQWeMzivKBHDixjCfSSESKGQygERgy8I=;
 b=qo2UHo1VIWwHmlKYCyiO1fmX1irX7w1XDZUniBOGa2dNDZ4RFVwHDhOc5otxuMUdEx
 SmoFq37FCriuOSWABx3c7gpHtUEAjE2GugohxOX8ZdZntw3H7hEqVpQz5bb586NL8U56
 ZUB6eEa2RThALtpCEW2iJE7G1156ppQEjmxLWNYndogHjlnoMt6uQVI1J0P3k+q7XedZ
 Ff0Kp9KZVRKu6tC2fkJomzuKV4qFFgBeBP8lR//g/BY7AJmcrs5oDtz1g3tJtUD5PdTC
 zNJSYY4RqTJpH78Yfgr8KhmptzZa4t7Fo7ZEuTT6jFt26tCOMoOKy7LZtEicPfpoIdj8
 xMRQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796132868; x=1796737668; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=TXpOjD1SzKh7DG80si0wyM7xQ4UjVWcI9gqohfU+vC4=;
 b=KkeVIBpvYSZCcH6dGy74NK75w/ZUXpvRei0T29URVu/5o5NFJ0G5YIN2oQcc2WX+SQ
 ohFmaS6vUoioWbE5py0R2+bSfRUvzMqF92s7jHoNXKj7XMbam/2vopH/f5cVWwrpnru1
 c1e33XhR7y9HyYsi99w2igbsta5Rbqv2K8QnNYQV30L6TbbX/PzJj07r/4T6F2yoBzZK
 WHeCXQkAdZXkwKqrUzTwNR2Rwi4jV7uQ6JcMZQCA4cSDiS2zD3KXtPL2dRwqwvJW8Hke
 2JJ5P/09Zi8+G/ALfkBojpousXfQLMCiSYwdDGqcOdTdi1bEXbuzgi9lytVUke61dKi+
 qcuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796132868; x=1796737668;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=TXpOjD1SzKh7DG80si0wyM7xQ4UjVWcI9gqohfU+vC4=;
 b=LoAGYzIl+XF55Voge+bN0j2f2MnrvD+p00/HNZy+KLwBZBCZBop5R55b2quiNTXz02
 GmeTbgjcwaE9RkDjbxNZyRwZgOoo/82/Y+8p2zVPxpgu2nDeI67ac6gYkvaVFDX9znwL
 vnmLH3mc5msZBmF5PSCASEnrmx6uY0fOhQ7+F8bbpdh2rOGOr5vTm1ZNslbQNg/5QONQ
 DcgDUALPVeqNV204b2WitBT9ohSPmaoQbv8mjAejS4KmKjyKCuo958GgtDvfEwkjXXsg
 Da2M89acGwpcSiDbR6i54BztXBtEN3uaLpjzGaaWTsh5P9w4fswuBP5ENTDo+HruCfrt
 Fpww==
X-Forwarded-Encrypted: i=1;
 AL+hErEkfskt3XgahP2/IW3IV+t9yIbZrneYdxbxH90EdAUGtVVDk8wVvrTKQ7V0qH1rzKk8dBapHmb35Q==@nongnu.org
X-Gm-Message-State: APuU4Z+bkt2YpIu3+ufORGHJNYckY/7+kgWwS9fBr9ITsRh7lyly9o+2
 bAU1W0ZwyhRIdAnaPvuPrYKSs8EX/dsBbdD4QOpFbGzu6dLIHkggfvlSL48NsC/PkawbMmTEXCd
 M1Kp5sM1RA9PlWP4yold6hMzkye9+uGo=
X-Gm-Gg: AZFdTZfQ73xdo1dJvJd8quLM0IxE5jbKSLyankPBv8q57EzBCFWjXU+nSb0zLew369+
 PbvH2OwyljZ1QKqICKuzZ9uWDFnIWdCALRyUtEU2i+dAQ87S7UfUazZppsr04qYUcmBxNSY22Ok
 E6Q92BbMB6u+Q6JeWnHcwkBHmDByjIxD+4JHEoJSoKDd+r0VRjvPYDvGSOE1jGZPnf4GZLYT+ds
 lDov7BvCRDYFdZj9dA5czbiOCVu9h6vPWrLB4qzGklGC5yKtTi0EsnIWIK4hYwMzY3pGEoz70+1
 Ts/IYUmQWrkAhvFMB6XFBXNjJ/dqT/zfTq2wiQT+aMJX3oQGa7Uy9QIyfVgcWSuCwRuJuhpd7ck
 A8olgj128+nuy5e+PgX02mZEKaLWwMhtpldkZdZnp3e6mJZJWFenxEKk0iyOiIeMnoZmbc6veM1
 o5vZwqTV6yDBXI
X-Received: by 2002:a05:690e:144c:b0:67e:64ae:914c with SMTP id
 956f58d0204a3-67e64ae976fmr7338218d50.38.1796132867797; Tue, 01 Dec 2026
 05:47:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-2-2ee503f50c8a@gmail.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-2-2ee503f50c8a@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:47:36 +0800
X-Gm-Features: Aa3M54oSzrk0u4KaMh24dQsG0Ix8-3DfZ7NPUdVlfMu3b_8DajZqG7d1Ie7i5y0
Message-ID: <CAEUhbmVROEEc40-G6-L_TcdzJo4G6oZ7ajNnJ0dC6aiJmUc-Tw@mail.gmail.com>
Subject: Re: [PATCH 02/11] hw/usb/hcd-ehci-pci: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org, 
 Richard Henderson <richard.henderson@linaro.org>, Helge Deller <deller@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b135;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb135.google.com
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 1, 2026 at 4:06=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> usb_ehci_pci_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/usb/hcd-ehci-pci.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

