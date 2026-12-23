Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997190;
	b=YYKxZ2/Yu7LZFvpbfs3Ax51WmK0szvM3OBOIsQ0Ro1zDuufKOxxJWHhxvPiqprbTa642
	 Uhupwou5sFLzMbp2/PHQXW3JKNTbvHlbRO/sufclSK432UZm69nLFBmLtDbOq1D+hNSfU
	 a32BNZ/AUCiWVqrzay0tLr0AsrE+oAHxri7Me0taI6/uS47haJKlOhm3J0BM5UqGNY0/u
	 /Jc7AxwehiV0RonWyStnovgqPFnr+hiW0uuN4mPssCTwwJxy9Fu5I2DL+QqVRUn3RO4h+
	 1n8jqb7JGnlQ69Znl1erdXC/Dg0bXB/QsufiMIDTI3XJ6TfAn7ptR2VQr2BB56GFIuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=WuzKuYFKqADiViNs1ovth4UTAzUhKyCvt9a+je0IPUE=;
	b=Sddw4fUYg4jLuyYUdR4OZW6aijXBP4fI/AqB1Z6lBR2utm68pF6yFdhb2QbBGN+rMONM
	 WFURBVEuH2JHopUBgnc6xjb98vXQetklvnk1S3KFUwe5lihWqcvvbbhPkSSkuP3odVmNT
	 ers8GOvp1l9ODfel+8fgFM/xjvHLuAWRuv9Ejqwgb32KLV4qBUBGZJxhAehsq15jxnOgC
	 YEYr1u+DM9pnGLwEhp6n/zlhqgZajvsiT4Rs6Qh96jA19BFrdDcdhTPR38oCg3ysTxISo
	 7JYyDM/WofEYLCnNG5roOGijptKoNZ7ZjkdsRRBiWPCyunIkU8+m2zGCrsIkMvlIL4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="AHo/JGuJ";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F39D606A682
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 03:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F39D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AHo/JGuJ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso2642859c88.0
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 19:39:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997189; x=1798601989; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WuzKuYFKqADiViNs1ovth4UTAzUhKyCvt9a+je0IPUE=;
        b=AHo/JGuJJa9E1RVmOwD8Vuspv0op7xE+LIxRJY4yL4DtUNi3XJ67wQlH29eANO77Hx
         ShyDB4a+iFAgZCMBvzs52ipYjYLzU9z3MQuNwXb+7Uxa+SzxMpEHey8/jKjT+7utiNh5
         8goI5Wj5Nld/T1s09vynUmSEoLYem9p6brhVqBUYX60nqUAiTs+44SqCfr2ySfrp6lvW
         8RoK15U87oLEoSUjD6x14YjNVPdWX357/BwmOkvdok2HJWBGUUhqfNhsVvNkhtDw/3CT
         JG1qn2iYnFdEe5TgsKC9nCEM/2acWhwEZI0z7JMLLsdSlZ3lhZLhwCJMfBTgss/B+9cl
         vYDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997189; x=1798601989;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WuzKuYFKqADiViNs1ovth4UTAzUhKyCvt9a+je0IPUE=;
        b=ufKg9VYEZr0XarOrMCQ48kwUjrNj7txLA+gmbQG9cP2xAdFy30buVzwv20NfNvTK29
         APVtWX6qIzalf4XuwI+2ukmI3dfieaY5EadEIJb+hUykJXyc6Cz2vwiYfxtyB1/d2sFp
         CfotA69Su8u5V/UzaMSVmWw8bqvyYoU1ex3rvZMM1wYSiUGhFcR85EnQB463fsrsOSB2
         9ErbdydbGFcESiSkT/Gx3J72laNfr0ech8kp2TQAxQEz5IRqqcgJs0VjDF+upF2vF1IU
         Q7COJB12leQue2EPwsOGTDsNdnuFxI7xVe7GhHpDsV74g35slyizMcDzPkp5vfoA9cAy
         QUjA==
X-Gm-Message-State: AB4q+uG6LEpGsd0s/uzAsx35ZhIBjUO2QWPzDLaQCPNbG37a3WvRBZnY
	KJNW8dt2FG66QvDMTtvXefrR7y7efENcJi6/QGtHdBHC17Vyr5kYKToQCx6QS7tUb/EdnQCdBLN
	HOplQWGA=
