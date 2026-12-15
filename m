Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52747606A31D
	for <qemu-arm@archiver.kernel.org>; Tue, 15 Dec 2026 11:29:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=YbmODUDD
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdQil-0001IV-5x; Tue, 15 Dec 2026 06:29:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdQij-0001Hj-IY
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 06:29:25 -0500
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <alex.bennee@linaro.org>)
 id 1xdQii-0002kJ-01
 for qemu-arm@nongnu.org; Tue, 15 Dec 2026 06:29:25 -0500
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-4a7b8abe209so527402f8f.0
 for <qemu-arm@nongnu.org>; Tue, 15 Dec 2026 03:29:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797334162; x=1797938962; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=+k+8wQu2ZNx+HxG8y6i9deLkvRLSQ5NX9HldOxmbo18=;
 b=YbmODUDDlIRqGqnDNyCnXrvtwXtqd47KSDm24UKkoMn7d+hVM/WNC/5RSQQqvfnIEK
 UhbGCqd6sxQMgPHWoMPx3KEmUsJZV7xsd6OwyE76KXqeX39TheLB9BpnSLbA52uUCdyJ
 2/P5lTQP9+LosLbr4kIzBV9EIZwN82eX3sUgop4GxjNjM+xqzOfslzdxCjcl80oFRVIC
 G55ZQUi76eLkz42a0JJoZSguIEIYSZDkDSZ+GGBlJTnxF9Xo27DVqNxkeGE6uu2y++69
 dSNVO64ybSt6jNycvnGM4kb1YCvfY5hxhA05OKnrnrPdY0SP4qnjRQqM/UHpns/IhXpU
 sFmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797334162; x=1797938962;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :user-agent:references:in-reply-to:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=+k+8wQu2ZNx+HxG8y6i9deLkvRLSQ5NX9HldOxmbo18=;
 b=IAA/Bzv3wyIfZcszfWUJPK5bLRGqh0tYS4d/FQeBVuMs9UIvVGbvFr9r0bSVtRCOhZ
 BYp8MXP2HmsMGevZWy8X67lxfMryedKPqr1ManswB43UBqjRQhLLc/stkz6BF+9cZZy/
 lCrH7t7rTcj2880rm43t/6lrvwzNRxOdnFwt4k6Tf31IRJoNSyg6jxHnkcCDCP7WEKc5
 Wr/kNkNfNfS6ySYn5uYd1+oIWOtDGsoj5KJpXD7OIjTKD60MJ/TGBgcbI3QATLp6s/V2
 8NbspmrSY1LAikvzHGdHyXnY3pv3RSMUhtRRomE2NmNBRD2MvgO0PSDBtBOmuG8oKjkE
 U2Hg==
X-Forwarded-Encrypted: i=1;
 AL+hErFS2dbSMxCczG2H4Occ6ydrYduV06qqEcO0Pi7BCYrZW0QS36oIKH8sLpuARFHGaaLZAytO5VtzHw==@nongnu.org
X-Gm-Message-State: AB4q+uEJHcv2pwv2ZOhpvBXuEzSBAt3YK/ZdY0JN7qbSHiSDJUpWKKzm
 +moiS/AtZJ3wbQuWTEXoxI/TIKzVHDDPJIKVkLo6tDbStHU9gWQvEyE3aUTJgmMWc7U=
X-Gm-Gg: AZFdTZeFvZ4n7IeVss6RCcxU+Rpn0vtd6qxol6u5KkXC1NfejpMGP8YpQO/B0ksp5Xr
 Aogx19A1h47BtmL7pSNb1LWNV9hUWSAN1F3/2ols1mZBtcQ0Tksl3aPT27L5s8ksTq8IvZ0fa6G
 JLnRAI1OFX/T+O7e8d2YXK9qOeBl/+/2FmHzcws9osOkdPus+xFq+5nSeAcgNeUTiE/aas/E6HB
 Mi6jiiq/EwtSuljxmdV0qU8O4jiZ60O2sa7nKGTUdRV8sXNE2qUFjoDmLpf1qbc80Vards7YiIu
 o/rnk6ilF9RFCfVlH2rGtrPMsgONYcKJiEEh6K7v1t++Q6fubEdSgoXGXB/s19AiIsyVsWnxsiq
 ez/4Dzj9M1XvAOC0s78+5ZWOEH4ys3GRC1vFlXetMZ0VY6qCCCUsPFvos7zi82XIVOd54sfT4UT
 65hKV8fHmp73dLVknsBY2VBL3nFq6bIHFaOeSfaBGRqYU9T+kUjpuDyV1oF2nRozHBK0Hcg13NY
 Gu7VXYNxmWE6S535b7w/eYTeaDQTlH3a/diqu9AVwvT/4x0+plS3pm1Jo8op/zvqoWhkeE4GGL+
 WSYkkHNeeXhdWFF4bj1Ck3UIMa815yXVXpmMNu2yu4lTgZqo+w==
X-Received: by 2002:a05:6000:481a:b0:48e:6f76:de9d with SMTP id
 ffacd0b85a97d-4e925402862mr3355708f8f.46.1797334162450; 
 Tue, 15 Dec 2026 03:29:22 -0800 (PST)
