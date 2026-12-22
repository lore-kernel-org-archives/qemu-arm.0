Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC7CA606A31A
	for <qemu-arm@archiver.kernel.org>; Tue, 22 Dec 2026 16:53:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SyYuay0B
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xg36x-0006Zr-GT; Tue, 22 Dec 2026 11:53:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg36p-0006XU-4u
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 11:53:07 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xg36l-0008Aq-2k
 for qemu-arm@nongnu.org; Tue, 22 Dec 2026 11:53:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797958382;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=0phGROefV6LEyNMVyWvSItiuLfUYJQeWdsd8hfnzgUY=;
 b=SyYuay0B6jn/2n7g1nZy44Iwk7jsSoUocUx9aR8fZvZjJiSiZy5a9UHUoCN5z2ga77XuZs
 9sBTuWHk4GaFZQlUW+fbCT6q707zMNRO0GkozGn/tQlPyJhJkpNhhSbP5NBywLBYQhr3ht
 jmXIIvIPjpf9KGN69agIWZy/n5XsgbM=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-341-QLG3R_stObq5hmNwLTWk8Q-1; Tue, 22 Dec 2026 16:53:00 +0000
X-MC-Unique: QLG3R_stObq5hmNwLTWk8Q-1
X-Mimecast-MFC-AGG-ID: QLG3R_stObq5hmNwLTWk8Q_1797958379
Received: by mail-wr1-f71.google.com with SMTP id
 ffacd0b85a97d-4f05c6fb711so756169f8f.2
 for <qemu-arm@nongnu.org>; Tue, 22 Dec 2026 08:53:00 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797958379; x=1798563179;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=0phGROefV6LEyNMVyWvSItiuLfUYJQeWdsd8hfnzgUY=;
 b=CloSImw2yQdjt5cr6eQNDgmWzjl19leVXwQeNNFmdPgYw3K55+ziqK0SONe0ahMycF
 /KsJkHwM7V/DFwA2iqXyls9qrGB0sqVAlNMtf39l331+3czutOsGF+GJTZrpMGEaG+76
 54QPSAZUIdhZmkwEHgwfB1PC7aSpF6F450PxiQHcSVoq4Awdu3R4oUzjXBx/9pCdO5hA
 wnZhrcvspkX5/pEcVWH7kXC1n6qKt6ObgDNe+JQPaVMf/fT73LHRtByMKOo0m2IRyqO3
 +pZex2dHhmK8pFxFfu5929lWKqNVxyE6xvY+KHYKTps+Ad3gasp2hU1qJxmBgMyK2T88
 Yf5w==
X-Forwarded-Encrypted: i=1;
 AL+hErEtTQ3yR9LACiCNQ9TOMTNAkil9UELYI8JQ3ZcemgNv2NdWsQRKcHi5XsFrPYRmf9h/BD7O0dCqUg==@nongnu.org
X-Gm-Message-State: AB4q+uHVaDZRmdz4utFputvM4oHrwgK+QcWoMd/AunTu8aKEmzcXT7qj
 0jYiTjCq3Au5mvF7sM4tXoGTnvr8FQcy6/rFjE/re9zcrt149Vqb6KV5ukjp7coUWFS2UHVAwM4
 /Nlb4wWpsWgMrjPI+UADVCgl81xolpKVabGI5c31OPJ99vNUJk4AXHw==
X-Gm-Gg: AZFdTZdt80bNY5Wu1PU8qG0GJKHRloMVAMD4dCUTK9grtcGnL/qcH7wbz5Y6NPj2Huw
 xBDIZVBcns3PneaEqyoisfiVKJGiSftVVcABVFHc3zNjm0PZw4SC3GeWHvpOBeILP0tHM6ik8bt
 3fRnqOd1VUgsJkuIU4H3muvBahImnuWt4L06INSQaHZx/200aC31r4/M4rVIidytzncrb+BioXD
 8Za1xUbeA+aYQkQ2C1IvQGCbrVM+wAS4Wxa/4vPjiM1om42hFz1SeiYAqyy3pv120vgCt6LwYhm
 Yp7JPoYT0/BxDMb118ROwii29de9QWocpNVkZwSXFN82bluG4aZrnnR2ADYoEipn0OghxWOnS6r
 suFtYwHsVOsgHmgb0kHqE8UOW1g66zL6YJ2fgM42KrOCIAyT9ICy4fzAWbCdzJ9mYEqnb3gyS/f
 ywboxDizQOZaHxLQrOLVsZMItjbQ==
