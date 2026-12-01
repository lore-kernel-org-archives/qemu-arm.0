Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6934606A31A
	for <qemu-arm@archiver.kernel.org>; Tue,  1 Dec 2026 21:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N1SzKpr2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSCnWd4R
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xYVZP-0002HJ-NU; Tue, 01 Dec 2026 16:39:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYVZ7-0001qG-Te
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 16:39:15 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYVZ2-000701-Lj
 for qemu-arm@nongnu.org; Tue, 01 Dec 2026 16:39:07 -0500
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1Ks16u1066375
 for <qemu-arm@nongnu.org>; Tue, 1 Dec 2026 21:39:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 qVyjEk39pAbFWtr1XWcCrvER5fuX5nkohtp7YBeYCNk=; b=N1SzKpr2IdJkb4Xm
 /3ThejOrQb4j1dubugHQxmYFiKv/z9XjZWNrfSY9S7/mODR9QA8mxNXhmzeJepY3
 R5rcLDJsen/0iZ4JOshrUqdk0lLrGy0cBUHGa2A8KJN7dyYQgq3e9WdPB8r2txLE
 g+kmAuz2fMWIBoBykFH92MpCICJKbhoPBcRhhVmImuY+QMQPzvhUGn4pH9RZNbPM
 gFzSpyeiZMvNO5NpzATw0gf1OxzUTs+FPLQE34KBnfGRLvaNIttkuhceueR1lJeX
 X+0xgyIzvyoWChTakSycUVCTZUMSMXra++4SE5vgDqZ91bGPHHdJg7EDygX9/KG5
 Jwd7kQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9g4gu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 21:39:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-947a607ec40so1272384385a.3
 for <qemu-arm@nongnu.org>; Tue, 01 Dec 2026 13:39:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796161139; x=1796765939; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qVyjEk39pAbFWtr1XWcCrvER5fuX5nkohtp7YBeYCNk=;
 b=FSCnWd4RDMs6mBf2SKQZAqxSyCQq/ZVI2UY8gVFZp5S9n9n2i3HpN8R4NpjHJoTDxZ
 sL/Q/Ed9q/trYARV2SHbLdBm0r54IcmeOLlFkWr87ybrgkgogGARA0GPL5D1UYAu0Lrs
 B/xXgokOBTA6BtP5jYjeKdP1xFl5XgQRu+qBnu4oMPK8ybjEH1+iUMPqKtT2Q98MCqHs
 bOCtS3vdW6qQVmfuaWEaTgx+oBOsBqVVbHaV5fUdZoi73laKbx3AWUICSDQEkktdTdD6
 mQ4az25ryBXq5xZeZ34FhlBiuuDt59OcwQ5raHd8SeqcW9bXCsLA9FF7sfx4R+vS98XE
 rlmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796161139; x=1796765939;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qVyjEk39pAbFWtr1XWcCrvER5fuX5nkohtp7YBeYCNk=;
 b=ORmSr6qLzm3Lap7JxS7uNiEXLiEa2zlYw0ARlInsNjCfUqigdW8/qr12DyN1OXQYkC
 +hoyphuSMbH3VgciVgD0kasG0mZo5IqhdSXhov4n3vP8Dq4owk/oIqroJBDkrkeiauxp
 oqiSEzl18jzY56DbxPE5MZfC/9/X7TkVpYp0HCCwEVhOl6iBGvuKCTpLHBxZczbDVcWS
 ah4KymjbT2CpsKfZMN20ATdguT9dzs11yggfO1VOL7JUuR7fcTI3IJj8kTD8Kw9xLqD3
 BDvlQcPUaBb0xqsisk16Mg9UX5tlVOGSyJTJbmC6iLhgP33kMy64khLoM1Q27lp8YArr
 p6uw==
X-Forwarded-Encrypted: i=1;
 AL+hErGAaV3Y3p+DkDXMX1Mik65nnJ2iEepGmGS7KZ7Cnw87qwbunNShPy6W/Ot+gGbqugnUO34AQXvh5w==@nongnu.org
X-Gm-Message-State: APuU4Z9Ab8EUtZ4BQybjDvHkkJC/1uG5RYPcm0jvLpO2XmuC4cLPEU+1
 9anQh9ogjSgglNb5KVs2i8+DOddasNbGNGac0SMNkx8BBvRhWyKQmimcUoKpgQoWk/2k6k0Iy78
 wDT6okm43FbTW2AdSoHcyWgJL1RZGsc1n3juwN56S9EYFstbOJdx8Zvw=
X-Gm-Gg: AZFdTZe8MH5D+W/vUoL3PcKkMtymxZ1JCG80I+/YmxWU39Um7SbPZmKj6fTKrARyw5M
 /ZQiTLzxv4X99Di8+OUXO16lQqXiKuj3Hi19RI704b/T3tueQgmYjmjHJNrRx9kV9oXDLhL8tDW
 kkjwJmP/DfiIi0RfBT1KXvCNyWWBoUbYa8RpN4Ls0K93eQFbgbvasX+llt3WeZA+cvvSZeY3ASM
 gKWMedcMTO3fdsk+q34L+4AOKaIjFdYSZzZS8O9+NkC3/ARQZqsdsQhcZr13fTKunwNGB1QL/VC
 5Jqq+8XNB3JrJ3z6ddFrW2T0FwSnwor61Sal2+d0GIesASlicKzRc/QLGEbH+dgfH6tOs3xS9uN
 1VGoidlQJFJ8Ngxfz7tsuM1otuqUhJTPo+I9xZ1FabKpVci2JC7QtFSzRq7NJt/JHBfst5pbB+r
 0C6fkSSplfkaqoL0n9BR0tysxqyT1AhN89x4I=
