Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB541606A322
	for <qemu-arm@archiver.kernel.org>; Sat,  5 Dec 2026 06:24:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPmKVSFZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xZjBF-0007DN-RQ; Sat, 05 Dec 2026 01:23:35 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZjB7-0007Cq-1E
 for qemu-arm@nongnu.org; Sat, 05 Dec 2026 01:23:26 -0500
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <aleszlucero@gmail.com>)
 id 1xZjB5-0007Ot-7A
 for qemu-arm@nongnu.org; Sat, 05 Dec 2026 01:23:24 -0500
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-c5198302d38so281477066b.0
 for <qemu-arm@nongnu.org>; Fri, 04 Dec 2026 22:23:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796451798; cv=none;
 d=google.com; s=arc-20260327;
 b=pAg9yB5zcwt7cmDV2OLWG9Y0hcmEQ8Kb0UumwG3MWJcG8urJcUpXQB4XAg/6n849x3
 7VZDW91eS3wZvD+nX8Abm3v4Yqs5oFaTBbSslGmGvTC3UcI1QK603Bk6XfU2Fe0T3f6u
 bd5JykXoimMe0ZEpxM8OBanzUh2Pd0nvBopO3W721gxGFxStkmM4JOq6WWl3udhPWWyE
 kMvvKeGMYENh0Xp2McN2Twg4q3v2g9RmUmtthmGtrz+/BiqHzk3fybVNRczaIt01frwG
 mbmHb20iC1Te29y+HcM/s/hRhfUVgUCmrpbDGwnv610grKqa+UQiC2abmNmcQBqiYBJ9
 gkEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=1I9Oa0X1U1l3q4dQR2n2NP9wGg52p9/m1GyhwSWm58c=;
 fh=bFGP2sUU+1moo9WTPJXZr7PM09MN4UzWh+6EWTr0CmE=;
 b=m1vUguBdKgoSKdI2alpc0ZoHdCE0/f71C3iQStnbMWaiTDD7yMBd/ngcpN9KhOxNqa
 JRvB5FMDlwxcyMDn/dm5vChxWFGhOmsTR5cGBSuo5A8YFFzXrQxNYT7KEEeWipcS4BQi
 IfQX8fMsqFwNEOgBlEIAGRIJnTL6WeaRsazX2W3fiGvHBlrwwZAK28+4Y+nYlxFRvKWF
 4SrDOwX4nl64G7gSdoGofvE0Hg4Q9G6LtsXam6orT85g3N63NY2xXijTRj/JyVeV2cBr
 ar3eTQl2XXYYYQG3ME5EPx57/zUmPUUkwbWGLkgiMrei0S+Slu6YOzSUQLsv2m4nZzoY
 YYlw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796451798; x=1797056598; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=1I9Oa0X1U1l3q4dQR2n2NP9wGg52p9/m1GyhwSWm58c=;
 b=TPmKVSFZ/+zHNs5qPlcfYrC9xgqUfLpLNvsDZpX/SiOWUC/RjDQ+lUfPg4mq+KKNS1
 qD4n+G1VjW+dONgnr+leVuCG3GIrwEeuJkz+0prHAtiVAev9ff7priWZZEiOKfLYPrMx
 LXjNGtg06TrtmCGoaLIw5JBTgdCR/2DZi0K64eKwL+ZwGU2mW7nydQz3bkwKEgKSX+CU
 qyOw9L9YSSBXtp0aT49EAVlou/C08iLb8tMDMijGaYpjUSTS1oSNe8CI+Ol6af9DLcTB
 mUoX6HBBWPWUbWuv936zhavBaoVIcOQiq55ug7ViSBL8YaQAJd+zel/oVPY0VAJY5AbL
 K5OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796451798; x=1797056598;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=1I9Oa0X1U1l3q4dQR2n2NP9wGg52p9/m1GyhwSWm58c=;
 b=rB1+q9x0CM3gAwSAgm5TZNZWLabfQhYkeq849BJNrUHj/uo1rjWEEsLuWqh0mwsMfN
 yJ5cjyXHPp/r6HbTbflOSMijco61tU9u0hjGsv/GRfHQHLI19K4hjGoDq0PtWSvANR39
 U1MA8i9q5UdC+DHDx3LqZo5kGWC1KZBDcUy0Nmho1WE2bqMWMZ5IUemjyLJmVxca0HWP
 iLFMQrW+t0chg9wzQ3Kr9LtA/MHTXLeCWDyS5opWdMNcIlZj6Hvjjkr6db/KKuo7A4DN
 6ClRO1Bg1gD1aVH6Gi/0VjVAZCgyazVojz2fR2Fg/4JEqr/o+8Yj/sz/mTh8mxO2PaiR
 TzCQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGOPGHo8dgPRA7mQePR3Fp9q7YYfk/BRp5BHX/nOlGDGLVICnrXEsry1UOHBwaC6Fp3JeQumPJWGQ==@nongnu.org
