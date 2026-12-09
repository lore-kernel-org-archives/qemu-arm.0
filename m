Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 899C6606A31A
	for <qemu-arm@archiver.kernel.org>; Wed,  9 Dec 2026 19:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UEgzGNeU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=knNgWqQk
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-arm-bounces@nongnu.org>)
	id 1xbNdS-00081z-Ax; Wed, 09 Dec 2026 14:47:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbNcu-0007wD-TD
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 14:46:57 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <jonathan.cameron@oss.qualcomm.com>)
 id 1xbNct-00089t-9I
 for qemu-arm@nongnu.org; Wed, 09 Dec 2026 14:46:56 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9InBrc1658280
 for <qemu-arm@nongnu.org>; Wed, 9 Dec 2026 19:46:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 8m0UdKFZmUzqCV/qgf7LoKHLfEpQCeOmBZBGb/oCY+c=; b=UEgzGNeUTr66EQhx
 t/4IBFQffkfeIwi6TKaS4IUTsj64zJhb3ZuBtgIPBw4l40GmI4aturxIFeOT7OOW
 MJhOMAED7qWep7SvhIGigzXwST4JL8r7ixmewOgCcHZLFhJmq97CmfTBhQVkOmhE
 OBX1jUdZnpmKyk9WlhVO1ZJnSnjeQSvOBSAM/BHlxEecYmPSlhA2c8PMwhNuLTL0
 6LxYExV8fEYQpprRx5xqMPszvjCnEuY2j6dE04d2SKnrC45purfliOGzgE1sufnY
 fPmHHkumHY4i0Dp+Ak79GBZYLaVMBZC5fzJzWWCZ84c+dUjHTC1OPRefAN6yRT6f
 V1lrZw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv9k98-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 19:46:53 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38751f8cc15so1988893eec.1
 for <qemu-arm@nongnu.org>; Wed, 09 Dec 2026 11:46:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796845612; x=1797450412; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=8m0UdKFZmUzqCV/qgf7LoKHLfEpQCeOmBZBGb/oCY+c=;
 b=knNgWqQkSR11tw0rvKUh3iN0bzQ2+7zvyqxq+f/7K+Wj97SWtekvHKY+M8uL10lPo0
 0A8a2deSwIqJYbknIye1guFKnCuwuNDBETv+Mzjt1ghT/lYSvG9Ndb1+tOLcRifaAUSK
 bT1kSsg1P35XmMHOIXlPggGkNXXHWIBY86NtJVVzWrAPkA9P1HMrdo8eXDDpq6bPbD5P
 69JyiCrVxk5xVAyxdtqvTh4gCmxlL6WkUN5hDY9LvBwDrLjmmIUOJzQtGsVwZd9Yp3+8
 Ce47xlc0t/hyEo/LWVozt6cW3LidllqE/oRHJdwh1rmQixv45AKKSZ3zC1lXbRH841OH
 lFzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796845612; x=1797450412;
 h=content-transfer-encoding:content-type:mime-version:organization
 :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8m0UdKFZmUzqCV/qgf7LoKHLfEpQCeOmBZBGb/oCY+c=;
 b=YDvRzUpm1Pr0W6sXPe9d/mXIkJpJOAzBzYtQzW14e4GYAcF3VASEkKNzfQkVqek8Tu
 6Dfcvhvws6Tovu5ILFBl3HafJBWRN0v6AmmXbW1lf6NcgL1XX5TNhhZ1bIAeCset/nxz
 oerAVv1yvICldUOBw4lFUkI95bXz2zFHCHepmfGltqdQwzVMePsk3SbOvd+DNcdguW8H
 JPaZcmnm3/JJG0Y/72bCBlWczbKZMvcphb8Q86sOrFQEc07dFM4A1khk6vbxxfdcprcq
 MigRKs2RePB06R3WGcf7AhKMuhJIteeGRdLsH9t4uxBgyBVRvs+VRBRBbR0N5ponYXAg
 amnw==
X-Forwarded-Encrypted: i=1;
 AL+hErEPNhPm/3xIp9rvlvgn3AKuAO5/ChFRGikR5TMEzE4TODTOl+DSdtxjhgTKweI45k3zqOJejUIMTg==@nongnu.org
X-Gm-Message-State: AB4q+uHkCzS+/cgJppQh+b8CQ6w6S04HtVp3LbuiZ1yy2kaHbhvz9G40
 /l7xcsesvQtxpHt4yzDZnY8CG6o83bng06QkIv7T5hCoLqHCsq1wlGiWw960ri+0MNfkB1WhpQx
 yyAcbi/aHkAs6LUGKEzg62p6S/+fe3V/iPeZk06vVntIKjcAnVys3zKI=
