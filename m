Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798341519;
	b=JXwrSiwf5JmPDqgJeWc/CZ7C7mWYCU0O/KtpSSTvt3afFgMuOcFxr+vw7cDEZGgm31Cw
	 H3NBye+YC/f7r8UcrtJkgCGIA1sniIo2hIsdtvS2tid2eZ2qslNWRD7nIiIiX+s+DM9bn
	 Ux9GlEmYRCbyxTXWIEy0WbnEq97bQbW8odjs519ggVdw7cGnWOWyIJ2FIVwQJ3yDAED3e
	 QOl5yDG7XHOWHTuNMeSzddd2NxbltKbSWtwNCH6uOOt5sGePjp17EukW1Qc9LsOwHziUs
	 qaUMpCawvrjeYCtb4RvcWQB5Jf7VoG0nuQNge6Y7wah6bPvyC4db1Ei+6fuc+/msqDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798341519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=i7w1YcJxhRD+rFZDB+tneDgTK9fuQSLb0DGNIuSz9AE=;
	b=bJKySeCcbC/VHm6V+xbk368028zqitBvgVvWemugKcBxfF1RuImU9vkgwo7l2aN54nVX
	 1o/lZ9wPOQ7BiAoAouPJcPpurEBb/VJyG6KpU4Wx5xQ6KwaqmJMc0G1WPWbWj++KWuJ4h
	 bpmQ/gVuO+YKgQTS0qwQw28f7YhH9RbHazUWqNP94NhWw3YrpPURN6wFEV7t9zQI1c9RO
	 sznArZRZyz9hLMqROaFEqMvJq0Ixp4w1835W5YHUq2Ql40B7vsyQuwO4YH6aZz2x6h8JS
	 wt4eq1oup/861x3YfjbinaQ/1JiC9Ewpa3+8BCQuCK8ZteBUBQNv1CeQv9hBM26aE5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JrA6LZEE;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E66C606A31F
	for <io-uring@vger.kernel.org>; Sun, 27 Dec 2026 03:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E66C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JrA6LZEE
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab58f2d41so10285429eec.0
        for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 19:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798341518; x=1798946318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7w1YcJxhRD+rFZDB+tneDgTK9fuQSLb0DGNIuSz9AE=;
        b=JrA6LZEEAlaBKfeGvMP0YJPWxtyR3wiO1vLXs6ApSUUJBxzAv9LibqSe2veTK4zVnh
         8+2oJ9wRS1rjveGltpALw3Jtxd6Uqct6d+b+C9dOm2rwrz63jLcL/nPDH7NwSUcX3Uip
         mxWvDi4ZEn88IgxIzNJs3gkQ7WQrU1y3Ph+C6yTqx0ISwD4uLz0Is7rfVJIDSQFK5SJI
         QSxQw7LYbCrwWj3czGJuTa/lrTgH7sgQ1WpS0PiTapNLvrTQSxXK9R7E/vA7z7WagxCE
         iGeKtBe7DEQlDFBudI7GgDLQZ0jpwNXNNnPdOAgiurzu+7v0KjA9Io6XShqc8YrwXgq7
         muiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798341518; x=1798946318;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7w1YcJxhRD+rFZDB+tneDgTK9fuQSLb0DGNIuSz9AE=;
        b=GAXWjwUobivV81O8MsamBFO+RWJj2U7MdAGzk/odh4elNSx2ofeeOrrmYXVg8wd6kQ
         hxxUqqfyhiYqX9T+Cez+LngXrKIA2+gmldfymyBDptkKT0uywg8NjoI9C9/lZ4k8wgde
         3ME2F7AQnBU62RBoTq5/NMRikvrFBrs/6k27bdgCf4qqZOyPSMdqhYGe2hi9SPE1JHEe
         ma/cKE7vG2kMNcxYK+AzN1J8CeFUZrQr/LRcR7b7nkrMpWQysgohg6QyEtYLS3Sg7BHZ
         gqH4hoWZBRwxLJj25FbpU8+WledzYJRIy9twuKCUED4HdJLoXX3FwzsJGyg/pnyCA0qB
         H+eg==
