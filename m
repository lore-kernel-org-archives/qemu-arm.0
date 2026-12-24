Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95FAE606A31A
	for <qemu-arm@archiver.kernel.org>; Thu, 24 Dec 2026 12:10:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Q90RT3Nl
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xghe4-0001up-LM; Thu, 24 Dec 2026 07:10:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xghdg-0001t2-Vy
 for qemu-arm@nongnu.org; Thu, 24 Dec 2026 07:09:45 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <eauger@redhat.com>) id 1xghdc-0008Bg-I3
 for qemu-arm@nongnu.org; Thu, 24 Dec 2026 07:09:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1798114178;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=/YARthLIpZ94dZ57Pbpn715KL5Lr1eq97T5BXuAcw3U=;
 b=Q90RT3NlDFcGoVkkg8yFrlFCmR1OH3qnCFF6CSJsWnbxrByUZ2zJeYJxwLdWlqi9lINkxV
 s+Y4Yll3M1RZT4upCHOH+rw0KWGFZj0JBHMn4H6FW7gy/7TPeOxZntGoECFS+62sWodPPe
 6/N/aiJSAVq1Yd85eCzXlk9u8egKIRg=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-213-uUyfggTLMxuUrACbUYnGVg-1; Thu, 24 Dec 2026 12:09:36 +0000
X-MC-Unique: uUyfggTLMxuUrACbUYnGVg-1
X-Mimecast-MFC-AGG-ID: uUyfggTLMxuUrACbUYnGVg_1798114175
Received: by mail-wm1-f69.google.com with SMTP id
 5b1f17b1804b1-4bdb38a4f5eso23606765e9.1
 for <qemu-arm@nongnu.org>; Thu, 24 Dec 2026 04:09:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798114175; x=1798718975;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/YARthLIpZ94dZ57Pbpn715KL5Lr1eq97T5BXuAcw3U=;
 b=f+ZcSDq8D+R36oiRopJvdC/BA1izU7LnaQnRHMxEXKAjAVLQZCLs+1/l3e5ZDF8pVm
 oC/lOqdohAfR67Q/iWXEZI7scRxKViSjbWy7Mt0r0o6X5SniDT+mVEoQdFy9I82vYxfT
 0DbCJ5AwPBZ+IfC1qdxQY+4ztRoTvX2oWxBYZ1Xl38tWqXWGHEHxE5eaglhyTHD2fFlY
 b703CiBWDVO8kjy792P7hkMfUks7wzRXlRD6yNngmGVgvaS3TFhn6JvLBKK5rmulCN4B
 wdOF464dmAr8tVr/f1MSoEOw3aGT7WAAkgbQDLmP0ru3fJ2+zClduv1u+Ub+9lPfDUJT
 Oz9A==
X-Forwarded-Encrypted: i=1;
 AL+hErHVP12jlMUWSi8RLzUgDc0KVE8fpjgP2AxmHthI2oOMGPB8FMRldXW1i9UMoJc3N+MxWxKoBNXdgg==@nongnu.org
X-Gm-Message-State: AB4q+uFIIEkkmpmDzk/U0B0r7VD0pieDajWmrwD5+ZtHU2144vAKNbFo
 UGs6JHN4rDLr4LTMmW90CFiaeuKWD3GEF7A/OmSP3JxzyynY6gqDNF1FicQgqktP1Qhj1VwrWFK
 KpYhmsL+dzEt4JwHe5gj45wO4mr3Gw72xbgv9nvr2R3j+FI/4FQ4k6w==
X-Gm-Gg: AZFdTZf9QCYX57GNFW2LStREbwVFQmQonSQz6JpLiWfkeOw5HpCsgtN2M/t2ceJDryj
 zHI6dNrhrOTf6UvcRoB7tMiiTbyyfAcIertBmu4Nrqpqb4P8nt6vVTh/jApoo5QlppMD+bIJjb7
 k7N6Pf4wFUPazPBVw4nBoUT4Ty0TiGyRZZvivZ50KbbCN7Sl+yQbgKCkibiLoKf/rIAj5zzi/BV
 rq+b/02xyHCwy3vvyYDAM8k9SW9VsfUNP3e5Hb1CnBKIJlBPN0Y6bC9VtHn1O004Iv/XobZ6DhB
 r6x9E7mNo7M17AIrOHvHBMBr2+tD1ygAWyHoS4osju+qHXhZpO4UNeVKNDNyDS5Ouy/sZ5gHqN7
 4Vs94KrM+n/INXUq0kWraCYEKNzrIeCK7MvvJAAxv/lYrVz5/ewduNRki0rZXs4eYC5X2u/CWcS
 XBM+LS2MWMZUB+O56xiFxwKu8YPw==
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id
 5b1f17b1804b1-4bdcf8c0371mr128936865e9.12.1798114175119; 
 Thu, 24 Dec 2026 04:09:35 -0800 (PST)
X-Received: by 2002:a05:600c:c096:b0:4bd:a39f:2316 with SMTP id
 5b1f17b1804b1-4bdcf8c0371mr128936415e9.12.1798114174675; 
 Thu, 24 Dec 2026 04:09:34 -0800 (PST)
Received: from ?IPV6:2a01:e0a:f0e:9070:af16:8320:54ea:4bc9?
 ([2a01:e0a:f0e:9070:af16:8320:54ea:4bc9])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4efa786d8b7sm33630605f8f.12.2026.12.24.04.09.33
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Thu, 24 Dec 2026 04:09:34 -0800 (PST)
Message-ID: <57d275a1-a62e-4c15-8ccd-be22bda4e7a7@redhat.com>
Date: Thu, 24 Dec 2026 13:09:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH v5 19/21] qmp: add query-cpu-props-info command
To: Markus Armbruster <armbru@redhat.com>,
 Khushit Shah <khushit.shah@nutanix.com>
