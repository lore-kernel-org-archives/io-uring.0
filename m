Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343961;
	b=EiqiebLyk5ABmTjHSFh0UdIRtLIBwCbJK0GHBSyG1iTKQjZPQiUR7+3JleT01an2DeRA
	 5VNmhYuys1VSDg4B077FfgmbNAP+uOwG5GbogI3hESN8PKxE8H1NUc0ySasC4IniiH3Bx
	 TM5+ojc5GXNaaa0kWGC9X8RQawJSN6aCc0hywLV9usIwD4hQyto5UPBOq3ZqTWd+tIc9q
	 PsKHn4Nxv0yqkxRueVSMu18uDXJsyhse0R72ChOTKgbU6NUU7JcCU7PfLmzc3SLGTip+1
	 +B2J/JpbpWs7l8T4KehQbBFitDIuy2c8VIpWVAiv3BvvDf+1H+ZaZK7e/UbcAm2WN8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
	b=yzRy0oxOObqhAb7moG9up24awnbO4mIu9YeCaPbkJuQSTw07t/PigZEVQ4BEoVbtfSFJ
	 Tz6VOPyhixFbIrrC5pwJVN7gq3oKQ1ucNBEJiayQQu73RHVaONCrXi43pibcHWPM8VciA
	 Vce+e0HrezEv3PcYnbSM3gCmLZ76bJneyXrtjjBf5lo95SUTGn+y2dW8CWTlemXnVE+Eu
	 sSP5u4LV3Q1p4YToAa3UT4JbJhW3itgHGw+DVJfAvOGV7lWIFLX/1kl8cy/hKTT8XWjbP
	 U8DWspmjSJ/bXKKGkePB/6rnECgxvT0ohBc/A3IHOLWzpoOkWvdMNGcpy55rehydujQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r32bzrUO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA63606A32C
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DA63606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r32bzrUO
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b468d0dbf2so227561a91.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 06:12:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343961; cv=none;
        d=google.com; s=arc-20260327;
        b=QY9/9pTj9wisP7J9Gx9Qywp5Wu0Dfh6RqZ0RRUFQcxDuMetWXILsrKEsAQpMz5yG6O
         swOyN0ACeVbg3fk5hIdk35VM5aeuX8fm5p2UwwDnO0/jECmvD1i6+nhRjISvINy7wijb
         zMdxuN6ecNQyvSEVnwNbBmbFF8QjmKbmq8skA0nfvs1tD0jd5LJ10zrZVwhRlfnRdomD
         jiLUrEfu8tsn0vncvOVB5D5gteM5aPG7sVhBcmKzGFJy0tHuNPJaV0LUexzrbmORoQCz
         65zSN8ujfY1469d+PSCV8DrTGOXl/NQYyC7e1lc9X8WRup7TXpAODcqou1ibHQuxA5gX
         ad2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
        fh=EsMlVleU7e79Jeq9+JxsrGJ3t7e6fWmZE/8Wqm9vdwo=;
        b=MRDoRtZ9bx2SkOXv7kHECffGha5sNB8vmhUtWnxnlrOkcz4eX8KVT6BcGqCRDndf0z
         Zmoz2sgBObs66EW5SIOFK8njAToclVTQOAZaUPQbq7zx3uxj65JuxXEYFsoHD2NhtoNx
         plQripq8F7QDq1FEHLEs+hTuibGCNe5BFy8fa+zupIj1zj0kTikEr39JAuuofO1dJ1sf
         94+S9P7d7EKH/HFePkrDI9I8zTrTbw6w3BrDSCwuy/huR4Pq4YHB3sAcA5SGcFUvu5BJ
         s8dfFon3AAneX67pXDiJ4F2e46M37dwwwrlcw2HQh/lXJr1Hu2RT6oNLZ/l+ZTI0Vh/T
         az4w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343961; x=1797948761; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
        b=r32bzrUOlArMzXNM97bOZ7lJb9S//BfLURKqmcuupMc0sIb4Tvu2A7xr1pKA4zZxO0
         4zcrzTSjHGf2k0pGAPKi4NvYhxf4rnIeZpV6aoBnTMMiTrxukOnBKG14qffzqpJ8YwZa
         rHlPZOkAYGKJXlUqVnY9yh4uz5GGcUvtsEgR3Vzjpw5J7iKc/2QjLKtKD+yJyJ7U6CYQ
         ZFNo0GR6JlSuK5N5tO5c++VU2wDCXVa8/170N2k5wsmOWOM+g2t1L6KDp84P4yuRaJIm
         qKzMwlBw+p9bRpgwOst0eRh7w6lZWBOtVVZbU6jP7AnBhl6GhruPLehPd4oGsdu1+yJ3
         r3uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343961; x=1797948761;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DUbhRUtLWXUuPEfVF+fqFxK4JV1+puu5wUjuKeJcS1Q=;
        b=GxOLF75KnL2h6VRmYGewCBlMLEpuZBP6/6nEN+efn8F15X3wdIkkBoUP7eA7l6IkXT
         NVSqYMTuiiU1RBn8w7W98pt/Ve655CyutoDIWBmrUqT9WkVl0EIgG6oOR4vRqtOgGvzb
         vUgsab3Ya9WVTkPVcE5nZLDck4uNEQ0jQsT6rKkhPfVpV7LOM8ggwSt6fBWYO7Ww/YNl
         Gb9Hk4oESTeyFPNn+1ioH+6hpVM7Z56/uI1g0RhGPEUSt7II9m7axqCoLyhHq9yMftzh
         KgS5OM2m6s6/m/BAuzA/x8OwEvQ3NXjNynVJwFu8VnDLCwNieLyp0z9hHiNwKSOaXllL
         d2JQ==
