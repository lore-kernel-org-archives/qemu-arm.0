Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABAA606A32D
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 15:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=h3wnjEMg
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeZXt-0001vz-Kr; Fri, 18 Dec 2026 10:07:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeZXl-0001vF-JL
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 10:06:49 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xeZXj-0001DN-Rv
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 10:06:49 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-4ed5ab3b0bfso750548f8f.2
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 07:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797606405; x=1798211205; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=3BvlQxF9NDxDpz4/dHBLEuf2N722mJm6/0S4gLGFqs4=;
 b=h3wnjEMgf8TBAl2x31dC4TkdFW1Onc4t7WONdTHAcaOIGHjGsMmTt5IAx0THtf8+i/
 jw3bEmrjfgcwVHexkmKngtB1t+b3VKD3X1h2XQnlQNZCKPCl5vf8facg7HvV5FNwBi0F
 0YMD5Gxsc7W2lSstiqj9YYfIhd0q0s23kG5IW9SmK2xLmeoO8pVcz4bMdxSfpE82LEBQ
 SgIQCfRAefY2LvEJ/EZA7ECOQWoiUXF4zpYzndSzcMMR3Xzdnkulzq9Py55Xo406INSB
 qR8udLGCqJRv6XrBmt5pTdh5+YzB+7nfomY3UN+rIkuIuTGRr6hLE5RfgNuFZmDQ9a9C
 xLkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797606405; x=1798211205;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3BvlQxF9NDxDpz4/dHBLEuf2N722mJm6/0S4gLGFqs4=;
 b=ee8rUAr6/UofV8vFCpTSLEq7so5imSaQDoIKulJMUrNlD9B9YzT1k+M5/XYJRuaoQI
 hHBWcOZfABQJfbeejD31huBYcvHBZvdcOgXVCqiKYxV7rzKdi1rhCDN9N3VeOddiTmz2
 HDN3kBpsNLSBDWGF8VlV85EXXzoMcGrgoU56DhQWlfNpjujavg1KCM7935/AknqNiEpv
 si3hCb2hJKXTMiFMVAWdLpi3MM5KIwhm5n6Htzq59dCGbqcvHvVnEAek2E0zyjuReEWa
 0YeJjV0Kz34Bm/LhyuncsagV+Meg8seAoycRosuulwgRR9ml0nYpTKDXdckZuljNzlh8
 45Pw==
X-Forwarded-Encrypted: i=1;
 AL+hErGoXWtbPKlHRIzcWO+vP4U+vuyBrfmhl8Xg8Ong9A+rPnLHsSDRZ5JpcWIDWyuXRfD6pkJpm/wY0g==@nongnu.org
X-Gm-Message-State: AB4q+uFUTBKkH+VlzAv9AyKnw77wlSZmT68Ih98UhU8HRCFtoubORXBW
 /sn5DGkqp7BONvhuulkUHt8j7PUoo4kHgM1ap6k/gPfMrcmH7y3sOnaqrO3Bkv2phMw=
X-Gm-Gg: AZFdTZcCotYzqmB7QNxKLZG0I3Ln52nAd0jrKaKRwIDHYtaop76XQAVfKNOPryAv9Xe
 zfv2ncTNFBEnVsBZXMl/R9yq4non8jPnSZ2Bb+OvQ8ncV9Jy9wU0JNkoqi8KZOrxvbHBXGjJQ3d
 GqjeTpaVMYhbHrJGQ8qPCD9jhsDsOLHl1wTeEJk9pmVSBR3Y6sdhTqaAgQDq/v7Wppgx/3s5Kxm
 lYAJCboIoZs3rmpc9mxy3f/0z9jiDiUfUKT69qNCcbQ658AuIFR3QTnGH5N/uGpQ73GNjeZFFLd
 DFJx0tz0s7bgZhkLlQFS1BGVJPj+D8WravG7hdvp+2b7LmJCVidu5Fwa4TgR0B0SG6uHyKBalFR
 ugziaBzsezmf/259u2lRdZqyQ1E30kIvWkLO4tCzduPcQd/iq+Yq1HxS9oAt2H79NqTHO1XqO10
 Guockc7vmfBWhvvgRLPL9VyGczRkLAmbTutk4LVpoF7+HXpQrm9nywB6bIQ8JayhPdJvpdrhdWr
 AymjUy7DevWK4Sy2VTKMHGUdFUK3N/c6gyEjjISK7URad3K56mXRrQ/urdz1LkZt0laI7bgRCdT
 PhQsgycD9eaM+9d0rHbVCAch66UKSKR0PTK6DdTwqDCDegb8m8hMuxOCuDRnIbUOlstpRd8=
