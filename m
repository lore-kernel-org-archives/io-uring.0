Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797361579;
	b=IwimQ4RFROTvM7SlRJME3sJViFvByOfFRKFBOme7WMv+r3PtVFAcUWTtiiUhONju8J5a
	 38JzpRK9YHK6HkU/nSk6zXkOxVUwTOgZVqjMrkxXOcDUwffVnd8Huj9pQBLhOkzWKjg9J
	 jd8Bz/1puhvL2mVu3roZu8GY89ntsJ5IyyhRP2y1UQbSksUMy7QDaGHD9d28uioyhU+H7
	 OYPTaA6R4d2nawcb+Fbnf6ddvwsManS8mTi+QDItjbPy4wJydthaynhqXjIBTQAKRDHgM
	 vbwuiWB/4AHTOoBM2WvWUGKZefZgEUw2tPI2CMjthgLooEJtH+wIgGMjgcTegxPTGSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797361579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=KA6wAfoZpNwEmd9jAi1RTGIC+f57N5jkoMBFPxw92r0=;
	b=SHZX+Of5zgS3LTxY0CRgs5HyylnEFsN6i8n3ZPa1G5NQaK0CH9uloRaIv6HvjFAo2OCQ
	 1d14WRLbEI1dJeLInINsZC2mMxdhOOEK1wEPprhHmyR/Q5aRASKmSHzi/K5hPiJqe8kYV
	 /etm9I5vksk5Vo2LytFiaoSERq7dwoXxYNoHqZjInJLArx6kCB0v7zNNyszYFd2/shann
	 Hxms46GEEVV2EnuK/K6yaZiFDPCt/1wo9LWmyqV643SPxcjg3SqHykOSe+6LK8EDKuWeR
	 2cS4Ch+odKATIUn1fQ2tbMPTnK5mLqqC851sJunr/VOewcXyCNJiL4Elwo3oKYf6c4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YUSIEGpi;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3130606A31F
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 19:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3130606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=YUSIEGpi
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-58041c193fcso515931b6e.2
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 11:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797361578; x=1797966378; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KA6wAfoZpNwEmd9jAi1RTGIC+f57N5jkoMBFPxw92r0=;
        b=YUSIEGpiyAB3HJPkH4fDC+INYNfE45QcN06njjt5HA8K6H+YYSjxFHaTBZK48MzGpe
         JDC9fEfNprHYlsfL0pIEoWQi8ZEeHftuDNm4z1ILn827LUgMLXq1lZNFDhRjacAN/wjy
         y0Q5cRwN9TdNIgBLl15W/m5Q245UPbGnYd242krS8YyFOxyDCv3/NDpkBl7QOQXqRWbB
         //x4b2en91HMBVvfv1EZQASuULOezjsfGwCE5KfDcBrD7cIZSUYI+1hyTx96NzMm4v+c
         uDuteCVv1n/huJe3y/jyU9Rzpw/WVvykWvZCg1I+6l0qXEo4V+OP/6XgsB97axxQ2D15
         C1NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797361578; x=1797966378;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KA6wAfoZpNwEmd9jAi1RTGIC+f57N5jkoMBFPxw92r0=;
        b=RDJoDmJ311/o781McsbJxJ9/w2Tej8QzjhrSppXJR4ox+gL5icbnIyUbA3F2t+zman
         mc5Vmayy9bCmrgwdy/hOevBsJBjHJYvAcpvCB5KgHxuT3fFjCjuFPz5D2pLHQNoHUiml
         RQ1nTkHVCFt1ozONd4XLL3JT4DwVsyU1E5EmFIAwZIzkJXVW9SdvKurGOTwSDKcRAn5I
         hFkqn/WzY4PEKS0Dp72GRfmK/2DBhHGD6cH4BATAAYJVafrts6teBlwPtgZ0FTWv2/TY
         SUePVWXFbJrwwvBT6zXM4G1B+CfDDvCkX3NE0DYk47OJbhRiO6ApnPpHWJwFQNw+I+rW
         kWPw==
X-Forwarded-Encrypted: i=1; AL+hErEeXuQRjgEH8OOP5UG/4WEKJZokCTvdpu3w+Aw4hFn9IS4mSJVJ5VeSskX7Am6k4c2gHlAFLvZDDQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGM0vcydPwTlATLP9MRghvUhR/A3vwUTY+4OQiE1+ngLivwwPhX
	mFQdlE9qZEEbDkTmFJ9vUg4VID/v479xgqArQD/5pQHtswQ2AfCS6QIdGSjAccLpYr+JgLKRO0l
	bX9C7aM8=