Received: from draig.lan ([185.124.0.158]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e95f29524asm3227577f8f.48.2026.12.15.03.29.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 03:29:21 -0800 (PST)
Received: from draig (localhost [IPv6:::1])
 by draig.lan (Postfix) with ESMTP id 9D6FE5F819;
 Tue, 15 Dec 2026 11:29:20 +0000 (GMT)
From: =?utf-8?Q?Alex_Benn=C3=A9e?= <alex.bennee@linaro.org>
To: Bjoern Walk <bwalk@linux.ibm.com>
Cc: qemu-devel@nongnu.org,  Steffen Eiden <seiden@linux.ibm.com>,  Andreas
 Grapentin <gra@linux.ibm.com>,  Paolo Bonzini <pbonzini@redhat.com>,
 David Hildenbrand <david@kernel.org>,  Igor Mammedov
 <imammedo@redhat.com>,  "Michael S. Tsirkin" <mst@redhat.com>,  Richard
 Henderson <richard.henderson@linaro.org>,  David Woodhouse
 <dwmw2@infradead.org>,  Paul Durrant <paul@xen.org>,  Song Gao
 <17746591750@163.com>,  Bibo Mao <maobibo@loongson.cn>,  Xianglai Li
 <lixianglai@loongson.cn>,  Jiaxun Yang <jiaxun.yang@flygoat.com>,  Matthew
 Rosato <mjrosato@linux.ibm.com>,  Farhan Ali <alifm@linux.ibm.com>,  Eric
 Farman <farman@linux.ibm.com>,  Cornelia Huck <cohuck@redhat.com>,  Halil
 Pasic <pasic@linux.ibm.com>,  Christian Borntraeger
 <borntraeger@linux.ibm.com>,  Ilya Leoshkevich <iii@linux.ibm.com>,  Alex
 Williamson <alex@shazbot.org>,  =?utf-8?Q?C=C3=A9dric?= Le Goater
 <clg@redhat.com>,  Peter
 Maydell <peter.maydell@linaro.org>,  Marcelo Tosatti
 <mtosatti@redhat.com>,  Zhao Liu <zhao1.liu@intel.com>,  Nicholas Piggin
 <npiggin@gmail.com>,  Harsh Prateek Bora <harshpb@linux.ibm.com>,  Amit
 Machhiwal <amachhiw@linux.ibm.com>,  Chinmay Rath <rathc@linux.ibm.com>,
 Glenn Miles <milesg@linux.ibm.com>,  Palmer Dabbelt <palmer@dabbelt.com>,
 Alistair Francis <alistair.francis@wdc.com>,  Weiwei Li
 <liwei1518@gmail.com>,  Daniel Henrique Barboza
 <daniel.barboza@oss.qualcomm.com>,  Liu Zhiwei
 <zhiwei_liu@linux.alibaba.com>,  Chao Liu <chao.liu@processmission.com>,
 Peter Xu <peterx@redhat.com>,  Fabiano Rosas <farosas@suse.de>,  Laurent
 Vivier <lvivier@redhat.com>,  kvm@vger.kernel.org (open list:Overall KVM
 CPUs),  qemu-s390x@nongnu.org (open list:S390 PCI),  qemu-arm@nongnu.org
 (open list:ARM TCG CPUs),  qemu-ppc@nongnu.org (open list:PowerPC TCG
 CPUs),  qemu-riscv@nongnu.org (open list:RISC-V TCG CPUs)
Subject: Re: [RFC Patch 3/8] kvm: Prefer including "system/kvm.h" over
 <linux/kvm.h>
In-Reply-To: <20261109171036.3806884-4-bwalk@linux.ibm.com> (Bjoern Walk's
 message of "Mon, 9 Nov 2026 18:10:29 +0100")
References: <20261109171036.3806884-1-bwalk@linux.ibm.com>
 <20261109171036.3806884-4-bwalk@linux.ibm.com>
User-Agent: mu4e 1.14.5-pre2; emacs 30.1
Date: Tue, 15 Dec 2026 11:29:20 +0000
Message-ID: <87ecbiixyn.fsf@draig.linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2a00:1450:4864:20::42b;
 envelope-from=alex.bennee@linaro.org; helo=mail-wr1-x42b.google.com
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bjoern Walk <bwalk@linux.ibm.com> writes:

> "system/kvm.h" provides scaffolding around usage of KVM definitions from
> <linux/kvm.h> and can act as the central include for KVM-related definiti=
ons.
>
> Signed-off-by: Bjoern Walk <bwalk@linux.ibm.com>
<snip>

> diff --git a/backends/hostmem-memfd.c b/backends/hostmem-memfd.c
> index 46489212..9341169e 100644
> --- a/backends/hostmem-memfd.c
> +++ b/backends/hostmem-memfd.c
> @@ -20,7 +20,6 @@
>  #include "qom/object.h"
>  #include "migration/cpr.h"
>  #include "system/kvm.h"
> -#include <linux/kvm.h>
>  #include "qapi/qapi-type-infos-common.h"

I guess this clashes with e66e5d5e3504 ("hostmem: allow building without
KVM support") which was merged a week later.

--=20
Alex Benn=C3=A9e
Virtualisation Tech Lead @ Linaro

