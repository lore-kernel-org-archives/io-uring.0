Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797200901;
	b=yAWkd0KXCjQt24Xe8t7iw1iBzkhDO61VhqnLCHTgg9KJN6mZdNMbTfb87ljHAbOmtA2E
	 2c+DeQzYlLbxEKNngfkNMG6jiwzfa+X6byOAYAvif4afd/NbbsEsxs8FeY4DxIhB9A5fx
	 axPvja5VvnsCNpnTfOJuvb59kBGS3loAx4X6545md8mLRkWuTdeCYWqzP+Lo+9lM2wSoF
	 mpBa7LlnTGvceBKW4yT/c+ZRN5Eqsz62LBxx5pt64O73QE8vzWLXTAYqKi5si0zA+2eLb
	 SpuBpxlNtS+/EXyn05WKMTxj5V4QNpn6xM5YzxDU7AQgsL9KOrlWq+MPhQmi1XjPPQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797200901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:Content-Language:To:Cc:
	 References:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
	b=iHtoPv1qxwsEV/G08BqHfQA+PrErJXMIvUNSl7svPomrHdxusJowP7+C42fpomKuvhgj
	 G0OT/o3QJrDx37B0k2SzujIkHdP03a8HJkNy0ukyuefn8C4bGp1/bUwMWD3XXCwkFPgzV
	 wUIB6IQ8doJDM24pAkcctdWxBCH8X3SH/YBUVH355fEh3qagLWnynA8DqeCAJSBiOuvuD
	 dxi3nnvONG0/fSvBcUmBH7UEN88h5xLkSdHvvZ2J6jcfSS/5rxYITfGwsAOe+E9qIwF1n
	 CkJw9Weibp+sZGGncrtPRco3QvDcIlWoWGyzCX7rgopvJmPH+Sod2Rj2F9HD4hsBwQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kX3AhNMW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C56606A32C
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67C56606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AyailCx8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kX3AhNMW
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BDM8UQ71284616
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:28:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=; b=AyailCx8kpsvlMlb
	TkAIFO50emn2JETPKzhvEqngFllWua8SvK82fkgVI8j+GrYNg0Toc5fHFuugEH6V
	WbvFo44bcqA2/fNKC0SNBalWZxJL8LN4pj5Sr4Owf4oCoqNa8E5r5jh2mBzhIvKB
	w7vhfZSFCLBb7j+DedeFT0yNn+4WmSDMTBix4XgLvLvo9KpR0xt3KY/kKNupF/C4
	MMfXMR3ZpHbPCqevu5cgH0lI9XBBECcZBECEciyLO2URUZUabpqzwZOKykI71okm
	dyK3OyDa5np95nDtjIRvZ2BACebukCg7KBgIr5h/MDv6C+1eM9PVtS1lHf7RIkRU
	PuKyAA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj33mcj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:28:19 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55daa76673aso78481191cf.3
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:28:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797200898; x=1797805698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=kX3AhNMWUOQgFBkKQ5Sni+0AlkMxj0rM7uwQgTpgVflp/LHXLKtpRaZfqeOWe/sGgp
         g/u6ScOgpBqfwB670Pp1ko964Vm54/1rfr5Bu6FOUYKDef+iqMUdfftzDDWK9+BAm0vM
         IMF91ATtiXVTsYdDBzObeIbcc+mRkNOwT8a/PHAZq8XrOh3zOn2PV7q8w1i7ye+Ay9l/
         oD03FPobUPbNptevr99M4Oo0XAJgEYTKIyVmQtfJoxpLWDpYxSSanxOhYJuwVpshVh07
         3SW02OYBr2aDXp2QTDuHQ0LR+p/miiuYxFGeEOhPW/m6/ZA6dEMUdj7JZ4GPmkk4Dut0
         Rf0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797200898; x=1797805698;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K/TDxeBX1KRM32G/N8L80b7MAa+WLXtMFGcj6Xnw+0I=;
        b=MBMsWlSn6nhXmYSxu8ItdV7s5khK4XiuF1Ee15rDdSioW+DmRjWse6vtC/xGcUvv8a
         8p9ZEHdl6EcIY1JJ5xoliwVuKIhnVpoS9rNDkz4PME4SQS7bGzqz6SLpPZFiXwHNiN1i
         HukWa1F81HPo5jm1Qtlg9F1J5ZiIYHhRn1AGeuQi4m/e4dCXROh0EaaIC8yH4ArToFQM
         pUTu5xrPxm09jgchHxqc0UX3nB4Sv5dn+fxRCIEv9PxeXkZc7W7ru/zWGezF3JYrlCgC
         NsqRfu5QxpFCZDJpFPr44LqULahr33jT1gvTQpeslqhY1R6rT8NRTnhyzcxsQAFOpsJW
         svPA==