X-Received: by 2002:a05:6000:18a7:b0:4ef:1733:990 with SMTP id
 ffacd0b85a97d-4f00dc01f9bmr5799343f8f.33.1797958379395; 
 Tue, 22 Dec 2026 08:52:59 -0800 (PST)
X-Received: by 2002:a05:6000:18a7:b0:4ef:1733:990 with SMTP id
 ffacd0b85a97d-4f00dc01f9bmr5799297f8f.33.1797958378862; 
 Tue, 22 Dec 2026 08:52:58 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef09175d3asm25841533f8f.40.2026.12.22.08.52.57
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 22 Dec 2026 08:52:58 -0800 (PST)
Message-ID: <3b303f8b-3dec-43de-a733-19890b9ae99e@redhat.com>
Date: Tue, 22 Dec 2026 17:52:56 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 09/21] target/arm: fix SVE finalize for named CPU
 models
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-10-khushit.shah@nutanix.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-10-khushit.shah@nutanix.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: gYXljuHgzhqGmLOpP87oHQPcNmDGqPqMB8EimCE8qv4_1797958379
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -38
X-Spam_score: -3.9
X-Spam_bar: ---
X-Spam_report: (-3.9 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.106,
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit, 

On 12/8/26 4:39 PM, Khushit Shah wrote:
> As named CPU models define their feature set explicitly, their SVE
> vector lengths must not be derived from the host.
> 
> When SVE is enabled without an sve<N> setting, require the named model
> to specify its supported vector lengths rather than inheriting them from
> the host.
> 
> Also, when SVE is disabled, sync any ZFR0 SYSREG_ props to the cpu->isar
s/sync/make sure ID_AA64ZFR0_EL1 is RAZ

> stats, for better user experience.
for correctness> 
> In hindsight, if user provides -cpu SYSREG_SVE=0,SYSREG_..ZFRO..=x then
SYSREG_SVE? don't you use the legacy composite option?

if user/named model provides ?

> we ignore the ZFR0 overrides as that is not a valid configuration.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> -----------
> Note: TODO: document the behavior
> ---
>  target/arm/cpu-models-stubs.c | 13 ++++++++++
>  target/arm/cpu.c              |  8 ++++++
>  target/arm/cpu32-stubs.c      |  5 ++++
>  target/arm/cpu64.c            | 47 +++++++++++++++++++++++++++++++++++
>  target/arm/internals.h        |  1 +
>  target/arm/meson.build        |  1 +
>  6 files changed, 75 insertions(+)
>  create mode 100644 target/arm/cpu-models-stubs.c
> 
> diff --git a/target/arm/cpu-models-stubs.c b/target/arm/cpu-models-stubs.c
> new file mode 100644
> index 0000000000..72425fcc15
> --- /dev/null
> +++ b/target/arm/cpu-models-stubs.c
> @@ -0,0 +1,13 @@
> +/*
> + * ARM named CPU models stubs.
> + * SPDX-License-Identifier: GPL-2.0-or-later
> + */
> +
> +#include "qemu/osdep.h"
> +#include "cpu-models.h"
> +#include "kvm_arm.h"
> +
> +const ArmNamedCpuModel *arm_find_model(const char *name)
> +{
> +    return NULL;
> +}
> diff --git a/target/arm/cpu.c b/target/arm/cpu.c
> index c5bb8cdb4f..b136ecf9d7 100644
> --- a/target/arm/cpu.c
> +++ b/target/arm/cpu.c
> @@ -1818,6 +1818,14 @@ void arm_cpu_finalize_features(ARMCPU *cpu, Error **errp)
>              error_propagate(errp, local_err);
>              return;
>          }
> +
> +        if (kvm_enabled()) {
> +            aarch64_sync_sve_sysregs(cpu, &local_err);
> +            if (local_err != NULL) {
> +                error_propagate(errp, local_err);
> +                return;
> +            }
> +        }
>      }
>  
>      if (kvm_enabled()) {
> diff --git a/target/arm/cpu32-stubs.c b/target/arm/cpu32-stubs.c
> index ee5abd34f9..97abe1eb60 100644
> --- a/target/arm/cpu32-stubs.c
> +++ b/target/arm/cpu32-stubs.c
> @@ -49,3 +49,8 @@ void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp)
>  {
>      g_assert_not_reached();
>  }
> +
> +void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp)
> +{
> +    g_assert_not_reached();
> +}
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index ee29d94dba..56f2ba3c45 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -39,6 +39,7 @@
>  #include "internals.h"
>  #include "cpu-features.h"
>  #include "cpu-idregs.h"
> +#include "cpu-models.h"
>  #include "trace.h"
>  
>  /* convert between <register>_IDX and SYS_<register> */
> @@ -143,6 +144,19 @@ void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp)
>              return;
>          }
>  
> +        /*
> +         * If SVE is enabled but no vector lengths are specified, we must not
> +         * default to the host's supported lengths for named CPU models.
> +         */
> +        {
> +            ARMCPUClass *acc = ARM_CPU_GET_CLASS(cpu);
> +            if (acc->info && arm_find_model(acc->info->name)) {
> +                error_setg(errp,
> +                           "Named CPU models with SVE must set vector lengths");
> +                return;
> +            }
> +        }
> +
>          if (kvm_enabled()) {
>              /* Disabling a supported length disables all larger lengths. */
>              tmp = vq_init & vq_supported;
> @@ -822,6 +836,39 @@ void kvm_arm_set_cpreg_mig_tolerances(ARMCPU *cpu)
>  #define IDREG_FIELD_KEY_TO_SHIFT(key) \
>      ((uint8_t)(((uint64_t)(key)) & 0xFF))
>  
> +/**
> + * When SVE is disabled, associated bits in ZFR0 fields are also cleared,
s/are/must

> + * but named CPU models might have set values for the corresponding ZFR0
> + * fields while enabling SVE. It is pretty inconvenient for users to disable
it is not clear to me how you define SVE support in named vcpu model. Do you set the legacy composite option or do you set sve and sveX or both? This needs to be clarified.
Especially do we allow a mix of settings. While reading this I understand models set ID_AA64ZFR0 fields and you allow sve setting too.

> + * each of those fields manually.
> + * Instead, sync any ZFR0 props values we have with cpu->isar state
> + * here if SVE is disabled.
> + */
> +void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp)
"sync" does not really explain what the function does. It basically overwrites the ZFR0 fields with 0, correct?

