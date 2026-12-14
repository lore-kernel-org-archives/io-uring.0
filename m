Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257386;
	b=5lA8f6yxBCWCFBpN0QOkwm1Wf7y73srP7cO7fP2nTlOuS8zsnYESye9hDVQFu4FDzE4w
	 mQ1XQtQhfG6Y5GTeQe+jvDJ7WCgQaJYk3z+TT+NzSk/BwyM3nbsHvuhsQOOBDRC4B/Kx4
	 G5rUxfecM1EKx2/16G9+XrsFlRmWAg/YrQO3ku6bCaqOznYf6rLwafNbEL3/DHFPaQ4YI
	 7xmj6JP4bRPF4fKOg8ZaopO5NiWFfUJkVcNjXkYRt6God/Dsxbmnska1lBPMI94wqubZ8
	 icakKKEoERQQSX97vmEskG9Xd5ijPAZxUFKHOC7dSvTt+xezx4H7u7QBzE+3SPV2nww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=7MgFXvKfSJ8hLIIXp3AIyalvOOQTWM7sbztZDutBqAQ=;
	b=VXrrlKfQl7zZdandw1BiQ4Xras7wVCXrNaf9rqhC7b8lhXNtzxVZEfoVx8TwOSS9pAtu
	 xPh9fWou6cQLpaWCoyB4NUK5ghz6vJRO8fCitaOwrM+xzpE7dBxrlRA6RDNoSZYu7UMxs
	 gGjF5lO+zy6CLsd9cMWKLE88QFEAih1DTwv4xGytZcKyDPfe0yjTz7Uf33WdyBkBAMq8z
	 yFJqSy6OBBddfe+5Y1A7WEt8YCPMpCv1kwKocqCyzWEBTv025xVl8pt0rBlUtz4RzUA5u
	 HAAgnCWJKvxiwV+DUItRo8IZhRYsXZjRvVFlnrpiz4pyS7iZOOe7PCap/9bQYMmD5/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CZuIDYa8;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CB9606A331
	for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 14:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97CB9606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CZuIDYa8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386ab9ab619so5687533eec.1
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 06:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797257386; x=1797862186; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7MgFXvKfSJ8hLIIXp3AIyalvOOQTWM7sbztZDutBqAQ=;
        b=CZuIDYa80AhEmDbp2Ppv9PBqx2jkTs2y4tH0emXYQmN1+kqCz4x+rcRDuLdRhucu/A
         fBbM2PtNRwjTs3qssxFAerjIMiz3LAusaTzyQHWW2JaS374ZHsbm9cKDOoNz+OnFiBj5
         ag7EQ4w0YjCAmidfsA8QW/duqdySl7QlJSHQDNO1CbA4WnbkEc37V6vYk7phobjQx1Q8
         QtdKbb0t20OBf4ywT3qHfTxT0eOH6938SwMWCd8kR4lCrap/8g72ROSHHz06E7L6yWz1
         sHEhalbr1Z6Y3/gHNIqDux4ikYE5bKmOBiNQ9QcJHW+9724lXex63bOr1ZNaTbIaughV
         U5yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797257386; x=1797862186;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7MgFXvKfSJ8hLIIXp3AIyalvOOQTWM7sbztZDutBqAQ=;
        b=N/uJHrOfdvEebuWRyMIsn8u35Nxhyv0WHme6piHanb5XrjqSc74b+ItF4cfCp6xElv
         jsQ9UHFr79YJmTyDyIdtLtHkLhGF+0FR5pqas/SSw4rfnkut/oPS9nb4U2gHIfxOAeIz
         80s3Yh/hRi6gAlfHYF0atVqGNFmMIBPIEsTriFHf0enSyl9NCFflhB/60p/j8EQjGdo5
         x3J/6Mg62gyinRUMbYgZdHmG0XFHk7HuKWy/uNb5ND4reYrFPZQYBqn2rNOkDN+Cqt2M
         B6+NgXdBEXNN+YOhbD9lKYMnKffl9gApELHa+h57Hma1lUianaSRYgQThZu35QNf/FSM
         34XA==
X-Gm-Message-State: AB4q+uEPU7k2CD9/HfkBIF6QyZmTXCssPjyWtFa+rIhYeJQKbGQd5AL9
	OXbJCS14sMVpRJCrNPn3z8hjmvPffDaRshqxdOEhxnwSiRpXce4P7EC9/2dnJK6M4JLCu5t67G5
	q7RpIK7U=
