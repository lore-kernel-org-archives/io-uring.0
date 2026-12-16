Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379276;
	b=fwp3NaF6FqMPF5pS+VspnL6oeNvIeNA04bxVLfg9YjlSF1vcVIDtvAzz1+Guz5JQd13h
	 5o9f4UgdaUV1XhJudb6OaM9YXVC7sexEcrmbmY149Dm0U/09XxtcfF0oCeReu48T22nl+
	 gYrUDBRVAIAnsGcX5KUbV84AbyER/aCCXXk+pLa8WfNR3TB/lvldZnIoEcTzexNQCHrNd
	 O2HuBaBJPdmYICxb6tnwDxkHwC4tui9aBn2n+IgzHPJvNvvXupPqzHMpBp50AMfqWINRQ
	 E60RMlPf7AmsvKptJ3bUsu9MSw4Z4PWBA4mEdhjZla9yrXvyd2+BE/67nOGl6Pa+sCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=KaL2RdO7DdHmfh+L2YwTakzkpN7Oo64Irs9rELZ5V3s=;
	b=a1EpvhWQcZMWklbj/Zg5/AhwVZJnfsE3M25Ikdn35/xQtDZEVDRQU1Kp5fAQFNGIH2UU
	 mIzKKJ7zEsLobmdQiTwJPVf7rZfs68lpmH2esoaP6R77x+AgVxmedVSRDIf7jT0zd8Vgk
	 MCEav9uA7j0HRvBR9i5enuctJNPDNL+N6i6O9mPKFnK7xRkK6Y/8X0cBS59xVhTfIlxLe
	 tvit2LQVdUnvf5mxCgTHu7uYRAIOkKHW3IJnVPraFPkb2ZLQLvKPVP7YyqCpmSFLWzE0E
	 gWFK7FfvlHk/kPU4MiMqLzdhCu5S1f7tsoh0qQQAoI+HoSPkFYzrnIkw34I9tSqGVgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dh6Ufxwz;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D65A606A321
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 00:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D65A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dh6Ufxwz
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38a4e434818so711146eec.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 16:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797379275; x=1797984075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KaL2RdO7DdHmfh+L2YwTakzkpN7Oo64Irs9rELZ5V3s=;
        b=dh6UfxwzhH5csqPZcZnpXVimpHJzNAtXnJWHZnApj+fhBZ9ljBtmiGbISHN1QKDHxx
         1JwcgmOkrqhsNCBV47Xg9KLSqKc+Stj1+efAHbGgGaVcLw6RDGACLAzUO6BonbS2IvMU
         zny2GNsDO+kxxk1IknrfPicnUQhFYtBF0yAEDfJj+uMrgN2EZ4fbhmGyXUzIQkEU28X6
         dVx2B6CgV+mpHp8+HUa2RcqzTYL0EnjOzo7t3rwsZBIII3guMCyFERCZ/a6yuqVLYOz8
         2UwlTPMvDUo790QJTQ5L2SNQYI35IxMZG9Jyq6odqvzgZkeGvXGOuMXies0klcco72Mg
         LGJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379275; x=1797984075;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KaL2RdO7DdHmfh+L2YwTakzkpN7Oo64Irs9rELZ5V3s=;
        b=rHmZo+MdalTj3z4q2tmhBglbYn1a6y79RYTlvyBFnddZYAuXkf9zMMWzWpiwfrJ8nr
         74O5vHWkeWSan4g/OjZWE4KwEuvvLLAE4Puj4wQx5C4VIZViYoOXML81waLYzX01SFGe
         qI0PmaMos5t+T0ZvPY5lqarsAVCplfgOxclzTPTuTAVewYvWRlyrKeuJeUrf3uA6nw31
         K2e31Zj8FnaizOUX2AGde7Xvf/M1qNHJxnLEoNmAcJ3gHs94IC8Jt+amK9GBVneuzQ9v
         sRBb3Wg6hqkXJOv0oOF7y/ZbmkzUoKVk/lvMdvArUFCgceaecLoOkUS1aRSOFfwfBiI4
         asAg==
