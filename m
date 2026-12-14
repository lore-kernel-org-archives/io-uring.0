Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797277469;
	b=NT5eJh79a++YVXcRxoFIylZ4dlK1H5fWjvz5XeO3Ive193SrGsWnVUcAcSPqy2uKxj8R
	 +3ASkRjavFW01LXrd0N6SOsS2xD5XsJCoHaVR3EL15w3CtEXF9b0LP8QxDjmqDSXnnbs9
	 nlpfsHGWSIGNpbtTmYSVgJ9fUFuuBuUHFHBgq/lMaIy/yOMZb9XxtMaqHNsPNxoRboRvw
	 RRyrAhLuWMfqc5Epeq7duP9D4/YMNtJuijeTJ6NNJTX83UZHzMlilIQIxaFl4IYObT/c0
	 9Jso7Snfx8kZW2zh7Dr7ihaOkCkNPWNVn3n8qRIJE8/cmsxQs52bmjzNgOgZGBCBYUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797277469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zTLlgcCoiSYOYJJzW8RISUYveLZcry+Jip/YywvIKcM=;
	b=tijOPP7cRUcB+kJsDiGBEZeZObTqxhrQ5sw7rh8yy7K9w69Qzv7GmEsFbFPZkMIaPQgj
	 YFkS2OrgY43XLDvkfEyeWO1JQewqdYbxNQ8qQ2hRmNC6ZYgWo9zRWhBnSVVhgC2dgMbrF
	 Fzpn9EQoin1ZGQ0Lwmj/xxeKvXNPLdBrD3x2Xo7BkQP5kaZ6rGcrM9pUOOVBsYh8Fk99V
	 z3SF+mSiwffzM5mApkDQPbxD1/mcA2/KN/Cz9B+h2ZV3ARwTjxgiyPgBnlTm5iJpjYc6u
	 jX2Hc9cURCqfrxnb6xUC0cW62FnjWM1mh68wIuFdpaP9vDGYc6899m53e2i0NWcYQWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sAHLS6mD;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F36EE606A31F
	for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 19:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F36EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sAHLS6mD
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-15ea896ddc8so5003948c88.0
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 11:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797277468; x=1797882268; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zTLlgcCoiSYOYJJzW8RISUYveLZcry+Jip/YywvIKcM=;
        b=sAHLS6mDJOcqgOJC4c7DJ41jP9fD7Xzc+4LqTBlxp5B0JTZOjuf8swvGhP3RCYl+Up
         yMp/rgdPjRZiHLN6f08T0nkp2HEmWRTLXkKJ8PfA7jTtlEULdIVfYib2hTUmMj945onR
         NYyjINs2ZDbPfXwo08AQMUmXGtE+NWdRQuA3IgvyVsx2fI6nALD+7KVlI5taw+hf6Twl
         gGQVe7LPdCBReOZTwDOk84AyEf0oy+ry2amlSOqwHY3eZP6rO1nsnUwgLtNqrYkAJz2w
         +3Q739etBLSZ0U91YArgpdciDqudeGuJ3LECcWDoYq25uo3bGKR6CG96RKKX36fO+/e1
         1Y6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797277468; x=1797882268;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zTLlgcCoiSYOYJJzW8RISUYveLZcry+Jip/YywvIKcM=;
        b=HfXzsDdAlwZY4o8uiut5/xgll+GGZMFrCzbNTh84TNGZN5vDq5Zo7suc+1av5PdXbk
         IbM5cRP9rQ3peUsJXXDXgy0bjqQDSzVkESVzvn2cm2remG+gVyCq3ZrZ6PISSQASm3jN
         PZ8zTcWh+KrRueokCDIoU6LHqXck3h0HwjaVjby8N/Yi4D6YjItpysYkIeVyxYt1HeKO
         S3tv0RVG0TrtY9IQgmh7arBT0drmyk+UBKUhO7cGEh/vC60Ggk8D8uUbZk8KtKnwv5bS
         ddLTEuYHSznQHUe9DkLdINDsZhnDn8KNAo/64e6OqfvIaUxtyVBKJolGFVMA9xZ2eSWc
         Y/+Q==
X-Gm-Message-State: APuU4Z9Q6KduzJmoJDEsib17BF+SWEJvRycBOo1q/0v+jhyG5GUuh/wp
	nPpRcn9w9d/uD8X19bEEw7bbLMe12ENBD5BfUBSkVLTylx2HaM5+WzXGgtviHu0ZPVWEBCvtUsw
	v/Rbjp4c=