X-Received: by 2002:a05:6000:454f:b0:485:8cc8:1f5f with SMTP id
 ffacd0b85a97d-4ec2001b6fbmr7036486f8f.42.1797606404877; 
 Fri, 18 Dec 2026 07:06:44 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ecc78fd833sm8101901f8f.28.2026.12.18.07.06.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 07:06:44 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id EA8755F87C;
 Fri, 18 Dec 2026 15:06:42 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Peter Maydell <peter.maydell@linaro.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>,  qemu-arm@nongnu.org,
 qemu-devel@nongnu.org,  qemu-stable@nongnu.org,  Marc Zyngier
 <maz@kernel.org>,  Xuheng Li <xuheng@cs.columbia.edu>,  Fuad Tabba
 <tabba@google.com>
Subject: Re: [PATCH 2/2] tests/tcg/aarch64: Add a test for the GICv3 running
 priority
In-Reply-To: <CAFEAcA8c8H5aWNLOxQTj6+1t2em_Z5h7CTrpDQXw-Msa36RK_g@mail.gmail.com>
 (Peter Maydell's message of "Fri, 18 Dec 2026 13:49:44 +0000")
References: <20261215161930.243705-1-fuad.tabba@linux.dev>
 <20261215161930.243705-3-fuad.tabba@linux.dev>
 <CAFEAcA8c8H5aWNLOxQTj6+1t2em_Z5h7CTrpDQXw-Msa36RK_g@mail.gmail.com>
User-Agent: mu4e 1.14.5-pre3; emacs 30.1
Date: Fri, 18 Dec 2026 15:06:42 +0000
Message-ID: <87o6aiaarh.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x433.google.com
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Peter Maydell <peter.maydell@linaro.org> writes:

> On Tue, 15 Dec 2026 at 16:19, Fuad Tabba <fuad.tabba@linux.dev> wrote:
>>
>> Add a test checking that ICC_RPR_EL1 reads the priority of an interrupt
>> acknowledged with the binary point set to its maximum, on the physical
>> and the virtual CPU interface.
>>
>> AI-used-for: tests
>> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
>
>
>> +static int check_rpr(const char *name, const struct ack_eoi *res,
>> +                     uint64_t intid)
>> +{
>> +    ml_printf("%s: INTID=3D%ld RPR=3D%lx, after EOI RPR=3D%lx\n", name,
>> +              res->intid, res->rpr_active, res->rpr_idle);
>
> Using %ld and %lx for uint64_t variables is bad practice, though
> we get away with it here given this code is only built for aarch64.
> (In QEMU proper it will be a compile failure on some platforms.)
>
> Better to use the correct format specifier for the type (PRIx64
> in this case).
>
>
>> +int main(void)
>
> This main() function takes no arguments...
>
>> +  'gicv3-cpuif.c': {
>> +    'cflags': cflags,
>> +    'qemu_args': ['-M', 'virt,virtualization=3Don,gic-version=3D3',
>> +                  '-cpu', 'max', '-smp', '1',
>> +                  '-semihosting-config', 'enable=3Don,arg=3D2',
>> +                  qemu_base_args]
>> +  },
>
> ...so why are we passing it an argument in meson.build ?

The arg is the argument taken from boot.S to specify what EL we are
aiming for:

	/*
	 * The test can set the semihosting command line to the target
	 * EL needed for the test. However if no semihosting args are set we will
	 * end up with -kernel/-append data (see semihosting_arg_fallback).
	 * Keep the normalised target in w11.
	 */
	mov	x0, SYS_GET_CMDLINE
	adr	x1, .get_cmd
	semihosting_call
	adrp	x10, cmdline
	add	x10, x10, :lo12:cmdline
	ldrb	w11, [x10]


>
> -- PMM

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

