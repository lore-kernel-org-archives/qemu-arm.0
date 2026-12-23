Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD20606A31A
	for <qemu-arm@archiver.kernel.org>; Wed, 23 Dec 2026 13:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DfqSwAWE
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xgM6P-0002nQ-Vi; Wed, 23 Dec 2026 08:09:59 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgM67-0002mJ-8r
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 08:09:42 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xgM64-0004DO-RL
 for qemu-arm@nongnu.org; Wed, 23 Dec 2026 08:09:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798031373;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=rFKLgJdmVTOfdGJbppEY3YEhg0i6E/8kP+DSkELkotQ=;
 b=DfqSwAWEF4mxM6xmBuReWgGZ8R42mJmxIzq55Sz+8Bn4sVL39bGT9SqX11uWbcQsIE+VY2
 uB/+y9eEQgHNOXeLRKKwgxjVYOUDuQ+Hjp5zZIBtpEqRO/1AttPP/XdVMLwF/4cK05xB0b
 ioyUFHTBFYg47VGCK/22cGYoEWBRbkE=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-647-vv1xK86gOqW8Iaz5JiDzLQ-1; Wed, 23 Dec 2026 13:09:31 +0000
X-MC-Unique: vv1xK86gOqW8Iaz5JiDzLQ-1
X-Mimecast-MFC-AGG-ID: vv1xK86gOqW8Iaz5JiDzLQ_1798031370
Received: by mail-wr1-f69.google.com with SMTP id
 ffacd0b85a97d-4f139500593so1097399f8f.2
 for <qemu-arm@nongnu.org>; Wed, 23 Dec 2026 05:09:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798031370; x=1798636170;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rFKLgJdmVTOfdGJbppEY3YEhg0i6E/8kP+DSkELkotQ=;
 b=gws7krvAlFmmzfC7D2HEsy+18OIbgTMrzSyS0qDhY00LFFmMQv8V+qBj1/SMPCe7bD
 IqaUZd6TuzcElId2BQX6n2K4ciJgmcXoLuAT2MIjlm8c1Jbytx91Pmu39pbLLTsiybmW
 x/yx61UPG3ttdacunAxG91bMZltlNqoyad5ibTLbzm3+kLOK5lXRrl4uE5LIee/IiT1X
 4r8epBt4rgbiz9MbCi0+z9C/GaqPiH6HvnezXc80mB/TGXlAAhENYaTgHx8/zvg3j592
 Cugq02GGD2rhsyc1dSeqYByPvCvdFaw2FlVauLXPtaZY/No6qqmGhKrxd8maS616ZiV2
 2PVA==
X-Forwarded-Encrypted: i=1;
 AL+hErEriTFmc1sxqhkpaLM8Jq1lis5pgxtrldoegu/ptPeUD2MTosZOhX9NUNp+sv0QRmkkFKxL4zKXqA==@nongnu.org
X-Gm-Message-State: AB4q+uEnhrZfPoNQZJD1yMjtTytkNTSNf85MgG/7iGAUvKwISMNh/E93
 FohF42IH7sDbv71vkTsmwkd1Q6BdTsLar3ddmXSSH+7nIn9amYXWiecmTwMaweSqyNC/4ElmGqa
 pL3NBCeOT5Wd1JmBDDNT+f/4ulVgOqzBc/53McPrW1B0sPrpJ/dgQzg==
X-Gm-Gg: AZFdTZestvKrSKaCSnhQF+N6oa7mJuQJfL1GeXijOjFcsHgHVqngXhfFlu6znjuzitG
 SaUk5hBKlF79qWEVV4kdnCJ7VLU3BcV0QkSdGt+KzKjtX0tpisGLfWRIK0T0ZIjGfjKZm3hdQJO
 8I56S8r/pdnSXeCXu+JLtxjzkZLk09/gMaYlWedu8rGwbJCVzS9qZPp9eix1O8JIATgXy6RPL+X
 AoNe4KPnp8UZ9Y9/GrPtV2Dnhi5VqpNWK5WEpXh+9uNi3AyCBc3Kv9nNyzjN6Q4RxJqd2L6dSSF
 dkH4B8Io4qmdNN5/+eoNWafBAhUUqZh5YYtNEDL7mc09pYCgJfbZbCE1c607pr+NYEpTnbyZLR7
 sM2YWj7fv/VKxcALIxK3Z0t+YOKN7xb8cbZtTcpy1RUb1so5XA/OGa8l38RTrh5sEL6tgBKsUnA
 ySlbWb2BkEQ5/meaQT0OXnpiCZHA==
