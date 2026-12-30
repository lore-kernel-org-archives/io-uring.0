Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591107;
	b=ODtZ2k2r39jh6O8f9bZCFE3j806VUvF7tt2hO8dAUqV9YCwBVmGXFYpmEGcs9pcukCsY
	 r087dccY01TripXRclHLjglcQBraPOemlxdnvhrpoJLgDES9sKk86nzTAXFKBuTtRTwA7
	 8SB8Kdtyc6oC4eIWI3bapCPGyx3GX2otofOjbdfATBSje82JU9Tm9xKhYbZ6fKHnnI7J0
	 1xz+NtYwSRpjIx88ndRbyntNb0ThUd37rS8YY0pwaxEbWbw0pB12sD0bx4VWonyxgR4aT
	 Kr4+p0yTUroVcS0/fB8CvzyZTeJxxubO6fUUaBjrSDO/28JmlJqMyutPznEWTPPLh8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=r9vEKl1EKa013/I5pMP3xYGKTsO720oSJvlFOucLd5I=;
	b=ECfJQAUMDO7JZNHHQW5YwbNukMPHyI87gMz1zutgLW80dzuDoxTitCYic0woSyYKlnPC
	 dRxzK3OJWcrJfAbdKfxUPIvP0iQLcyZWpuRjVpIuG+ISrhr8cDe7rvlM4hmazidcbUyur
	 4FyYJyvFnB+Ij2RIOVnjRHm6UBeGh3ejBUHalxRvxkDG4Ec41wSMcEbTGorn88L/NMDvG
	 Gpm88A9vYxf72+dwWtrgqSmadX9Ub6uJi4KPNe1jVhuqbzU0MsmHnZdTogZszN+NRbxO8
	 XxgKnyxk1HFgs1pmH2o8EurAmLKQleJCMUMH6eMAimB7XUD/tiZD8yiW65Fhnsc3NvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L5Zsr9U7;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B790B606A31F
	for <io-uring@vger.kernel.org>; Wed, 30 Dec 2026 00:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B790B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=L5Zsr9U7
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b589050416so4920058c88.0
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 16:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798591106; x=1799195906; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r9vEKl1EKa013/I5pMP3xYGKTsO720oSJvlFOucLd5I=;
        b=L5Zsr9U710cj0ubeSU3tHcOiOVEUGB6aUdUeSO4IdVaqrjWRdQ63znWZPlJgU853Gq
         P9tlRrLfJ0xy/e0Ttsg3eXzvAbx0FEumyrTTkz07hMvAKLi/esKyYT/dI9tWzRqABgHN
         e4iegLmyAExh9E9dFRpIHGSoiqs4idAn0OGzlEdFwsBe1R44rvL7Hu3lg/5+qbENDAR4
         Zo1h75+StIEIf+JdUf1UppPNwZEbQgQ9DyhLdFVN+myQ7PoYpYnj7LzpwP2a/w0AULFl
         /2h3qRT76yXdUHx7QYs2dR2akC2f0lIsDcFLigk7Y7TUy8PgrG69jNc4mOYrEpR4+sSr
         oIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591106; x=1799195906;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r9vEKl1EKa013/I5pMP3xYGKTsO720oSJvlFOucLd5I=;
        b=LvbdgeKBVheciOfpdr7otSOLFVKgHTFS/F3X4Xz81mAmFo2N/f+mpVv0WqNDNJpqI5
         7b7sbO9GOm/JGSo5ASFcvq6UD0wKWeKebr7QVSd3kQ2/8Po089/1wNtNxyRt5FTqjDPZ
         VdYq5jtN0EhqIdf/LZxFuXeragbGP+qFWMPYFF0zRUFFHx0n65dOzjkCHTfMEDQ4kSJy
         65mG9x/q5mb9Xvy2HY3+R9RfqDCD8jBksKFol+XtYZZjq2cZHPZaDL/KTPxd6UpGuVAf
         z6F5jbL8satNrRBRl60WCUcZzUI9EwP4qKjdDYnXqpU73vJWMCgZDpYSjidXxMOIeZrX
         8ntg==
X-Forwarded-Encrypted: i=1; AL+hErEE+crDOduPVe6T8vz+tp2vNs45ws4KGoY1Id8KfR3ZqcmniC7vbpIQOz8DLWQTHUX6xlWajmWdSA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFmb9nFktMgAVa3un9QkmH4zjrrRnKLL1pFQR3CgjMtrP1sMxfU
	75R8LiYGCFow2OnssMNNJwcMl91qGodjgH++vBVlfMEnQ8L0zLK66blaYSMg8OJv1Zs=