> +{
> +    ARM64SysReg *reg = &arm64_id_regs[ID_AA64ZFR0_EL1_IDX];
> +    uint64_t zfr0;
> +
> +    if (cpu_isar_feature(aa64_sve, cpu)) {
> +        return;
> +    }
> +
> +    zfr0 = GET_IDREG(&cpu->isar, ID_AA64ZFR0);
what is the init value here? if sve was off it is 0, correct? Then why don't you simply explicitly set fields to RES0?> +
> +    for (uint32_t i = 0; i < reg->fields_count; i++) {
> +        ARM64SysRegField *field = &reg->fields[i];
> +        uint64_t key = IDREG_FIELD_KEY(field->index, field->shift);
> +
> +        if (!g_hash_table_contains(cpu->sysreg_props, GUINT_TO_POINTER(key))) {
> +            continue;
> +        }
> +
> +        g_hash_table_insert(cpu->sysreg_props, GUINT_TO_POINTER(key),
> +                            GUINT_TO_POINTER(extract64(zfr0, field->shift,
> +                                                       field->length)));
> +    }
> +}
> +
>  static ARM64SysRegField *arm_sysreg_get_field(ARM64SysReg *reg, int bit)
>  {
>      for (int f = 0; f < reg->fields_count; f++) {
> diff --git a/target/arm/internals.h b/target/arm/internals.h
> index 6bc2e5c35b..ba16ad056f 100644
> --- a/target/arm/internals.h
> +++ b/target/arm/internals.h
> @@ -1813,6 +1813,7 @@ int aarch64_gdb_get_tls_reg(CPUState *cs, GByteArray *buf, int reg);
>  int aarch64_gdb_set_tls_reg(CPUState *cs, uint8_t *buf, int reg);
>  void aarch64_add_idreg_properties(Object *obj);
>  void aarch64_preapply_vcpu_init_sysreg_props(ARMCPU *cpu, Error **errp);
> +void aarch64_sync_sve_sysregs(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sve_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_sme_finalize(ARMCPU *cpu, Error **errp);
>  void aarch64_cpu_pauth_finalize(ARMCPU *cpu, Error **errp);
> diff --git a/target/arm/meson.build b/target/arm/meson.build
> index dd28146c52..2a307e925f 100644
> --- a/target/arm/meson.build
> +++ b/target/arm/meson.build
> @@ -38,6 +38,7 @@ arm_system_ss.add(when: 'CONFIG_HVF', if_true: files('hyp_gdbstub.c'))
>  
>  arm_user_ss.add(files('cpu.c'))
>  arm_stubs_ss.add(files(
> +  'cpu-models-stubs.c',
>    'cpu32-stubs.c',
>    'gicv5-stubs.c',
>    'kvm-stub.c',
Eric

