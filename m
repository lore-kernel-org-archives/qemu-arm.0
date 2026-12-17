Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4ED606A31D
	for <qemu-arm@archiver.kernel.org>; Thu, 17 Dec 2026 10:34:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QJxx3nvL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xe8o4-0006sr-NC; Thu, 17 Dec 2026 05:33:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe8o3-0006pc-56
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 05:33:51 -0500
Received: from mail-yx1-xb133.google.com ([2607:f8b0:4864:20::b133])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <peter.maydell@linaro.org>)
 id 1xe8o1-0008T9-JI
 for qemu-arm@nongnu.org; Thu, 17 Dec 2026 05:33:50 -0500
Received: by mail-yx1-xb133.google.com with SMTP id
 956f58d0204a3-67ea52372f7so953563d50.1
 for <qemu-arm@nongnu.org>; Thu, 17 Dec 2026 02:33:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797503628; cv=none;
 d=google.com; s=arc-20260327;
 b=h72qLYkxLjIny1ljEuGg3AQxRuwuXHt0vLqDGWtAUW7lz0c0lctFvEzU1nx+4PVl39
 R50fb6j++JVsVqv/lyNVjY6zX0z0+K50eTbj2YpyCjkrOn/Ci+4J5v9PgKLBGFFK11V/
 fnY2+0IvypAAICTElwb/EWAbJBKH+v4QtQu7zpLUoe+IcrpwwdQAdGnJT4cQLrWMO100
 hem/TeMwAbFcK1EZaW4WLGnolGKmkRa2Z48qLS3S3I2mAH1m3yInLqxlOhdjZO8vH4Nu
 qO8CdOLyFvBmJ5XrQX507HfQ72Ufg7iXeREM5pVP74ZcbQNy8n1hmoNnmgEgpl83qslO
 j/ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=PJ1ymDnrj+QTgIWbOjg0PoR3cbPwy3RZAUy1H/UzrOw=;
 fh=XkE2uDS2sNKNxHac6ot1SbLb/jf9hKPL8LRnvPUCZRc=;
 b=J7rWlIyQTH7gg/hwTFJe7j8QerlfwM4rUa8f3n82VskOkGJHjzknoffMC2rDbqlhhL
 +VnD9kbNf0LJIQq/ypIPQHDh2tSzNutS+r5OPHOAY7uOTtxoB+aLTpTNNYify8s6gIi3
 gPY4JViY48019KCRqT3WuN1Kfu6USB0kvlyAUzO6LRs4P2Ak8L8EaO1Tn62zM4qMK9vR
 l2QfMx+ohr5mEfzQACI11u9HqgmF9nOJx+nv47ccvzJpBy596FAKEUye45uJ9zVrQ3O0
 WfjnkSwpw3FTDRzxSwYCy1OyHQ64VDsZMnsSHYUX3UKEdij7AwsPjfCyBS9vBYR4jUE2
 bT+g==; darn=nongnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797503628; x=1798108428; darn=nongnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=PJ1ymDnrj+QTgIWbOjg0PoR3cbPwy3RZAUy1H/UzrOw=;
 b=QJxx3nvLobm8twYwVdnfhWIIVCmvzfwEph3XoHAmOTEE5VWqWXdfxs0gA0bafjDhAh
 TWHKiXA2zChMeZoAYGi11AKbspLC80DkVjYU/iZQR0qEcAN7N4e3F/wdEzx0M6Gn++TY
 c0t27OxcuXTeixkJ2fBRYSxGon7KtqfDP45OlE8b89ZTgSmi9rpgIR9HsCFLQtchFwIQ
 a94op+o60RcB5bFqpXfoF0q9jk4AeKStrtgH1+VRjxBoZcuJj7Z1uPqhn7/r4wvJflL3
 MScLPfD6ROE9heDAvoxSeDJdgj3CBmw8Comv2SHyWbKcaFM8eeZ/LuV82YpHpKyP5K9M
 Vq+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797503628; x=1798108428;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=PJ1ymDnrj+QTgIWbOjg0PoR3cbPwy3RZAUy1H/UzrOw=;
 b=ly1yg0NBvzeaJt4LGeWs+nV4w59O1JRcY88Y1lWAM7aTOj/c+39tmRw0qGk3T+VODY
 5xAjoFsN8u4c0sWQJwd81g1mzMN6KjjaGWX1+XN8v4/TIpVBinSiCUfbIaLBvD2cu9PU
 iXFHhBuf9/j/Qrw0jpI6lBaJEegY/4R9XDDe3GSzQ4krPIkBYbTLgZ7nKNgarD21V6oj
 ulwI28J3UN20Qy6mAw4Z3gD5TYEcfpmz2xlI84L8LooCE9w8Ix+nO+twEMpGVprqR+hO
 xezuKaL6gOJCt9MsFu9AkSynKf8TqoXVbL3YXatlXQNRaEA1meouhY/qSWcAHLXp2P1S
 wYLw==