Cc: qemu-devel@nongnu.org, qemu-arm@nongnu.org, peter.maydell@linaro.org,
 eric.auger@redhat.com, eric.auger.pro@gmail.com,
 richard.henderson@linaro.org, pbonzini@redhat.com, philmd@oss.qualcomm.com,
 eblake@redhat.com, zhao1.liu@intel.com, cohuck@redhat.com,
 skolothumtho@nvidia.com, mbawa@redhat.com, shaju.abraham@nutanix.com,
 jsnow@redhat.com, crosa@redhat.com, kvm@vger.kernel.org
References: <20261208153936.1773531-1-khushit.shah@nutanix.com>
 <20261208153936.1773531-20-khushit.shah@nutanix.com>
 <87o6atfgkj.fsf@pond.sub.org>
From: Eric Auger <eauger@redhat.com>
In-Reply-To: <87o6atfgkj.fsf@pond.sub.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 3p_CLXW8itJLYpw1PJ0kFqNaWWKioEIlQu318bRPacg_1798114175
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=170.10.129.124; envelope-from=eauger@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-1.435,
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
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/26 1:47 PM, Markus Armbruster wrote:
> Khushit Shah <khushit.shah@nutanix.com> writes:
> 
>> Introduce the 'query-cpu-props-info' QMP command. For each CPU model
>> property, it reports the type (boolean or number) and the set of values
>> supported under the active accelerator, host and machine state.
> 
> This is an introspection interface.  I'd like to understand how it
> relates to existing introspection interfaces like QAPI/QMP and QOM
> introspection.  Statement, not a question for you.  Questions are
> further down :)
> 
>> This helps the management stack to discover which values are supported
>> for a given CPU property. This is especially important for non-boolean
>> properties, where knowing that the host has value 'x' does not
>> inherently reveal the full range of valid values supported on the host.
>> For example, an Arm host with CTR_EL0.L1Ip=3 (PIPT) also allows 2
>> (VIPT) but a host with CTR_EL0.L1Ip=2 does not allow CTR_EL0.L1Ip=3
>> for a guest. Note that the returned values are per-property only, not
>> every valid combinations of the property values are supported. For
>> example, on x86, vmx=off and VMX sub-features like vmx-mbec=on is not a
>> valid combination, and on Arm, something like SVE=off and some SVE
>> related ZFR0 fields being non-zero is not valid.
> 
> To make sense of this, I had to refer back to the cover letter, which
> has example output for the new command:
> 
>         {
>             "name": "SYSREG_ID_AA64ISAR0_EL1_AES",
>             "supported-values": [
>                 { "min": 2, "max": 2 },
>                 { "min": 1, "max": 1 },
>                 { "min": 0, "max": 0 }
>             ],
>             "type": "number"
>         },
>         {
>             "name": "sve",
>             "supported-values": [ true, false ],
>             "type": "boolean"
>         }
> 
> Please consider repeating the example in the commit message or even the
> QAPI schema.
> 
> The example doesn't show the exact command invocation.  Peeking ahead, I
> see the command doesn't take arguments.  The commit message says it
> reports "for each CPU model property".  The QAPI schema doc comment is a
> bit more verbose:
> 
>     # Return information about the CPU model properties.  For each
>     # property it reports the values supported under the active
>     # accelerator, host and machine state.
>     #
>     # The supported values are relative to current CPU and machine state,
>     # changing CPU options or machine options will affect the supported
>     # values.
> 
> What is the "current CPU"?  QMP has no concept of a current CPU.  What
> if the machine has more than one?  What if it has different ones?  How
> would I get information on all of them?
> 
>> For numerical properties, the supported values are expressed as a list
>> of inclusive {min, max} ranges. For boolean properties, they are
>> represented as a list of true/false values.
> 
> Further up, you justified the command: "This helps the management stack
> to discover which values are supported for a given CPU property", and
> also clarified that supported means "supported under the active
> accelerator, host and machine state."
> 
> But then you wrote that "the returned values are per-property only, not
> every valid combinations of the property values are supported".  So, you
> can't actually discover which values *are* supported in the current
> state, but only which values *may be*.  Now, this may still satisfy the
> needs of management applications.  To be reasonably confident it does,
> we need to understand them.  Can you give me *concrete* use cases?
> 
> Once I understand the problem this command solves, I will review its
> QAPI schema.

I do agree with Markus on the fact we need an example of invocation. Logically this only applies to arm host model and named vcpu models.

I think you should also clearly output the info about whether a property is writable.

The command gives theoretical values a property can take given the host you are running on, without checking other properties which may forbid some of those values. So anyway this is an incomplete check. But still useful. The only reliable check is the cpu expansion where all the props are tried against the scratch vcpu, validated against qemu code and KVM code.

Thanks

Eric
> 
>> The command and its return types (CpuPropertyType, CpuPropertyInfo and
>> friends) are defined in qapi/machine.json rather than an Arm-specific
>> schema, since the concept applies to other targets (e.g. x86, RISC-V)
>> too. Targets that do not implement it return an error.
>> (The following commit implements the command for Arm KVM.)
>>
>> Signed-off-by: Khushit Shah <khushit.shah@nutanix.com>
> 