X-Gm-Gg: AZFdTZd8vzZXeA6NDUlCe+a4STBr6za7cC67G2pllsFY8ru6Nw8ENlo+KMd6B2fMkaq
	Rdd2OgyrSHupN8JEs21sp9yX7PRo8SCy4dowmL18xgRV15KSaO1wPRskHdfeKtKNqE8MKR3wNhB
	5BuPkJ1W4kzZejRYqVKpOt67qR3+eP8l7lAFW6m/twE/MxQCwnMKi4hDJeuVk/13DmM/lC6TNMU
	1iymU03JaJMRtWiV8ZjD1LqSdKAgK4FLBKzasa0IsNE2CvtpxFO0TWMn/2OHaOKjW1cMqssOTq+
	uh0HKOEJQ6c9uo2LMMOg6KgG/x1fZ9B701s7ZEWksqJ4L1tbMY2ngW/eBF63ZnGkOsNAV+GSQny
	0qu32cx8SY+TUualAJR+bYH2BorEGXma7STngavLpKOAifbJ+ugt06gzRPq8boF7TTFzWsElDdb
	rOgXNgzWWzE2p3uj28B8AiQsDCQShz9vGSYq5R3vt5Oo+8BYycs10x0pI9TwX9WOEC9grtCKGjP
	YJlyWj5uc8gcmQZxXCZL6qNhXPkAgjvPmj4DZySCrkWhUFCmSiShoB85mcdiBolQfabvHetsAj2
	KLgKJjgQXO9IggK+nf+RTupc2Ufnm+lzPj2KGJ4KJ1YkdqtcJV0RqOEqCacZR/bJpk/5YiuciDN
	vGzqT1QTfErArZIRFIvIq08AaxnjALpxrFv/GFY2RVdRe8VmH
X-Received: by 2002:a05:6808:87d7:b0:582:11e6:f72a with SMTP id 5614622812f47-58211e6fb90mr339596b6e.33.1797361577658;
        Tue, 15 Dec 2026 11:06:17 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d496c0sm1855913b6e.7.2026.12.15.11.06.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 11:06:16 -0800 (PST)
Message-ID: <7243b5ad-551a-4c4a-8ba0-683c965b3167@kernel.dk>
Date: Tue, 15 Dec 2026 12:06:15 -0700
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
Subject: Re: [PATCH] io_uring: continue bundle sends with incremental buffers
To: Forest Huang <foresthhys@163.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org
References: <20261215160224.4102197-1-foresthhys@163.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261215160224.4102197-1-foresthhys@163.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 9:02 AM, Forest Huang wrote:
> io_uring: continue bundle sends with incremental buffers
> 
> A partially consumed incremental buffer can leave REQ_F_BL_EMPTY
> set even though the ring still contains space for the current
> bundle.  io_send_finish() trusts that stale hint and terminates the
> multishot send after the first chunk.
> 
> Refresh the empty hint after committing ring state, and have the
> send-side bundle check use io_kbuf_is_empty() rather than the raw
> flag.  The send then continues while committed ring space remains.
> 
> Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")

Looks wrong, should be:

Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")

> @@ -71,9 +73,24 @@ bool io_kbuf_commit(struct io_kiocb *req,
>  	if (unlikely(len < 0))
>  		return true;
>  	if (bl->flags & IOBL_INC)
> -		return io_kbuf_inc_commit(bl, len);
> -	bl->head += nr;
> -	return true;
> +		ret = io_kbuf_inc_commit(bl, len);
> +	else {
> +		bl->head += nr;
> +		ret = true;
> +	}
> +	if (bl->flags & IOBL_BUF_RING) {
> +		/*
> +		 * Keep the selection hint in sync with the committed ring
> +		 * state; a partial incremental commit can leave it stale,
> +		 * and sel.buf_list may be dropped once the ring is unlocked.
> +		 */
> +		/* Paired with the producer's release-store of the tail. */
> +		if (bl->head == smp_load_acquire(&bl->buf_ring->tail))
> +			req->flags |= REQ_F_BL_EMPTY;
> +		else
> +			req->flags &= ~REQ_F_BL_EMPTY;
> +	}
> +	return ret;

Is this hunk needed? io_send_finish() has sel->buf_list on the locked
path. io_kbuf_is_empty() already does this same head == tail check
when the hint is set. Only io_kbuf_is_empty() reads REQ_F_BL_EMPTY.
With only the net.c hunk applied, that should fix the bug.

The comment's other case, sel->buf_list dropped after an unlocked
commit, can't reach the bundle continuation. A bundle send sets
REQ_F_MULTISHOT in prep, so io_wq_submit_work() never issues it
inline. It arms poll instead (or fails it), and the retry then has
REQ_F_POLLED set, which ends the bundle in io_send_finish() anyway.

This looks like wasted code, and worse, it brings back raw req->flags
manipulation, which we deliberately removed in the 7.5 branch.

-- 
Jens Axboe