X-Gm-Gg: AZFdTZdbIOxNGJLMJvnY6c8FLIg5knT0DAxxDbSPqZ6NRsDIrXwo2Wx37uH5DgM3TcD
	6qiGmpkwbGYPC6qfPrkc5nppHzMLHFEAGUB6ZQ4yTdtZNeWbXniR5juvGInZgwhUtvm3i+fMYPm
	XWfRqWi6MzkuAH5Wz+VV8Na9psUL2DoZUhe89yqKgsknu1SJbVxlJ6fDR6GsOf8++OW6lT/ixit
	rFN0X5Ej9gRnz12LjeIb/6VuKT+uPOVejlOeaKP7D5TFbFk1LZoGpgJi5RzoCCN6P9oa6BDZsIZ
	B22SRK5VkJw4FX6kt8q5Ex3V/z5cDPfUfshoy/lH/0so9AJwRukGHDNBkeycnVfMB+0C3eq9ifC
	glucRCgWm9mKVSri6B0lU6oSD1+MjPZJaghgwNKh/cLQ7mNlBofYiX/CmILnpl688FT8B3P9Dkq
	bEgbu+uyXOiLMhHaxYi2XYZWsbWnmjTFHAuRX9Sa/Gi9mH/Vnu1Yz9toCExaUv2YBuzJCvqqJAO
	i8qgOvR2rlZIj+cGBgHIZ8Ts8f2AG++FG2MyCa73DF4Oc4V+mTYgSJ+oKoflKBla0N9tQKy52ev
	wPHZPpRDMxDnKUcCAbfnnFMzCDGiAJfaDOdfLUsY7T5JgoRZBzB+ckyLIgialHHh+vZG1jF1+6z
	4nAswsd+yMa8VxosW3zCPzbuAGOSA/DAfdVGwTqzV0wbBD0WM
X-Received: by 2002:a05:7301:7bcb:b0:387:43ad:1d4c with SMTP id 5a478bee46e88-389f6313cefmr8041851eec.7.1797257385633;
        Mon, 14 Dec 2026 06:09:45 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b77b0bb1d7sm2404066c88.3.2026.12.14.06.09.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 06:09:45 -0800 (PST)
Message-ID: <2c294f35-c40a-4a2b-a4fa-2735dad26905@kernel.dk>
Date: Mon, 14 Dec 2026 07:09:44 -0700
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
Subject: Re: [PATCH 1/2] io_uring/sqpoll: stop SQE submission during teardown
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261210160535.54513-1-zhaogongyi@bytedance.com>
 <20261210160535.54513-2-zhaogongyi@bytedance.com>
 <5342e532-9935-4106-b8e7-b39e69fa1a0d@kernel.dk>
 <26e8f0fc-d07b-4012-a33f-8b6b0251fcc6@bytedance.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <26e8f0fc-d07b-4012-a33f-8b6b0251fcc6@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 3:08 AM, Zhao Gongyi wrote:
> Hi Jens,
> 
> On 12/12/26 5:14 AM, Jens Axboe wrote:
>> Blindly tossing in new members and not paying attention to the struct
>> layout is a huge no-no! Please check and think about this, there's
>> actually gaps in there you could use. As it sits, you're blasting state
>> across two cachelines that was a single one before.
> 
> Putting the bool after int_flags pushes the read-mostly group into a
> second cache line on x86-64 with 64-byte alignment. I'll move the flag
> into padding in the submission group and check the resulting layout
> with pahole before posting v2.
> 
>> That said, I really dislike this patch in general... And I have a really
>> hard time seeing how this could ever return into a hung task problem? Is
>> this an LLM thing, or is this something you actually saw in practice? 
> 
> I reproduced the close-path hung-task warning on 7.4-rc6 in x86 QEMU
> with hung_task_timeout_secs set to 60. I used LLM assistance in the
> analysis and drafting. My earlier explanation in terms of mutex
> starvation was incorrect.
> 
> The original syzkaller report showed io_uring_release() blocked for
> more than 122 seconds in io_ring_ctx_wait_and_kill(). The report
> identified the SQPOLL thread as the likely lock owner, with
> io_queue_deferred() under io_submit_sqes() on its stack.
> 
> In a separate instrumented baseline run, I measured a close-path
> wait of 71 seconds for ->uring_lock. At the 60-second threshold,
> the close-path warning appeared in 2/2 baseline runs and 0/2 runs
> with this patch alone, with six minutes of observation per run.
> I saw no close-path warning in the runs at the default 120-second
> threshold.
> 
> The stacks are consistent with close waiting behind a long SQPOLL
> submission batch. The eight-SQE cap applies when the SQPOLL thread
> services multiple rings. With a single ring, the batch can run up to
> the ring's SQ depth under ->uring_lock.
> 
> The stop flag lets teardown ask the in-progress batch to end between
> SQEs. The batch still runs its normal submission cleanup and commits
> the SQ head before releasing the lock. percpu_ref_kill() stays under
> ->uring_lock, and SQPOLL continues to reap IOPOLL completions.

That's a lot of LLM word salad again. I'm guessing you wrote none of
this, it's just copy-pasted from whatever you fed it that I replied
with?

Let's try this again, answer the question as originally asked. And none
of this LLM bs, answer in your own words, getting a little tired of
these stupid games. You're wasting my time.

-- 
Jens Axboe
