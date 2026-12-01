Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D34606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 14:54:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpV7RXNJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYPF7-0004ZJ-3j; Tue, 01 Dec 2026 09:54:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYPEz-0004Wf-U8
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:53:59 -0500
Received: from mail-yw1-x112f.google.com ([2607:f8b0:4864:20::112f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYPEy-0004vP-Dx
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 09:53:57 -0500
Received: by mail-yw1-x112f.google.com with SMTP id
 00721157ae682-8b4c2da74c0so77269907b3.1
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 06:53:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796136834; cv=none;
 d=google.com; s=arc-20260327;
 b=PDVpCuIYorZnFjdSu0LeDHL/vX6MsZMD8bzodL0K3oJ0gnioodnmuNzwrBqX8+e7ad
 quCXEY0pwedtxV3cUZEMZchtBZERQNkWy+5HRTZ3CEDGAhHNePnnnhGsyUraqfvXRrKn
 fcKrnDfANMCbfRiGujCYbo+QIRlNEtDIctQniV9PgU3z8DDL2rPmXNDHdJm2gUfPiL12
 tLsp9awXURgDfP7a/nVZOdW8NweTpAGBjt+7XptoYDGwBKhmY9qXSgz1GSBAWnfEdSXQ
 2SvfhNEjHFJUEAZ6xBw7ncgMK0hKUGKvtKDd7KrBzZywA86WJpjqRtn8mFqK7e1eSswJ
 S0gQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=eCjbS+9CGB2HbsYAN3bAi7e3S0LHZdDE5yccDnLO1Y0=;
 fh=x51r9XIBiSmiaJcv4fYD7RO3xihmGo3yiUkLS4fPPQ8=;
 b=QU7cyQ4sSsuw+1qbCzYsbEH63kTjAmWRUSnwrUbCiUMHnLmKzGjTFS84aIMs+Po0Ai
 SO9jfbS8NPUMYESXvwq+XP3QalRIrZgMaX3OKU6LfJDQYUfl2AW0E5ysnFVyP1jKZQyV
 /4EupN9rUogJUsyYGYWsaERUiY66F7mEhUk5Yp83ABghIZl1KhSYumR4w75J7JYeet9R
 t6E/15/EloFVdLk5jwnBrDQeMRXYerYBYjSEmZmV1oOpMubP8/5VCcEiVzMRenEHYV/V
 /2YTclT87yWa8Jo7C2+1TwAzetpt0hQe7e/qkPKj7zo+KuYDV3C3VUXfmT3zIsN19YcE
 OlhQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796136834; x=1796741634; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=eCjbS+9CGB2HbsYAN3bAi7e3S0LHZdDE5yccDnLO1Y0=;
 b=IpV7RXNJe9v6ZlMeEpsGq71nL549xh6BMWzBix02FKRj8IAEYDnWUi2YNlJptvzs15
 9qUMsQ0mx+XQVWyaA+HhcC38wpGgvHGz+lhUnYWOH6KzvEslZLl90wscc7jPFcZrRNp4
 YlPULNrJzw+obKiT3xnvaOAYFY1zsEru4gc8JRUB2vjNIVjTBNTyKypN9ljskuGJm0lY
 No9PDujVmJoO21W9cRn1tR6cdCrwtsofkC/s03BA8xXwRwi3N3wdHUgVYLjJd80m6IA9
 iOYpQ4kbMkPKQurUqD2eoyCBoj5rJYdiEmk0lkyHH29yjaeS7dJxTtmZhesO7DHITIhM
 qQaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796136834; x=1796741634;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=eCjbS+9CGB2HbsYAN3bAi7e3S0LHZdDE5yccDnLO1Y0=;
 b=V2MLMA+DEuyA1C0FlX6Q+yTWxSKWIEyww5u1qKXmxh6Vio+1SNQTEkJe0tWJAaUrHH
 CdrNfJsjNj8VOisT0aOPLB309+bYplFMU8jyTc7MzJ2RsTJDB5vxzutaNccHMc+8ho6b
 FwU6Jfjq13/fNewRuIkqOYLMHMa4NfHGG+h1vEGpTMirpkWwkYsMbHTa/bEE6/kMeUxI
 EIx5uTV+6kSdyw2iZoBb2Ky5HRy5w6xbEfJS0uWOlVwgcbWl5dOkNpfSItKuUgI+Uk1E
 zF3inWyLA4nuNLOh8RcKsgrMVbdjw8TwNaBfyjo3PtBxiTMeM97rhnsGoKrzGhKzNBfW
 ietw==
X-Forwarded-Encrypted: i=1;
 AL+hErFYwMkKt6etdfmLhkIO8ne0iHEhJnjcx1ZTqtQ44OJS8IzU3iDqEIpf0oAo5416oYr166z6+Kr9Sg==@nongnu.org
X-Gm-Message-State: APuU4Z/Wf++tkUhil/MHtLNe1vQovqX01hlkKaH8wRaIpB/lasF9aIHR
 ycmhJaalcZc1h+ar9f0PaUJkLuAX7ccpCHMeCC4ZWN0NogXCNOiXR126iCIwPmTfZQyDUE5WORl
 KPSRSaRmF6bTcWaqFgGit/poP3EUJeyc=
X-Gm-Gg: AZFdTZegGUlTzIkhi9frElFyXR0clzWg/c/jbctehc+59w8TP7EItgjRxfnAW/6gDNX
 dBbBN/DAgz9dV+FDbXOz2WIS5+zlReMorOCSn7CTJ5941dh7NhKMIkl0Eu9Vou6Cdb3n/hwoQnZ
 7lWOqKaCllack1WXmgLEifX9/jtIlwgAJ+4M+/VPbQUOyQfTFejBtEoUXGb7DyO2JygAIoiEP6c
 Ko5TIGqqFQICapyG4ObaZ+Uwhs443UEr0lWz3vatJ/k7pgJ9l+u9mHBNari+r/W7JnvGf8BnmQ7
 RRPdV3Z8zg2CGsRldOEKjfOUzmAQ2dvGCVEXhoRTeVtfkcay2+fXiS6fZ9Cri+JUXL4A9sX24/U
 vPGomb/j9jQQLmgH5JWd/HP8831Ly/C+z3fnWZICxwgJ4lVWSyF/4DTt0TpiXfYKeWTQ=
X-Received: by 2002:a05:690e:801:20b0:67d:d7ec:58d with SMTP id
 956f58d0204a3-67df443b41dmr8386844d50.80.1796136834270; Tue, 01 Dec 2026
 06:53:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-virt-assert-not-reached-v1-1-af81f07853a2@gmail.com>
In-Reply-To: <20261130-virt-assert-not-reached-v1-1-af81f07853a2@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 22:53:43 +0800
X-Gm-Features: Aa3M54pNInt1-pP12-VfjUkvf7oi-Vro35nL9NFLNzgciR0mMpQxwjdbQXTdvm8
Message-ID: <CAEUhbmWorGnW+CwAjZOg7PNHRbsadqc3YQUKJvMddBeP3vGTGw@mail.gmail.com>
Subject: Re: [PATCH] hw/arm/virt: Use g_assert_not_reached() in
 virt_get_caches()
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>,
 qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::112f;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yw1-x112f.google.com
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

On Mon, Nov 30, 2026 at 2:59=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucero
<aleszlucero@gmail.com> wrote:
>
> Replace error_setg(&error_abort, ...) on an unreachable branch with
> g_assert_not_reached(), as documented in include/qapi/error.h.
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/arm/virt.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

