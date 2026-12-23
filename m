Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA1CF606A31A
	for <qemu-arm@archiver.kernel.org>; Wed, 23 Dec 2026 09:03:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DdfVrqPG
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xgIFx-0003xe-Ul; Wed, 23 Dec 2026 04:03:33 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgIFk-0003uO-H1
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 04:03:22 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgIFi-0001jK-Ah
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 04:03:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798016591;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=hlaFCJWZx+sde1g5e/MwdM0oU31Mh1BdrG0W0DDBwY0=;
 b=DdfVrqPGXe5PGCmNzVLm5hUbelxFhF3R0/t8ScLNY61pUvdRpZku+kLIfiQqXq4/oRSI6+
 lp9q4y+BuRiCDHu3w6FOmiNCYn7of3gKqWUdhDtOQD5FebYD6lMNTYREeeLkGsnWTxomyj
 z3xbCC9lisP/SN7PilXexPG1pu2rFdg=
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com
 [209.85.218.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-468-8Wu8OWiiPReHIlQlA2WIYQ-1; Wed, 23 Dec 2026 09:03:09 +0000
X-MC-Unique: 8Wu8OWiiPReHIlQlA2WIYQ-1
X-Mimecast-MFC-AGG-ID: 8Wu8OWiiPReHIlQlA2WIYQ_1798016588
Received: by mail-ej1-f70.google.com with SMTP id
 a640c23a62f3a-c56131d881eso151617166b.0
 for <qemu-arm@nongnu.org>; Wed, 23 Dec 2026 01:03:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798016588; x=1798621388;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hlaFCJWZx+sde1g5e/MwdM0oU31Mh1BdrG0W0DDBwY0=;
 b=V4HCIktQ0p7/xDxcnE06b+eOnpJNByv0xl0wmJaW9tybmIDUEEhSGCIil2+s9KWFHn
 KyVBYYPsizkrDzNnt0nFf38FOwDwS504gM5o9OQCnOR50/gYQC1CmP5vLle85PZiyWt1
 igeT7kmJaHNSXkHBATsILYBOwOo1kLNjxAmLNlZ2i3fWK4SOeBQncDc74K8JqegY6B9r
 qpIBcfXJiHqhdhHol6mIAZAWIxcM+lUPqCzKiIhas6wmYwQn/nCU1fc8Q7zDH9nwUNjr
 xdApY/nRHwP0NuxUZzGZ1h1zd4LOuCxA5vmsBI1evGk6AALkmatSnrrD26BoFJWcDlvJ
 YBGw==
X-Forwarded-Encrypted: i=1;
 AL+hErGhvfAE0EQcBm4TRYYueWd9lmQFekPAXVmXF+GE5ODHfWvUWnoCRMiq2LOQri1p/FTPotUC+jdfeQ==@nongnu.org
X-Gm-Message-State: AB4q+uFR/Y3CT+K4YmL9EVUFSgyMPCRPcxXz7fUFd47AJqvAghNCjVWi
 C+Uf2l6lZnzss/AxA+aU2+tW+ndPPIKexVrLYxL3E1mF5ITvlUBk4mij08MQuIWQV1iWW2gbC2R
 D7p+I2XBQ+l1YgsNSriW2t7VUx/FGKSuCbVls+wVIAmyAAl8MBdgJvg==
X-Gm-Gg: AZFdTZcC24yQYLUi6Tf90WC6ycqBhx1qWi4t2pZYOS2VCvoXvwv0qaVWXYsKf89nHs9
 4JPoRW0DEd4qqMEPMUsrrjCXRjEisBtE21Gv6VFsQNmn52NWbihynushgwiORWK3gPlj+lNSbOe
 i9AxgLdpLlz71d8Yu51NiLbMiagm1U8+kBamzy6bAYd2aID2sxVN+VG/hQKmr/wZXiDpgYwrOhl
 D/FWF8QG2++cEhD7OCwKFQk3FFuE5FQV3hvOLto2jdGmV9nC32cC/eU8X9IShdy5zNt2lb8clmZ
 /Ov85N/aN2w7Fg6pL1GlzJ57VnOd+Qiy6MqCb2n+vdsEiYlF3gJ6clgjfocA7Dezo+2kiX4iCOO
 5LnB8id1sciyhb/cIZ/Ro30L/cI/e+E+7HAVbcvupjtgf72cnyubKGpyb92qnehoDWREPi4sotd
 g1BpZllAM9OPsoxcE5I9gxnuH5sg==
X-Received: by 2002:a17:907:86a5:b0:c59:a211:73 with SMTP id
 a640c23a62f3a-c59ea811aa7mr304960966b.20.1798016587710; 
 Wed, 23 Dec 2026 01:03:07 -0800 (PST)
X-Received: by 2002:a17:907:86a5:b0:c59:a211:73 with SMTP id
 a640c23a62f3a-c59ea811aa7mr304943066b.20.1798016585832; 
 Wed, 23 Dec 2026 01:03:05 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f0e76c8086sm8007776f8f.55.2026.12.23.01.03.04
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 01:03:05 -0800 (PST)
Message-ID: <2c350043-7418-480b-9efc-81ee1fecb3fd@redhat.com>
Date: Wed, 23 Dec 2026 10:03:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 14/21] target/arm: add grace-v1 named CPU model
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-15-khushit.shah@nutanix.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-15-khushit.shah@nutanix.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: KfxdAEmZA6Ds1odcDVYfHzlYIUalea1Wvv-8tnh37r8_1798016588
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/8/26 4:39 PM, Khushit Shah wrote:
> Add a KVM-only named CPU model for NVIDIA Grace, inheriting from
> neoverse-v2-v1. Because there is no public Grace TRM, this model is
> based on ID register dumps from actual Grace systems, which appear to
> implement Neoverse V2 r0p0 with the SoC crypto opt-ins enabled.
> 
> The extra properties are SM3/SM4, SHA1/SHA2/SHA3/PMULL, the matching
> SVE AES/SHA3/SM4 bits, and CTR_EL0.DIC.
> 
> Final ID register state requested from KVM for "grace-v1":
> [  0] AIDR_EL1                 = 0x0000000000000000
> [  1] CLIDR_EL1                = 0x0000000000000000
> [  2] CTR_EL0                  = 0x00000000b444c004
> [  3] DCZID_EL0                = 0x0000000000000004
> [  4] GMID_EL1                 = 0x0000000000000000
> [  5] ID_AA64AFR0_EL1          = 0x0000000000000000
> [  6] ID_AA64AFR1_EL1          = 0x0000000000000000
> [  7] ID_AA64DFR0_EL1          = 0x000000f010305009
> [  8] ID_AA64DFR1_EL1          = 0x0000000000000000
> [  9] ID_AA64DFR2_EL1          = 0x0000000000000000
> [ 10] ID_AA64FPFR0_EL1         = 0x0000000000000000
> [ 11] ID_AA64ISAR0_EL1         = 0x0221111110212120
> [ 12] ID_AA64ISAR1_EL1         = 0x0011111101211052
> [ 13] ID_AA64ISAR2_EL1         = 0x0000000000000000
> [ 14] ID_AA64ISAR3_EL1         = 0x0000000000000000
> [ 15] ID_AA64MMFR0_EL1         = 0x0000011100101125
> [ 16] ID_AA64MMFR1_EL1         = 0x0000000010312122
> [ 17] ID_AA64MMFR2_EL1         = 0x1221011110001011
> [ 18] ID_AA64MMFR3_EL1         = 0x0000000000000000
> [ 19] ID_AA64MMFR4_EL1         = 0x0000000000000000
> [ 20] ID_AA64PFR0_EL1          = 0x1101000120110011
> [ 21] ID_AA64PFR1_EL1          = 0x0000000000000021
> [ 22] ID_AA64PFR2_EL1          = 0x0000000000000000
> [ 23] ID_AA64SMFR0_EL1         = 0x0000000000000000
> [ 24] ID_AA64ZFR0_EL1          = 0x0000110100110021
> [ 25] ID_AFR0_EL1              = 0x0000000000000000
> [ 26] ID_DFR0_EL1              = 0x0000000000000000
> [ 27] ID_DFR1_EL1              = 0x0000000000000000
> [ 28] ID_ISAR0_EL1             = 0x0000000000000000
> [ 29] ID_ISAR1_EL1             = 0x0000000000000000
> [ 30] ID_ISAR2_EL1             = 0x0000000000000000
> [ 31] ID_ISAR3_EL1             = 0x0000000000000000
> [ 32] ID_ISAR4_EL1             = 0x0000000000000000
> [ 33] ID_ISAR5_EL1             = 0x0000000000000000
> [ 34] ID_ISAR6_EL1             = 0x0000000000000000
> [ 35] ID_MMFR0_EL1             = 0x0000000000000000
> [ 36] ID_MMFR1_EL1             = 0x0000000000000000
> [ 37] ID_MMFR2_EL1             = 0x0000000000000000
> [ 38] ID_MMFR3_EL1             = 0x0000000000000000
> [ 39] ID_MMFR4_EL1             = 0x0000000000000000
> [ 40] ID_MMFR5_EL1             = 0x0000000000000000
> [ 41] ID_PFR0_EL1              = 0x0000000000000000
> [ 42] ID_PFR1_EL1              = 0x0000000000000000
> [ 43] ID_PFR2_EL1              = 0x0000000000000000
> [ 44] MIDR_EL1                 = 0x00000000410fd4f0
> [ 45] MPIDR_EL1                = 0x0000000080000000
> [ 46] MVFR0_EL1                = 0x0000000000000000
> [ 47] MVFR1_EL1                = 0x0000000000000000
> [ 48] MVFR2_EL1                = 0x0000000000000000
> [ 49] REVIDR_EL1               = 0x0000000000000000
> [ 50] SMIDR_EL1                = 0x0000000000000000
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>

