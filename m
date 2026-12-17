Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC256606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 13:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ONR0QbLI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xeBG7-0005v2-Us; Thu, 17 Dec 2026 08:10:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBG5-0005uF-KT
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:10:57 -0500
Received: from mail-yx1-xb130.google.com ([2607:f8b0:4864:20::b130])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xeBG3-0005ys-7B
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 08:10:57 -0500
Received: by mail-yx1-xb130.google.com with SMTP id
 956f58d0204a3-680b4095e4bso645506d50.3
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 05:10:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797513053; cv=none;
 d=google.com; s=arc-20260327;
 b=P69s7Qiy0JFMtDqTFZeXa2f1Sfuln6ujKmMo8r+02gFnyLUAS+Fyz17PqIul76HnrM
 12uZl8GyeH2YPbEOPcc3Syj/H4ioYOLyVEUgAn6jOi3xWJxepGAqM8FQWFIjgcJCmC2u
 5KLsB/NQZ0MIiJlsEVph3KVAaS2g37DV5uPrRzXjtUUZAYMDdRjYJPx0+0tTuX7FNzKk
 OObbrZ8VCqHYtrXK2hGs7BqRrYb7OzdZg1693DqQY06cCfPPSV/PDKPNzSBhj4P0Ba+5
 qEyFOKbdTe67rDtA8RYR84VzAJrU4l9WEEnFIXQazfL5zz01Y8KZhQp20NricVcQ4+zb
 EJ6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=wG/6osWvxGoyjFsfxHzMMD7GD9003div4iaZ3cMsPIQ=;
 fh=HDrUNmpnrGYBb6jC8gAlNcRIr5MrFZI3BnHmhZ3bUeY=;
 b=bOjXKhXq8wKPD8y98SO/8Y37cTRhjGaJpJxwWirqbePhB9NjmmaqLB3yU896o4wvm6
 gegBgIa+HgibjY+ZS7OHmNYzW3gUTdZneJmy7h9AEJORo3D4rMK3ElhexBOFQq5IjuEF
 CVlI66K9G8hgDx5QsZshG1mFq5E0SZ0n6hI/g5ljYN3wP1maf1EXS37+Pfiqc2eY/wpA
 VazeFghRKbEllakphBh3ufyd/9wtuLiSUMRkyGEXiUbPCsRAbtCJgsTUgrGINTPve6nr
 9P/7NqEft14d45GCSnD9nVT7XE67nqImRz0Sts3h+lybDk2eIy77L7fCSYe6xs4uQH9/
 EelA==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797513053; x=1798117853; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wG/6osWvxGoyjFsfxHzMMD7GD9003div4iaZ3cMsPIQ=;
 b=ONR0QbLIA+LWzmvyGLr4OKAmzHgFnOnsd3M6ZGwAy1jrcLjt8tLCtrDNpYq5VVzR37
 iGd7SrB4HINSZUltYivfF0/3AFj2yovFzSxQn0YGjAJNM7S2IYFH21jmXYw+dstPHDi2
 qAouBU8FeEKcZ02u4WabcSWrvrUMGzN1l9hI4z/NKrJQR6si6K7AUxr4q7/JAwm1Eg9j
 8Je1hRl0kL7ZRHVEKu/b2E0GMk0Rf9yBzuX46VIYB0IbxG9B8myxUNVk289Bf3dNKLTc
 yOWHCmaECRjbtg5YAXaJCIZx1kFx6v1oJjQ3Xwdta3FeUa31TfuUywSWsg3tkpnjYyPP
 Z6PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797513053; x=1798117853;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=wG/6osWvxGoyjFsfxHzMMD7GD9003div4iaZ3cMsPIQ=;
 b=KF6xk+EYRa+prYGCjYtGgMcrRxEuTamylMQUwz3mAU4LkZvK6fPwMvM+FBvE3iAddz
 6avjmxb4s2hfObf0ptOGuAorzARgGhktkcnVeD/jWR3/eA2sdzBEdPEqGmfO6H3ttNnM
 iIOE2QKMbW5LiLrFKSXe1GRqJ5jA2tURJDwjBHPuyr9/FKxd1tupcONp5nNEwyZ+rXN3
 ol6R/r4J6nNUHtzSEji/ximvr7lpxJKZ58FNkDV0ObtDuVdQag53tgXQ+bBMWQ72srqn
 F8KCSzwqSiSHV0/A7GcGnF5qPchGmz8tGae+ZVBfEQBN9VygyEfC7uUBt6aY8L5ibHg2
 WUGA==
