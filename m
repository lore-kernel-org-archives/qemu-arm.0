Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC091606A31D
	for <qemu-arm@archiver.kernel.org>; Wed, 16 Dec 2026 16:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NaI0QD/E
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xdruG-0001fD-2y; Wed, 16 Dec 2026 11:31:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdrtv-0001Tp-Ga
 for qemu-arm@nongnu.org; Wed, 16 Dec 2026 11:30:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xdrtk-0001U6-Ew
 for qemu-arm@nongnu.org; Wed, 16 Dec 2026 11:30:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797438634;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=HoroC0Pac7THSzr4WYP8dLHek4/y8u1eIchPsTgCaoc=;
 b=NaI0QD/E0oafa5SBKtZwCieSJYTmr/epjkN+4l9wuhDMV7C5bpcXsrohOxkKPW6AYArK+9
 AD8OLxwHybLW8pIhp0iiLQsd706UO8RLhkAJxHZaOgobI9nMnbXuj17YLMjRcxHNghz74w
 l/BH9VJEPKbc40iohl9Hb2vzwdyBuPo=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-128-3JYX4dy9MBqq5CEDzahqlA-1; Wed, 16 Dec 2026 16:30:32 +0000
X-MC-Unique: 3JYX4dy9MBqq5CEDzahqlA-1
X-Mimecast-MFC-AGG-ID: 3JYX4dy9MBqq5CEDzahqlA_1797438631
Received: by mail-wr1-f70.google.com with SMTP id
 ffacd0b85a97d-4a68703d177so1345259f8f.2
 for <qemu-arm@nongnu.org>; Wed, 16 Dec 2026 08:30:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797438631; x=1798043431;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HoroC0Pac7THSzr4WYP8dLHek4/y8u1eIchPsTgCaoc=;
 b=rS2Zh+c2UlBk2monOjY52DSUc1Nm8Jr5fypEWpgQ1SnsE8/wZfHrW3Wf6bP+Qonuez
 jKy6vJvbcAvUKe4fGoccw8FK/QhbbhOqIN0+qF2AbTD1h6Y3GN/1sSQDpzEzQpZJGtrK
 44TrlIyWL3ecKbMkPqjkEtP3nfvREDTRnN2muQZSjqWUCExRR94JgcmNlZqasonUHOhH
 +Z+5bzeqPgc87tsMWc+jhmalJe669t5ZUzTxSlUq45wL5+nm6jO7muGnaaOQZX6BMwVJ
 BxhSq6zLi27Cu8r4PGgqLzLFB6ZFgmFpsXd6v7w/RsMLGrVhHrS+b8Hd4jUDILXhx8YJ
 vjuw==
X-Forwarded-Encrypted: i=1;
 AL+hErHsojlE5iLomq+6yvsO6xJLRJHuvIdnhDVrIW5x5e43btCDvTr4XcXgcrSxuFoIfm50xrWBV5ysmg==@nongnu.org
X-Gm-Message-State: AB4q+uHcgjozzSs04LmzVUhAlkktB1kIods5Ddjp6Md60pRsvFe7/gMA
 +ChjkWIHakfEbaBaXcTuPDoBcgnRjaHFaHiljFQmOU6LNXfVbdl4BlyeGU+GmjOGPy5+XvtuQMB
 9OMFyEcm5CLhvmy8Z4wvFmbw1WXG9E+uV4CTibTcHdDrHAR/NexZ04g==
X-Gm-Gg: AZFdTZc9zdNZ578kXaPPcegQ6vxzQyRAah0MIooFHkektzHCspGlCN+yFkhuWQtOduA
 vjvyZfKrGV5wfmD7TbuQQ04MH9ixSIu4EEG5m6we0fmBCkBWmyy7kQIHxFsf1qmlTDTGuKzavac
 917pqfu+Y4/FQgYFKITUEnVd5/73BfJBNc+l8R2sqEubp2YXDSzx9BGJJ6lJGh/a+hdwDrC91TK
 5r3j4EBs0PpmL1tK22pKxUIPfgEY0pJZdnKFnOEx1bczAumgNMGbMEEOrVC/4QpYl2sHmnbq9GF
 pTihSYLSKUnE4gnnxiPcDdIZorZ/M99JMGjLmudMIgufcwFsb7kjwP2746Hd2wYunVoAMLq5s9A
 XzFebpE3D5UXxG+DtkhKS4G/v8JbLL16GWwOds7A4VWWUxnzGMWmgZ4kuum+E81Xksz3VxWmnOp
 tNH53M9wQyHZ0wihxLgKduz6XCv18=
