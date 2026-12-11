Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CD8606A31A
	for <qemu-arm@archiver.kernel.org>; Fri, 11 Dec 2026 10:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ThzQXXoI
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbxuQ-0006iE-5f; Fri, 11 Dec 2026 05:31:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbxuK-0006hI-TC
 for qemu-arm@nongnu.org; Fri, 11 Dec 2026 05:31:23 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbxuI-00074F-UZ
 for qemu-arm@nongnu.org; Fri, 11 Dec 2026 05:31:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796985077;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rYtjrsy/1AuVNdc0XK8NBvoX8wJPlRA0R1/RTJTZRBo=;
 b=ThzQXXoI2eSTFMEOC5phzHWMIA7VMO97E+jlIG0MD3DRcdCumnC51L9Qn35HU3RZ3RErCb
 LVJBwSeejIwAr2k8iHbd57s4EMyCQsWWy6RCf+a5qtX5hNC2q4b77QzdvuA64VhMNr6ODf
 cbbVoD+YiRSaD3PLofbZduTU6zBmabM=
X-MC-Rep: binary re single
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-277-1Q6-hXzkOx-4tjIBjnkRxQ-1; Fri, 11 Dec 2026 10:31:15 +0000
X-MC-Unique: 1Q6-hXzkOx-4tjIBjnkRxQ-1
X-Mimecast-MFC-AGG-ID: 1Q6-hXzkOx-4tjIBjnkRxQ_1796985075
Received: by mail-wr1-f72.google.com with SMTP id
 ffacd0b85a97d-4bcda4c853aso537088f8f.0
 for <qemu-arm@nongnu.org>; Fri, 11 Dec 2026 02:31:15 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796985074; x=1797589874;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rYtjrsy/1AuVNdc0XK8NBvoX8wJPlRA0R1/RTJTZRBo=;
 b=iulhSDmGtgf3dA5RCjifGyBevjbf1PW7uOPKycle46o9agoqzFNqmoR0L8b1sP2CQQ
 cMwSMJu3ByBT4xudD2sH9H5xSzz6eAJhH5q9P8E4SSNSdUr8xvqNkLPyeb8zfpCE4/Nu
 LRWtiOgcvOfp50GfPEGCHx73DMFXM4wWJ98JS1Qbr+2JWMXHH4a+UHx4oobLR3xUnKwH
 ydg8cW8u27q4zPc/NN3j+2KwM76bc92uGD3o2YrEhJsdb67VNM3/JD2+l4JQFyJAUEVw
 fUyl884B8WBDDYkdYxSqQXuqG067SmSS53iYDHD3bGaxi7imD/Kh0JDZsoTlnMH+uLuW
 I6lQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGegu8sVVL7OwVyHTDY8fckClo90NLrpbw6q5iftnMvzGou4TiPPP8qfbrEiOmHX9JvDFeytUHJVA==@nongnu.org
X-Gm-Message-State: AB4q+uExuB09rfXTyj3YcxNzMmey63KG7PBR+B8rS2db+0zbSMvA5WXn
 j4ovdWlAjblb5qmaob1SUkt5cwrRZ0+bJeY7guw91sO8a4MKHdDJM8LYai5RWlSqED8fByQnsJz
 h1OkEa4+e2nkXBybWszfvneFYgb6N5csG9wr/FtLdz4Y8kCGMzrETxw==
X-Gm-Gg: AZFdTZdzGf4jpwTBYTp1NFHYmmhWUmW5btbeDFVxJCTco1cB4V5jIAEkT8wYrCDE9e3
 uqkMrHyWdw6A26d0yfD8s4IpbmGu66tqQgL+AT780EfRtvWGpJ3ouVj5kJ7SGN6PD2igLWQvy+8
 saesraYL2sNTr48znl4Io0CoaxoUsftFi7WdYoH/uLaUtTJ7r0diAs2WcoN1STbEBmudzr2qvfr
 i8C4Vh110fVr5GoyCzddPjSFfylxEkxoEGtPl6N0MYuU3CBDCbV1hM2Qm/cYqcLn44NOp2kcIC4
 NPLcQ0E20eUfX1/8XWxKHiR5+zJfSAjg+sMLAJEFL3/GHNgb/qMm+6fMwslEI0tM7l3KZI9PfiB
 DPkDdQSudJw3wdGfn36OU8b4m5uxiJv4hGX4kUSZW8dySlUtROm5PUHDR2xnt64v+EkDGrFriA4
 2lD02b+wMMdF6sC5Dk
X-Received: by 2002:a5d:54d1:0:b0:4a6:b87:d7a1 with SMTP id
 ffacd0b85a97d-4e33f9d2c7fmr2589560f8f.49.1796985074581; 
 Fri, 11 Dec 2026 02:31:14 -0800 (PST)
