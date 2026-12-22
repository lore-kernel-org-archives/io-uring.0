Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955497;
	b=EpmBziwnm/05PGY5SlUtJc2EXtc7xypgnlxG2R+LPo3CpTsWFfh3tYOMUzqL1Es2ctTT
	 BDF+IKEf6ssTCJR7x8nKEyPjGdybblG+dp+rljJW7hOZf1IxE0M3nWihT2BNJJHOf+pmv
	 U3K843oQHSjiPqGHSt0RZFpihpe8giqEshmIkeRmFzY8PpOKznPJuxUt3U7Bh7m6BOJyL
	 iRUMuIi4uOzDhZ1XAQ4JxRIy1qt/6WxJ1X9Ai5SP0KVyD6Yvp1jRYZ2Qji8EubXUZUf6O
	 XG2qtKfkOomidUDWK1cd8xJkDs3WJtIOEBKm0eELiDXPU5QNykSUp0wAxOuSmsjamxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=s1ylrUUfmyFViuBPrAQLBS0T3vPQfKRW3ZngFjWZ/zo=;
	b=Fco+G/BwOFZd2uuZgBqIVMFBCSCouqCmU5MfBAU36V8hT4MBe2c+IqbH067AwxTCYzFg
	 pOKdI9e93dwSBydJ2RlHJwPfUHsm5Ngah4Gx3y7+MgUBvz8NTfN1qGEASotDTxbzQm5JT
	 CmFTLOYcwiecDCa3qASZPxWl/5eF+qxou8ZRyOvDnchDxhZyk4erfuqaN/jzY1ewh+ZO+
	 2bzWuzuyhh5KH0Z4JTDmYJI+9DJYsqW9l4Md8M+VcE1WenfJmgo5Q4GaBgxZ9uZDpuMS+
	 Y2h/TUrjHfcCeN3CJ+GUhoeKeGLbMzXNyE66GekCXb+bOZTkJMfgDxsckfVM5l1C2Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liCNQEZN;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04AC7606A31A
	for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 16:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04AC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=liCNQEZN
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f10ba7c8e8so534288f8f.0
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 08:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955495; x=1798560295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s1ylrUUfmyFViuBPrAQLBS0T3vPQfKRW3ZngFjWZ/zo=;
        b=liCNQEZNlTtftskt5y0DgGk3p6mG9TuOYy8Tq0CE/dD5QUcT7Id21d2BTHZx99ru8m
         Q/KKzd+mDyQ+hMLh1IYV4qr7kSpUmNcWo6Q19YiAqaKFKXiw0IQsIKPRhNgMPmB7w/Cf
         TbTxy/Bsuu5OOGOzUN7J9KR/DtbUmH48KoUkvKC1r0r5Mr2h6rXodlFSiCTIqK4ipH7p
         oAly3KdehHcOgWjGPLfYWq3B7lUXvMUK/uUEOa2DGKf04uMuGk2/7+QMlAHB1pB/tdWC
         UpZdgnMToXxXHX+470U0WR/mLWQ73p0NIryb91KVMw/uu7P/JWb7OWh+i23K0FT9iIb8
         SeGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955495; x=1798560295;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s1ylrUUfmyFViuBPrAQLBS0T3vPQfKRW3ZngFjWZ/zo=;
        b=DIUx1HkGxLweqahxFij2yrUla1P/2lRUrIHK+1hVvlw5goQaZ4atrjkoeek3FwaUFe
         +cjVF1zF5lRmtUIJ3X0LTfewGUUhDE/4S9qwzjRNQ4Si0Y6qdvCY6fG7QFiO8qfBuJWG
         0eYsxNmmplqKveHxNDRXh0bQyu2tkUywicMEcgTpg08Wy0xRv/D7/fE82UjoVm0ZstzR
         pdcTfJEm+HqD3TIZP0bLi6lskxA5vVlSkY73mSp0CF1TybXL27YjccfglfmiJ0y3/tAj
         tEqApwGqqOWQjMI/eCMbE6i6bxZJZna7d2NG1k0F9PmOt4imS5bH4i+Lpm+zWAyzHz0j
         8W8A==
X-Gm-Message-State: AB4q+uGpJ8AS/mMXrn/29GISDDazwzw8nkQErR6Co25CkupISNBIPpvR
	Hng57Y7DjezJpeJwWODwK115vDE9LodDygWL64YEp3N60sLzkVC9z1L3o+OKfA==