X-Received: by 2002:a05:6000:41d1:b0:4a7:5115:22c8 with SMTP id
 ffacd0b85a97d-4f00e1d855cmr10256175f8f.48.1798031370388; 
 Wed, 23 Dec 2026 05:09:30 -0800 (PST)
X-Received: by 2002:a05:6000:41d1:b0:4a7:5115:22c8 with SMTP id
 ffacd0b85a97d-4f00e1d855cmr10256137f8f.48.1798031370074; 
 Wed, 23 Dec 2026 05:09:30 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eff9fd21dasm13422876f8f.47.2026.12.23.05.09.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 23 Dec 2026 05:09:29 -0800 (PST)
Message-ID: <ea395dcb-a600-42a1-8dc3-ff8e57bfe0b1@redhat.com>
Date: Wed, 23 Dec 2026 14:09:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 20/21] target/arm/qmp: implement
 query-cpu-props-info for KVM
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-21-khushit.shah@nutanix.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-21-khushit.shah@nutanix.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: LMMYtKD3TJDisX5s9T_-vmYiw5ZkG1meGJ6gLGqmSt0_1798031370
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Implement query-cpu-props-info for ARM64/KVM by creating a temporaray
temporary

> "host" CPU object, applying current machine defaults and finalizing
> CPU features.
Why does it apply only on host. Shouldn't it also apply to named models?> 
> For numeric SYSREG_ properties, report the host-supported value ranges
> computed by kvm_arm_field_get_supported_values(). For boolean
> properties, report what the values are supported with the current host
what values?

