Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F33A606A31D
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 11:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MSkGzKI7
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbFZA-0005x6-8O; Wed, 09 Dec 2026 06:10:32 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xbFYu-0005ux-NU
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 06:10:18 -0500
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <smostafa@google.com>)
 id 1xbFYq-0004RR-K7
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 06:10:16 -0500
Received: by mail-wm1-x329.google.com with SMTP id
 5b1f17b1804b1-4bb5b33e2ffso27375e9.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 03:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796814610; x=1797419410; darn=nongnu.org;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NOf+vhhzTYnrPcA24k9H5Zk17XIkWfyhH1Ue909S3XM=;
 b=MSkGzKI729ZxU9CREZhh04CQqycNS8rxDvzaN0HiiCPHjb9WEB+NftMbm0nYLWAL7c
 sp+SLkI6ihHQnwQMAleF0fmoQspCuEBxVnZhynLNOoJeStaj3v8YaqYOsANBWvPpPexU
 Pn8e/U27TwPiG5TT3VbvtbqqWZ7z+uwoIDopNv8F9cOvbsjRzsWMU9QvQCy7FcbcKcbR
 8paggbWyqmNHYnLtZW5E4iuDk3AHOVOMGtGj+WbgbcqULHNMHVNk11KV1MRLXZxuv5qY
 g845fvxMY/c2Kc7DBGgfFYdt88ghaixy7+KHjI+V7ZqMEWiBDEF0eN69RIg4YNLmwDEx
 U5Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796814610; x=1797419410;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=NOf+vhhzTYnrPcA24k9H5Zk17XIkWfyhH1Ue909S3XM=;
 b=fURM24UGbCtATB52kxGP+VAkHFS+p1v0KlgNYv4uI5Ja7Y+keJu+gy3SJv5PIavPP4
 UA+etmHaklFplMAyuVE2gJT859itSsm5Gz2W7xQ/xUjH/h6kPbKQzavWPfwKwt/jNxeN
 B58xzrvAbw6PTJLIEaTXeXhAeaXJK/dEtxYx5NOQ84cvE4pi5ahA3hZKQ6LIj35mU671
 qG/0oES3eT3dWBaKGqqwIYjIrR7K//JChkvWigyasPAJz1VW7y9Kpn3TFVI+Qvhabp/K
 VZu9DpZhpG/FInu6+/phM8qhfqUPKfcWWOOAYfcjj3v6AHnafB7VlugxnLJGp7Q8M4KP
 MA4w==
X-Forwarded-Encrypted: i=1;
 AL+hErHBnAik9yQX+xbYfSpuXM5YWLjp6n5msnCTGFImg2EhCPjQTMQQnmAs5bhRpP3vj9tqpzcsH8AIIw==@nongnu.org
X-Gm-Message-State: APuU4Z97pxorHobtupTCBPf1VCAqrnMZ1RL4LHu1st7ljiNU3RFyeKTR
 cbFikOKEGSiZuNkFFt1GiK70QxLwhXZbUaE4ZhpDp9V1lKhJoFOCegUa6IWsWehUdw==
X-Gm-Gg: AZFdTZdVj/hEBy8ktrEF9RYSRYH/o2X5v7of4F+x5fSsPcuk7h7mZuXGztaM6hasKJH
 YTaZGhUDqGwNOMwqBpvpveRjbW5BL+I1ULoDPBobG3SrcRJ9h0SMyFTDeVUJQtL6LiuThwUUT2w
 TcGlq1JrpRj1h8YnaNXMOK1KBo0Yev+WBveNmbD4kaZ9P4JzqDwneJsv0zfpNRKPs+OkiGKbMw4
 5QrVobe3vE5AJ+AmB4cMvOSr2i2iM8rcbjIqpKmDu/G/5lvBN9VZ5NzJbm6iikf0PGis5D46Djp
 tfiIUFC7lGrAjGBYMrSHX4kUlYzz2M9Aw2oUK4zlB/8OF6vPN1b5R17FB53RU+0/3m9bc23cUhJ
 3SEunVsSHOHIygHIRa4FhAcv4RlQYmLAXqKEa7UR/SJ2B94ONS+sCtXqg/ZJOjHKnxhkQFtx5lS
 b/F0X+OuPY7LGjOiE4MBiwQB2JCu085RLUgeeQSAHjMqFV01+xVwQqJ0vDGWmIB9I8qeEDHEgj0
 MI9zmuzEYChKJuO08fUUG1DYQD5Tu1u1Udj2fi4XWncWPT5dOb3j+Lyj6HmryOuxySNZcIdAcYQ
 hQ9FnImQXENo9zpHiwbSbPnfEshjMMZlyNzFw1U14GoX4VSEWd+AYr/F84/uEBKa/sg85x7drZD
 7ImthAptBU3+3ldM=
