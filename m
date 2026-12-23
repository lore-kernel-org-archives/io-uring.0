Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051486;
	b=HQW7K4Ol8Wjg1j5jUv31Fi376n6x4XIVZEJ8/EEWfwgb7syS4JCfUlP86faAB53KGuLy
	 m1yBg1PocietrV93Qa9/VrTc0TUJ5mByyVNv/CTRjzrl2FvGULhmK/Tl83pIjQMz/8452
	 HmQndDK/ojzhe8cy/qu+MPEKRMFzeH564a/ABT+yY4veAjV23ysUIlGgxZM3QBxQHpEoe
	 DmbuyPTerSYAdIFZVlbLlnI1NdlO+GsHOlGiQseBbDnV0O6ZQqFjfRNlZ8zFPnMJ/5Zk0
	 5H14fDUnJO4GaGmFddMEs9x3FORTWaNjGIaARLZElLksGimCDooVMtbS0F+Br38XQ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
	b=4LKcG6Au4N935oEiJm16e2h3CSexAGi3w7qlistWDrdMUS6alioEua4K5CC9Bs5bJjHL
	 aLQNULJ6orzK1hl5kyxKhx8Qkpk3jhRIpbh5MNrfyaZSf0iDenesGERtAVxrCFw4vcqIr
	 zkN65TPs/8ST0S+f5kCdR3LHqeA331ebfroJmbQubrPW+Zm6Na0G+IKbjTZFKmz+RpIS8
	 T9QZwmq9HjTrnvz6apxI0J17vGSKQ7QTB4Ip6iyAV6E5UIUJ3GOdnpdNoqMO1hdLJbGC4
	 qalaeg7D42Pu/xUD7oZexbJw2C0TYWLDSZrmKCfu7/F7Y4X0TVEzDpKp3bmHr7R8hlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UVas2gLj;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB40606A334
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 18:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB40606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UVas2gLj
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2291059eec.0
        for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 10:44:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798051485; x=1798656285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
        b=UVas2gLjHl9Rbeiq6M4vbjjuEXkopO9fxgZx1CSsxABCLNswyHlkaAAhCk9JNxHg6D
         Wdh91miGeEdoXI8UgxbCoKaDaLnLB7REBN1Np3tJQua4SlVSKGcF3j5avQwgFNrCbIPZ
         6Yvqqxxv20N++qIH94Z2LW/evCtsl4pj3isGQizLYQdhulQB327UvkVvBYYJDSCc4bP6
         JDNG5gBUIYx2PlMEZ2pYP7ftb1Uc6QfRGDksFWFysCcQz8X+S/zl3+W19gVeTPQUnl1C
         W1xhAoXlE8len+UsEWb5jUkdKoE35vdptNRxkMeBnikevdur7iAKv2oT/PmHyl0BBX0h
         /mrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051485; x=1798656285;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KxoNDmHAhZjbTx7q4NfDKwgsjDcl4Od12jON7gsSp9E=;
        b=Qua3ZYrR5/0F8vtBdBo/mwv6YgTl2bO5i38/GuQpnOqge/P9D7Erel8EsDs3hpomV0
         oNvyohogM6n5VPP/wDt5OiPVOdx7ebC2v++Tb2AWyYL00d86/3Uv3tr1lpcoDxaanrnE
         +uZqDRoxDagpA+TDCXij8Ewq61jdXCPCC5EetYqM9gKb6rB6waPWX86WJwAdDjSn30o+
         gIeZx1NuLJyBOHYKRVmmqfGYxK4wXqjE61ekeiKKMyzqRRhISN+723oJBMxTtBMlBoBu
         MvwhRV96Qpx35t5y4l9V4yQ7nac58nNfxe5eQPFUg8MqenHZ+i5cvWROH8+2+dGhZWmt
         xLFw==
X-Forwarded-Encrypted: i=1; AL+hErGK2Q3Lm95/R/bxSXjLU/eT7IruIs1JwX0nBYoFrrXKj4adJ2slQERb/9Vw8VNTT3QgC6mARuyHmA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFKqxW/gLWTO8ZLZYgsehMivucOdYhDK7b2HJGes4ZJKB6gDOIa
	k8E6+lUV3ApsWpnxN9etTJlzzwB0ckzaqihbBJ1W/bxF/fsetbn3S9Gbg9oLGmleklY=