X-Forwarded-Encrypted: i=1;
 AL+hErH/VyCrDguYw+L+Y1fLLLr1Q7mELMxLjDHsSAVYZB2+EvZH1diwo3v7ZwyGzRb3eWWdTRBFo1zCIw==@nongnu.org
X-Gm-Message-State: AB4q+uEKlY4LcsY3hSBJ5p3SX/PG9TjROS8xpqXyr7anHha4rumLK/Sc
 a8N/S+dB0fbZDIMwefgRB0Hy2eswgCL0zGFryB3m0BBGqr8W2vMDCI1ZFVrk0E2IJbg+lx934l3
 dXT/OHuUtSEcLWJ3sJ2lRtlHMWx1/X2fEfVCKIz0bkMPv098t5EWWC6E=
X-Gm-Gg: AZFdTZfNd/r+J+5BAExpWLUlVshx9z46FvJQJug8SXlO1j60b4Z9qYuCjYtRAZJoo9Z
 7fUBOd1Fk+L8+STW0dzXmvY647afQiLsYbk4bmWesAzxSBeY+pPZB7Cg+GJKIyjzdvFu+DWuILC
 XnRST5mrAhY+lft3v2GYj0Ao+zfQYwXr7kAqW+pqP+tF5DgJp/YmcoM1bLID6jc6PJVTB/kk3L9
 K92hJ4M1r43SyBatsRVxuAWLbIBGYJcXZbReAoo1KYkGHJ/yaPzyXg+Hjg7wQaRktv5qY8sq4xq
 L9a6WzQ3uc2Ag8ly0gcj4LsTivr62kIfOwQXUoZoy/QdXSlzcl6iZygXNrPTEpXzRfuu+0CR84e
 6NHb5aPkr2CbPNQzbJLL5iI+LKNIr8iwugU6uNUHQXN+/fbHa+CfcQF0ZDfzOGhOSUFAx0em2xS
 wgbNsxYoHrrRYjEuF1KxnODVOhyDgP0s23dsit/SBsow==
X-Received: by 2002:a05:690e:1593:10b0:67c:2c37:f9ef with SMTP id
 956f58d0204a3-680b503a1a6mr933330d50.41.1797503628319; Thu, 17 Dec 2026
 02:33:48 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261216162950.1100-1-jinvas@126.com>
In-Reply-To: <20261216162950.1100-1-jinvas@126.com>
From: Peter Maydell <peter.maydell@linaro.org>
Date: Thu, 17 Dec 2026 10:33:35 +0000
X-Gm-Features: Aa3M54rMrQJmaf5qLwQT3BWvzVzosP84S2VwwVv5zDRpEhb072HmDPvP_5TfzIM
Message-ID: <CAFEAcA-t-DoFPcWdPCrEFmfTDoeQ5_GBsmKbo0Dr5upi95Sp+g@mail.gmail.com>
Subject: Re: [PATCH] hw/intc/arm_gicv3: Fix out-of-bounds access on LPI EOI
To: Jin Qi <jinvas@126.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, qemu-stable@nongnu.org
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2607:f8b0:4864:20::b133;
 envelope-from=peter.maydell@linaro.org; helo=mail-yx1-xb133.google.com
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

On Wed, 16 Dec 2026 at 16:30, Jin Qi <jinvas@126.com> wrote:
>
> icc_deactivate_irq() treats every irq >= GIC_INTERNAL as an SPI and
> indexes the distributor's per-interrupt arrays with it.  Those arrays
> (gicd_irouter_target, gicd_ipriority and the GICD_ISACTIVER bitmap)
> only cover GICV3_MAXIRQ (1020) interrupts, while an LPI intid is
> >= GICV3_LPI_INTID_START (8192).
>
> Commit 17fb5e36aab ("hw/intc: GICv3 redistributor ITS processing")
> allowed LPI intids through the bounds check in icc_eoir_write(),
> relying on icc_activate_irq() to handle them.  The deactivation path
> has no LPI case: icc_deactivate_irq() passes the LPI intid to
> gicv3_gicd_active_clear() and gicv3_update(), which write and read out
> of bounds and finally dereference a garbage gicd_irouter_target[]
> pointer in gicv3_get_priority(), crashing QEMU with SIGSEGV.
>
> A guest may legitimately write an LPI intid to ICC_EOIR1_EL1, since
> ICC_IAR1_EL1 can return an LPI intid.  Under TCG this happens when
> LPIs are enabled (the virt machine sets has-lpi when it has an ITS).
>
> Add the missing LPI branch to icc_deactivate_irq(): the active state
> of an LPI is not tracked in the distributor's GICD_ISACTIVER bitmap,
> so there is nothing to clear there.  Also guard gicv3_update_noirqset()
> against intids >= GICV3_MAXIRQ as a defensive measure.

You already sent this patch once. Don't resend without saying
what's different.

-- PMM