X-Gm-Message-State: APuU4Z8AJCRfg3hMRLpoMQQzBx+61K44HXafyc/cTbSqtQT8ybJdfXmk
 xAAmaALetQ4hDhM+Jiwl56V1IlHB/G1JbEahNGLG7lnaXjQInMMLxuddSZdWcvL70XB/PaGZn08
 DehOkximGLNrtuanDZpEts7Wg0Qgdr2c=
X-Gm-Gg: AZFdTZdd+VsyyUZPIaYfRizYDleJ4z2Sxoh4e+ViFFmU03T8erVfbukcqHEdyby1pnn
 Augxf52ihguoBc5ZjNK84d/l89mCsGobdnwoVBMLFLMAaBsh10HdSQE7zVsH78giDFybdzKKVhg
 yotTPwZAVO2UBadAcQZvH4rSBRzyqVDk4fPeXx+aoPAEYIhi6DywDUMvv+FERbt28wgyMJ5ym5b
 RIDZoHIEyiNlMzIzx9nbx7DyXeHeY9MU4X9qR/74hOupUUv40WapyRpzpa7TBJox6/NxOYsKH89
 Zh8GIKx2x95gBRZHQN/yj8opFlu3MC7dxePPK1+e1wcRw68hGsYvfrYZKbyFwWBcQhguXGlWr1Q
 8xIeIhGX4uZFWPwLtUQEoF1VxH1yZn52u1H77c5/wu4vZKMSlgvzYej26uIAWC/Ie02QvrMoD0U
 eGU6+hXcSBdg==
X-Received: by 2002:a17:907:9611:b0:c2e:2252:6ddb with SMTP id
 a640c23a62f3a-c52624e2ec0mr271752366b.10.1796451797710; Fri, 04 Dec 2026
 22:23:17 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204-misc-resettable-allwinner-v1-0-1810f5380311@gmail.com>
 <CAPan3WrDLm1YdkP5zMyHC1=k928t3S-hZwK8w64otR_hmj=Mtg@mail.gmail.com>
In-Reply-To: <CAPan3WrDLm1YdkP5zMyHC1=k928t3S-hZwK8w64otR_hmj=Mtg@mail.gmail.com>
From: Alejandro Lucero <aleszlucero@gmail.com>
Date: Sat, 5 Dec 2026 00:23:05 -0600
X-Gm-Features: Aa3M54r1MCYXDHDUXsv7Hlcna6aaGuFKpminfN6uoNCbB6pTnHG_k74mHYlfAbU
Message-ID: <CAHDi9tp0JfbeQ64uiP_W26211ByW++oHDzOPC8vx9MbWJ_Y+NA@mail.gmail.com>
Subject: Re: [PATCH 0/8] hw/misc: Convert Allwinner devices to Resettable
 interface
To: Niek Linnenbank <nieklinnenbank@gmail.com>
Cc: qemu-devel@nongnu.org, Peter Maydell <peter.maydell@linaro.org>, 
 Strahinja Jankovic <strahinja.p.jankovic@gmail.com>, qemu-arm@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=aleszlucero@gmail.com; helo=mail-ej1-x635.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 FREEMAIL_REPLY=1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Niek,

Thank you very much for testing this and for the review!

Best regards,
Alejandro

El vie, 4 dic 2026 a la(s) 1:20=E2=80=AFp.m., Niek Linnenbank
(nieklinnenbank@gmail.com) escribi=C3=B3:
>
> Hello Oscar,
>
> I don't know the details of the new three-phase Resettable interface, but=
 I tried out your change on latest master