X-Gm-Gg: AZFdTZd9P1hYp/Itm70DOOaKOw9HKuTt2+CBZLv/68pX9abnqPmyuz+uoO6aRqXGBGD
	WqKq72UmiYEaLk9qum+50s5uPdx1EubD8qcYdiH0xgCnzPcPN5p+/tho0ivfddclhotNh0tRtmS
	eT3tg8rHBT3Tr/XjL1M+JQxb6jvOEn2EkDIlLUPdgD1ZvqvAPbDQdpBlogYlh5GpL60ZnHGKoKT
	usYpfIMOWO+BK038PY8GdZm2CEhArYeFjcUmYf7fE8aqcnYxAN49EMEAY1pUO8YACVq5OGnFqvj
	EyYArySC9vsVzDB1gu1i4PhDSwZmAyMVojuRckBvkShX9wc7aDKOV8HYoD9/hUC4QL7NMoGVaft
	XMYkNBDnsio1n4SdLWahLrXD8/cldQ2m2okrbKhInBnm7pLIBGtvfBtRvPwdixZfcixUxjPZZkr
	IHKjYNmuO7ZPk7w7kA23P8C2WhXm4pB4Y4rN5g1miEsrtZ3WNtoziGzNmuyR4Pfx2YwyUIrCrRT
	ZcNnKVmHpLckqKhL+unKI41B1DQ293+XI8QSMm6tCeMlTqo/PlOGAT6nHaYrWMnTGL1I/lonIoU
	QmVP5t/PH2y5z9HE2KOH1iQ07Saf7XosMTBXg3qGpF5idBt2NYGev8U6QKvfg6kjBBRUtNDIrcc
	d7wXBngrN7hEbHVl0DFIcoh/bI8bIZzLUaDAUPRrg7+Dyd3ueYBIE3lRNP0h1moMYzhsSB2EVRY
	5UXAuc4NbJaU9tscUddJ7GV+iv
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a349 with SMTP id 5b1f17b1804b1-4bdcf895608mr45130865e9.7.1797955495093;
        Tue, 22 Dec 2026 08:04:55 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm14894641f8f.6.2026.12.22.08.04.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:04:54 -0800 (PST)
Message-ID: <e4a8b271-22aa-44fb-bee9-91142847a214@gmail.com>
Date: Tue, 22 Dec 2026 16:04:50 +0000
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
Subject: Re: [GIT PULL] io_uring updates for 7.5
To: Jens Axboe <axboe@kernel.dk>, torvalds@linux-foundation.org
Cc: io-uring@vger.kernel.org
References: <b0cb0386-6583-416f-be1b-48bf870cdece@kernel.dk>
 <f5ad8e7e-d0e4-40b4-8641-89937bb49fca@gmail.com>
 <59a42eeb-bfc8-4650-be01-ae4fbdc7c286@kernel.dk>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <59a42eeb-bfc8-4650-be01-ae4fbdc7c286@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/22/26 03:58, Jens Axboe wrote:
> On 12/21/26 3:00 PM, Pavel Begunkov wrote:
>> On 12/21/26 20:41, Jens Axboe wrote:
...
>>> - zcrx fixes: reclaim returned fallback buffers before failing with
>>>     -ENOMEM, and check the DMA address alignment of large rx buffers.
>>
>> I don't know what went wrong here, but this pull request contains at
>> least two commits that were not signed by the designated "maintainer",
>> change user visible behaviour and/or user api, and were explicitly
>> flagged as something that should be improved first. It's also
>> concerning that a fixes tag for one of the mentioned patches was
>> altered to nonsense, which tells me that it wasn't given proper
>> consideration. I believe it's not the right approach to hastily change
>> uapi, which right after will need to be worked around.
> 
> It's not hastily, but when it's production issues and a vetted fix, then
> it goes in. We can't keep waiting weeks on responses and fixes. If you

There are many production issues, not all of them require a kernel change.
What concerns me is changing user exposed behaviour without properly assessing
what the issue actually is and whether there is already a solution. The zcrx
patch in question is not a fix. It's an attempt to improve performance for a
use case the interface has never been created for ("zero copy" is in the name),
while there is already a way to deal with it. Merging changes bypassig the
maintainer that will tie hands for optimisations for the main path is what
I object.

-- 
Pavel Begunkov

