Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125A1606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 14:57:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=VhWpM05F
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeCue-0002FJ-Kr; Thu, 17 Dec 2026 09:56:57 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCuR-00029f-ID
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:56:50 -0500
Received: from mail-yx1-xb131.google.com ([2607:f8b0:4864:20::b131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeCuQ-0005ah-3E
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 09:56:43 -0500
Received: by mail-yx1-xb131.google.com with SMTP id
 956f58d0204a3-67da564d9f2so732868d50.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 06:56:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797519401; cv=none;
 d=google.com; s=arc-20260327;
 b=MeWUXoObiiMnvkvJ0F76pCCcI+7gZTZ0N1CpnyjAsVupJ4EZ9/az/PJ6NJYLonieLF
 00ye0aHI3LwQu8pdORrFYgx03Cf9/CxKzL1mua9aBhKtJN4o9oAnBPz+EtpIszatkfQR
 GeWMuxkeb8bgkdqO4oa9WLZ7WuGWvDjM+9yLMyYE/91KCVkjqr77oU62Bu8QxEQ+tjHp
 EWqQLfAkw7Q30q1OwYfNAjrqIpErSc7Jmrss55LXD+q6pdy0MoSd/bNkPwpl+WvD/RPI
 JQvprzU486l0jZHSAEQjLUFIZOtBgxaLRbJ3n1XAcm+vIktZsyWBl9GhS/7f6wHL3o5d
 gONQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=fZdoOKPb/DR7kefAgwPGzaKxIt4qvLaaTHmTAu0FyLI=;
 fh=2ZT2om/mJrP3PVlv2MuW35JOgZ0bRRH7RAYjLRLBqHQ=;
 b=TXjdLduu+cyKkqNJbzQwLlMWIUwzLFfMBl/m9ctPMi6DRGk7tSdgjOQl458UJQ4mfC
 vG1Zcuukmz5OW66myMkS8shyh5dH/2OBtuf8iE+qxjwyL05MZFFdbUBYaQ1qpo8/mrK8
 ert5zOJGRnkyYFGVE3glTOhgEwpx7xoBIbaBKrzZ+pR7gAk1YueAHVlkA31z6H++hOSA
 OWtISk8NQn15Lohh69albfNbiUzWm/aUbNJUSVmQ4YIGnJ5r9IthdBMSeyD2VlfnZ8gW
 x24e7nkAZKnNnaKveTx/XmDV+JsCr1ALV3tOztSkTh+IsEM3cXnuIgi8f616vxZzJyRH
 icJA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797519401; x=1798124201; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fZdoOKPb/DR7kefAgwPGzaKxIt4qvLaaTHmTAu0FyLI=;
 b=VhWpM05FTxHn77GsCYf4ElInzvv/eSKSnpDpyr1RPci/z93E8M5uC5I6TI/VP2BjrH
 sJsSD7Xi4lA0UgXlIRRxqTcgDFWXiw1oZraYTTo+xyrJ7lBBb0PfCdRq65f8L0MqmI++
 5SuirW/eE9Pg0iWwmp5ymyIo8q2bR3LeNKbsXDpCEh57qxyBVsOxDo/ud7HV+/j4pycl
 YaxQR8EqmSAOpTHFUWDXezLcjwzJnnxcHlCWKg9vn+FTXD9uYqJgrhnZDjCDZ15En5f5
 FHZWDqXpOxb+EhG+NiBgRekwu1VZ1CZF1g0kSI0/MyFgkCPt8G/UGVYSmsUjfBXCcfIX
 gDZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797519401; x=1798124201;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=fZdoOKPb/DR7kefAgwPGzaKxIt4qvLaaTHmTAu0FyLI=;
 b=QTJxrjZ/0AqdDri32Dsge8JXuholPKOkYxfPrwbrr44D4dTsFKY+xKt3+oC7nbASFr
 TxiJrzc/mFB1tr9fOEBay5LTF6+DwV+JiRuCe4ohfzNshj7b5AF+UUs0iDKksc0g9yTA
 oirl2fKuIgj+kKFlHK9b384k299eovECvwVFsmYsm4T4kxFFQJR+N36PGUAG/kQt74Yi
 xu9FI9u5/3QT41YGpfF4osxRftt2P1Mu+xqxENT0m4ecE3jmgmWKAnOx+ZxQ23Vu6E1P
 o31341bS2AnWv/upBItR/r8pecSGgfZ9CQ+f6YITTsyzkH2/J6mmi7sHsaDmeccq8o3X
 puKA==
X-Forwarded-Encrypted: i=1;
 AL+hErErwjzS4H3T+NNz+0hkeLC5unhoZz0pY5b8nrtU/h3JiCP1LPABXWJw/5bJOB63aKH69Aya3h09vQ==@nongnu.org
X-Gm-Message-State: AB4q+uG8Gti/N+nVmFoE7ojRLSsDHlHYN5OIARpcM0p/6jJqdM+gXye+
 NwaFosL3DJCHQp/YC8soneKl7CO0IN2TyKKNwwkgvPe7zFus/BZ+ZulMj6T101JEseskxj9s86C
 dPwqFv22p++AUDJLNLUfMOYArTUO7ToSHliacc6Rq7g==
X-Gm-Gg: AZFdTZekNZQAIP6ZMv8iiK+G85Bv8gFjOTOjXPFuSKgKUwgMZvPKoyewL5SJIlxCYcM
 YUM4l20Krzhrn+cwTKFaCFaNQOYp8H/s/q7iWsiQViQQHqZ3LDWUmhpnjDhhAzYlPJmaew9Ib+f
 Fs0THOP6BUGlAAcxaBDp4eVdm+U53rf2d4GRcxL477jqtNAB3lMNXQGJSgZxf67Se/4RtR80BOW
 5WhiuUO2MTo0C3quJJWh3pYSrbdrfmkWz9HtkXoUNaJW9Wtv0tTNA7dDYO0D3GSOvZdF59R5OsY
 iRSlF0Dzc/VHdexdfobo5apBHTCSeQQdTO1kW8va4dF00CwtQBRi7E5Wg+vUUEDhbmH3Dd63zqf
 pI2HILYOu2bD0T8+1FTXSTUSGZY13CDTDbQQdwmJ9pi0niYVgi/alEEOpWod3Vctre1VmRfWpOz
 Kqf3Yf52mHr4H/NJICUqaqt+wqxCP/ntM6a6ywcgibTg==
X-Received: by 2002:a05:690e:4406:10b0:680:47e1:3253 with SMTP id
 956f58d0204a3-680bd5c3938mr667991d50.51.1797519400701; Thu, 17 Dec 2026
 06:56:40 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-add-scobc-a1-board-v2-0-99f33808e2cb@spacecubics.com>
In-Reply-To: <20261204-add-scobc-a1-board-v2-0-99f33808e2cb@spacecubics.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 14:56:28 +0000
X-Gm-Features: Aa3M54qyYp5xMt12wjuW9EQKQk-Z7xI43LbQfGbn3anjAV3h5oMxDgkBliWbybs
Message-ID: <CAFEAcA8MfjLHUwnomnGV+jotr3_v+ns47qsoCOx2YAabrRVTVw@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] hw/arm: Add Space Cubics SC-OBC Module A1 board
 support
To: Maximilian Zimmermann <maxz@spacecubics.com>
Cc: qemu-devel@nongnu.org,
 =?UTF-8?B?QWxleCBCZW5uw6ll?= <alex.bennee@linaro.org>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Paolo Bonzini <pbonzini@redhat.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b131;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb131.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 10:32, Maximilian Zimmermann <maxz@spacecubics.com> wrote:
>
> The SC-OBC Module A1 is an on-board computer module for CubeSats made by
> Space Cubics. Its processing system is implemented in an Artix-7 FPGA,
> which hosts a Cortex-M3, 4 MiB of main memory (HRMEM) and a set of
> peripherals. The module must be mounted on a base I/O board. This machine
> only models Rev. 2 of the module and not the base I/O board.
>
> The default FPGA image provided by Space Cubics contains so-called
> mission bus peripherals, which are user definable via an FPGA image and
> live in the range 0x5000_0000 to 0x6000_0000. This is the only image this
> machine models.
>
> The board is already commercially available and in upstream Zephyr
> as scobc_a1. To make development and CI easier we want to add it to
> upstream QEMU as well.



Applied to target-arm.next, thanks.

-- PMM