X-Received: by 2002:a05:600c:5354:b0:4a2:a8c:22ae with SMTP id
 5b1f17b1804b1-4bc0fa5bf26mr264435e9.12.1796814608959; 
 Wed, 09 Dec 2026 03:10:08 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com.
 [35.189.193.160]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e029e6baf4sm5409024f8f.53.2026.12.09.03.10.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 03:10:08 -0800 (PST)
Date: Wed, 9 Dec 2026 11:10:04 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Eric Auger <eauger@redhat.com>
Cc: Tao Tang <tangtao1634@phytium.com.cn>,
 Peter Maydell <peter.maydell@linaro.org>,
 Eric Auger <eric.auger@redhat.com>,
 Philippe =?iso-8859-1?Q?Mathieu-Daud=E9?= <philmd@oss.qualcomm.com>,
 qemu-devel@nongnu.org, qemu-arm@nongnu.org,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Chao Liu <chao.liu@processmission.com>,
 Chen Baozi <chenbaozi@phytium.com.cn>,
 Jim MacArthur <jim.macarthur@linaro.org>
Subject: Re: [PATCH v6 29/35] hw/arm/smmuv3: Harden security checks in MMIO
 handlers
Message-ID: <axk3DBuy8LyKy107@google.com>
References: <20261114154623.3599750-1-tangtao1634@phytium.com.cn>
 <20261114161949.3648535-1-tangtao1634@phytium.com.cn>
 <axHaVAPfh_Mo94ol@google.com>
 <7a769585-8e03-4272-8806-a9f6eb1a875c@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <7a769585-8e03-4272-8806-a9f6eb1a875c@redhat.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::329;
 envelope-from=smostafa@google.com; helo=mail-wm1-x329.google.com
