Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D70A4606A32E
	for <qemu-arm@archiver.kernel.org>; Mon, 14 Dec 2026 22:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u37+OGiy
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdEuZ-0004QE-82; Mon, 14 Dec 2026 17:52:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xdEuX-0004Pw-V0
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 17:52:50 -0500
Received: from mail-pj1-x1029.google.com ([2607:f8b0:4864:20::1029])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mathieu.poirier@linaro.org>)
 id 1xdEuW-00061L-C3
 for qemu-arm@nongnu.org; Mon, 14 Dec 2026 17:52:49 -0500
Received: by mail-pj1-x1029.google.com with SMTP id
 98e67ed59e1d1-3b53db3d0a5so39454a91.0
 for <qemu-arm@nongnu.org>; Mon, 14 Dec 2026 14:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797288766; x=1797893566; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=kygFu0D0dd8un+aEaYxgKzeOSQD9/htHIUF2XTuzp6c=;
 b=u37+OGiyLy4IHhjJpQg4MsAusaCZJK3lEyJEN9MI7hBORlEuEgCknbcGN4eA6i/i/P
 4NYfnqArazs5UuGLPFVTtSGOZJwO/Ul329pRbNG3dXtCiRY1APOySoOncPlxL81+ObTb
 dt5XxcqP0ITCsLO7K6/HvyqOvDMwswFVnHJ5rx0Iz3CDqRwbeNjgrSG8ZVfDe5/W2N2Y
 9gNgKhQEwLkZRh2rITY6C3SQkUjncUaI92/KbyywFiOHUirE24U7fRf2FgDZ6Z1x6+ms
 ClMzaKUBd5v4tN3pMa8dGb4IaZ0Jz735bMiYpBz/yJc9OfpIwRLm7rkWOqrdg2f4D7AV
 OeOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797288766; x=1797893566;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=kygFu0D0dd8un+aEaYxgKzeOSQD9/htHIUF2XTuzp6c=;
 b=zIMGEva+JK9UX+kcMfo7Mw57ssbMkIix1R0uYKIJNwDJef6WAAKcyW1qW76JceZ127
 ubICBbq8XP2GpoyYBdpAzUhD6YW1HCEkFXtgENoeHieHFgl1MYJpej5n/Ks9l1V6ujGE
 qu3EtBVKIvVWrDQbkLiw6wEmxzik0p/ikpnly6UAkRj1TbwHbXuPJdThhsUCqUXQJuH0
 lRNqe4k7dYeP+wXd0Bh9khGnv9Fw4Egry0WfE7haPJVqmD1iMOqPYraopn282mf/PXOz
 LH/+F820Tp8THHtwX3IzgH5QUK2z2WIBG/CE4cHjTpVVK7awkkhTZwn9mnb0T8j5d1Nv
 b7kg==
X-Forwarded-Encrypted: i=1;
 AL+hErHKRL/L4o/OyVzehQ/IEl3qL3IEHXz/EAlrBGf5eEEt2RXIYwHF+cAwAyA0pa752CIy6suhBKao/Q==@nongnu.org
X-Gm-Message-State: AB4q+uHIgS6XC59x/N94iw9KEXO913Nr2SlU4alrEPvtp7JRyY/2UF8W
 hHXFgsHVAytq7zEg8hNQH4jKEkrskdJ52QFHw1Ty07azY72Svehjm0nrqrCY3Ku3sv4=
