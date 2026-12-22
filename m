Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911886;
	b=fvPt34eNLi+2vqqTY2jpYSvNmfORhoJq3eL0Sf3f9X1SeByczbHLXAb5UdRygzI3dioq
	 fmRzwMmHd2Xu0zDQPXDPYARLFTXokJ1+ReG4ZjvO7vsttz0HYkUBq+fcauBWBOpyuOAVk
	 Bf2Nlobod7NGGPc3LrgAmXXKxCs4NCd7oAbPprz6ctHD6LDHPAlHXa0PmjSrfN1UKMx05
	 vhVQWg8/gCWH+dKLvMtwAjFALEXV7+hH48jR5Qb7xzP1wvEVPrWTDOPSE7NYHOGW31t8C
	 ZKwyFAH9T6r3nJ6agKm6DZEhTLMU/47Fa+GkQCj5i6UGJY1CNMK5uzqgdxZThz+WGiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=e4gYkNIt9HJpE+zHi/9AVlEzqVsgxETQIh4oA6Q54sg=;
	b=CGXHj8b7w6Cju/ZH6RDd0A5cfKlLzdjkWy0stAPOMrjBdmNWMyjMc7QY3UWJHPj5PNDE
	 2mxCYLtmEUh5Log9fKom2ZMAg+nd8mIXtOlY4ZSDUKQqWRuFIMuP4p4DKzlAUUo8b1qUs
	 5oYwke8p7LTj6ftWD6R823/xB/U3OWhowB2w6K1Zdx/vzMn7w5EMXwk85tpZtNOgt9UMA
	 Aj+OfIMnxi3l5r/0t4vbQcqsuBqZDLbxNsehl1089lS3Mg0nnyfQyzX2AGLNYeARUmsrW
	 vimoGGVErpQacL0Z6OWMQfeAfk7XkXhBRlJD77hzfE/4R4LkfYY2c6dIhEhjo5wc6mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iTyIVeoR;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9278F606A334
	for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 03:58:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9278F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iTyIVeoR
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab8092b33so638307eec.1
        for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 19:58:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797911883; x=1798516683; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4gYkNIt9HJpE+zHi/9AVlEzqVsgxETQIh4oA6Q54sg=;
        b=iTyIVeoROjbQQxIu5lwn4+rfIlS00CPJTIZ0gOP5p8E1CX0inpw24vBAmpPVAcF79j
         tiSUGDXbtRi4BiWwpLB6G5iREA1uJ0Ju3ORRnXmDF2l8G5RtfvK1yP/cX/2E13XWdMyK
         9bf/NZPC7XavDCR/pT4rxZCgpHcfiskNIDIGHQH6w3uLxX6+drEuT92nnSMfahN15enE
         eXeCzz2wlt8H/hxuI3VTZUPnBdV1gCywHv0L49QmOXL+SV6XMHyrxyyyiSzImnJ7AnT5
         dDz1+3WtnyP2oGSvMthHSimwcP0E6N7JdkD8cxQgo23WFTrgH5RGPgJ1qBAbHAVHfZ0X
         58VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797911883; x=1798516683;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4gYkNIt9HJpE+zHi/9AVlEzqVsgxETQIh4oA6Q54sg=;
        b=LYpmGTPxO96lAqzCDGTUDWlr20eIVGYZ29HDVq6QUhi7U7ZysKC/WNx55Y8bDHgpUd
         5eVq0Mf2+oYaYgHwKs/dFGDIirxGUCNaGa9FEI1dqy9lZhh/0an2qDVXuLW9NUw3zMON
         x3HWYgDWKHvXC7HXz/UWcFIDAxIbNV5wjynkSe7YnMgeen4I5vo+duoQRmhQlxbt9Rem
         qmj3vyv7BZQpP5KAOYRVmpUxmP6QyEMihKyGiVoCxn39VAbF5HizsOPz5F2quuMvUCQd
         u2i1dHZ5x3ayrZ8RQNtdtqytDwDTIDpKGuSl1IOrLNqsxK/FVDyUYA30+hGBkk7awWHY
         V+Gw==
X-Gm-Message-State: AB4q+uGyN8Lop/tnA8ocVaAt5jMiu7LZQBH7uucvfWO3YTcfCzZ5+l6S
	A7V70YG9C0XZyPeQkSf7WnbzcKMh9TC3WXCZGoxYXSrxDEW9akczO9DXA5KccK/+FVo=