X-Forwarded-Encrypted: i=1;
 AL+hErHlpG753IcndHQtCLSmY9HmQy2RSNFEeKzCH6GTNJJkktdApK3QcpBQtRsEEcIRXXY3DscOcRgeLg==@nongnu.org
X-Gm-Message-State: AB4q+uHjB0JKBYE/cA5ihPJKvXGVARiYETKvrMvVt0EXvdpppGdq/Ywe
 Rogi65iCzLX4N41aF1hGBXEwtzvWfAUTP5ZK57JzV4Jw8ix1BZxdyx2Ii32nBs4OcjQBa1Fnol7
 NAydB7FfxmqU2bvlFUwmI73dSXT1Aezvi6QTE7buH+g==
X-Gm-Gg: AZFdTZflxIdo9+L07miGgWAfD+xR5dZQgB23XX5uh6byYwTcRBZZJl2k0qjuerJyyZ4
 6zGO/9xZnn3o+Z3HAlz05lXb4P7rCEY7K/p8ExRAZtHBXvCoXoQJ0aRcHzMopXNhWmIhgxApWp0
 50oZpI3hcFT3DV/2kpCWXZpEWgn3WnezSXQA/3+7IxeQ3O7TXxOjs3rBMLeet68EU58Ywp0/tTn
 n2uQGKiFkKLLP1ADd6RWIf/TEH+/yxnZXsOOYxy43/MflWP8QqBY/Adlok85gqTlMv2cQj+u7Zl
 yngfK1F6npaitXgGihfgIYp4GntODpJ0IzCpQL9VvfHUwnNNP6Jw5Hclv5dLJVpWKO3qzW2WAHX
 s3ZVVDM/CZBJ0AQzE2l4vbUxqSO0yQYpzjGl2yO4+qzT4+B9ocG+K6UfG+p2QccakzyWteJYSVG
 xlESYdUk9kjHVT7rbpupn5Q8Bd0uPdVV+8Wgzw1Drxy14=
X-Received: by 2002:a05:690e:47a0:20b0:67c:1d73:fd3d with SMTP id
 956f58d0204a3-680bd5fc260mr497356d50.108.1797513053542; Thu, 17 Dec 2026
 05:10:53 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130204811.60370-1-mohamed@unpredictable.fr>
In-Reply-To: <20261130204811.60370-1-mohamed@unpredictable.fr>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 13:10:41 +0000
X-Gm-Features: Aa3M54pJ5qM-XmdaR_v_lpJgdOLWrv3ZKj5Geq4mSkKDTolM4mOY1Lxb5NYTEPc
Message-ID: <CAFEAcA_6KjQW8HhLffaSXt_Y16_hYAsWSAA230pn=cbb+VdXzA@mail.gmail.com>
Subject: Re: [PATCH] hw/intc: gicv2m: disable KVM integration when not using
 KVM
To: Mohamed Mediouni <mohamed@unpredictable.fr>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, 
 Mohamed Mediouni <mohamed.mediouni@linaro.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b130;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb130.google.com
X-Spam_score_int: -4
X-Spam_score: -0.5
X-Spam_bar: /
X-Spam_report: (-0.5 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 SUBJECT_DRUG_GAP_L=1.561 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS,SUBJECT_DRUG_GAP_L autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 at 20:48, Mohamed Mediouni <mohamed@unpredictable.fr> wrote:
>
> From: Mohamed Mediouni <mohamed.mediouni@linaro.org>
>
> Fix an issue where KVM's irqfd code path used
> despite KVM being disabled.
>
> Fixes: 9718e4ae3 ("arm_gicv2m: set kvm_gsi_direct_mapping and kvm_msi_via_irqfd_allowed")
> Resolves: https://gitlab.com/qemu-project/qemu/-/work_items/5022
> Signed-off-by: Mohamed Mediouni <mohamed.mediouni@linaro.org>
> ---



Applied to target-arm.next, thanks.

-- PMM