> CPU snapshot.
> 
> NOTE: This only give per-field/property supported values and does not
> imply that all combinations of the supported values are supported. For
> example, .SVE may say 0 and 1 as supported, while ZFR0 fields also says
> 0 and 1 as supported. Now, combination of SVE=0 while some ZFR0 field
> != 0 is obviously not supported.
> 
> The final check if the full requested state is supported or not should
> be done with cpu-model-expansion or the management layer should be smart
> enough to infer these dependencies.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ------------
> Changes from v4 -> v5:
> - Now use arm_cpu_apply_machine_defaults() and
>   kvm_arm_create_init_scratch_vcpu().
> - Fix aarch64 and kvm-* cpu props handling.
> ---
>  target/arm/arm-qmp-cmds.c | 113 ++++++++++++++++++++++++++++++++++++++
>  1 file changed, 113 insertions(+)
> 
> diff --git a/target/arm/arm-qmp-cmds.c b/target/arm/arm-qmp-cmds.c
> index 9b24bde450..084c3f50e2 100644
> --- a/target/arm/arm-qmp-cmds.c
> +++ b/target/arm/arm-qmp-cmds.c
> @@ -117,6 +117,119 @@ static void arm_cpu_apply_machine_defaults(Object *obj)
>      }
>  }
>  
> +
> +CpuPropertyInfoList *qmp_query_cpu_props_info(Error **errp)
> +{
> +    CpuPropertyInfoList *head = NULL;
> +    ObjectPropertyIterator iter;
> +    ObjectProperty *prop;
> +    Error *err = NULL;
> +    ObjectClass *oc;
> +    Object *obj;
> +    int fdarray[3];
> +    int fd = -1;
> +
> +    if (!kvm_enabled()) {
> +        error_setg(errp, "query-cpu-props-info requires KVM");
> +        return NULL;
> +    }
> +
> +    oc = cpu_class_by_name(TYPE_ARM_CPU, "host");
> +    if (!oc) {
> +        error_setg(errp, "The 'host' CPU type is not available");
> +        return NULL;
> +    }
> +
> +    /* Spin up a scratch "host" vCPU object and walk its QOM properties. */
> +    obj = object_new_with_class(oc);
> +
> +    arm_cpu_apply_machine_defaults(obj);
> +
> +    arm_cpu_finalize_features(ARM_CPU(obj), &err);
> +    if (err) {
> +        error_propagate(errp, err);
> +        object_unref(obj);
> +        return NULL;
> +    }
> +
> +    fd = kvm_arm_create_init_scratch_vcpu(ARM_CPU(obj), fdarray, errp);
> +    if (fd < 0) {
> +        goto bail_out;
> +    }
> +
> +    object_property_iter_init(&iter, obj);
> +    while ((prop = object_property_iter_next(&iter))) {
> +        CpuPropertyInfo *info;
> +
> +        if (g_str_has_prefix(prop->name, "SYSREG_")) {
> +            const ARM64SysRegField *field = prop->opaque;
> +            CpuPropertyValueRangeList *ranges = NULL;
> +            size_t k;
> +            uint64_t host_val = extract64(ARM_CPU(obj)->isar.idregs[field->index],
> +                                          field->shift, field->length);
> +            g_autoptr(GArray) vs = kvm_arm_field_get_supported_values(field,
> +                                    host_val);
> +
> +            info = g_new0(CpuPropertyInfo, 1);
> +            info->name = g_strdup(prop->name);
> +            info->type = CPU_PROPERTY_TYPE_NUMBER;
> +
> +            for (k = 0; k < vs->len; k++) {
> +                ArmFieldRange *src = &g_array_index(vs, ArmFieldRange, k);
> +                CpuPropertyValueRange *r = g_new0(CpuPropertyValueRange, 1);
> +
> +                r->min = src->min;
> +                r->max = src->max;
> +                QAPI_LIST_PREPEND(ranges, r);
> +            }
> +            info->u.number.supported_values = ranges;
> +        } else if (g_strv_contains(cpu_model_advertised_features, prop->name)) {
> +            bool cur = object_property_get_bool(obj, prop->name, &error_abort);
> +            boolList *values = NULL;
> +            bool support_false;
> +            bool support_true;
> +
> +            info = g_new0(CpuPropertyInfo, 1);
> +            info->name = g_strdup(prop->name);
> +            info->type = CPU_PROPERTY_TYPE_BOOLEAN;
> +
> +            if (g_str_equal(prop->name, "aarch64")) {
> +                support_true = true;
> +                support_false = kvm_arm_aarch32_supported();
> +            } else if (g_str_equal(prop->name, "kvm-steal-time")) {
> +                support_false = true;
> +                support_true = ARM_CPU(obj)->kvm_steal_time != ON_OFF_AUTO_OFF;
> +            } else if (g_str_has_prefix(prop->name, "kvm-no-adjvtime")) {
> +                support_false = true;
> +                support_true = true;
> +            } else {
> +                /* Other legacy props, "off" is always supported */
> +                support_false = true;
> +                support_true = cur;
> +            }
> +
> +            if (support_false) {
> +                QAPI_LIST_PREPEND(values, false);
> +            }
> +            if (support_true) {
> +                QAPI_LIST_PREPEND(values, true);
> +            }
> +            info->u.boolean.supported_values = values;
> +        } else {
> +            continue;
> +        }
> +
> +        QAPI_LIST_PREPEND(head, info);
> +    }
> +bail_out:
> +    if (fd >= 0) {
> +        kvm_arm_destroy_scratch_host_vcpu(fdarray);
> +        CPU(obj)->kvm_fd = -1;
> +    }
> +    object_unref(obj);
> +    return head;
> +}
> +
>  CpuModelExpansionInfo *
>  qmp_query_arm_cpu_model_expansion(CpuModelExpansionType type,
>                                    CpuModelInfo *model,

Thanks

Eric