X-Received: by 2002:a5d:54d1:0:b0:4a6:b87:d7a1 with SMTP id
 ffacd0b85a97d-4e33f9d2c7fmr2589521f8f.49.1796985074080; 
 Fri, 11 Dec 2026 02:31:14 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e3430b7315sm4445005f8f.52.2026.12.11.02.31.12
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 02:31:13 -0800 (PST)
Message-ID: <5fc34683-8557-45bc-b006-7ae679e091f2@redhat.com>
Date: Fri, 11 Dec 2026 11:31:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 03/21] target/arm/kvm: read all ID registers from
 KVM
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-4-khushit.shah@nutanix.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-4-khushit.shah@nutanix.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: x7TnrwmkK6YMGu7qrcbp4wmu6aOH0hsBzXemhM8x3aI_1796985075
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H5=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Try to read all ID registers from KVM.
> 
> This exposes a more complete host feature view to named CPU models
> and the management stack. For migration, both writable and non-writable
> ID registers must match.
> 
> Around 5 registers in arm_id_regs[] need special case handling while
> reading as they are not part of KVM's sys_reg_desc[], these are:
> 
> - DCZID_EL0: No fine-grained trap exists, hence not tracked by KVM.
>   It is EL0-readable, so read it directly with MRS.
> 
> - SMIDR_EL1: KVM does not currently support SME, so skip it.
> 
> - GMID_EL1: not in KVM's sys_reg_descs[] and, being an EL1 register,
>   cannot be read from userspace either. The guest reads the raw host
>   value; this is a genuine miss when MTE is enabled.
> 
> - CCSIDRx_EL1: DEMUX registers and should not be read by GET_ONE_REG
>   ioctl.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> -----------
> Note: Maybe DCZID_EL0/GMID_EL1/SMIDR_EL1 should just properly
> be exposed by KVM through GET_ONE_REG.
> ---
>  target/arm/kvm.c | 54 +++++++++++++++++++++++++++++++++++++++---------
>  1 file changed, 44 insertions(+), 10 deletions(-)
> 
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index bcabf31bb3..2253e7cc09 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -340,11 +340,9 @@ static int kvm_feature_idx_to_idregs_idx(int kidx)
>  }
>  
>  /*
> - * sync_vcpu_idregs_from_kvm: Read all writable ID register values
> + * sync_vcpu_idregs_from_kvm: Read all ID register values
>   * from KVM vcpu and populate @vcpu->isar.idregs[] with those values
>   *
> - * Need to be called once the writable mask has been populated
> - *
>   * @cpu: vcpu
>   */
>  static int sync_vcpu_idregs_from_kvm(ARMCPU *cpu)
> @@ -357,17 +355,53 @@ static int sync_vcpu_idregs_from_kvm(ARMCPU *cpu)
>          uint64_t *reg;
>          int ret;
>  
> -        if (!sysregdesc->writable_mask) {
> +        reg = &cpu->isar.idregs[i];
> +
> +        /* Skip DEMUX regs indices */
> +        if (sysregdesc->name == NULL) {
>              continue;
>          }
> +        /*
> +         * Very few registers are not actually readable through KVM with
[1]> +         * this GET_ONE_REG ioctl.
nit: no \n> +         * We need to special case them for now.
> +         */
> +        if (sysregdesc->index == DCZID_EL0_IDX) {
> +            /*
> +             * host-passthrough but not exposed with KVM_GET_ONE_REG
you may avoid repeating here and below "not exposed with KVM_GET_ONE_REG" because you already
explained that in [1]> +             * read it directly from hardware.
would suggest "read it directly from EL0 bypassing KVM?"> +             */
> +            asm volatile("mrs %0, DCZID_EL0" : "=r" (*reg));
> +            continue;
> +        } else if (sysregdesc->index == GMID_EL1_IDX) {
> +            /*
> +             * host-passthrough, but not exposed with KVM_GET_ONE_REG
> +             * only matters when MTE is enabled, but this is a clear miss
> +             * as QEMU cannot read this directly.
add a TODO at kernel level
BS[3:0] ie GM/MTE granule block size cannot be checked against named vcpu model
shall you prevent named vcpu model from running with MTE?> +             */
> +            continue;
> +        } else if (sysregdesc->index == SMIDR_EL1_IDX) {
> +            /*
> +             * RES0 for the guest as KVM does not support SME;
> +             */
> +            continue;
> +        } else if (sysregdesc->index == CCSIDR_EL1_IDX ||
> +                   sysregdesc->index == CCSIDR2_EL1_IDX) {
> +            /* DEMUX regs; cannot read through KVM_GET_ONE_REG */
but why can't you do use the same implementation as get_host_cpu_reg_demux()?> +            continue;
> +        } else {
> +            ret = read_sys_reg64(fd, reg, idregs_sysreg_to_kvm_reg(sysreg));
> +            if (ret) {
> +                if (errno == ENOENT) {
> +                    warn_report("%s register not readable through KVM", sysregdesc->name);
> +                    continue;
> +                }
>  
> -        reg = &cpu->isar.idregs[i];
> -        ret = read_sys_reg64(fd, reg, idregs_sysreg_to_kvm_reg(sysreg));
> -        if (ret) {
> -            error_report("%s error reading value of host %s register (%m)",
> -                         __func__, sysregdesc->name);
> +                error_report("%s error reading value of host %s register (%m)",
> +                            __func__, sysregdesc->name);
>  
> -            return ret;
> +                return ret;
> +            }
>          }
>          trace_get_host_cpu_idregs(sysregdesc->name, *reg);
>      }
Thanks

Eric