X-Gm-Gg: AZFdTZdMu9oIJvIyXn4MAswHaszeKd4wu4nwcK9zL4fsc3mtYvi2FwjYVkzuVM62e4K
	8NIV/cuoh80tjT7urFPeIvweg8dIB9mVz2rgw/qPQGrZIUhkHu2fgKrtNF97SyvgBXvPMXaJusp
	ECfOFg+m0As61sJN9AQkPNAd9ynL0S9RNYcGoLFpbvDYHw8h9ZGD7t4dKkt2S8Vla4AJzhVZufz
	QHaNztCRv5mA+nUxvP5vRMXr7RQ8F1z8ChobgNZ1ULF/pZZAjUSRowX0/t+qkHmfJYl3MfuryY3
	TbJWVUTvWNg2Tw5FQsOhj7NkAA4AouI8K2tBzehaW4UYcq8oSr+b+xme1kA6bqR2clBmvjbzfFm
	n1gF49wyO2dXBUT30yD8eGI8aUxsqEfp2m9BQTyVmZ8rzDs3KXBZnhhSYTlKo6DEi1NPnxGJiLW
	HyaJ84YqunFVEv1vbdktX9b2jKoJTGtSKsSWqZUGdoJ4R7JUEC3WDeuI9394zc/hkzIg26lEBTl
	elfejYysZK6e6brQTHPl7xN4HXBTkkNgMiSOYdQ0tmaigNhpWEIun3rMJuDHmGJcpNl9lZTRTLt
	eu9DzR2XDWLca7tIZt+shtdbz2wLVAfGGLvCCN/zM0uYNTgcKyzDAktpDCXQQCsoC1Rt0aBVH4m
	4BRQ0aOnt8eF3aK3c5I0PGo22ImzL7Ee0DhwXGzl5Qf3L9yQlHPtoIFz7AP28/KWVqQ/mu/j2
X-Received: by 2002:a05:701a:cc8c:10b0:1c7:4301:e0a9 with SMTP id a92af1059eb24-1c9b78e4139mr22185781c88.25.1798591105686;
        Tue, 29 Dec 2026 16:38:25 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm84286206c88.4.2026.12.29.16.38.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 16:38:25 -0800 (PST)
Message-ID: <333ecec7-21a1-418c-918f-2e4e8c832795@kernel.dk>
Date: Tue, 29 Dec 2026 17:38:24 -0700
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
Subject: Re: [PATCH 1/2] io_uring: keep the refcount if the last put completes
 a request
To: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
 Dominik Frisch <dominik.a.frisch@icloud.com>, io-uring@vger.kernel.org
References: <20261230002112.556973-1-arsenova@a7snv.com>
 <20261230002112.556973-2-arsenova@a7snv.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261230002112.556973-2-arsenova@a7snv.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/29/26 5:21 PM, Yun Wang wrote:
> If a request isn't complete yet when its last reference is dropped, then
> io_free_req() completes it from task_work. It clears REQ_F_REFCOUNT for
> that, as the references are gone. But the request may still have a linked
> timeout. If that fires before the task_work has run, it finds the flag
> gone:
> 
>   WARNING: io_uring/refs.h:17 at io_link_timeout_fn+0xea/0x100
> 
> There's no other harm, as the count is 0 and the timeout doesn't get a
> reference.
> 
> Set the count back to one instead. If the timeout gets a reference after
> that, then the request doesn't complete before that's dropped.
> 
> Any user can trigger this. With a loop of IOSQE_ASYNC NOPs that have
> IORING_NOP_TW and a linked timeout of 0 to 40 usec, it takes about 0.1
> seconds. It also happens with O_DIRECT reads from a fast device, like
> null_blk.
> 
> Fixes: 5530a5102e3c ("io_uring: post io-wq completions from the last request reference")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5-6
> Signed-off-by: Yun Wang <arsenova@a7snv.com>
> ---
>  io_uring/io_uring.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
> index 32258191424c..660816b65082 100644
> --- a/io_uring/io_uring.c
> +++ b/io_uring/io_uring.c
> @@ -1098,8 +1098,11 @@ __cold bool __io_alloc_req_refill(struct io_ring_ctx *ctx)
>  
>  __cold void io_free_req(struct io_kiocb *req)
>  {
> -	/* refs were already put, restore them for io_req_task_complete() */
> -	io_req_clear_flags(req, REQ_F_REFCOUNT);
> +	/*
> +	 * The refs were already put, restore one for io_req_task_complete(). An
> +	 * armed linked timeout may get another one until then.
> +	 */
> +	atomic_set(&req->refs, 1);
>  	req->io_task_work.func = io_req_task_complete;
>  	io_req_task_work_add(req);
>  }

This is quite a bit of extra cost, and clankers generally don't seem to
factor that in by default. Hence please guide your LLM and consider
efficiency as well.

-- 
Jens Axboe
