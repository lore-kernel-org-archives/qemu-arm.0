Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16B24606A31D
	for <qemu-arm@archiver.kernel.org>; Mon, 14 Dec 2026 23:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Cl143sYZ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdF3u-00075Z-9k; Mon, 14 Dec 2026 18:02:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xdF3r-00074E-GT
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 18:02:28 -0500
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xdF3p-0002SM-Bp
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 18:02:27 -0500
Received: by mail-lf1-x12c.google.com with SMTP id
 2adb3069b0e04-5be3cff0f6cso16778e87.0
 for <qemu-arm@nongnu.org>; Mon, 14 Dec 2026 15:02:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797289343; x=1797894143; darn=nongnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=T55zU0a5ZQsYanpHUpLPFSNLRkrW4/il8lNog47qxUw=;
 b=Cl143sYZ8qNLhUTrClQbySdfl1UpZWOamA4EBdiOViMyfR5Wx4pQGcZ6xBwwQuAU7C
 MYnRNYAAvuZU1ed4QOGdi5wPhcUixHPi4T1/YyDVD8gwE2nCkHyhhfaNPd2qct7JRE4p
 axdFUnDgdGh+oXELgsKFdaWU6NWCFlyR2kFZz3CcItI9CzuHgeHgrpRNicCd8rnFa4nX
 XKKxWjXzKdXDtD74iXp0gvCbvk3Da2DBM8Zgpe7X/5tK0DC7IElAHahh4qRTV6+srPwZ
 ik4SWx7wfZpZfP9zYhGeUAPNNJ0NENb4hQoOgYLdWa3CLWvAc165V1N27uqGdqaxVe4u
 LCzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797289343; x=1797894143;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=T55zU0a5ZQsYanpHUpLPFSNLRkrW4/il8lNog47qxUw=;
 b=nyR2/tOpd2qDpWpmrG8DrqUoBrRLjeTmB8JOYa9zZQUiz/42t9Xt5QRilh0dqfDvtA
 QyWJ+yeaVNYollHEFVqnZ9IflMVVKmPlt9s2MibQP2mJbhRP6s21etFQumoZfwUklN0Y
 6YQLgiACKtIDPijFJUT7hXt8ttuuob94P7Jcl6RBexhanIwCIShr0634AR7zTw00m3sR
 3MieNwZ9+gurKNlS6DJw4HniBXveHbXbTlrjyegWx2JmbqkM39ym/42ydm7AfqRo3Q8j
 fZbJA93iVCz+nuqPRmIkWcExHOqSJN5hyH9re4LOIlhha/nczVVmdlq/xebLjYuPn443
 +/5A==
X-Forwarded-Encrypted: i=1;
 AL+hErGC4x+0bsXHFBEJqDoJVLLuljxhkQYrfiun2gcFVtHMZDxwEoZTh3e6x1VSekRe/W8IH4288vnP3Q==@nongnu.org
X-Gm-Message-State: AB4q+uELQqIFMkzTvoqpx4uEVVGoedFPa89Ee5Du0j7YYzSeO/KPscm7
 F+twI6G5ZPEwn+JJohcDugFGUP20GVJW0WsKQH4RZdXP5l3Z15nNI7vrtfahwrCVvtE=