> using an older OrangePi PC image and the system was able to boot with a w=
orking network interface:
>
> ./build/qemu-system-arm -M orangepi-pc -sd ~/Downloads/qemu-images/Orange=
pipc_2.0.8_debian_buster_server_linux5.4.65.img -global allwinner-rtc.base-=
year=3D2000 -nographic
> WARNING: Image format was not specified for '/home/fox/Downloads/qemu-ima=
ges/Orangepipc_2.0.8_debian_buster_server_linux5.4.65.img' and probing gues=
sed raw.
>          Automatically detecting the format is dangerous for raw images, =
write operations on block 0 will be restricted.
>          Specify the 'raw' format explicitly to remove the restrictions.
>
> U-Boot SPL 2020.04-orangepi (Oct 26 2020 - 16:27:23 +0800)
> DRAM: 1024 MiB
> Failed to set core voltage! Can't set CPU frequency
> Trying to boot from MMC1
>
>
> U-Boot 2020.04-orangepi (Oct 26 2020 - 16:27:23 +0800) Allwinner Technolo=
gy
>
> CPU:   Allwinner H3 (SUN8I 0000)
> Model: Xunlong Orange Pi PC
> ...
> Orange Pi 2.0.8 Buster ttyS0
>
> orangepipc login: root
> Password:
>   ___  ____  _   ____   ____
>  / _ \|  _ \(_) |  _ \ / ___|
> | | | | |_) | | | |_) | |
> | |_| |  __/| | |  __/| |___
>  \___/|_|   |_| |_|    \____|
>
> Welcome to Orange Pi Orange Pi 2.0.8 Buster with Linux 5.4.65-sunxi
>
> System load:   5.79 4.91 3.34   Up time:       16 min
> Memory usage:  6 % of 999MB   IP:            10.0.2.15
> Usage of /:    6% of 20G
>
>
> New to Orange Pi? Support: http://www.orangepi.org
>
> root@orangepipc:~#
>
> So looks good to me:
>
> Reviewed-by: Niek Linnenbank <nieklinnenbank@gmail.com>
>
> Regards
> Niek
>
> On Fri, Dec 4, 2026 at 6:19=E2=80=AFAM Oscar Alejandro S=C3=A1nchez Lucer=
o <aleszlucero@gmail.com> wrote:
>>
>> Convert Allwinner SoC peripheral devices in hw/misc/ from the deprecated
>> device_class_set_legacy_reset() API to the three-phase Resettable
>> interface by implementing the hold phase.
>>
>> Signed-off-by: Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.co=
m>
>> ---
>> Oscar Alejandro S=C3=A1nchez Lucero (8):
>>       hw/misc/allwinner-cpucfg: Convert to Resettable interface
>>       hw/misc/allwinner-h3-ccu: Convert to Resettable interface
>>       hw/misc/allwinner-h3-dramc: Convert to Resettable interface
>>       hw/misc/allwinner-h3-sysctrl: Convert to Resettable interface
>>       hw/misc/allwinner-r40-ccu: Convert to Resettable interface
>>       hw/misc/allwinner-r40-dramc: Convert to Resettable interface
>>       hw/misc/allwinner-sid: Convert to Resettable interface
>>       hw/misc/allwinner-sramc: Convert to Resettable interface
>>
>>  hw/misc/allwinner-cpucfg.c     | 7 ++++---
>>  hw/misc/allwinner-h3-ccu.c     | 7 ++++---
>>  hw/misc/allwinner-h3-dramc.c   | 7 ++++---
>>  hw/misc/allwinner-h3-sysctrl.c | 7 ++++---
>>  hw/misc/allwinner-r40-ccu.c    | 7 ++++---
>>  hw/misc/allwinner-r40-dramc.c  | 7 ++++---
>>  hw/misc/allwinner-sid.c        | 7 ++++---
>>  hw/misc/allwinner-sramc.c      | 7 ++++---
>>  8 files changed, 32 insertions(+), 24 deletions(-)
>> ---
>> base-commit: f210851c088e477e9b79fa906b60c4f15a8bb011
>> change-id: 20261204-misc-resettable-allwinner-0fbfec7a6e20
>>
>> Best regards,
>> --
>> Oscar Alejandro S=C3=A1nchez Lucero <aleszlucero@gmail.com>
>>
>
>
> --
> Niek Linnenbank
>