X-Gm-Message-State: AB4q+uHel5R+Kp3VkgpjFh5QMnr2jTi53lIwYLOd7gbIycO6jMtcgrhk
	OohCpSs+5yIhLYTb6XygQOuWHMy1vIAH1i1IiCVak3T0onZobs9O8oFqQ8sLJxkgIdc=
X-Gm-Gg: AZFdTZdFJ44G9bilFPLi+o4oZiFtGdE0YJmkru4OJLopTa9kDw6dahqWMkttaRFOEk2
	TKc0jOSfKeLyL3BYkmHQRE0VS96Vr5Vz9+jZ4LAYHCWct8qG5MYGydaXDSLtrmqTYpynx4JKLde
	blE3NWtkmtZ57sWlB8P45u65seQT2b8W42ZTI9108gMmNWZf7jHmIGSp7vtoR2G3ir9EXuG8sHE
	HGM0kSXSVDsviU4N3mKGnV4VTKRickClvAv1RhAR+7P+mAdJU2V8syucWqHoKJAfbdT9Ld0jUup
	VjInM9PYLHJevhovth2C2gBIa3aVt9ltBbrs/u+7WsDFuJYYLVwKl5tg55nWUP8VtKHM37OhT0N
	UldkV73xhXhd3z7Qw+XKgZO15QvMVxcWTaaVNDNZe9kkQRfbSvizVHY/UiHOkEa6ii/1u+3HdM3
	fpUDM0/0ymgAzarJitczNwWLQ9vKCeYv2dwc287PZh3CUxq0xtOvEkSW4XSMxzN1YfXu6sY2Cl+
	bOAv+z7wAQOE/LdWCTjSh/3xE8Vwubkq7zFvjcKvs9euAoT/P/k/8GC0eNkxtPQ1KqG6AwZVO9X
	WktbqhZykD7jfbnzGAqdH/HpaUvw9ffR+ehIA38vH9pf4VvCYNwP1oql2BPORC2ybObZx71d0r0
	hs8l1NJwJzMxn7hz4KTXGXhPOQGl3Qe4x75wz9bqcTPf+DP3a
X-Received: by 2002:a05:7301:2926:b0:387:632e:ab64 with SMTP id 5a478bee46e88-38a57b33065mr325389eec.13.1797379274453;
        Tue, 15 Dec 2026 16:01:14 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1343sm7587007eec.3.2026.12.15.16.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:01:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Artem Andreenko <miolini@gmail.com>
Cc: io-uring@vger.kernel.org
In-Reply-To: <20261215234658.46299-2-miolini@gmail.com>
References: <20261215234658.46299-2-miolini@gmail.com>
Subject: Re: [RFC PATCH v2] io_uring/loop: add timeout support for BPF
 event loops
Message-Id: <179737927372.184562.16446953923492467686.b4-ty@b4>
Date: Tue, 15 Dec 2026 17:01:13 -0700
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

On Tue, 15 Dec 2026 15:46:59 -0800, Artem Andreenko wrote:
> Currently io_loop_wait() sleeps unconditionally until lp->cq_wait_idx is
> reached, local work arrives, or a signal is pending. This makes it awkward
> for BPF loop_step programs to implement adaptive min_wait, batching
> deadlines, or periodic ticks without allocating and canceling
> IORING_OP_TIMEOUT requests (which also pollute the CQ ring on expiry).
> 
> Extend struct iou_loop_params with:
> - @flags: reserved wait control flags (must be 0; non-zero fails with
>   -EINVAL).
> - @timeout_ns: optional absolute wait deadline in nanoseconds on the
>   ring's clock (host time, matching bpf_ktime_get_*(); 0 disables the
>   timeout).
> - @wait_res: read-only output status populated by the kernel (0 on event
>   wakeup or no sleep, -ETIME when the wait expired due to @timeout_ns).
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring/loop: add timeout support for BPF event loops
      commit: c4d70ebc3d91fd8e0ab50bcb5cfdcfd06c50215c

Best regards,
-- 
Jens Axboe