X-Gm-Message-State: AB4q+uFGw7UExkX+CDuuKWRwU0H/q8Y71rIj6pCk0MV9kIqiZisbaXja
	lD+/oZgoMsNVjAAXjZkfMEB0GOpMZM4AvRft38fqEIRuX3wkRdiUwNQbCuRFHTmDH4k2hRO7UK9
	uzGhD/lM=
X-Gm-Gg: AZFdTZcS8LYHrOOzc8UqdvjzFqKZpfKK4HGPWQPnGEsD2oT6j4cQOfFEvM+sWnexPnc
	/fREw+oHKX2yxfWru1T1JgOYR3Z8LfanHb1Sj7RfequqvWAcOWjCdqQ5hRVhwryk7SfeiWSiXZB
	ZqvPQFeDH3xXnJAug//tXV4VAOYtkA0fVkXONQgaaXQ/WEgiueRVHPx13TK0jABDAm2HFA7Q3yI
	iEVqvBU0149OfED0hP0F2vvEyTYXI1HtypxfUUEKmmI+lGH/7wgJ+px2DM286oLNzcvG7d2fYon
	VrIdcBBiQ1SukFiQrr8TXX8jOkOvJYGe6S451ZIxu6nd1h767cf4VzsuH4ff7ebu4PtoQgJTKrA
	9DDmlNzvcBx3em9t9M4qnjC50NZx8gvOSJYtzrW8CB9zMA3pPGHGhZ11Fmzqp0ajBlFTJv1QojD
	hEzak7UAeK6olWRggyxyzetoImdyGsd3zRMh5u7NjubPsvP/UBTvINqHq6NxCJxAYoocmeG9JSu
	+S0k6LosnQ698kKevFjddV528LB+n73FG9SAbfGTc9dJs6bMhyl3viOFgnvP6jfdKW425A4paa/
	aDVdtcwQtzhGbHiiZA3QwVdaz8fjCry4afewFBB18tSJiDJTV2eo/stXeiOGRxHQugGh1irqMil
	cGThtOJ/Zkbtpd1wIae0syDWbTvzq9Fc3zOp9Q6vS/hCdUNwCtcXzXoLMytV/IcOilTD3ODf3VS
	bmyeUE1UjSIru86usfJg==
X-Received: by 2002:a05:7300:4349:b0:386:636f:c25e with SMTP id 5a478bee46e88-38b278ce674mr21539030eec.12.1798341517757;
        Sat, 26 Dec 2026 19:18:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm16020333eec.21.2026.12.26.19.18.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 19:18:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Cao Kai <ck@hitmux.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261226130103.486775-1-ck@hitmux.com>
References: <20261226130103.486775-1-ck@hitmux.com>
Subject: Re: [PATCH 0/2] io_uring/timeout: avoid redundant scans on timeout
 lists
Message-Id: <179834151697.155366.17589074830224589043.b4-ty@b4>
Date: Sat, 26 Dec 2026 20:18:36 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sat, 26 Dec 2026 21:01:00 +0800, Cao Kai wrote:
> This two-patch series removes two unnecessary O(N) list traversals under
> the IRQ-disabled ctx->timeout_lock in io_uring/timeout.c:
> 
>   1. io_timeout_update() currently locates the target request via
>      io_timeout_find() and then calls io_timeout_extract(), which runs
>      io_timeout_find() a second time while ctx->timeout_lock is held
>      continuously. Cancel the hrtimer directly on the located request
>      and reposition it with list_move_tail().
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/2] io_uring/timeout: avoid double list scan in io_timeout_update()
      commit: f9572951d50937b191e9652a0dc603f8bcb47212
[2/2] io_uring/timeout: split non-sequence timeouts into separate list
      commit: 3d1884c726f361ddadc4cbd475b8e1e7b4d2c343

Best regards,
-- 
Jens Axboe