X-Gm-Gg: AZFdTZfHBoSGppEsq8Kcp4Ivvm+J0fjsgxGC+8r84IQnhP2cr/E+dAsmDsulv5lYTnS
	tirferUfmHqGKGT4R95t4btrvcYpQRtMj+bo/qcQ2tdEzm2i9XTvjQ2yL/XAIcBGkQ2K/s95cNW
	tUwS3T3QuvDaEtaPfYdFwQPeTZY69sap8dlqkvVraJHZDmP/TX8t6ah7G1t8WN98IC3dy+Qda0T
	6jwNrySNv7WAsfFfQiji+1WMh9FTjiqAKhjvzCVTOUAZoGR1ACEiMJQ8cYnCntQQLXPSdWNUG52
	fOgj1gtTF1xTMeJAQOXILOhUgZP2AZx679rGPIWOz74TmmNofGUmYBjxOWXT1epCW/vPVlCVnmP
	OOvZPo81ortJXzYeZO779hII5jAwxEtLc5kI3eDrUiZaQaSuACglHy/w6gVRmW6qUAkuLcetCRH
	PgNMqaMbhstJZQEVZ3nwSZl6khjGpPMOK5NCRtOZu5zrcTa6AJeXMnj8X8TNylRzeWJLfeT5dR7
	THwVHxC3r7PAl2CF3Dyua8hVh7puaFC6zpbXornTeB3tRq0MBoyqYU6FEOLAk6AeQRMKw4i+z23
	c/TR6sEEIEdR+OUf1aA0xOvluG4MRkV1HS8VvjNZ5i7rjiqAZC6ptS4xTmmaACkPreTeOVH0VlN
	Zi27QL7Il1tfIK0gJuoFdNIqYR0XUFORIu3AqSdFH2wMCdqs0jSkv04jjohnKcLAYOnPjwaO1
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr1021083eec.12.1797911883527;
        Mon, 21 Dec 2026 19:58:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm31757394eec.6.2026.12.21.19.58.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 19:58:03 -0800 (PST)
Message-ID: <59a42eeb-bfc8-4650-be01-ae4fbdc7c286@kernel.dk>
Date: Mon, 21 Dec 2026 20:58:02 -0700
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
To: Pavel Begunkov <asml.silence@gmail.com>, torvalds@linux-foundation.org
Cc: io-uring@vger.kernel.org
References: <b0cb0386-6583-416f-be1b-48bf870cdece@kernel.dk>
 <f5ad8e7e-d0e4-40b4-8641-89937bb49fca@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <f5ad8e7e-d0e4-40b4-8641-89937bb49fca@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/21/26 3:00 PM, Pavel Begunkov wrote:
> On 12/21/26 20:41, Jens Axboe wrote:
>> Hi Linus,
>>
>> Here are the io_uring updates for 7.5. This pull request contains:
>>
>> - waitid updates: add multishot support with the child state passed
>>    back in a 32b CQE or a provided buffer, add IORING_WAITID_RUSAGE,
>>    and hash requests that wait for a specific pid.
>>
>> - Add IORING_OP_COPY_FILE_RANGE, which makes reflink and server side
>>    copies available through io_uring.
>>
>> - Support fixed files for IORING_OP_EPOLL_CTL. More of a cleanup than
>>    anything else, not a proliferation of this API.
>>
>> - NAPI updates: per-ring busy-poll budgets, and IRQ suspension support.
>>
>> - Add timeout support for BPF event loops.
>>
>> - Charge the remaining io_uring allocations to memcg: request async
>>    data, imported iovec arrays, the ring and task contexts, and various
>>    per-object allocations.
>>
>> - Wait path optimizations: split the no-wait case out of
>>    io_cqring_wait(), set up the wait argument in the slow path only,
>>    keep just the task_work check inline, and only run task_work once
>>    for DEFER_TASKRUN.
>>
>> - Flush completions in a single pass for a lockless CQ.
>>
>> - Skip the async msghdr for a plain send.
>>
>> - Add and use helpers for setting and clearing request flags, which
>>    avoids store-to-load forwarding failures with clang.
>>
>> - Avoid needless NULL checks in the alloc cache and async data
>>    allocation paths.
>>
>> - Pack struct io_kiocb down to 248 bytes.
>>
>> - Fail requests with a negative result in the core issue path rather
>>    than in each handler.
>>
>> - Process exit cancelation fixes: let io-wq finish bounded work, don't
>>    miss the last completion when waiting, and skip SQPOLL rings in the
>>    group-exit scan.
>>
>> - Read/write reissue fixes: don't reissue requests that were issued
>>    blocking, and clear REQ_F_FORCE_ASYNC when reissuing.
>>
>> - Networking fixes: cap a non-bundle multishot recv at the remaining
>>    limit and per invocation, restore msg_controllen on a compat sendmsg
>>    retry, recheck buffer exhaustion before continuing a bundled send,
>>    and don't retry MSG_WAITALL receives on SOCK_SEQPACKET.
>>
>> - waitid fixes: don't copy siginfo on cancelation, and flush deferred
>>    completions before posting a 32b CQE.
>>
>> - zcrx fixes: reclaim returned fallback buffers before failing with
>>    -ENOMEM, and check the DMA address alignment of large rx buffers.
> 
> I don't know what went wrong here, but this pull request contains at
> least two commits that were not signed by the designated "maintainer",
> change user visible behaviour and/or user api, and were explicitly
> flagged as something that should be improved first. It's also
> concerning that a fixes tag for one of the mentioned patches was
> altered to nonsense, which tells me that it wasn't given proper
> consideration. I believe it's not the right approach to hastily change
> uapi, which right after will need to be worked around.

It's not hastily, but when it's production issues and a vetted fix, then
it goes in. We can't keep waiting weeks on responses and fixes. If you
want to change it post merge, then send a patch.

-- 
Jens Axboe
