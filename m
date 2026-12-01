Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7D3E606A320
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 13:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/QOxtlZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYNf7-0000rg-5r; Tue, 01 Dec 2026 08:12:49 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNeu-0000ZI-4o
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:12:37 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <bmeng.cn@gmail.com>)
 id 1xYNer-0003tb-WC
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 08:12:35 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67be1e468a8so11317121d50.0
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 05:12:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796130753; cv=none;
 d=google.com; s=arc-20260327;
 b=NM9lh78ut6e0PAkUxEEC0jjNgrsjqZxx8dKLNp5PGPxzrX7YN2IcBbI+8mAD4KYKUj
 4vUhJn9fFN/5x8WYH+mz0FchQ+9oZtslhZ8DwCDESVe/6UdOYFTp1S1QhoHZHudYK1gM
 ZiI0iUI7o4l4aJLigDdmz85U6I98hznlVB0128MCmRc9Z3HP30CIAfd3cNkXBMyzU4f0
 1X4Y+s1NY2C7EeBYnMNls0mpWMB3QhVFn0Pklfv3Q0CA4ffF45cREkk03MVFX/84/SPJ
 YbdWGMYz8w3VKuXkdDCJrLEi0ghDOgzHoRX/dWIVd5mXhgk7q2MQk1TyQ6AZmrnkxKO4
 Ag2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=JagTmgYS/M8R5yQazxOR3RsMHZomL7cq613jj1IryZo=;
 fh=/mvRm/+1V0UsyxAxJKlGGJ5/5A/wlUuXxlqzfg6eREQ=;
 b=PPEU6m0RvbVow2ALN0KE13o1ux/L/hBd/9L7ASg6IhRu5pOwgeb1iohXSF3HKsUNdQ
 0Tdewb8hT5M/s/g+0/ULd2jQAApI4y3WE8dEjQV4ktgXJaBDw+gJmhq5m2TeQA0OeLoY
 o1GZIUpnqiQxtJxURBhPL7etzN05d+1XejhTITVStqO0iBHqliJ9LeUD7ZdHn3kT2Uox
 J+M0jGhwn2RieR8vyHiPYlgKqcjKKX78opowDxyPsCX01awV6H5E05WlmvZNiARJ4vgP
 7eapOpRpvxSTSbNoFxKPokvKJMekYHOM6/LkW9vba1PROQtbOrqBxx/is6cVm5kRzHFW
 nXXw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796130753; x=1796735553; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JagTmgYS/M8R5yQazxOR3RsMHZomL7cq613jj1IryZo=;
 b=y/QOxtlZ43MCwSB0o2dsHZSRhjXBw8hqAVKKjXJIPdOjITo1/AyZ2tZ8Bu0ZToTYaI
 /Pp4RkfzCcZsuJTexTxk/3SiizWSTEI24/Kc16pj4FDjw898lwQOsPN9IrBoHS7zTOob
 Bsarh1MDOXbDyCqduOU9FHYfW+KdzCqSiGTztEm80GV19cfQeIJsd/okAOE/FIZetJdx
 jfcKiiv+Q+GL3lk80Ag+8KHXIrHwG45zlZK4wjeQfa2FL0gqQvs+S7Ytzyaf8o+FdqTb
 zGXmnzSa/phVzmdvaE9pPVo6RFwQuIAiEnwKmS5SMe7Pr4LpsBheb3cYnKVwQ7U+xKOg
 iobQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796130753; x=1796735553;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JagTmgYS/M8R5yQazxOR3RsMHZomL7cq613jj1IryZo=;
 b=uHUZIIMHtQNvMG/oekUabRmpXXO4hE+q0B7LktOdnEkUkQLa+QQHWn6dCugJsn0DLH
 zMqSdf+AXttXXu0WK9QA298JDjW9aCJHkZLBR4dd+8D6quMqRbYzr3+WnlyhbBv3FAFJ
 hqsaSPu8lGZQIvJpPPbVyvXuVdcNLahnFRhIn+lyjxrEctc1aJDhttHfeUgfPDrOAY0Y
 ObuWewcGmrb2a6e8k6/TaS/b4GNRuu5O25UAA0XplhngNv0su/FzB3xZtd40fstz346V
 QY1PFfTGF1R7dr/IOlLxIOfHLYj8Sg3fpMGkkbxjCOzeCwkboqD/HaWcrEo0oFOEQxN+
 mKBg==
