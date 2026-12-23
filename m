Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051399;
	b=OJUSeWp4HXdDafcTEJDxvM5Aqnw+oGMy+lOQGcxBMpxMFcKMet8FGcI5w8bu1QDhTz/I
	 Ao+sChDl6tRos8jQbMGJP+QAPPIVjrNdOIYVab+zd4BLASfD4uQg4YpwQoGa5EXm3Qd4K
	 jYzTU47jADDvOI4umT/gFiaELNsCBqfZuTwZp3H+MlN7dZP7kmBnymSB/URGUREFd2CWm
	 Uw+WPHba7Ninp0X91V8Bmph3LeqV9q1XnOqO9YUTc18jiKYPRMp89g4ebRnI/TPVfMinK
	 WO36E0eqa7OXUXQAB0gQLizR+htZl0/kwxv7/m90aeesha7/hrfvWkyzsXmDWr8DvNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
	b=CBJn6zCLhrOG5k3WWC/I01qJmWk4hTzaRHRK4ZJXQk7pZmsezBQPbKe/R00zXmoz9WDW
	 K/FEXpC+ZFmtnKr/t+64E/lDAnkn7Gz3mh3qWKLW4ks5yyOwmPpgG2t3GSfho/SvkEDnx
	 I9pRu1nLhe5I6bDEUWm/Iw+XfMCfBiIoSAh8fWDWAucKlnGaejsYRQ4N6riIX/aoLh66f
	 jbJ1UFsAe9eU/0TqxL6G1ooVSDOjDtlBsPUP0U61iodU66Kj1NA++Ly5o+iSHRcIksd4U
	 V8l/KLuC4uq/XtJajSefosAQq2Wulcwh3n2ufPxaaHLkRnc+oneOs3cSehNmsrvn6Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zpMd7geo;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D81E606A31F
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 18:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D81E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zpMd7geo
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2213119c88.1
        for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 10:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798051397; x=1798656197; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
        b=zpMd7georupY8h112EvELTwhOh+tNOHYE2CatIZEbiItVWkGzDHblC2381+Lo1bdiw
         SBaAaY7ZvB+z8Z9qo618znYF0SBfkvUpOGzlvA7f4tgwZ8xv+Mw3DThTCQut8/3O5cxv
         vB+CersUcY/oi3Hl6PZzEJ7I4R0XKuwa3tlJKRJIWxVHBbMFcGdVl4itSSSN5r8BPqBJ
         RQaOv5FtyVwgWqTIoXpDxw3eb2yg52rGlXykckknJ8L+JPnOxwB96fYeofL20KWInO85
         KHlImYDWB+Lsr3nV61K+wwfqihDFnZZAByc7mm1U4/CKhcHR/OJFp6R9C4cBbeYdjOmy
         VrFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798051397; x=1798656197;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HB7xXZsOQPIRAADE/f1G3R37f+VFPJ7EhnrtYosQxFU=;
        b=OgVkkj4ZesWmI9jqDg5WrEWMb0lD1S5GC1jUz86jCLdYTtWC8MR+He0eCf0v+/gJY/
         LkBEl1Xw9Axi/OSo/uXsl9h/xBrIys1V3R/OO7wYrdLzjZXAMwrwOchNGF4nbdCwL96x
         9+HPaZCYM4Bwpsk4YNXcBQVQHJ9UJ0pK77QF3UwTnPe7tMRiKMCNazN1Y28tN5VksJKi
         WV+0QOEvP10rkR22ZIL+Xiz1AoBybWa001ei1xpweChHgfKt2ZX77HtT5VI4vd5jT45f
         MILfwTnF5q+XIU9pGB1/DN+hrwv65kHi4Zp1ibHwMD4EmQBkEraRtXghCwhMSmUBGpfy
         wT1g==
X-Forwarded-Encrypted: i=1; AL+hErEDddYhGeqi5bdFb85jCKre6WLTdoV6CO+meZiPXJdeW9mN9EINN1WfzD3XNT2d/hGpsPY+8MyK5Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGF8nKVENDR32xhBB1KeVal9+T+Fh1p0Zv3pY9plQap0C7UU7AY
	hc5tVVWDSS3QWcEzK2HepxfAg74YiLeRxvS1AMK9pNmNxpb81q9/7o0IBfj6kiLEdGQ=