X-Gm-Gg: AZFdTZfTnyq2SjiKvlFpLu3CURDgHeDBrXc6oXGD/vIPB8uAjq8nrR2OUGOWv4xMHAk
	1ZwKtotACyTUSu4IBKE5UIkCuPzO9HpNsL5FJ9S2IyEvNzhq51pHftb643ovLMFmhub1Dsx7B2O
	XaMkn6FewZVDHaExePcQWlFYyhZ8MByDgXWyRGad91NrjxwOopTb0JTBYSEKu+q/3m1eE+uhRXU
	VFpfsHfcX9YNTEyq+bHGtiNAFvo1HMolircWWGxS4MtnWYRqZPvM7wtpBJa7pi6mlyOkr28T3qY
	48BeZT00bfc/xJg5alK+EwOCi7/nDxKNLXjjdz+P5mDKgDJefkngMb5ImBL1/9jyjLQ78Q9xNQT
	NXYFH1cjWFAnHwgdr/kax53k/dmSTl6wXJJ1b2rSTsfiFqPs+Em0w5a59ZqWYedk5WR3j1YdnEc
	apcJPCr36yuTVLJPk9kAjI2RApMQ3OJo2EadJZ09X1Km5TYG/fULW92g2FlmHVbFNi3yL+30iWD
	qbJJ45n/uUBrVi8RR4eQhOTNrC9yv+nShEdjj+gKNHpc2TB8nTY8AeyLusYeYzUxSR+vMLcq/3L
	1tsi7eeJzJwahrtK1L81RLH/MiAlAsTUOkE3wUyxtgmHtzwz83ev0+Oay3SZrMXCYzEPdkbys89
	shf9B4MNo3qK/hvOdmp9HDBhxIc2rfgZeYQeW8mFAMuNEpS699vffLfiPWVkiNZMvPwtlLoU0
X-Received: by 2002:a05:7300:238f:b0:38a:5ce0:3919 with SMTP id 5a478bee46e88-38b1822abadmr8746528eec.7.1798051484771;
        Wed, 23 Dec 2026 10:44:44 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm18299837eec.3.2026.12.23.10.44.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:44:44 -0800 (PST)
Message-ID: <7d3e0b20-f455-4f3b-af16-6d11f85ffcbf@kernel.dk>
Date: Wed, 23 Dec 2026 11:44:43 -0700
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
Subject: Re: [PATCH] io_uring: defer request file release in completion flush
From: Jens Axboe <axboe@kernel.dk>
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
 <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Content-Language: en-US
In-Reply-To: <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 11:43 AM, Jens Axboe wrote:
> On 12/23/26 10:02 AM, Ruofan Zhu wrote:
>> __io_submit_flush_completions() holds ctx->uring_lock and calls
>> io_req_put_file(req, true), which can invoke __fput_sync() and block in
>> a file's ->release while still holding uring_lock.  For FUSE with
>> writeback cache, fuse_release() waits for writeback and the FUSE daemon
>> needs uring_lock to process the ring, creating an ABBA deadlock.
>>
>> Use deferred fput in the completion flush loop so ->release runs after
>> uring_lock is dropped.  Task work still runs before returning to
>> userspace.
>>
>> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
>> ---
>>  io_uring/io_uring.c | 12 ++++++++----
>>  1 file changed, 8 insertions(+), 4 deletions(-)
>>
>> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
>> index e04c869..43e2353 100644
>> --- a/io_uring/io_uring.c
>> +++ b/io_uring/io_uring.c
>> @@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>>  	bool drain_done = false;
>>  
>>  	/*
>> -	 * Drop the files before the CQEs are posted, so they're released by
>> -	 * the time the completions are visible. Not for requests that are
>> -	 * requeued or still referenced, those aren't freed below.
>> +	 * Drop the request file references before posting CQEs, but use
>> +	 * deferred fput here: this runs with uring_lock held and a
>> +	 * synchronous __fput_sync can block in ->release (e.g. FUSE
>> +	 * writeback) while the FUSE daemon needs uring_lock to make
>> +	 * progress.  fput() task work runs before returning to userspace.
>> +	 * Not for requests that are requeued or still referenced, those
>> +	 * aren't freed below.
>>  	 */
>>  	__wq_list_for_each(node, &state->compl_reqs) {
>>  		struct io_kiocb *req = container_of(node, struct io_kiocb,
>>  					    comp_list);
>>  
>>  		if (!io_req_shared(req))
>> -			io_req_put_file(req, true);
>> +			io_req_put_file(req, false);
>>  	}
>>  
>>  	__io_cq_lock(ctx);
> 
> As far as I can tell, this regresses what aa001b5a2660 fixed. This patch
> also doesn't apply to any current tree, fwiw. I think the best way to
> make this work is by passing in ctx->clags & IORING_SETUP_SQPOLL,
> potentially mirrored in ->int_flags.
> 
> And please generate this against for-7.5/io_uring.

Forgot, and you can't have your email From be a different identity than
your Signed-off-by line. Either have them be consistent, or add a From:
line as the first thing in your patch that is the same as the SOB line.

-- 
Jens Axboe