X-Spam_score_int: -144
X-Spam_score: -14.5
X-Spam_bar: --------------
X-Spam_report: (-14.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_MED=-0.178,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 ENV_AND_HDR_SPF_MATCH=-0.5, FSL_HELO_FAKE=3.299, RCVD_IN_DNSWL_NONE=-0.0001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001, USER_IN_DEF_DKIM_WL=-7.5,
 USER_IN_DEF_SPF_WL=-7.5 autolearn=no autolearn_force=no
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 11:19:48AM +0100, Eric Auger wrote:
> 
> 
> On 12/3/26 10:08 PM, Mostafa Saleh wrote:
> > On Sun, Nov 15, 2026 at 12:19:49AM +0800, Tao Tang wrote:
> >> This patch hardens the security validation within the main MMIO
> >> dispatcher functions (smmu_read_mmio and smmu_write_mmio).
> >>
> >> First, accesses to the Secure register space are gated by whether
> >> SECURE_IMPL is enabled. When it is disabled, all SMMU_S_* registers are
> >> read-as-zero and write-ignored.
> >>
> >> Second, the check for the input stream's security is made more robust.
> >> It now validates not only the legacy MemTxAttrs.secure bit, but also
> >> the .space field. This improves compatibility with Arm security space
> >> handling.
> >>
> > 
> > I feel like this should be squashed with patch 26, but no strong
> > opinion.
> > 
> >> Signed-off-by: Tao Tang <tangtao1634@phytium.com.cn>
> >> Reviewed-by: Pierrick Bouvier <pierrick.bouvier@linaro.org>
> >> Reviewed-by: Jim MacArthur <jim.macarthur@linaro.org>
> >> ---
> >>  hw/arm/smmuv3.c | 48 ++++++++++++++++++++++++++++++++++++++++++++++++
> >>  1 file changed, 48 insertions(+)
> >>
> >> diff --git a/hw/arm/smmuv3.c b/hw/arm/smmuv3.c
> >> index 5c3d8b4bd98..0c367dc5221 100644
> >> --- a/hw/arm/smmuv3.c
> >> +++ b/hw/arm/smmuv3.c
> >> @@ -1455,6 +1455,12 @@ static bool smmu_strtab_base_writable(SMMUv3State *s, SMMUSecSID sec_sid)
> >>      return !smmu_enabled(s, sec_sid);
> >>  }
> >>  
> >> +/* Check if the SMMU hardware itself implements Secure state features */
> >> +static inline bool smmu_hw_secure_implemented(SMMUv3State *s)
> >> +{
> >> +    return FIELD_EX32(s->bank[SMMU_SEC_SID_S].idr[1], S_IDR1, SECURE_IMPL);
> >> +}
> >> +
> >>  static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
> >>  {
> >>      SMMUState *bs = ARM_SMMU(s);
> >> @@ -1771,6 +1777,37 @@ static int smmuv3_cmdq_consume(SMMUv3State *s, Error **errp, SMMUSecSID sec_sid)
> >>      return 0;
> >>  }
> >>  
> >> +/*
> >> + * Helper function for Secure register access validation.
> >> + *
> >> + * Follow S_IDR1.SECURE_IMPL accessibility rules for SMMU_S_*:
> >> + *  - SECURE_IMPL == 0: Secure state is not implemented; SMMU_S_* are RAZ/WI to
> >> + *    all accesses.
> >> + *  - SECURE_IMPL == 1: Non-secure accesses to SMMU_S_* are RAZ/WI.
> >> + */
> >> +static bool smmu_check_secure_access(SMMUv3State *s, MemTxAttrs attrs,
> >> +  
>                                    hwaddr offset, bool is_read)
> 
> I would renamed to something is smmu_is_secure_reg_res0()
> 
> >> +{
> >> +    /* Check if the access is Secure */
> >> +    if (!(attrs.space == ARMSS_Secure ||
> > ARMSS_Secure is 0 and MEMTXATTRS_UNSPECIFIED has all fields zero except
> > "unspecified", can we check for "unspecified" also or drop the
> > ARMSS_Secure check?
> 
> isn't it weird to have MEMTXATTRS_UNSPECIFIED with space ==  ARMSS_Secure by the way?

By grepping, I see:
#define MEMTXATTRS_UNSPECIFIED ((MemTxAttrs) { .unspecified = true })

Which would imply: unsigned int space:1 = 0

While:
typedef enum ARMSecuritySpace {
    ARMSS_Secure     = 0,
    [..]

So, MEMTXATTRS_UNSPECIFIED (for ex pci_dma_read/write()) would pass
this check unless I am missing something.

Thanks,
Mostafa

> 
> > 
> > Thanks,
> > Mostafa
> > 
> >> +          attrs.secure == 1)) {
> >> +        qemu_log_mask(LOG_GUEST_ERROR,
> >> +            "%s: Non-secure %s at offset 0x%" PRIx64 "\n",
> >> +            __func__, is_read ? "read" : "write", offset);
> >> +        return false;
> >> +    }
> >> +
> >> +    /* Check if the Secure state is implemented. */
> >> +    if (!smmu_hw_secure_implemented(s)) {
> >> +        qemu_log_mask(LOG_GUEST_ERROR,
> >> +            "%s: Secure %s at offset 0x%" PRIx64
> >> +            ": Secure state is not implemented\n",
> >> +            __func__, is_read ? "read" : "write", offset);
> >> +        return false;
> >> +    }
> >> +    return true;
> >> +}
> >> +
> >>  static bool smmuv3_reg_is_raz_wi(hwaddr offset, SMMUSecSID reg_sec_sid)
> >>  {
> >>      switch (offset) {
> >> @@ -2065,6 +2102,11 @@ static MemTxResult smmu_write_mmio(void *opaque, hwaddr offset, uint64_t data,
> >>       * translate the Secure window to its bank-local register offsets.
> >>       */
> >>      if (offset >= SMMU_SECURE_REG_START) {
> >> +        if (!smmu_check_secure_access(s, attrs, offset, false)) {
> >> +            trace_smmuv3_write_mmio(offset, data, size, MEMTX_OK);
> >> +            /* WI */
> >> +            return MEMTX_OK;
> >> +        }
> >>          reg_sec_sid = SMMU_SEC_SID_S;
> >>          offset -= SMMU_SECURE_REG_START;
> >>      }
> >> @@ -2244,6 +2286,12 @@ static MemTxResult smmu_read_mmio(void *opaque, hwaddr offset, uint64_t *data,
> >>      /* CONSTRAINED UNPREDICTABLE choice to have page0/1 be exact aliases */
> >>      offset &= ~0x10000;
> >>      if (offset >= SMMU_SECURE_REG_START) {
> >> +        if (!smmu_check_secure_access(s, attrs, offset, true)) {
> >> +            /* RAZ */
> >> +            *data = 0;
> >> +            trace_smmuv3_read_mmio(offset, *data, size, MEMTX_OK);
> >> +            return MEMTX_OK;
> >> +        }
> >>          reg_sec_sid = SMMU_SEC_SID_S;
> >>          offset -= SMMU_SECURE_REG_START;
> >>      }
> >> -- 
> >> 2.34.1
> >>
> > 
> 
> Thanks
> 
> Eric

