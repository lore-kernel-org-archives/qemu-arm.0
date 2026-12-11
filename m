Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A6C1606A681
	for <qemu-arm@archiver.kernel.org>; Fri, 11 Dec 2026 09:00:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GxLiakri
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbwU3-00031l-Md; Fri, 11 Dec 2026 04:00:09 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbwTw-0002z5-HQ
 for qemu-arm@nongnu.org; Fri, 11 Dec 2026 04:00:03 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xbwTu-0007Cw-Rq
 for qemu-arm@nongnu.org; Fri, 11 Dec 2026 04:00:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796979597;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bHyPsTKHvEm5J88pxX4ReeWF0LJjAjP0gINqjsJwBCw=;
 b=GxLiakriFKPPHhQu3rxJm8KuU7W6D6+iJ23e1UmrTXOuzLpawi4QUSFLgj4f0gin/usGhP
 D3qV0OqdrfkdKb7SNxILfcBo90BKgI9PRyf1YvZYz7BrX9ts9fU/0Wp4d7zjXuhGQavLOn
 u1J/6SpErTzzTxaFOg2eaKLqyDSdRJE=
X-MC-Rep: binary re single
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-140-L_IOHFiiMTSAWdRxnhQA1A-1; Fri, 11 Dec 2026 08:59:55 +0000
X-MC-Unique: L_IOHFiiMTSAWdRxnhQA1A-1
X-Mimecast-MFC-AGG-ID: L_IOHFiiMTSAWdRxnhQA1A_1796979594
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4a009f82bedso5480095e9.0
 for <qemu-arm@nongnu.org>; Fri, 11 Dec 2026 00:59:55 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796979594; x=1797584394;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=bHyPsTKHvEm5J88pxX4ReeWF0LJjAjP0gINqjsJwBCw=;
 b=wO6aW8SerWE5LuxtLFdQ+N1oWPhv6IcnSzLYOQLcxgrf3xWY9fylqJHV62Qy9svGKg
 D52WX7Dcy6zISSTVCrInoB22k1IJWlfmp3vOiWp0hBsRXai2LjMInVO8MEsIEQlJ9IaB
 aNquvmU7fbzYvzRSISCf6d0wtLEVfPy3iUkdYq8edB/Nsa68B8KcGkZpN254D0obG74z
 M2+f9vom4lMXOeA5hq0hQqmVvWpiFcmH0YzMn7EdpchXE6uwt1gEkvk9Fqge9U2hrksa
 6ivbpgWX2SBgR82TtlkhP3mu/FBi3OibN+Q68ijG8rbxU6NcjpWc0GmGqZimw9uN0iqX
 aELw==
X-Forwarded-Encrypted: i=1;
 AL+hErGn5LuA21Wb7zPyX2tD7t/5vLo/L4qh5i99OPKakZl3uii1q9brCHR3urGHXLmlzWDqYADB3rWM9Q==@nongnu.org
X-Gm-Message-State: APuU4Z9+9f1PtwH66KPke5wRRPmdTrXbreQIr52+bWiS8tHQ0oyzYTbr
 HQfGGba7erpIwMWfu15R/nN53+qkZMHDJvLsGEDYch1BqyYx6usNGhvyYVz9YUBa7i8GJsWBrni
 Dhyu/uJN4N7FeE6/L/QI+nrntIWg+RvpHIVlAZZdmQ5b429makVnG+g==