X-Received: by 2002:a05:620a:6487:b0:949:3066:5563 with SMTP id
 af79cd13be357-949bac7846dmr6361534585a.74.1796161139226; 
 Tue, 01 Dec 2026 13:38:59 -0800 (PST)
X-Received: by 2002:a05:620a:6487:b0:949:3066:5563 with SMTP id
 af79cd13be357-949bac7846dmr6361530785a.74.1796161138725; 
 Tue, 01 Dec 2026 13:38:58 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6bb989eesm72641168f8f.50.2026.12.01.13.38.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 13:38:57 -0800 (PST)
Message-ID: <0efa1ad2-3746-4abb-8a64-31227a54ff78@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 22:38:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 01/11] hw/usb/hcd-dwc3: Convert to Resettable interface
Content-Language: en-US
To: Peter Maydell <peter.maydell@linaro.org>,
 =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: Jean-Christophe Dubois <jcd@tribudubois.net>, qemu-arm@nongnu.org,
 Richard Henderson <richard.henderson@linaro.org>,
 Helge Deller <deller@gmx.de>
References: <20261130-b4-usb-resettable-v1-0-2ee503f50c8a@gmail.com>
 <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261130-b4-usb-resettable-v1-1-2ee503f50c8a@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0f3e74 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=Kmyt2Yw5EZJuBkmlscsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfX1Jg/yGwAEq6F
 tt5hkoDN/sP7W932/ALfcIZbVOJlNU8H4/9vvOcvlnGEZkZaWtWjpp5QF8wFO5etXVnv7+OtTj7
 +qqpcLJ0YSOQBLe+Cfpm/JWKBndBwV8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4NiBTYWx0ZWRfXwDaJvvYySqw7
 WhEqmOQQepfSSKdvAgYd6ojOeaNfzynHPVCev69vNQdZvxF69nHMi3neISb/OB6hOyeDtyso9ab
 afNSTEOZM4dbAvde8/xP6nqlRX3UpLgHGuCvkHGC9vIrLAhO61F0XNsReb0aFB7qH0c9YqnjNty
 cnbNROo0VHY2MTyYuFPCs16J0zQZKq2TIdd/b5PrulilRB0o75CptJ0gcplBx/x6PYDM2Nm1M/d
 kGx4bKNiZ+2JG7oZHC97IYVjWr8ewm6rcUWm0k5oWwfjTLT8iTHAT94tbf7qPJhrJjJxPoIxu2S
 jKfVHL6TqF6VMOqkCxafc5rQfz5AsGBOkKOryTOdqNsYtN9m7VM02cn1nB+4BIVHPOI5qfKQak7
 YNuFTJ6k1n/sTOtYhz2ElT4q3UfBogW1YsWVMMrDD7p22YT3bk0Ohpi3e69DNMnJGhvCn54kclO
 2HkteNVfwitrFnvoJMQ==
X-Proofpoint-ORIG-GUID: LzoRH-f9ADG3VBJr9C-KDOOUgTzN7VZW
X-Proofpoint-GUID: LzoRH-f9ADG3VBJr9C-KDOOUgTzN7VZW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010086
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oscar,

On 30/11/26 21:02, Oscar Alejandro SÃ¡nchez Lucero wrote:
> Replace the transitional device_class_set_legacy_reset() wrapper with
> the ResettableClass interface by implementing the hold phase in
> usb_dwc3_reset_hold().
> 
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>   hw/usb/hcd-dwc3.c | 7 ++++---
>   1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/hw/usb/hcd-dwc3.c b/hw/usb/hcd-dwc3.c
> index 785732f..29328be 100644
> --- a/hw/usb/hcd-dwc3.c
> +++ b/hw/usb/hcd-dwc3.c
> @@ -568,9 +568,9 @@ static const RegisterAccessInfo usb_dwc3_regs_info[] = {
>       }
>   };
>   
> -static void usb_dwc3_reset(DeviceState *dev)
> +static void usb_dwc3_reset_hold(Object *obj, ResetType type)

We need to be cautious with this one.

DWC3 directly resets XHCI (as child object, not via Reset Tree).

There is also a MMIO access:

   usb_dwc3_gctl_postw
   -> reset_csr
      -> xhci_sysbus_reset
         -> device_cold_reset

I guess _hold is correct but I'd rather have extra review from
Peter here.

See also:
https://lore.kernel.org/qemu-devel/CAFEAcA8-b7xjuawxOR4bJwfEYPpu7doXAtoyvZ+RU3xWc0FgQA@mail.gmail.com/

>   {
> -    USBDWC3 *s = USB_DWC3(dev);
> +    USBDWC3 *s = USB_DWC3(obj);
>       unsigned int i;
>   
>       for (i = 0; i < ARRAY_SIZE(s->regs_info); ++i) {
> @@ -669,8 +669,9 @@ static const Property usb_dwc3_properties[] = {
>   static void usb_dwc3_class_init(ObjectClass *klass, const void *data)
>   {
>       DeviceClass *dc = DEVICE_CLASS(klass);
> +    ResettableClass *rc = RESETTABLE_CLASS(klass);
>   
> -    device_class_set_legacy_reset(dc, usb_dwc3_reset);
> +    rc->phases.hold = usb_dwc3_reset_hold;
>       dc->realize = usb_dwc3_realize;
>       dc->vmsd = &vmstate_usb_dwc3;
>       device_class_set_props(dc, usb_dwc3_properties);
> 


