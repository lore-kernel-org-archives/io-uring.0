Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890445;
	b=y9NcWrLkui9etmm8H1G0gZSTBzDE5j4yesi34rwWhK3YBuHaTCQQoB84RHCHiGTKeluy
	 qsK1fLYMDSzhJ3LSToQyecVifDq3bQ8mJRjyPnUZGgFKZjVp2Mzku/8IKc80h0usiqkuW
	 lo5BTggvaJbIr1JimEqtP7iUw8aZ3bmKOeeuPDm5oc5mrPObp9jNk2vI9CO4f1Yc+NpV3
	 4u0GFnq4NyFueulgWIBXWxBx8tlermIlePnV5HaMbMAe7/oqLB/t7l2PHoD8iSTa9ge2C
	 vGhapc2rw2RrANfNIDwDm1iC83HnM+F82rofEfqfcsoeP4IphKSzbP9XJ3QsTzFksIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=T/TZJI2cYVy+eWcQGap/iJmjgY0ofebiEIOevRcL/vE=;
	b=MgcHddSELCU//Pc/+p3UvFWLeqx5B5/Q2UBomvSwxS9Ous5Fl4nuah4B7n6bkXbS4+rj
	 3aezg1dxWJ5tGPFMzzxGccU2Mmxnme9JitRwx3RhhQ7Pn2s4XVImg3ZfYJ0lhHVJ+ZcjU
	 TmkbKbLWi+bfnfutvSkRv+RQ8/YtdLbuNGu4zxerP55QZNJqol+Pt/uB6tVEqEtw1XV/O
	 Xf1s7RBvC7BI47Zv53czYVF7q/rlqLrTLlckyyGBX28RK7F4xyrBQHFSFY4Wz1YRFBFN1
	 18ECcXoXsC0nWB69s5PiX1k5RONZRUA+QWma9pj+38CtizlZfsRX49t16yn/Nu5H56g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qY94XSpD;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8917B606A31A
	for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 22:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8917B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qY94XSpD
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so1226325e9.2
        for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 14:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797890444; x=1798495244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T/TZJI2cYVy+eWcQGap/iJmjgY0ofebiEIOevRcL/vE=;
        b=qY94XSpDd5ep1L3dIryy0PHiuvdUCDQVyuGuz/VCmBpAhRVzwU7kOv0fvKMZ47lZNg
         NA8RCI4hd7lf2ABMRGdv4Bns5067WHNOj/HwTlSPMYunduRVx24MqZMYYHqyeEIckHua
         mPJCgTzaWghqaPBYL7leZMd5R4MgSXvZ4x5L39xpomVdvee1kgTcP09u02rGjZORkgnw
         VZegdT92UXgR6wEcBksGwHYqyYJn3CIO7DuYg75J+LrIkcQzjo9s11tMPf7XbE1p/wtU
         uQ2FrDt9SmfbagPNMeBd4MS7mdPV5Xkyi1O2ENryCMcRicaCXOMkSrWzyRhzBciThqR0
         qvfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797890444; x=1798495244;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T/TZJI2cYVy+eWcQGap/iJmjgY0ofebiEIOevRcL/vE=;
        b=NwPCe6SGxiH4YFCHh5OwiDWYVHBqwlkmimlRYLLTzJ3VmuWBLNg9TTyXPmYmynyQlz
         akecne+duH3oD/+ReCtxDO7JVAHvsPcI9LWEH8DqqjpI3fUu2Ar1o9HDn67tDtzXFP9q
         yzax7b2T4wPcN/5yI1DF9CpIfFw8jgfsXJ/b9PDxMaEPrt3Q/FJah50D6d5DeNG0tSMg
         qEw1SLgVGJwlGnGbz8A4zN331IuRLztiYDV6a6EFJcTwXAAlEi7p1BuSt9KQeHDEV42s
         ly9Ua+hMxUjFM29xU12Iw7s8se1D5Bcqsz9Z51wic49BKqBlYei61Dp9U/meCBqj2tXb
         8PlA==
X-Gm-Message-State: AB4q+uGdW4w/gmayY+VQ5riZUKp7FawFHbBbxZwiQjKaIjZ9+PZ4w9lt
	46nH/vNwy2tVu+CaWSLLtwOJajbRZqK4xer4hwfjcm9hQo1fTTqyEquu