X-Forwarded-Encrypted: i=1; AL+hErE+0uadZt5e4BEt92jRGW1UtDtVP19NEkItulvgTXsMIZ8PeiQw22z+QVus6YWcw7FX9w1KxOu2Bg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+mgB/7X6Rc30HImVIaa6xM7gEOrixM3cg/gy7o9bYyQ0UUrcDQ
	XYxNDRNREpMKNGbwXwc4cB22bUusHGDxgU3B0CmU22xcZMDVmyTSDYUfs5qUMlwkiAHluB3J2Lb
	wdmqI+wYtOtiTxdTMQcb/53DFdwfgoVA7qIBti0EjNPno2plpXv0pzdTulQhUGg==
X-Gm-Gg: AZFdTZegp6FkP5uKV39FtB3bbIt51oWNMGhrxVA+tuvP5oVXAk9KCoO7lHSbXStvJqi
	/4krVBXHUf9cJIXHcE7EHAVOJEGUQshdyKhpq77HgMBN54kxgWnbHvsbkRl/y0LK1Vxj3vB7kNr
	cp0DK2FXIb2Pp+nLXph3iZWLsDzCZjvrWLzIhFElo0/PyfJ/oJseM9hVO7gfWo0P3yGk69GSUcm
	wKWDpkxpEKkhqY8AHzBgT3FvkptjDG1RW5fCPrUMJwASVA25OifuwdwPjdpJqAXSa3GuKRKovPx
	6agaFqs1jNoWwfJ71G3Lpo+TZeyvQDuUtzpAkDA7dljsZ7HSv5WL6iANXsHEBHHOHnwBzqwCRzv
	6XwFe/xtBhOv09e4BZD566D4qDmHizy18lk7hXjrGdcyMg8Qjlmk56xVS/O+2bXPzLGpjjl9N+5
	B9jq6Z/sucQuKPxqmbHw==
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7250541cf.74.1797200898411;
        Sun, 13 Dec 2026 14:28:18 -0800 (PST)
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr7250241cf.74.1797200897977;
        Sun, 13 Dec 2026 14:28:17 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261266sm6341703f8f.46.2026.12.13.14.28.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 14:28:16 -0800 (PST)