X-Gm-Gg: AZFdTZeI/5yU++xq+7YJ805ahXw6hnvwyCH5O/4TusA98vLqCchXAiH4Wwh66Cez+Jv
	Ec5suWiNMzvvUny9I3puo051XWDFbU6fuEjT7bz6JD7GYuF/uJaLs5YZ5BFxJr0oSDg10VZ9hMR
	YMFkMXwRSNpbwggmKnurSGgmvozaJsVmjQwU0jOo/6sSJyCTJXBElsTRE86/WwaKvhrCbf1+Yb4
	KUddTomGQRoeKgVtp1NjAxlwoF3J1LKI9vXfqrZCan4nFopFgQrC5IKJ3Bov2n0k25Nt7Ai2eM8
	60SgZZQF6/vngYxF79eyUiHZtSBLhr/5xTIl4bLOOyYzps3TCYhENu1xyxKfEAlVfzPag3aMzNR
	i+XtnVzefZDJnHrc0yxqs8qMn31j24RCTaHN/KgH0l2pEzlGFz29SDTnUstiMuAwo8waAAg85MM
	OzL2ZXA9584jaFpKq7ADg37b7WmpJYTUuR2bKN/ZRxQH6wjGde9ZF8FouhQPHEfBO9PPT+8caRU
	cIIXF9lFraiJxOjfFtBJdclnHQOIKuZZQls0B9HrvabqE28Lxdep8YPtdXa36xYoUrhCocIr+on
	xrxOjRw0PDhyNzXOmXKQBRxxQ/WpOQEcsnUEWPwuOxxLZvAVRjthTTG+7o0x+bPHRRc1fGmHIfV
	VA2I0qgT29Y43fxfF+kFdrpBQS5gX1cVipnFjQCNjS6qbWgUN
X-Received: by 2002:a05:7022:b056:10b0:1b5:e38d:302b with SMTP id a92af1059eb24-1b6252bbfa7mr5493966c88.27.1797277467902;
        Mon, 14 Dec 2026 11:44:27 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b77b0bb1d7sm3949565c88.3.2026.12.14.11.44.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 11:44:27 -0800 (PST)
Message-ID: <157206b8-b383-4e91-9454-f77eeb0cf6a4@kernel.dk>
Date: Mon, 14 Dec 2026 12:44:26 -0700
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
Subject: Re: [PATCH v2] io_uring: apply worker limits to existing task
 contexts
To: shaos <shawnq1@163.com>
Cc: io-uring@vger.kernel.org
References: <20261214055755.835153-1-shawnq1@163.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261214055755.835153-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/13/26 10:57 PM, Shawn Shao wrote:
> When a task attaches to a ring with registered io-wq limits,
> __io_uring_add_tctx_node() applies those limits only when it allocates a
> new io_uring_task. If the task already has a context from another ring,
> the destination ring's limits are ignored and its io-wq can exceed the
> configured maximum.

The problem seems legit, but the solution is way overkill...

> +	if (tctx->io_wq) {
> +		unsigned int limits[2];
> +		bool limits_set;
>  
> +		mutex_lock(&ctx->uring_lock);
> +		limits_set = ctx->int_flags & IO_RING_F_IOWQ_LIMITS_SET;
> +		limits[0] = ctx->iowq_limits[0];
> +		limits[1] = ctx->iowq_limits[1];
> +		mutex_unlock(&ctx->uring_lock);
>  
> +		if (limits_set) {
>  			ret = io_wq_max_workers(tctx->io_wq, limits);

This now runs on every call, not just when the task first attaches
to the ring. That's a big NONO, for obvious reasons. Please ask your LLM
to not just come up with problems and solutions for said problems, but
also to factor in whether the change makes sense. Making sense includes
things like common sense items, such as "is this a giant hammer for a
problem that isn't really an issue". That then means thinking about that
aspect, and efficiency. Now we have:

1) io-wq is per task, not per ring. With two rings that have
   different limits, the limits of the task now flip to those of
   whichever ring it last submitted to. Before, the last
   IORING_REGISTER_IOWQ_MAX_WORKERS won, and an application that
   raised its limit through a second ring now gets it silently
   lowered again.

2) Limits registered on an SQPOLL ring are only meant for the SQPOLL
   thread, but they are still stored in the ring. With this patch,
   the creator's own io-wq picks them up when it registers the ring
   fd, as io_ringfd_register() goes through here too.

3) A task alternating between rings now grabs ->uring_lock an extra
   time per io_uring_enter(), and with limits set also the io-wq
   workers locks. Dropping the lockless flag check doesn't buy
   anything either, the node is still added to ->tctx_list after the
   lock is dropped, so a concurrent register can be missed just like
   before.

If you're doing a v3, please actually look at the patch yourself and
apply some common sense. And ensure all of the above is addressed. If
not, I don't want to see it.

Apply the limits when the task first attaches to the ring. Do the
xa_load() up front in __io_uring_add_tctx_node(), and return early if
the task is already attached to this ring. Otherwise apply the limits as
before, with the data_race() flag check, whether or not the tctx is new.
Something like:

	if (unlikely(!tctx)) {
		tctx = io_uring_alloc_task_context(current, ctx);
		if (IS_ERR(tctx))
			return PTR_ERR(tctx);
		new_tctx = true;
	} else if (xa_load(&tctx->xa, (unsigned long)ctx)) {
		return 0;
	}

	if (tctx->io_wq &&
	    (data_race(ctx->int_flags) & IO_RING_F_IOWQ_LIMITS_SET)) {
		...
	}

and drop the xa_load() from io_tctx_install_node(). Skipping
io_wq_set_exit_on_idle(wq, false) on the early return is fine, that
is only set once the task has no rings left.

-- 
Jens Axboe