X-Gm-Gg: AZFdTZcuopAOfeR9IVg0uW9kQ29LmXaHsnP1nQTpWTULleQ8yIyx05OSyfCTPDYnjq8
	54yrwyp/uNu9/wLJZhhP55np7iQFG5ROxBlgHdIMmIx3nIYHD8WKbaAbgikdOmT6oAlsY1jUoVQ
	z7B03L2WJHRjAvsCm7DCoIiRWTS5GeirznPIKM16IGuQPTD3BL13R9Sn5htC9jHLkUj9Fexe5P7
	FMt1lHEBUDmOdHmt/QvLoFHhHvc2m9va3oOmdNguPyKQ8QBnHxdZErgJLLcwFfokzdGz2h6IaEL
	vpyhpUko9zbNJC0rLAmU8hebwbEUzHidfUkUH0bPbw7/4ffhIBAz1/PtyhwmKgJYQ6od6NOpJXR
	YWYinrZz0sAOBZHak8Qg+Nk4Lk+F5yhDtmiMCxXGkOD4o8puReXgT4U/dJW4cpTtL9wUuWMFVQm
	bDvGFGqcadMRP5WiOEtm+SW3zTkMohH8uInrnhWNL4gHhQDgnNq8sPexpjKWBmruTxks4xLdDnC
	lFdD4cIXn/RB43IhD6VqMONe9adLQAojA5EyDwLIbOnHSgEBkn/1eCvFsGzEhMbBg0uDA3xsIT8
	RSrwqCBZWoi8OCmX6jH4wft/x/KNEn5QChvb/t/negtEEM0/r9dZEv7JvoB1gfpaZxb6MR84vQD
	QNHkRRPBt5q4t1zqcjUeOoFxoxTZrqeMn8RaMrMhW9ATpcD0GEu+6OfTKQeYwRa3KlKOtX292tk
	M9hmumCufdvVRkBQhYWBiR8km4
X-Received: by 2002:a05:600d:830c:10b0:4bc:9068:fc4f with SMTP id 5b1f17b1804b1-4bdcf8967d8mr1487195e9.17.1797890443976;
        Mon, 21 Dec 2026 14:00:43 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm191409555e9.4.2026.12.21.14.00.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:00:43 -0800 (PST)
Message-ID: <f5ad8e7e-d0e4-40b4-8641-89937bb49fca@gmail.com>
Date: Mon, 21 Dec 2026 22:00:41 +0000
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
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <b0cb0386-6583-416f-be1b-48bf870cdece@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/21/26 20:41, Jens Axboe wrote:
> Hi Linus,
> 
> Here are the io_uring updates for 7.5. This pull request contains:
> 
> - waitid updates: add multishot support with the child state passed
>    back in a 32b CQE or a provided buffer, add IORING_WAITID_RUSAGE,
>    and hash requests that wait for a specific pid.
> 
> - Add IORING_OP_COPY_FILE_RANGE, which makes reflink and server side
>    copies available through io_uring.
> 
> - Support fixed files for IORING_OP_EPOLL_CTL. More of a cleanup than
>    anything else, not a proliferation of this API.
> 
> - NAPI updates: per-ring busy-poll budgets, and IRQ suspension support.
> 
> - Add timeout support for BPF event loops.
> 
> - Charge the remaining io_uring allocations to memcg: request async
>    data, imported iovec arrays, the ring and task contexts, and various
>    per-object allocations.
> 
> - Wait path optimizations: split the no-wait case out of
>    io_cqring_wait(), set up the wait argument in the slow path only,
>    keep just the task_work check inline, and only run task_work once
>    for DEFER_TASKRUN.
> 
> - Flush completions in a single pass for a lockless CQ.
> 
> - Skip the async msghdr for a plain send.
> 
> - Add and use helpers for setting and clearing request flags, which
>    avoids store-to-load forwarding failures with clang.
> 
> - Avoid needless NULL checks in the alloc cache and async data
>    allocation paths.
> 
> - Pack struct io_kiocb down to 248 bytes.
> 
> - Fail requests with a negative result in the core issue path rather
>    than in each handler.
> 
> - Process exit cancelation fixes: let io-wq finish bounded work, don't
>    miss the last completion when waiting, and skip SQPOLL rings in the
>    group-exit scan.
> 
> - Read/write reissue fixes: don't reissue requests that were issued
>    blocking, and clear REQ_F_FORCE_ASYNC when reissuing.
> 
> - Networking fixes: cap a non-bundle multishot recv at the remaining
>    limit and per invocation, restore msg_controllen on a compat sendmsg
>    retry, recheck buffer exhaustion before continuing a bundled send,
>    and don't retry MSG_WAITALL receives on SOCK_SEQPACKET.
> 
> - waitid fixes: don't copy siginfo on cancelation, and flush deferred
>    completions before posting a 32b CQE.
> 
> - zcrx fixes: reclaim returned fallback buffers before failing with
>    -ENOMEM, and check the DMA address alignment of large rx buffers.

I don't know what went wrong here, but this pull request contains at least two
commits that were not signed by the designated "maintainer", change user
visible behaviour and/or user api, and were explicitly flagged as something
that should be improved first. It's also concerning that a fixes tag for one
of the mentioned patches was altered to nonsense, which tells me that it
wasn't given proper consideration. I believe it's not the right approach to
hastily change uapi, which right after will need to be worked around.

-- 
Pavel Begunkov

