Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A354E606A32E
	for <qemu-arm@archiver.kernel.org>; Fri, 18 Dec 2026 13:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ne2zMOlw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeYLb-0006Br-JD; Fri, 18 Dec 2026 08:50:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeYLS-00062T-3i
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 08:50:04 -0500
Received: from mail-yx1-xb12c.google.com ([2607:f8b0:4864:20::b12c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeYLN-000859-Kn
 for qemu-arm@nongnu.org; Fri, 18 Dec 2026 08:50:01 -0500
Received: by mail-yx1-xb12c.google.com with SMTP id
 956f58d0204a3-680b930cf8aso1824907d50.1
 for <qemu-arm@nongnu.org>; Fri, 18 Dec 2026 05:49:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601796; cv=none;
 d=google.com; s=arc-20260327;
 b=n2FKx4KwuS9b3hzG4ZlYFU5JDOz+OPgVQyyBJuA11Hd/wcm0lHd+EHK93XKuN79lk6
 g1j5PqfCAXsP6EsQWxd5v3U7Y7YjiTSrs6DTsrIu7MF5mjzkcxjgupWLy4+5cpuWj/Lp
 yzhZMPA2hsm9ZSC8n1GbvjJLGEtEVaNZU+DVQHpjXPLZGuSlPiyzXp9j5B5T1XgB+sAr
 OUIIo3xKuVOxOxYAkomxAn9L3Ip+ChfU+KYF0UxUO+JFN6ZeVUBu6KPNy1bUzIbSTGNx
 Hm1M0zgdK49u6cdjjL+O6wkQyZd/Do4RO2q0UJ8LO9ONHB2yIfcREOXZ6oQgtiuT8IAB
 iJ9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=F/HWDLoQ2GdHEx4tq/JCjH9GLgQITqRPIAAuukWJKok=;
 fh=dQpH28Pca7DOW4Oba2d4q1JN9aBemkeZaD6tIIvhFB8=;
 b=es1Y9aXmXtvRAz0QzQZQ7DHJjIa/r02+oScsburyM7HTV68pRR7U63yRV00c0rEcmB
 mzq529xNnQfP94MJ958YcoLVEs+4m1wFAsLD8ieFLfzeyc91RPipJ/mpAPAJZEWczQMu
 7op0tigQLDAgmJxyuYq8snKijO9km6sCZtt35skpGjlZxX9+frL6H7nTeFcvEQbSNwgp
 S9PZ47PemVt/OSt3ZnbpN7/jUwXGU1olQsZY6kWSVk9o4kt/y3pADD0aQjDLQghdhKqr
 IToEjvMcS4h+zvX9amm4FkFzNKvT949ICEAaw066K2immRDuGN4P3mZKRjltrd2TDzDq
 oaBQ==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797601796; x=1798206596; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=F/HWDLoQ2GdHEx4tq/JCjH9GLgQITqRPIAAuukWJKok=;
 b=ne2zMOlwIZ4LMnwDfML5j+c+sVv7S8H3ifXBA7pQ093X2JNiEnupJbOAtCSuqVRdXf
 OHxeqbyjWiXprEiqHY4vJj5t09rLxGsOSXpA5rPTBClzVFsrjByJzef8BgJf2xdg+5DA
 UR3Xrz8s4YzuzUPfY2stgYYn+mfOauUw0oIiQ/MvPuV6eyQuoeoA8ArKK7uDCEnx79tG
 lwsJ68RyAoCh1DM8OrYf6fa/F6/QP/09PJyZbYNybET1nOrwkzHEv+GuKDLt6jMMBeXN
 8aR+WLLg3YGBBN4wyiOb8E40zw6do/b/ZVrKAM5Yhwv8dXSKhPwxolMKgL19zZcrmHQK
 9zng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797601796; x=1798206596;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=F/HWDLoQ2GdHEx4tq/JCjH9GLgQITqRPIAAuukWJKok=;
 b=zfP9xWIny+5yHzitlMCoz3ixAesEvIbreygjm5+wpCzN5/4mUq5VZzM+8xMuL/WBx0
 H4OCnvnC2yztKrqI168UjGvpLfOVPQKjNqZYvHXmpTYbwi4wVYYKA+/ebWk7f/fWqEJX
 d1sUnKJrX6fXyxfmjJNDBWdZ1oKc6blnBfYaRdYVAQ49hlt0+/wsHdqEy32PtxlUmnQX
 m+n/ewq7xTBr263V31dgnn+ogLSZf1ZDzpcsCEEG7/tVtfeqe1EI+KsmFjQwyfQzNxjQ
 MpTAJIWg7EzF9Wo14Uvn+C7kDWZ3Y18WrFHIK+sqS9PO7yqeFLkdb9ioXEww3+wS3WN/
 Orqg==
X-Gm-Message-State: AB4q+uGNpmuONja3XElxkIz/x7GLB+UDDJ+pPCu0UFGDKy2WW9IT8Frt
 pUah50LIPnDhpyWpdDIZWG4Qe0op2NyZWzPg+ixxefZD2WYDJn7hSUMexaHHSHJV7okyJL5dpgb
 eIyDKrV+3t2noxFrWOPDhUGYQ8KLDaIsyhJ2pjj7dug==
X-Gm-Gg: AZFdTZdDSUWLwCnC6jaOmaYVjAKPV0whiNbNjDmAYOqFNK++VZ1X6nYvYHIWy94etFp
 3yMmMvsttfH7Y8U4lzRHuQtwOZ9JB/2nzmXZbfRwyG+PNaef7gIA2u9YGrpQdBmtW5B44sGE+Pb
 Lcwxh5bdkBHydlt5uXOJdUMFN0HT2RKO87f00awN/tuBzgeKiCqzL6KcOwgw5oInBEuZSROiohi
 xqISbUPm9eqJqQz7i9+0+/Bx/mwJohndTx8zyztpajhEVTpM8s/aiX7tZ3eeTD9U15CQlzH5zRc
 fD6LffuqxmcNdmeLvuBGQjJUfdqZobZo9dGROn9ldsal4kp0X4cZkj/UpcUpJq4zv1/k+XDQW4R
 WVBudmhiXlpdxiw0sQl5wAMN7lse5vsMw0WBUkJ8h6rRY1jv6Buke3LF/iUd0ChMFZx2//KKbfC
 zzw03Ab7+xH7MsCAkUTbVpOuj9kWhrRBDDuE5siadP4w==
X-Received: by 2002:a05:690e:441a:b0:680:4421:8655 with SMTP id
 956f58d0204a3-680cf8f8dd5mr671177d50.41.1797601795970; Fri, 18 Dec 2026
 05:49:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215161930.243705-1-fuad.tabba@linux.dev>
 <20261215161930.243705-3-fuad.tabba@linux.dev>
In-Reply-To: <20261215161930.243705-3-fuad.tabba@linux.dev>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Fri, 18 Dec 2026 13:49:44 +0000
X-Gm-Features: Aa3M54p_-7EHVkul7iNk0WjGpicZgT410Qtop2FoUXHxRPcYRBEKHKVsSDB86X0
Message-ID: <CAFEAcA8c8H5aWNLOxQTj6+1t2em_Z5h7CTrpDQXw-Msa36RK_g@mail.gmail.com>
Subject: Re: [PATCH 2/2] tests/tcg/aarch64: Add a test for the GICv3 running
 priority
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: qemu-arm@nongnu.org, qemu-devel@nongnu.org, qemu-stable@nongnu.org, 
 Marc Zyngier <maz@kernel.org>, Xuheng Li <xuheng@cs.columbia.edu>,
 Fuad Tabba <tabba@google.com>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b12c;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb12c.google.com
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 15 Dec 2026 at 16:19, Fuad Tabba <fuad.tabba@linux.dev> wrote:
>
> Add a test checking that ICC_RPR_EL1 reads the priority of an interrupt
> acknowledged with the binary point set to its maximum, on the physical
> and the virtual CPU interface.
>
> AI-used-for: tests
> Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>


> +static int check_rpr(const char *name, const struct ack_eoi *res,
> +                     uint64_t intid)
> +{
> +    ml_printf("%s: INTID=%ld RPR=%lx, after EOI RPR=%lx\n", name,
> +              res->intid, res->rpr_active, res->rpr_idle);

Using %ld and %lx for uint64_t variables is bad practice, though
we get away with it here given this code is only built for aarch64.
(In QEMU proper it will be a compile failure on some platforms.)

Better to use the correct format specifier for the type (PRIx64
in this case).


> +int main(void)

This main() function takes no arguments...

> +  'gicv3-cpuif.c': {
> +    'cflags': cflags,
> +    'qemu_args': ['-M', 'virt,virtualization=on,gic-version=3',
> +                  '-cpu', 'max', '-smp', '1',
> +                  '-semihosting-config', 'enable=on,arg=2',
> +                  qemu_base_args]
> +  },

...so why are we passing it an argument in meson.build ?

-- PMM