X-Gm-Gg: AZFdTZcaVX/XloLNTYIqgiWV7XxSMqHg/NEKfGQHaYQI14z3fcS/tg59QpzuF+JcfOf
	zJHo1yjQM05cSCRMNF9o3/qSA/mp1e2IOeGLYj7vlXS6qFl8w5X8c9i8+BzKaYwGpaHgqanUl+D
	aIjctzAVxPg1BuIgY7yZE4S2a2iNgrApesI9KPtO9jNzQ4ecfY8aI1vFj4eB02IYUf/8spcBHxz
	09X+VuNDDCyBgmSVHsNKRR+RWkPGkE57LUxJ8GbiuqptRGZEYi//CeI8RdRv8dMY/bCSyVbjwd1
	ETB+5U4wwD4ihS/bprGikOQM0FdF1ORHqLz/f3uHFYle8OeKK0pJGmJrMInXJgbxc5viXrSBkyZ
	w7F7zoZXQGsK9UuIBfdDJU3PGibEzQRR56V0Nv0Ez2cDvBU/brG94DPMUvoxt1SzKGLC7OAPl45
	aVPyi+3hZX5TULvoM/+f3Rqn8gTwcC/pA2xAyF8AhZDdYoliDeylbR0qbOTxmNUqnBooA6lGI7d
	3BadcUvhIsZfu3PLWXQOJP5DNStssCIot1RM6o2YHCL7YgV8xWz5R7yO+IsL51nsgE92fRICOA/
	+dmbSB+jnSqMd+GGK8K8+s2uFKswA7bK2cbygcVR77GL/MjXmHmyv9MoFp4kBY8zJhLkWP9+ECf
	OoaB1AfO3iPY9pHFD3xSzkG0A9ufizRPMZYtmoay7/jwn+6A8YWCtyTih02jwf6UY6Adq4FYR
X-Received: by 2002:a05:701a:69a1:10b0:1b2:48db:23dd with SMTP id a92af1059eb24-1c9b731b8dcmr5995969c88.16.1798051397356;
        Wed, 23 Dec 2026 10:43:17 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm32813336c88.4.2026.12.23.10.43.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:43:16 -0800 (PST)
Message-ID: <e953b382-d6c2-4f3f-b55b-b81b3f43971f@kernel.dk>
Date: Wed, 23 Dec 2026 11:43:15 -0700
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
To: Ruofan Zhu <zhuzhuzhuzai@gmail.com>, io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>, fuse-devel@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/23/26 10:02 AM, Ruofan Zhu wrote:
> __io_submit_flush_completions() holds ctx->uring_lock and calls
> io_req_put_file(req, true), which can invoke __fput_sync() and block in
> a file's ->release while still holding uring_lock.  For FUSE with
> writeback cache, fuse_release() waits for writeback and the FUSE daemon
> needs uring_lock to process the ring, creating an ABBA deadlock.
> 
> Use deferred fput in the completion flush loop so ->release runs after
> uring_lock is dropped.  Task work still runs before returning to
> userspace.
> 
> Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
> ---
>  io_uring/io_uring.c | 12 ++++++++----
>  1 file changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
> index e04c869..43e2353 100644
> --- a/io_uring/io_uring.c
> +++ b/io_uring/io_uring.c
> @@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
>  	bool drain_done = false;
>  
>  	/*
> -	 * Drop the files before the CQEs are posted, so they're released by
> -	 * the time the completions are visible. Not for requests that are
> -	 * requeued or still referenced, those aren't freed below.
> +	 * Drop the request file references before posting CQEs, but use
> +	 * deferred fput here: this runs with uring_lock held and a
> +	 * synchronous __fput_sync can block in ->release (e.g. FUSE
> +	 * writeback) while the FUSE daemon needs uring_lock to make
> +	 * progress.  fput() task work runs before returning to userspace.
> +	 * Not for requests that are requeued or still referenced, those
> +	 * aren't freed below.
>  	 */
>  	__wq_list_for_each(node, &state->compl_reqs) {
>  		struct io_kiocb *req = container_of(node, struct io_kiocb,
>  					    comp_list);
>  
>  		if (!io_req_shared(req))
> -			io_req_put_file(req, true);
> +			io_req_put_file(req, false);
>  	}
>  
>  	__io_cq_lock(ctx);

As far as I can tell, this regresses what aa001b5a2660 fixed. This patch
also doesn't apply to any current tree, fwiw. I think the best way to
make this work is by passing in ctx->clags & IORING_SETUP_SQPOLL,
potentially mirrored in ->int_flags.

And please generate this against for-7.5/io_uring.

-- 
Jens Axboe