X-Gm-Gg: AZFdTZeR2gp11Mu3oP5AAF0XTV/W0bt7cX2KWK/RWhaphbrgGKXvzbEQUn+8guJqN7u
	TeEU8xMVmJX3kj1+6u2hbn3bShSHsOvH1WKSOowwImxPwaNZ2Kq2Tp8I48TDDGGoheWEdYQgqR1
	sIGdR9FDqLp0rdivJfyklOmJL28o761nCm4KqGUXFIvnGXaS+M0d5iAeokXf6luq64ioHwzN5O3
	y1/7tmMNId8WbR7bn+Q8tpWmTYWgIwNYe6l0I+4dOLLjFa8qVzhIWzb81Oo9SeMCQmm7H36pW49
	BY7yrTTjvkWyPtOz3bJzXKoeH4LrUIwixBPUpeyuz6/R8WyLxSKyFUT/GXv0J43IftgDn67Rxmw
	R/DVAWfro+YR0TzdDYBvlBP8vsxhrGlXMqF2A5D6bpCW6+ltSPKCNmE8G43sV8bqyN2xboOB+qh
	bGADRoCpnVQ0wBZrDGzGMc0g5DmzisU3eXLonE/05LEXzanoyaj7C1477zmmVjjfy/Xzb8AC5RR
	G42sVivIVyReQRuKnDMNZXMX9tINTS7q7QZ2Cy2K/1bQSlJ7i+upMNhz/BmRNiJ0/FUwMLDtQer
	ZMHwJSOBAfp9GOGA2LPoN+qxEmt72IOePY/IjR3YuBdzeubTrMo8QCvW9VOL7CPsF5NScZu0vu8
	l2PXWIelbmM3hZUwuPVnPOL3cXxkDXzjjXsmQmQRlfgA+aGseSL32syW+ecJ7MsAxar7AKsnVcK
	TXO5jvduyY/U2gXqAGfA==
X-Received: by 2002:a05:693c:41cc:10b0:38a:aff9:7220 with SMTP id 5a478bee46e88-38b2796e5b9mr3885955eec.21.1797997189013;
        Tue, 22 Dec 2026 19:39:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a338226sm38139555eec.14.2026.12.22.19.39.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:39:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Matyas Hurtik <matyas.hurtik@cdn77.com>
Cc: io-uring@vger.kernel.org, regressions@lists.linux.dev
In-Reply-To: <31003f9b0389f1a59a6de0985d66f1925e448879.1797991871.git.matyas.hurtik@cdn77.com>
References: <31003f9b0389f1a59a6de0985d66f1925e448879.1797991871.git.matyas.hurtik@cdn77.com>
Subject: Re: [PATCH 1/2] io_uring: retry running local task_work when a
 push gets in the way
Message-Id: <179799718845.12964.2026577012291676248.b4-ty@b4>
Date: Tue, 22 Dec 2026 20:39:48 -0700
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

On Wed, 23 Dec 2026 03:14:33 +0100, Matyas Hurtik wrote:
> mpscq_pop() returns NULL on an empty queue, and also when a push takes
> the tail while the last node is being detached. A run of local task_work
> stops popping on that NULL. If it has already run as many entries as it
> was asked to wait for, which may be none, it returns with the rest queued:
> 
>   submitter                           producer
>   // work list: A; eventfd read
>   io_uring_enter()  // GETEVENTS, min_complete 0
>     mpscq_pop()  // head == A
>       READ_ONCE(head->next)  // NULL
>                                       io_req_local_work_add(B)
>                                         xchg(&q->tail, B)  // A
>                                         WRITE_ONCE(A->next, B)
>                                         // list not empty: no signal
>       try_cmpxchg(&q->tail, &head, &q->stub)  // fails; pop returns NULL
>     // nothing ran: no CQE, no eventfd signal
>   epoll_wait()  // on the eventfd
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/2] io_uring: retry running local task_work when a push gets in the way
      commit: 71f49a5d95abc275d5e88a1b4c475d39e5ddd4d2
[2/2] io_uring: announce the local task_work that a run leaves behind
      commit: 9a7d6da4783b4c4c66aba968ba07dd1e9c851c3b

Best regards,
-- 
Jens Axboe



