Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5C3606A32D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 12:13:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RnWOlwft
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbGYB-0003UW-VZ; Wed, 09 Dec 2026 07:13:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbGYA-0003U2-I0
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 07:13:34 -0500
Received: from mail-yw1-x1131.google.com ([2607:f8b0:4864:20::1131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xbGY8-0002oo-OT
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 07:13:34 -0500
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4e2ec4b42so6116617b3.0
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 04:13:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818411; cv=none;
 d=google.com; s=arc-20260327;
 b=iinMr5AGLO7KUFYNlmy+MTCn1Rr8FWNarCJJMqWoTQeKPitJ0lKi2gj0MgRDHb7gom
 t2YYW+c9+W/40TlX++ug0OgSAEqKA/tr/yuYCcytBK1VcXsWlj6IE6jR0H2CvgirZVOT
 uHuW7eYPextw1z/sbGhTgGH5Da3NLcH2Hm2lVRzITLNZUnXW9Pc+s3M3ftlAfnGaAgju
 IfHty0hGC1OPZUHUdeUh5eXFqdO2w6bEdIdKfFYaDnGFJUzmCU7NDkzlkeAX5f1Y8wMB
 OoP7oZa23AAoLIynboofPVVdO9jA23oK0+5RKlLUsTCQcMXcWEDdgrclXOUZDaH6dVBu
 7pKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=U198nWgdySUp80S7lHmsVlTVEpuvUuxSXRXTfnZwy2I=;
 fh=Ftp4JtgN12cwSViGRHklen7Kr3qLDuaXuSSZna/eo3Q=;
 b=ed9wWZI6bijbHOFb0T+jwn61xyQPlU1i4ctO+dV4V6IrPrYxs6fOyTWyUGCHcsMoQD
 GUPM7UA8oTgWO9vDu5TYOWc6UaZCu/9BQ44l6mhmq8qnb3hT9LmJV8hwsvlMqkJCLUO6
 5gH3JqKP+v0UbJc44kt88fZLUWqADh+/cOK1DbmmTMRcquKxifVmhG+RB6N9H++i9zbM
 +TcPbi1kSLWRI760B6291GOTovvj8Mb+9Eiwcg9hC1Z2C6AqfMPjYcack7r3Tp/zm7cI
 hIj8DJVyihQK8ArhGpXPvNhFB5kkUuaIILMqLML9qtNHUrK6iPp2DndR4KibhAv0c8dI
 W4qw==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796818411; x=1797423211; darn=nongnu.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=U198nWgdySUp80S7lHmsVlTVEpuvUuxSXRXTfnZwy2I=;
 b=RnWOlwftVk5zjXeb39s1I4qfKDSV3phMS+RE2wxI4KqWZXxKNtGBgWiz0YfLteYyq+
 EdCClkF32cvSruIcaAeSJ6nq00VuoY7rYaHAdXHjSIP6OWD/h0V9KfFYZ6QlAypEl+tG
 5W87CJtkl5dMTK4wvdFkoRiSIpBrbjY3Xfi7+n2puweVbRg2M2c2UaQYfuSRu7DGqyw2
 3pUmnsZUNi+DaMd3vNeFm4B8HTvE3gSHFv+9p05um+lfI5QrMYuWzb0ySni6snSy0JL0
 YfnSAkwcZkpp54qXPXYQ/zyD0S1ub4XHr40GMFlvRD9Fnn+78/6A6+WaiE+hH6AtUCI5
 sMNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796818411; x=1797423211;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=U198nWgdySUp80S7lHmsVlTVEpuvUuxSXRXTfnZwy2I=;
 b=AyfT1NNkyUFO14D941uAKpHvI+KduYqIKgNMVP2W/4gi4XAHan+jA8ALiuVyZMEXuI
 4J7sM19CWGNwYeV8JiRegp1x4XGzzyO7ohLK8oDJqDlHjfyk/nvrQuNF/8auVbpEQQTm
 H2TN2JH+d/yHWRA/mciYavTaUF4pmhHyVJ+QfYmg7Vgi64YI2RxRrMEmySFOq9FEA+un
 nUfydpZJCuThX1vBqfYS1wrCUXWCmYXtfekuCfRf8aP3nUtz+xmhk+2g57/4UfDn29Or
 P9xxux/KrW1HMMKDSrpue2JDlsvqJGsu6hb29koXRHeFPxZ4Ho20iJB6dM8+wlJutPwG
 OU5Q==
X-Forwarded-Encrypted: i=1;
 AL+hErF2yKXtBC/HY0SrROiTIIZp6rHqFTeFyz7o0xWZAFMlT5BckYWQkF50iIO7YiXiW9ql9AmR0vAiCw==@nongnu.org
X-Gm-Message-State: APuU4Z8Da+479ToyYcRmRsyqCkywvumz2p0LqwidutDJ0cs7XxtM+P2i
 w2XPMRvQvfXFU8I56TbqtqOX9FF6bMTTLqda5ELgeZr7WB4Ym8QXkmyZSgay6wFJDya0HDInGVB
 CtYkpPzpUfeK4cz4uMqUAXdjhXAzDXJ/o4k3i7XCYvxoknYJW379PePE=
X-Gm-Gg: AZFdTZeyuFOBif0GZwWTqbkQcuMFY28dED6aed3xySfMTIM1WbhZxHoBkH4JyXjXDX0
 2kZrz+NffQkH4GvUWhKg3uVNpuBnhjFyRZyMEbArdekn9FMk1HOr08wj0KXRoxEbcHlum3AB94/
 Mj7vKO3oRd+XdkrtxeicOH0fM2+IxnVKUiigaoTdNDmi/MIUo2ObvFFsZcmgvsYz4qPmyOMmhCu
 24P67ZLnrXjur9L+iC9qFNg/yNVHAOnBpuquu88VvCYbf3ifpWnDS/V2yKJ0xtNX8SRYzyItxMR
 rIeUhGz8TNv1sif2g1Af8gufbZ4HfOEXrpjaFiVuNk7NJGNhePLu1Sr4++vLb/oJRcNvJCQRSer
 qeHiGG98ywHwbRgI1DT1v2NDjAj6JkNYihnL0Dho9nInh1OOfHlqGRHyYzFIRovqwpax7kWUWPT
 xyPK8aO59Qyz6hdooYKMaA
X-Received: by 2002:a05:690c:30c:b0:8b3:1390:fc1a with SMTP id
 00721157ae682-8b7358e6fefmr13871137b3.2.1796818411253; Wed, 09 Dec 2026
 04:13:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <1465915112-29272-1-git-send-email-peter.maydell@linaro.org>
 <1465915112-29272-7-git-send-email-peter.maydell@linaro.org>
 <4c4e8180-0709-4709-a3ed-843d00ea8c92@oss.qualcomm.com>
In-Reply-To: <4c4e8180-0709-4709-a3ed-843d00ea8c92@oss.qualcomm.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Wed, 9 Dec 2026 12:13:18 +0000
X-Gm-Features: Aa3M54qoNXsqxqUiKGx9_RMAhDKfSaCmq9e0oxdK4i_hP7JwJL208_cgj0loMtU
Message-ID: <CAFEAcA9LjjRpDCj7o-px1X3rw0DwB_tcZMn6ShH1dUvfk4hHWg@mail.gmail.com>
Subject: Re: [Qemu-devel] [PATCH v3 06/20] hw/intc/arm_gicv3: Add state
 information
To: =?UTF-8?Q?Philippe_Mathieu=2DDaud=C3=A9?= <philmd@oss.qualcomm.com>
Cc: qemu-devel@nongnu.org, qemu-arm <qemu-arm@nongnu.org>, 
 Markus Armbruster <armbru@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::1131;
 envelope-from=peter.maydell@linaro.org; helo=mail-yw1-x1131.google.com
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 9 Dec 2026 at 07:35, Philippe Mathieu-Daud=C3=A9
<philmd@oss.qualcomm.com> wrote:
>
> (commit 07e2034d0817b8006ae4eff07d9d67169d52855a, old)
>
> On 14/6/16 16:38, Peter Maydell wrote:
> > From: Pavel Fedin <p.fedin@samsung.com>
> >
> > Add state information to GICv3 object structure and implement
> > arm_gicv3_common_reset().

> > +    s->cpu =3D g_new0(GICv3CPUState, s->num_cpu);
> > +
> > +    for (i =3D 0; i < s->num_cpu; i++) {
> > +        CPUState *cpu =3D qemu_get_cpu(i);
> > +        uint64_t cpu_affid;
> > +        int last;
> > +
> > +        s->cpu[i].cpu =3D cpu;
> > +        s->cpu[i].gic =3D s;
> > +
> > +        /* Pre-construct the GICR_TYPER:
> > +         * For our implementation:
> > +         *  Top 32 bits are the affinity value of the associated CPU
> > +         *  CommonLPIAff =3D=3D 01 (redistributors with same Aff3 shar=
e LPI table)
> > +         *  Processor_Number =3D=3D CPU index starting from 0
> > +         *  DPGS =3D=3D 0 (GICR_CTLR.DPG* not supported)
> > +         *  Last =3D=3D 1 if this is the last redistributor in a serie=
s of
> > +         *            contiguous redistributor pages
> > +         *  DirectLPI =3D=3D 0 (direct injection of LPIs not supported=
)
> > +         *  VLPIS =3D=3D 0 (virtual LPIs not supported)
> > +         *  PLPIS =3D=3D 0 (physical LPIs not supported)
> > +         */
> > +        cpu_affid =3D object_property_get_int(OBJECT(cpu), "mp-affinit=
y", NULL);
>
> Design question, do we really need to access this field with QOM
> getter? It is initialized as ARM64_AFFINITY_MASK =3D 0xFF00FFFFFF or
> set externally. What do we gain in parsing it (besides discarding
> error with errp=3DNULL)?
> Is it not safe to directly access the field instead?:
>
>             cpu_affid =3D ARM_CPU(cs)->mp_affinity;

My general rule of thumb is that one device shouldn't be
peeking into the internal fields of another device if there's
a more public API for getting the information. The GICv3 is
more tightly tied to the CPU than most, so there are definitely
places where they are more closely coupled, though.

I suspect in this particular case I was also trying to avoid
having the GIC source file have to include the arm cpu.h header.

-- PMM