Both Graviton and Grace overrides look good to me. Just had this comment related to the usage of r0p0 as a parent.

Maybe if some crypto features are usually grouped together, you may add an helper to factorize the code.

Thanks

Eric

> ---
>  hw/arm/virt.c           |  1 +
>  target/arm/cpu-models.c | 23 +++++++++++++++++++++++
>  2 files changed, 24 insertions(+)
> 
> diff --git a/hw/arm/virt.c b/hw/arm/virt.c
> index 426c9c1514..0fa58ac8d3 100644
> --- a/hw/arm/virt.c
> +++ b/hw/arm/virt.c
> @@ -4157,6 +4157,7 @@ static GPtrArray *virt_get_valid_cpu_types(const MachineState *ms)
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("arm-v9.0-a-v1")));
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("neoverse-v2-v1")));
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("graviton4-v1")));
> +        g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("grace-v1")));
>      }
>      if (target_aarch64()) {
>          g_ptr_array_add(vct, g_strdup(ARM_CPU_TYPE_NAME("cortex-a53")));
> diff --git a/target/arm/cpu-models.c b/target/arm/cpu-models.c
> index 6fb3fc63a6..7657d3b2c6 100644
> --- a/target/arm/cpu-models.c
> +++ b/target/arm/cpu-models.c
> @@ -17,6 +17,7 @@
>   * arm-v9.0-a-v1
>   *   neoverse-v2-v1 (r0p0)
>   *     graviton4-v1
> + *     grace-v1
>   * SPDX-License-Identifier: GPL-2.0-or-later
>   */
>  
> @@ -252,10 +253,32 @@ static const ArmModelPropValue graviton4_v1_props[] = {
>      MODEL_PROP_END,
>  };
>  
> +/* Based on neoverse-v2-v1, with opt-in cryptographic features. */
> +static const ArmModelPropValue grace_v1_props[] = {
> +    /* ID_AA64ISAR0_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SM4", NUM, 1), /* FEAT_SM4 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SM3", NUM, 1), /* FEAT_SM3 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA3", NUM, 1), /* FEAT_SHA3 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA2", NUM, 2), /* FEAT_SHA256 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_SHA1", NUM, 1), /* FEAT_SHA1 */
> +    MODEL_PROP("SYSREG_ID_AA64ISAR0_EL1_AES", NUM, 2), /* FEAT_PMULL */
> +
> +    /* ID_AA64ZFR0_EL1 */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_AES", NUM, 2), /* FEAT_SVE_PMULL128 */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_SHA3", NUM, 1), /* FEAT_SVE_SHA3 */
> +    MODEL_PROP("SYSREG_ID_AA64ZFR0_EL1_SM4", NUM, 1), /* FEAT_SVE_SM4 */
> +
> +    /* CTR_EL0 */
> +    MODEL_PROP("SYSREG_CTR_EL0_DIC", NUM, 1),
> +
> +    MODEL_PROP_END,
> +};
> +
>  static const ArmNamedCpuModel arm_cpu_models[] = {
>      {"arm-v9.0-a-v1", NULL, arm_v9_0_a_v1_props},
>      {"neoverse-v2-v1", "arm-v9.0-a-v1", neoverse_v2_v1_props},
>      {"graviton4-v1", "neoverse-v2-v1", graviton4_v1_props},
> +    {"grace-v1", "neoverse-v2-v1", grace_v1_props},
>      {NULL, NULL, NULL}
>  };
>  