X-Gm-Message-State: AB4q+uFiEsnxD7frZq+Tb7XRJqWCjXaLbKOqR4eyBj9rV/iBC127sTgr
	0thpUV0WpOvagIvGWgt1wsOv+6cMy33phbTp7J3PmTUAZbCjUMf9JNgz1w86nh6RET3NQSWf6CU
	YZZUxxrm32F7tdk8IWaI4tZLd0G1j/1M=
X-Gm-Gg: AZFdTZc+0H9G514JhiJdJycwoTlDsYNzouEZb5BrO0nwwPmgMahwtM/YVpMCSNBYRYU
	Rw4iYvR0SndrbLVKON94K5EgJQIHnlbn7Vd4L+wUnn/MRh64SCGDtyUY+OqdGYtXtzOjlx82kxn
	bYpo4SmnBg8HIUyA1jeKqWHD2szoAMqqz8m2WBMHU/0GSfFpGwLXthG/9kY5XhWQUXRDV+IW7AI
	FxLOHmV4yysLNzAxC77t16NwNLMaddJ6Z7EQG05JnfW36gdkIThQ9XMm1oe3wrrTR16K57/l++X
	H0mY+MaCiiW/Of/qGTtwNiAlfIxZZ5Zlf5SRig61Be7nzG88HrIHmxJDR33SajpVWQljAVCd+fP
	lDOf/Hs/gsmZLRw4jjOcE1wTD3bRgIcTgOQBOKDj49rFiv4C/55aoAI9pmlk2xz5ZiB4=
X-Received: by 2002:a17:90b:2750:b0:3b3:ba43:54c3 with SMTP id
 98e67ed59e1d1-3b931b15680mr1958725a91.33.1797343960709; Tue, 15 Dec 2026
 06:12:40 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
 <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
In-Reply-To: <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
From: Pavee <pavee.zheng@gmail.com>
Date: Tue, 15 Dec 2026 22:12:27 +0800
X-Gm-Features: Aa3M54pr4ip5sLvoaCWTb2Y69YQjU9gXxtUJX45cHCchlyVkR5q9HUN1D8j-tCw
Message-ID: <CA+razEPsPw5YJ2M1WcVqbOW4eewuynZoCehrk1tNec8h+_RMnQ@mail.gmail.com>
Subject: Re: [PATCH] io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
To: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sat, Dec 12, 2026 at 02:16:25PM -0700, Jens Axboe wrote:
> I don't like this patch very much, how about something like the below
> instead?

Yeah, your version is much cleaner -- no extra field in io_ring_ctx,
and rings that already detached BPF ops skip io_bpf_ctrl_mutex too.

Just one small ordering thing on ->bpf_ops:

> +     scoped_guard(mutex, &ctx->uring_lock)
> +             ctx->loop_step = NULL;
> +
>       ops->priv = NULL;
>       ops->link = NULL;
> -     ctx->bpf_ops = NULL;
> -     ctx->loop_step = NULL;
> +     WRITE_ONCE(ctx->bpf_ops, NULL);
...
> +     if (!READ_ONCE(ctx->bpf_ops))
> +             return;

Since mutex_unlock() is only a release, on arm64/weakly ordered archs
WRITE_ONCE(ctx->bpf_ops, NULL) can still reorder ahead of the unlock,
and READ_ONCE() won't order the rest of io_ring_ctx_free() after it.
Swapping those two to smp_store_release() / smp_load_acquire() should
make it airtight.

Happy to spin a v2 with that and re-test, or feel free to just take it
directly!

Thanks,
Pavee