X-Received: by 2002:a05:6000:178d:b0:4e9:1c8b:bcd7 with SMTP id
 ffacd0b85a97d-4ea55e1602dmr6650265f8f.0.1797438630876; 
 Wed, 16 Dec 2026 08:30:30 -0800 (PST)
X-Received: by 2002:a05:6000:178d:b0:4e9:1c8b:bcd7 with SMTP id
 ffacd0b85a97d-4ea55e1602dmr6650106f8f.0.1797438629702; 
 Wed, 16 Dec 2026 08:30:29 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c327ac1sm7089890f8f.36.2026.12.16.08.30.28
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 08:30:29 -0800 (PST)
Message-ID: <90f76815-2a63-471e-9844-9e26d797b065@redhat.com>
Date: Wed, 16 Dec 2026 17:30:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 04/21] target/arm: expose all ID register fields as
 properties
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-5-khushit.shah@nutanix.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-5-khushit.shah@nutanix.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 1pg1lVP6wYn87KzFC7q0ugUpDEP3GcjEHDK7I9BntOc_1797438631
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -40
X-Spam_score: -4.1
X-Spam_bar: ----
X-Spam_report: (-4.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.289,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,
On 12/8/26 4:39 PM, Khushit Shah wrote:
> Upcoming named CPU model infra will require exposing all the field
> properties.
> 
> Furthermore, this exposes the host values of all the ID register fields
> to the management stack, which can use them to infer migration
> compatibility constraints between different hosts.
> 
> All non-writable fields properties values cannot currently change from
> the host values as otherwise the KVM writeback will fail.
> 
> Handling of fields which help in constructing vCPU init flags follows
> this commit.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> ---
>  target/arm/cpu64.c | 25 ++-----------------------
>  1 file changed, 2 insertions(+), 23 deletions(-)
> 
> diff --git a/target/arm/cpu64.c b/target/arm/cpu64.c
> index ba616fe654..245a313e18 100644
> --- a/target/arm/cpu64.c
> +++ b/target/arm/cpu64.c
> @@ -1052,10 +1052,6 @@ static void get_sysreg_prop(Object *obj, Visitor *v,
>   *
>   * @obj: CPU object
>   * @reg: Description of the sysreg
> - *
> - * Always check the consistency between writable_mask and register
> - * fields description: if a field is writable make sure all its bits
> - * are writable. Also make sure only named fields are writable.
>   */
>  static int
>  aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
> @@ -1080,18 +1076,6 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
>              continue;
>          }
>  
> -        if (field_writable_mask &&
> -            field_writable_mask != MAKE_64BIT_MASK(0, length)) {
> -            /* only a part of the field is writable, this should never happen */
> -            error_report("field %s is not fully writable! (0x%"PRIx64")",
> -                         field->name, field_writable_mask);
> -        }
> -        map = map & ~field_mask;
> -
> -        if (!field_writable_mask) {
> -            continue;
> -        }
> -
>          if (field->index == REVIDR_EL1_IDX || field->index == AIDR_EL1_IDX) {
>              g_assert(field->length == 64);
>              prop_name = g_strdup_printf("SYSREG_%s", reg->name);
> @@ -1105,10 +1089,7 @@ aarch64_add_one_idreg_properties(Object *obj, ARM64SysReg *reg)
>          g_free(prop_name);
>          nb_sysreg_props++;
>      }
> -    if (map) {
> -        error_report("%s has writable bits which do not match "
> -                     "any named field! (0x%" PRIx64")", reg->name, map);
> -    }
> +
>      trace_nb_sysreg_props(reg->name, nb_sysreg_props);
>      return 0;
>  }
> @@ -1126,9 +1107,7 @@ static void aarch64_add_idreg_properties(Object *obj)
>      for (int i = 0; i < NUM_ID_IDX; i++) {
>          ARM64SysReg *sysregdesc = &arm64_id_regs[i];
>  
> -        if (sysregdesc->writable_mask) {
> -            aarch64_add_one_idreg_properties(obj, sysregdesc);
> -        }
> +        aarch64_add_one_idreg_properties(obj, sysregdesc);
I already commented on that.  Nothing prevents you from having named vcpu models exposing all id reg fields while host model only exposes writable ones (advertised by the writable bitmasl). If my understanding is correct here you also modify the behavior of host model which is unexpected in this series. Please comment on the prereq series to raise the discussion there. It does not belong to this series.

Thanks

Eric>      }
>  }
>  #endif