X-Gm-Gg: AZFdTZekWt2p1FBQs0ybwpYtdSXnICNpQudho5r9rjE0YMENNHHZIFblfZMYgJwpmCm
 2xrdjJkEPuDD9OsrSGHVLBlCOBLjb2MEdovJuOYN0vi0Hh+X8wuRE7oPd9uR0Poj6VuY8XAEFmv
 l8w5PopKeEilvi7q+hmbu+AfD1dpagp0z+yyySbxO7J7ZbOOjC3v4ei07X+vg+FmNXybDq03cFb
 5ZuEVlUFQWLXuPJ2S5FhJ6u0jUH7P7l8YVpvBioIDsOGDzYWqwpjPEXogiclxxSfVFxFlXztDvw
 KnYGidCOAySGQpS66FKgz6zjAMZ57WrxcBe3qfp22kkf5fJ7WAitHzbWodDJci6Th6eCZf0kJhG
 AwTNJMI8t6vXvc5qF4Af5WbgAkDA5otEWuS5853+RI1JbeLDZ7H4h7Vr2UyDmVcJp4YiAAMRdsF
 91FR5zduJDNqpmP1P3
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id
 5b1f17b1804b1-4bc27a3f11emr33962105e9.28.1796979594412; 
 Fri, 11 Dec 2026 00:59:54 -0800 (PST)
X-Received: by 2002:a05:600c:3b1f:b0:4a7:8fe8:130c with SMTP id
 5b1f17b1804b1-4bc27a3f11emr33961735e9.28.1796979594030; 
 Fri, 11 Dec 2026 00:59:54 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e33f6ee123sm4082641f8f.4.2026.12.11.00.59.51
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 00:59:52 -0800 (PST)
Message-ID: <c20e17e4-1848-45c7-91a2-bf31a12ec1ab@redhat.com>
Date: Fri, 11 Dec 2026 09:59:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 02/21] target/arm/kvm: enable writable
 implementation ID registers
To: Khushit Shah <khushit.shah@nutanix.com>, qemu-devel@nongnu.org,
 qemu-arm@nongnu.org, peter.maydell@linaro.org, eric.auger@redhat.com
Cc: eric.auger.pro@gmail.com, richard.henderson@linaro.org,
 pbonzini@redhat.com, philmd@oss.qualcomm.com, armbru@redhat.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-3-khushit.shah@nutanix.com>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <20261208153936.1773531-3-khushit.shah@nutanix.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: XDWbsaMIBOUJmr-8I3pUGnrfUfzBbDPAkw4LFjSeW6Y_1796979594
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.133.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Khushit,

On 12/8/26 4:39 PM, Khushit Shah wrote:
> Enable KVM_CAP_ARM_WRITABLE_IMP_ID_REGS if the host kernel supports it.
explain again what it does, ie.
lets userspace override the PE implementation ID register: MID8RlE1, REVIDR_EL1, AIDR_EL1.
> This allows QEMU to write implementation-defined ID registers (MIDR,
> REVIDR) so that named CPU models can present the intended values to the
> guest instead of the host value.
> 
> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> 
> -------
> Guest errata management will require Shameer's RFC as a prerequisite:
> https://lore.kernel.org/qemu-devel/B789DAF5-F8F9-444C-B0FF-4CA0081AFDED@nutanix.com/
point to Shameer's RFC V2:
https://lore.kernel.org/all/20260911152754.706518-1-skolothumtho@nvidia.com/
> ---
>  target/arm/kvm.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/target/arm/kvm.c b/target/arm/kvm.c
> index a06f873956..bcabf31bb3 100644
> --- a/target/arm/kvm.c
> +++ b/target/arm/kvm.c
> @@ -783,6 +783,13 @@ int kvm_arch_init(MachineState *ms, KVMState *s)
>          }
>      }
>  
> +    if (kvm_check_extension(s, KVM_CAP_ARM_WRITABLE_IMP_ID_REGS)) {
do we want to expose the REVIDR and AIDR props if the capability is not advertised by the host?

Eric> +        if (kvm_vm_enable_cap(s, KVM_CAP_ARM_WRITABLE_IMP_ID_REGS, 0)) {
> +            error_report("Failed to enable "
> +                         "KVM_CAP_ARM_WRITABLE_IMP_ID_REGS cap");
> +        }
> +    }
> +
>      if (s->kvm_eager_split_size) {
>          uint32_t sizes;
>  


