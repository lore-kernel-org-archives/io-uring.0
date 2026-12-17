Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526502;
	b=a8mTHLDI5g86rT7jcw+4qQvzF65M46jzGSpkhMiPnBlX66qGBbc1zJvUrX1ajYiILlRZ
	 dNXQCqaMNfm+QCQEdRwq12sRfha89TbaAIACcBKR0DZjJRG7pGvC8HNaXhbACXVUQk/Hf
	 9CmHp3cdpMEigL3XnK4DP5A0qlwtD9thJzG5aqKxlRXjNcrtKexPDyPIxenGzhpuRrf/J
	 c8ldjgAoAGHAPn7HYmfVbuP1xeVRj+WIqWcmsxpWOPn1FQi4lYvji2Nx6YDZXQmKhIBnU
	 5Z+Uvz+aDgEB+2I53RC5hgISu47UZHHjbgFTmtu+/+CefPPqV9AkExyIeXPXs3vxCSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rsSzvXNDs/rpTfgI69EC3I6gZwxFc6nko8IVsRizKkU=;
	b=GenPJkMNBhTqhHP7iKVVcMWxYAvNZ7gxe6SB7ZWioVC+NVSQ3BEioM04MRCZs3njNLpp
	 qKybG1lKyyaCNWfkeKlcl7r8Lf5BJ8d24wSxQJy0qM4ncNQWeJp9RFvgNuhBhzCWGDVGx
	 nh1Do23DzJY5mAcNmACMfYXATXe9XduqnprRTNGr4m0mFgyMCjdmHkfvr4ud/dvv5lf+v
	 l5JcD2e3cB+nFJVzd2mixr+pOLxwRsdEB9IrtSZFMbkGDblLsqaXuY2nynyJ/fN5tH/S8
	 uhr/NklPF1LWog0TEAAueSGSp2nz2NEnsBQsLtzLX4qG3nnDmJzPq53fAlBe/TLcVJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="Hm/s3IrC";
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1846B606A329
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 16:55:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1846B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Hm/s3IrC
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-702fd86d674so848815eaf.2
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 08:55:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797526500; x=1798131300; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rsSzvXNDs/rpTfgI69EC3I6gZwxFc6nko8IVsRizKkU=;
        b=Hm/s3IrC2Nz/S2reFk2wODwQEp7Kfijbe0fuv2UCgjzj2+Ezu1QQGugcLXPvTUzzrq
         GEhTIR2IHVunHIsBJcqmOa13IKXczN5HKQ2Y1+iDPgUKW7s8tsk9qfd9XPCP0X51RJub
         C0lSyVj2c5geMH5gtPekY/P2zt0l8t9UM2SFqSmJzUAxf4k1xn3oauUBLGfBFP37vanf
         p1C/SsFslqcrCUg6xTOO1DI+fBVZFY4hBm6pLoHjlc8xGDOlDzNRqT+suyNMDFmm+HUI
         NVxU8lZz3nSOTeTefmC4F0pFFAqysXUaMYA8OI75Zpa9xie0AhLknMjmo8ndeE7JKU0U
         RmDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526500; x=1798131300;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rsSzvXNDs/rpTfgI69EC3I6gZwxFc6nko8IVsRizKkU=;
        b=nqM1oMCdvOBILSzsxdhJV3AMz3USxNxS6L7RvpMZ5MHza/KZCSUGr32SjXmHsc49x+
         cY8Jz7JAAPTfUnvPqArfrsHxryFWGpN3KUr+svWcrXycTrIj7Tf4byXmYtmlo+RQgFH9
         HgUUHWC3iZX5y3jys/rQDhEk7JWb3zh0rwe/pYZS4mceMnyMU9cT0iDD+Uf3P+LrBaEm
         bY1cT+i3Q5kj376RIXDfROtQ4whQuNqLAxPc3z4uAbYoG3dCDrnKQnl9/cadmA6S+A1k
         84CUv4Nq6ZsP1PNmZQPOFoytAyvZJnvLApzrcIY2cbXKCuRlJq86/TLB0uwfDzX4Fj/1
         KyAw==
X-Forwarded-Encrypted: i=1; AL+hErH6CQSM23jMnTf+1cW6pk2dscBsD/mAVxd2xaHjchgbhXjC0z+rozojTxudncrQXlfs17gDjI8+rQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqmNiIAHJ3nh85cK79wgO3iN+4I/YGswC09CrwrJkIPGkJdmJ6
	IwmryVS6yUQeW4HeGSz9QT4UHT6sTgKugRFR8VAqiFAmAaBAtqgFmrmf0pXQsgFO0yo=