Message-ID: <94e10187-70b9-4aad-8732-80e3e6458a61@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:28:13 +0100
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/8] serial: core: add atomic framed transmit execution
Content-Language: en-US
To: James Hilliard <james.hilliard1@gmail.com>, Arnd Bergmann
 <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Richard Henderson <richard.henderson@linaro.org>,
        Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>,
        Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
        Helge Deller <deller@gmx.de>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        Michael Ellerman <mpe@ellerman.id.au>,
        Nicholas Piggin <npiggin@gmail.com>,
        "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Shrikanth Hegde <sshegde@linux.ibm.com>,
        Yoshinori Sato <ysato@users.sourceforge.jp>,
        Rich Felker <dalias@libc.org>,
        John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
        "David S. Miller" <davem@davemloft.net>,
        Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>,
        Max Filippov <jcmvbkbc@gmail.com>,
        Alexander Viro <viro@zeniv.linux.org.uk>,
        Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-api@vger.kernel.org, io-uring@vger.kernel.org,
        linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org,
        linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
        linux-sh@vger.kernel.org, sparclinux@vger.kernel.org,
        linux-fsdevel@vger.kernel.org
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
 <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-2-60c1edb6974d@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 7Itz0gtkxuZi4-gJh-udH5eBlx317ZHn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfXzkp+N2SGzxmv
 tIFT29PSBkQeiACszvP0mOW4rEbk5tHZ8ORYULF4L2ieYZF0Fr5Hp4rTf9D13LJE2QimJD+mbTk
 n5plRj4rvBpNBkNRiHxM0J2xIae0xOjmiQPGsMnTlYyUSytfW7D5NRagzjh9P14Hnav5GGELxbK
 c72S/2T95VY1d40d2jRtLjwVancih/BY5wu79TwT9EWmpL0PvmK8IOBGiv7vgbImERtX+euDw08
 CwsCLYLk14Nu5PbggaKt7ppqwu2L2OD1FVyl9HX8bxlk1c8XBZpxvf18rootCuC/GQvPWiFlV3T
 zk8PuKgTP6dLdrgBRp0+a5Juen2iiUOUCNj0viZlb/7VdhpccGd5cD6KQsIGTRZhVzgvWAdq5Qf
 66og5yf16Bnh+AG4kAHMQtmFC5+tObJcENb1t2hO0mJPoOS/R1lfntnTk1fC0Z3O9OTpG15tpNv
 JyW54m4iGzP9yPp0EEg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1f1c03 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=pGLkceISAAAA:8 a=j-Tuh90M1zDYSXcz0NgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4OCBTYWx0ZWRfX2H+Yxc6aZ/3R
 rYL3gOXH0gSBORNtiZLdCmhsQI87pBwBuXJBLFON+rk+7lG1BQ3qo28bC92QBTYh6PRjOAKJDv3
 SuPcuKTbH1fzYHBQ0nzhMDAG+SBhQYE=
X-Proofpoint-ORIG-GUID: 7Itz0gtkxuZi4-gJh-udH5eBlx317ZHn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1011 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612130088

Hi James,

On 10/12/26 20:28, James Hilliard wrote:
> Ordinary TTY writes do not reserve a UART through physical transmitter
> completion. They cannot express a group of indivisible frames separated
> by wire-idle intervals.
> 
> Require a writable file for transmission. Copy and validate the bounded
> descriptor array and payload before taking the TTY writer lock so a
> user fault cannot hold off ordinary writers. Serialize the hardware
> operation with ordinary writes, termios changes and port removal.
> 
> Drain earlier output, reserve TX and let the driver release the line
> before the first guard. Reserve time using the driver's start reference:
> when the first byte cannot be timestamped, the minimum interval begins
> at transmitter-empty. Count a frame only after the transmitter is empty
> and the requested guard has elapsed. Defer priority characters until
> the message ends. If the hardware cannot reach a safe boundary, report
> I/O failure and retain TX ownership until shutdown rather than appending
> ordinary output to an incomplete frame.
> 
> Provide driver hooks to commit a complete frame and to bracket RS-485
> direction changes. Export the TTY write serialization helpers for
> modular serial core.
> 
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>   drivers/tty/serial/serial_core.c | 629 ++++++++++++++++++++++++++++++++++++++-

Too big to be reviewed (at least by a regular human).

Splitting suggestion (also helping bisectablity):

- export the tty writer lock helpers
- serial tX reservation (most important change)
- framed TX caps reported
- framed msg validation
- transmit framed msg
- RS-485 support for framed TX

>   drivers/tty/tty.h                |   3 -
>   drivers/tty/tty_io.c             |   8 +
>   include/linux/serial_core.h      |  68 +++++
>   include/linux/tty.h              |   3 +
>   5 files changed, 694 insertions(+), 17 deletions(-)