X-Gm-Gg: AZFdTZed4pPzv5uGrLcjgh3gDDbLeXCwh1l6fDA9dCsaFwo36GFj36E2C8XQ3KYaZCt
 gdXV6YkvmydopkBK7WvVw2d997rEe5Ao1aVOdqz03UvaApISgmMgnnF5xqpGX2FkTSS8md46tmv
 L05lQxcEbTx8SmV6Fz38nBgSfWxtZw12uTZwYpUc34GkORhXGnqgJIzHZKgfgA0HkY22DlRL7F0
 WTOfCbWBndAd3xKULWvTteJ31O4JwFs2Z2NAgh+G++1+3oms9LyiG8iNOmQk1u+tYSr09f2em9o
 7XBksKnMk7iianD5e1sdcBVbklJqm3JsLcrO1Hh7q7x3B1qPO7HwytGDXl/AsejY6f0EfW9OOY1
 PLv+kRT7/NmclKoWSNHuF63fAhf9Xrcul2hwm/L5A3+kWfmS06Gm68q4B2qdXDJTnwTiBHAiqFc
 21hAp6yaNVsD0R5yCLrFPBT5ziN0g7tzV+MIFb5VSTlEB0TF/iomIO5r6hcsVQjzh/9e49UAYB+
 NsF8/SSwITq4Hu3VDKTR9dPWGGJeYS8P1qWLVFnj9SQcEb/13dp0IboaDWb/mlxB7LEypcMtg/F
 OgyAaB2VrpU9xEyMuiEJOnK0SUyyTWKM
X-Received: by 2002:a05:6512:2c90:b0:5c3:a802:405e with SMTP id
 2adb3069b0e04-5c518815a1bmr2154294e87.15.1797289343014; 
 Mon, 14 Dec 2026 15:02:23 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:6523:4b9e:279c:9993])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54043d503sm7813e87.74.2026.12.14.15.02.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 15:02:22 -0800 (PST)
Date: Mon, 14 Dec 2026 17:02:13 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Markus Armbruster <armbru@pond.sub.org>
Cc: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 eblake@redhat.com, enju.kohei@fujitsu.com,
 lorenzo.pieralisi@linaro.org, gshan@redhat.com,
 michael.roth@amd.com, qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 kvm@vger.kernel.org
Subject: Re: [PATCH v7 00/24] Add Realm support to QEMU-VMM
Message-ID: <ayB1dZzjzHnjHdNu@p14s>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
 <87wlphhd7a.fsf@pond.sub.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <87wlphhd7a.fsf@pond.sub.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::12c;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-lf1-x12c.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 07:17:13AM +0100, Markus Armbruster wrote:
> Mathieu Poirier <mathieu.poirier@linaro.org> writes:
>=20
> > This patchset provides minimal functionality to start a Realm VM
> > from an Arm RME capable host using the following command line:
> >
> > qemu-system-aarch64 \
> >  -M confidential-guest-support=3Drme0,memory-backend=3Dram0 \
> >  -object rme-guest,id=3Drme0 \
> >  -object memory-backend-memfd,id=3Dram0,size=3D1G,share=3Don \
> >  -cpu host -M virt -enable-kvm -M gic-version=3D3,its=3Don -nodefaults =
=2E.
> >
> > It is a refactoring of Jean-Philippe Brucker's initial work dating from=
 a while
> > back.  It is based on Steven Price's latest work [1] and the integratio=
n branch
> > that comes with it.  It is also compatible with Michael Roth's third re=
vision of
> > his work on guest-memfd convert-in-place [2], rebased to QEMU master.
> >
> > It was tested on the QEMU SBSA machine.
> >
> > For convenience a repository is hosted here [3], along with the TF-A [4=
],
> > RMM [5] and kernel [6].  Instructions to compile and run the entire sta=
ck are
> > here [7].
> >
> > Of all the issues raised by Gavin in this post [8], only the last one, =
i.e (5),
> > has yet to be addressed.  The other ones have either been fixed or comm=
ented on.
> >
> > [1]. https://lore.kernel.org/kvm/axLnQQFSSNMOM03U@FCCLS0092175.localdom=
ain/T/#m5d3adf264c838d59a8a90750be171ffda90635db =20
> > [2]. https://lore.kernel.org/kvm/20261007134323.1606088-1-michael.roth@=
amd.com/
> > [3]. https://gitlab.com/Linaro/cca-public/qemu/-/tree/upstream-v7?ref_t=
ype=3Dheads=20
>=20
> I fetched this.  Doesn't compile on my machine:

Do you mean that you fetched `upstream-v7`?  This is very odd.=20

>=20
> [4175/7590] Compiling C object libqemu-aarch64-linux-user.a.p/target_arm_=
cpu.c.o
> FAILED: [code=3D1] libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.o=20
> cc -m64 -Ilibqemu-aarch64-linux-user.a.p -I. -I.. -Itarget/arm -I../targe=
t/arm -I../common-user/host/x86_64 -I../linux-user/include/host/x86_64 -I..=
/linux-user/include -Ilinux-user -I../linux-user -Ilinux-user/aarch64 -I../=
linux-user/aarch64 -Iqapi -Itrace -Iui -Iui/shader -I/usr/include/capstone =
-I/usr/include/glib-2.0 -I/usr/lib64/glib-2.0/include -I/usr/include/syspro=
f-6 -fdiagnostics-color=3Dauto -Wall -Winvalid-pch -Werror -std=3Dgnu11 -O2=
 -g -mcx16 -msse2 -D_GNU_SOURCE -D_FILE_OFFSET_BITS=3D64 -D_LARGEFILE_SOURC=
E -fno-strict-aliasing -fno-common -fwrapv -ftrivial-auto-var-init=3Dzero -=
fzero-init-padding-bits=3Dall -fzero-call-used-regs=3Dused-gpr -fstack-prot=
ector-strong -Wempty-body -Wendif-labels -Wexpansion-to-defined -Wformat-ov=
erflow=3D2 -Wformat-security -Wformat-y2k -Wignored-qualifiers -Wimplicit-f=
allthrough=3D2 -Winit-self -Wmissing-format-attribute -Wmissing-prototypes =
-Wnested-externs -Wold-style-declaration -Wold-style-definition -Wredundant=
-decls -Wshadow=3Dlocal -Wstrict-prototypes -Wtype-limits -Wundef -Wvla -Ww=
rite-strings -Wno-missing-include-dirs -Wno-psabi -Wno-shift-negative-value=
 -isystem /work/armbru/qemu/linux-headers -isystem linux-headers -iquote . =
-iquote /work/armbru/qemu -iquote /work/armbru/qemu/include -iquote /work/a=
rmbru/qemu/host/include/x86_64 -iquote /work/armbru/qemu/host/include/gener=
ic -iquote /work/armbru/qemu/tcg/x86_64 -pthread -DSTAP_SDT_V2 -fPIE -DWITH=
_GZFILEOP -isystem../linux-headers -isystemlinux-headers -DCOMPILING_PER_TA=
RGET '-DCONFIG_TARGET=3D"aarch64-linux-user-config-target.h"' -DTARGET_ARCH=
_PREFIX=3Dtarget_arm -MD -MQ libqemu-aarch64-linux-user.a.p/target_arm_cpu.=
c.o -MF libqemu-aarch64-linux-user.a.p/target_arm_cpu.c.o.d -o libqemu-aarc=
h64-linux-user.a.p/target_arm_cpu.c.o -c ../target/arm/cpu.c
> ../target/arm/cpu.c: In function =E2=80=98aarch64_cpu_dump_state=E2=80=99:
> ../target/arm/cpu.c:978:9: error: implicit declaration of function =E2=80=
=98MACHINE=E2=80=99 [-Wimplicit-function-declaration]
>   978 |     if (MACHINE(qdev_get_machine())->cgs) {
>       |         ^~~~~~~
> ../target/arm/cpu.c:978:9: error: nested extern declaration of =E2=80=98M=
ACHINE=E2=80=99 [-Werror=3Dnested-externs]
> ../target/arm/cpu.c:978:36: error: invalid type argument of =E2=80=98->=
=E2=80=99 (have =E2=80=98int=E2=80=99)
>   978 |     if (MACHINE(qdev_get_machine())->cgs) {
>       |                                    ^~
> cc1: all warnings being treated as errors
>=20
>=20
> [...]