X-Gm-Gg: AZFdTZf95Ku7y7EjIhY+sgrJzCHzKIC2PsXlF9hkLU3hsauF3BwfYZYNFYHkG/fweHb
 Q5uWPKNEG5fyJz2EEXsjzLZJ2p0e/Np2jp86xBNCqkkNNbmrh4QjVDqK95/ibi/NeFV7H2qk4Th
 AVx8RK7jfgFVsdBNJvgdxl9PclroOaoSA7Od/+BNFo5VVUhV6A1QnNEqOv0hHtT2bHI7Z9Kk/+w
 Y1mJQBYgpN5jKsmhaAnN+fKfP82jBKVeUEkOVnp0Uk30GCgsIKg3IouVlRB4iugnWiOIhyyg2Wa
 vcjsnyLPii3/il7dfSRS4+HdXZix6wIM8lzxY77IR/MwUGQMY1hIkjeApK04Q/yOghk7bFBZvrL
 ObkZ5P0MU5Ge3SRw1f27sZTzBTzZBSzbqnYryyCCcCGA7+gS+OZAO7JjHCusPYNOFV6JrH7zdNJ
 220ud6+HTCPPO2soCxcyWoE9dTJfBgp4YUppDdgGUaCsAgbI3/XysZAnsHasmQayrVyy0OX2n1t
 URj0r94ATrFmPdpFaoHJ5DOhYgsl520rR2Bk/r/za3NG9UGrQzuN2zSvKAe2CExnLDlO6e/ivuH
 PEEr4paUp8UE9VyJ/EZYSmOIa4XJbqPp
X-Received: by 2002:a17:90b:4d02:b0:3ac:bfa7:b079 with SMTP id
 98e67ed59e1d1-3b8e9d2cc31mr6057744a91.7.1797288766298; 
 Mon, 14 Dec 2026 14:52:46 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:6523:4b9e:279c:9993])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef61c20871sm34508b3a.44.2026.12.14.14.52.45
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 14:52:45 -0800 (PST)
Date: Mon, 14 Dec 2026 16:52:43 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Kohei Enju <enju.kohei@fujitsu.com>
Cc: berrange@redhat.com, kchamart@redhat.com,
 pierrick.bouvier@oss.qualcomm.com, peter.maydell@linaro.org,
 mst@redhat.com, cohuck@redhat.com, pbonzini@redhat.com,
 eblake@redhat.com, armbru@redhat.com, lorenzo.pieralisi@linaro.org,
 gshan@redhat.com, michael.roth@amd.com, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, kvm@vger.kernel.org
Subject: Re: [PATCH v7 14/24] target/arm/cpu: Don't adjust virtual counter
 for Realms
Message-ID: <ayBzO9oCSva6HRfY@p14s>
References: <20261209201627.358877-1-mathieu.poirier@linaro.org>
 <20261209201627.358877-15-mathieu.poirier@linaro.org>
 <axouo0DNujlCJTQ5@FCCLS0092175.localdomain>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axouo0DNujlCJTQ5@FCCLS0092175.localdomain>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1029;
 envelope-from=mathieu.poirier@linaro.org; helo=mail-pj1-x1029.google.com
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, Dec 10, 2026 at 01:50:51PM +0900, Kohei Enju wrote:
> Hi Mathieu,
> 
> On 12/09 14:16, Mathieu Poirier wrote:
> > [...]
> > diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> > index 572d0e294b1c..a292e6e96f87 100644
> > --- a/target/arm/kvm.c
> > +++ b/target/arm/kvm.c
> > @@ -584,7 +584,22 @@ static bool kvm_no_adjvtime_get(Object *obj, Error **errp)
> >  
> >  static void kvm_no_adjvtime_set(Object *obj, bool value, Error **errp)
> >  {
> > -    ARM_CPU(obj)->kvm_adjvtime = !value;
> > +    MachineState *ms = MACHINE(qdev_get_machine());
> > +
> > +    if (!ms->cgs) {
> > +        ARM_CPU(obj)->kvm_adjvtime = !value;
> > +    }
> > +
> > +    /*
> > +     * Management of KVM_REG_ARM_TIMER_CNT is done by the RMM, no need
> > +     * to take care of it.
> > +     */
> > +    if (!value) {
> 
> Should this be else if (!value)? As written, setting kvm-no-adjvtime=off
> without CGS enables the adjustment but still reports that it is being
> disabled.

You are correct, I am missing a `return` statement in the first if() statement.

> 
> Thanks,
> Kohei
> 
> > +        error_report("Adjustement of the virtual counter is "
> > +                     "incompatible with '--object rme-guest', disabling.");
> > +    }
> > +
> > +    return;
> >  }