X-Forwarded-Encrypted: i=1;
 AL+hErHcYPk6qbdr9xPf8FuNn7Z6n587UCwCvrI4g1tl0lUPkGk4n3dk89Vb7GPKatYnxUi8KIQRQ5FZzw==@nongnu.org
X-Gm-Message-State: APuU4Z8wQ8d9CbWBAdCat+66bpfeiwmnG2ZrMIKx1pQxDu/WU5jx7UaV
 qvowX9xC6uSxd1XZP0TFA3WtMp1fkkUSEj0dsb/EG15KS+rdkOl0qwXWOZyIJ9hg1Hr/VHZjeS3
 bMNtEYyeIXsJaaq10VpOBwoSqub7Cosw=
X-Gm-Gg: AZFdTZfhGHjrkyYAhgVh1jYpeSX+lX1I+U9N5oxsZZmBQL2/TDgQOTt+c8rknetVxaz
 W/wO4CvG7wYkKhaIVDv9kEvr/brAF0L1tPG6j1K1Zhpn6sfJyfQHQ7P6V3n8uIcaDJDgH8I9xZu
 LcQxPV/kdirZU7AW072YSX3ozLAxw2JheuazzrKsdKd8pUpNh9CTF9fe9QZLLqg/HOSA2g/oZf6
 veZ4b5hofA/BaWOwz8uc1vxLXhwzeIX0oFEWGFUG7PRNQYReWUBICvCiLZEZUlvBkzt3M21gXaP
 N0A9vrCMLxhAXK68Fs7BifvUUXsWbi0l25wAzVMFme/nFAvEG82H0FHdDQSP5EDmnoxOWSSandY
 CtKJ7Tv78rtG/pS/zp0yIl/GO62A/Q7OpFfLKXEc4vhg1vPzbBnmZC2RPDd9bQnPKIEI=
X-Received: by 2002:a05:690e:e8e:b0:67d:ab75:a924 with SMTP id
 956f58d0204a3-67df43fbb1cmr15293456d50.45.1796130752589; Tue, 01 Dec 2026
 05:12:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130-i2c-resettable-v1-0-20fd09c9c35f@gmail.com>
 <20261130-i2c-resettable-v1-4-20fd09c9c35f@gmail.com>
In-Reply-To: <20261130-i2c-resettable-v1-4-20fd09c9c35f@gmail.com>
From: Bin Meng <bmeng.cn@gmail.com>
Date: Tue, 1 Dec 2026 21:12:22 +0800
X-Gm-Features: Aa3M54o-DhOlzGj1aLaTfoHhDmLrPqlYwQlIMj-mYPyodVrV7VNgV3xpFboG8S8
Message-ID: <CAEUhbmUid+RTRkTMUPYjNf1eA03d71MDP0fiF9SPanHvtoYzaw@mail.gmail.com>
Subject: Re: [PATCH 4/7] hw/i2c/microbit_i2c: Convert to Resettable interface
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>, 
 qemu-arm@nongnu.org, Joel Stanley <joel@jms.id.au>,
 Bernhard Beschow <shentey@gmail.com>, qemu-ppc@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=bmeng.cn@gmail.com; helo=mail-yx1-xb133.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:04=E2=80=AFPM Oscar Alejandro S=C3=A1nchez Lucer=
o
<aleszlucero@gmail.com> wrote:
>
> Replace the deprecated device_class_set_legacy_reset() with the
> Resettable interface by implementing the hold phase in
> microbit_i2c_reset_hold().
>
> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com=
>
> ---
>  hw/i2c/microbit_i2c.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>

Reviewed-by: Bin Meng <bin.meng@processmission.com>