X-Gm-Gg: AZFdTZeWi0ct41qWk6V2HSc+2xEDSDJpWcdG9Q5L5W7HwDhpG6SkbjVRZC7Z7a8iAGy
 Rk5iK+Dce1t2pOfJDNm+pSZ4NEaf2OJgISolh4ozMZ5GCKk+bFuscnMY9IdPlRFNAk2YFqJFneI
 +MMy2KoUOqfnbdpU3n/pjxC+tKg7DzO4C+shQWpx0YQwqvb/6Hyllwkn+ZHd7UjQmYeBDL5MN7/
 0KQhkTzcnEhjpykjO9vNpQOsEhaknhdvhGEKS9t8BWIk3Obbwb0YTnIcaXqzZVPmNecQM2eZAuR
 VsS8jILNm+gGCOjWiaA+zqN0P370B5AmcsB5CdXsPpJgH82/6uyUxaOm1JD7WjYJDiYqfLykz9L
 P6oh9BFub4MNpBEGbyWwagUK65VG7sNq7TH3wHq90+cFAMTTUO+nELnrP7z5/GfRdOpAgIPUt
X-Received: by 2002:a05:7300:3b15:b0:389:c26b:7cd2 with SMTP id
 5a478bee46e88-389c26bb601mr3310080eec.28.1796845612018; 
 Wed, 09 Dec 2026 11:46:52 -0800 (PST)
X-Received: by 2002:a05:7300:3b15:b0:389:c26b:7cd2 with SMTP id
 5a478bee46e88-389c26bb601mr3310028eec.28.1796845611521; 
 Wed, 09 Dec 2026 11:46:51 -0800 (PST)
Received: from localhost ([50.35.35.18]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389befc33a0sm10069321eec.23.2026.12.09.11.46.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 11:46:51 -0800 (PST)
Date: Wed, 9 Dec 2026 11:46:47 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: <peter.maydell@linaro.org>, <pierrick.bouvier@oss.qualcomm.com>,
 <mst@redhat.com>, <imammedo@redhat.com>, <anisinha@redhat.com>,
 <pbonzini@redhat.com>, <armbru@redhat.com>, <michael.roth@amd.com>,
 <eblake@redhat.com>, <farosas@suse.de>, <lvivier@redhat.com>,
 <qemu-arm@nongnu.org>, <qemu-devel@nongnu.org>, <fustini@kernel.org>,
 <jic23@kernel.org>
Subject: Re: [PATCH v2 00/29] hw/arm/mpam: Add Arm MPAM emulation
Message-ID: <20261209114647.00000b78@oss.qualcomm.com>
In-Reply-To: <20261208035813.3983305-1-ruanjinjie@huawei.com>
References: <20261208035813.3983305-1-ruanjinjie@huawei.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3NCBTYWx0ZWRfXzASUSSV7rhto
 HZpI9UtYHXLHtsWlkB0Dgebzdz/4OKC6QvXoxrCFtXkbKw8SrKA5boCRo/kTUrtgHB0PS9ISii+
 nPnHEfcMCmQFt69NagECO00s3OjBz8c=
X-Proofpoint-ORIG-GUID: ew47xzlGs1j9T6kmFO7z6d9RINS7UEi0
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19b02d cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=i0EeH86SAAAA:8 a=EUspDBNiAAAA:8 a=bMgZ5tjhbCUJrB6B8ZEA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: ew47xzlGs1j9T6kmFO7z6d9RINS7UEi0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3NCBTYWx0ZWRfX1Zg9htOsPErw
 n+ja77tDVcxiO0+jULArFttO10/6Vs/oGYRnAEA77QQqFlHcxU0HdPVXKhrcalvCn+qgO5Pj9hL
 cSinWD4VWCVraA3oO3W4BQvoR0qr5NkHKUaThmC2iu/TrjPl/OyGxIXfpHMFoNUBETbjfIh699Y
 E+UbCPOe6LumZDgUxs6jQ8AqyeVpjGvovVZbHcz18QAT3FVrz5JJaRCmK4s5MzfhM/9rjq52Bqj
 nlz8bFxKSmDY95Kb8UwOvy+cpDVaPknFDg+nEjEMozxYViuKCsI2D+zXgTICV/hR0+J/E8Ry1yM
 9vcSAxm3wNXYxvNgE71gQcZ+dxj/QqE4ICUNFCHczXwkL23TL04TKFV7FdZBl1W7BqYx1Rwc+Xe
 /hJFk/DN2EWNC+IByPPu6hA647vf4UDHILXwLjL/wy1xxWLZ7IbF/WHx4cX9lgyP0lPqf0PwvBA
 Or7kBq/PhGA0+QLbg6g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090074
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=jonathan.cameron@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_2 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 8 Dec 2026 11:57:44 +0800
Jinjie Ruan <ruanjinjie@huawei.com> wrote:

> Arm MPAM (Memory System Resource Partitioning and Monitoring) allows
> partitioning and monitoring of memory-system resources.
> 
> This series adds the model for the TCG virt machine, which models
> MPAM v1.1 without the MPAM virtualization option.

Other than the few tiny things I've called out on individual patches
this is looking very nice. 

Whilst it has mostly been an LLM doing the poking for me the test suite
is passing nicely.  + when I add full parameter configuration on top
(that's a fair bit of LLM code, so not suitable for upstream)
other than the couple of tiny things I called out it looks good.

Hence for whole series (I ran the tables test as well for completeness)
Tested-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

This is very useful to us and I've privately heard of one other company
who find it useful who for 'reasons' aren't going to say so on the
mailing list.

Thanks!

Jonathan