X-Gm-Gg: AZFdTZcp8lnckk6QwFWBZ3IHUlCEc7LQBftkSejSqIdnwFvUKhGCTJs1kMq+HJizvpy
	JvQkpnVWy3Ulba7+VcdoVppTRNB+4Tei2B0L3wZuk1xlQfbAXhykQJl7BUV74hosRbjSLdbYRw0
	fRu5dbGedB6pe1lWYax4mET/ciBIPVplYIgyBZh8Ch0TXZNIxZCk3APdVAUW1UZJJnoIQu6TVJG
	Y7Dj+L/xcyB086+aipeOe7hA0gz5XI5ZGnoN8UnNddBfG+Fp8RIjnpwBHt+W+QzFUvHleV+Rv7U
	JVNouyFO1vyS4vG+KCfeEdz/hMJmHFTPpIsuo3gdkLgd+gr8xaSG+UckFA0FcxQ6oHOKkxc0DE4
	SgsxEc5EsCwcbFLCvv7RnNVNuZJNLCftvcg2ubj8KktkvBK7ZhrK/jMxP0bsD9/KoFo9PEETt3l
	o/jrQQ2z6SpF3Iwou/DFmAfQNn7Pe23OBu3NcadjgdDEwR2FVf7AgRzZrzygXjGZcuvexHvXEJ8
	SQqdahDgYucriWB90aZzSRYbiVeO2yuk8DR12YbgSCZkEU6RFl9aX58GgOH5LasbEZ36CQk7TGQ
	9Q1jdX71/DlLibAxpscyG5BAOGKEBBYW6W7U9Y2QswunMuXsNof4gzOAd9OLTEyE7OjKO1ViKXe
	pBpzNZEr9ZPs8bc+mtNFN0m0GJf9e7kneq18cDcdIrPZJwF9586VUnkv+YhS5hIGn5w0n
X-Received: by 2002:a05:6820:c8c:b0:71b:7bb4:bb70 with SMTP id 006d021491bc7-725e1d8d798mr1665743eaf.68.1797526500043;
        Thu, 17 Dec 2026 08:55:00 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71df9eb97b4sm8343916eaf.0.2026.12.17.08.54.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 08:54:59 -0800 (PST)
Message-ID: <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk>
Date: Thu, 17 Dec 2026 09:54:58 -0700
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
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: Jan Kara <jack@suse.cz>, Matteo Croce <technoboy85@gmail.com>
Cc: linux-fsdevel@vger.kernel.org, Christian Brauner <brauner@kernel.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Ding Feng <dingf3ng@gmail.com>,
 Paul Eggert <eggert@cs.ucla.edu>, Benjamin LaHaise <bcrl@kvack.org>,
 linux-aio@kvack.org, io-uring@vger.kernel.org,
 LKML <linux-kernel@vger.kernel.org>
References: <20261216165236.49641-1-technoboy85@gmail.com>
 <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 9:49 AM, Jan Kara wrote:
> On Wed 16-12-26 17:52:36, Matteo Croce wrote:
>> rw_verify_area() fails with -EINVAL any read or write where
>> pos + count would exceed LLONG_MAX, even when pos itself is valid.
>> Such a request should not fail: a read should return the bytes that
>> are there up to the maximum offset, or 0 at end of file, and a write
>> should write what fits and return a short count.
>>
>> This breaks ordinary programs that read a file up to an end at or near
>> LLONG_MAX, even with ordinary buffer sizes. For example, dd fails on
>> the last block, where it should get a short read, and cat fails where
>> it should get end of file:
>>
>>   $ truncate -s $((2**63 - 1)) hugefile
>>   $ dd if=hugefile of=/dev/null bs=1M skip=$((2**43 - 2))
>>   dd: error reading 'hugefile': Invalid argument
>>   1+0 records in
>>   1+0 records out
>>   1048576 bytes (1,0 MB, 1,0 MiB) copied, 0,103536 s, 10,1 MB/s
>>
>>   $ (dd bs=1 skip=$((2**63 - 1)) count=0 status=none; cat) < hugefile
>>   cat: -: Invalid argument
> 
> Err, guys, is there a *real* usecase for this? It's hard to imagine some
> application just for fun accesses a file close to 2^64 boundary, has larger
> length and expects things to work... I understand that theoretically things
> should be working like what you write but IMHO it complicates the code for
> no practical benefit and only opens avenue for bugs where the shortening
> will surprise some other code in the kernel.

Agree, I feel the same way. If we could fold it in with existing checks
it'd be a lot better too, if it needs to happen. Also not convinced
that's the case.

-- 
Jens Axboe
