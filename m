Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379300;
	b=gA/xQSvJ+48O1u24tWNMIR8RRkO/iHFy4pPd5iPc4gVFS+a/+w9Mz4TrQDdZkKeEY8LI
	 R+8ttyF/6X0ojo0fIXInvlV9nyGQvmS52jj4rQbNaxlcr62IEEeuInB6sru+wB3C8WUQl
	 wfHCGYGOjn5L3cfYnugFYGw+SNBB8GtSpObNpMxk186utvj1zxSlPuPf4jMHKKjOPXufB
	 OqzFWhRzVcPItLzff7CUVpPzd8Vr0r1omyxK7SD/JSHJeTvLQaFd6nkO1h0Eu9Ze7x/Gx
	 93ehk0y6SiaOo2s01XqMF/Ij5jbRDMvhvMhWMHIwtVigctxccylfhWn9Awna+yy/GoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rCUcmfX1y994rS7g17XRpc3Tl9YwHldFTAzeG3FBfZs=;
	b=kseDneB/YN7FIihxzlqBKyZTl3YW78SGhjkwBewaFVy2RRuqiOVfxohrYH9uQihZsSM1
	 yuxDQXmCMo3st8ub73qkrCF33NyBDjoS9BPl1SNeR6ZYU+6KQhS03a+QdUjQyJ6xt3r/A
	 F8VqZXBa9OewufKRoYw4tHKHjJYwn4fYJ9YGgPEYdHLHOqxfzgAMt2RI+hB2eese91wcV
	 RSIjYACGYwEw1N6sQ6ugEsYbYlP0BbGB0shEAGPW4tdCbcomYXHUp7b53ezcSz/FZYIF3
	 d82rnun1xG60JHIg2Zkd0iZYdKDX0gSTjdfnpIQDHTygFhKo0NEvufsevuMSvX3HjWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="GFF/u9g5";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F654606A31D
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 00:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F654606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GFF/u9g5
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b931543721so751244a91.3
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 16:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797379299; x=1797984099; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rCUcmfX1y994rS7g17XRpc3Tl9YwHldFTAzeG3FBfZs=;
        b=GFF/u9g5nZHxzCQhiMdMt/IQcYxYGAM2DZgOCGe9Pz0PE/QvOHJwVcJcTPxcAAwylf
         8taXuCgwzxcsPJBNxSTS4cqJ9UAQMDW/hkuiDot+TOxYK5OXToF+ZCrH8jgifIjeFhEn
         Wg7wFRVZA52b36IvNM4nxfnKkekedV4V6DW5Uz29vRAodw0m3nPttOiEGTjXUUrAxcVr
         tQDK0KTmM8fQdiPanL5ib/waBzsqBKxH9w0ujW94y2uVLQ0fyaBvkR7STfne/wzXmr/f
         tczM+yv3mWiihlmEkMXg4RkoUZiKtVKl3+Ic1As9y3/WVvhg4eSZWaFqJQib6vo9TJ0F
         vvAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379299; x=1797984099;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rCUcmfX1y994rS7g17XRpc3Tl9YwHldFTAzeG3FBfZs=;
        b=wGfr95UhsvbD7g0GbbacSbV8B0ORGxKWXhdvxFFGqFUASBOwxL3Ycc+vvH8Ba+4J7L
         SHsVpS83Qz+4LMFbC0pbzc2/J8SvjRNAFBZNEyjJDeZBRMQmWshPiAQztYNRHlQKRjgJ
         QPZpdPFDfrHppC+g8Kfi53D6iwbtJVNjRmRv9XtWSEUEziKVV9ORKsUif0+fNKZUegpa
         8yTVMN3zptIGSG/t5KLvXSMKfdeDK2gPdWkOEsUxkbFm6c00l1taQXehTATrcGx17Rnr
         TIwlYhDgh57+MEyExYAx/8kHdhZayhsJAFNhqDA/3CDuXLLJ5ytatQJAzpBqJlygss4p
         EKXQ==
X-Gm-Message-State: AB4q+uFTu7D4ou4zF0XDGLRQlPxfIPsPYIw52XeS66Phadxc3iIXS2rR
	+WW8128L+xZ6RzfY42YbKLTTYAjzz18EELUJTnz2AbHY5FYQipoIZllGqiQXb8TmxBw=
X-Gm-Gg: AZFdTZdTWMDEvyPT9yt0ltRRb3V6B61a67lsqQlIaJrDDZDiRpMs4wXhuNIYxm46DQN
	lHvbpLcEt0vtxgUhnGH6Dqno1VL6DfGfn02HINLTVu5WgiaI2K80WjU2hPMqTRS/etZQI5XVkyF
	Wat9eea5DUxd3H5rf2mqmJCJAkgLnhSSStb+U34wG93e3sDZHTAdf+rivHLaJI09RQE2CZKIESf
	M8ys9M+VQiFnYMeM2pegNAT5mTpusCjgYspSS7yFDlYwqLZTFwP9C9d+Zh3NzfOunBUkEzRboKF
	Jkd1F2OXD435GbsCpxFvOuIwm5I1K8C3C0HsHbYjlVD3ibU0JlrIMh6k31HxHbl7EUbAvsgGP0Y
	GuHgmGMfU8KJ0JmO2MWjue9xKfCxXGWIEfryItzjnCS2VMigbakfIHZ5fY7tUAH45kzjd3+eRJD
	KQGaLDQ70owYlMQ4WB4gLjo2fzAYNDLzgUT2gnFvxd3byGGCMztYlPQWiRJIK8scPCv+mesO1zB
	As3/pbpRM33dZuqfPvziRYn8fX7KBvNzfN/8eOEIP6bD7ZRqitmCMfTztbmOo+/sNLZW3CJAYAn
	sIgzZf9hnOkEUX3dpcjx+nWQEXMXADIZNRZD2OAWz6pTZDI8jHHiaEp0UsITalQ8CAJXxZ7CiT0
	eggbFesxGUu5zeduDA+nzkxdFSZ14amRGyJTyW+S4Oo4lMv5q3xcdgV3PM8C+MPkOzEEKsw==
X-Received: by 2002:a17:90a:e7c8:b0:3b9:4b13:8714 with SMTP id 98e67ed59e1d1-3b94b138a07mr418029a91.37.1797379299441;
        Tue, 15 Dec 2026 16:01:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95e36sm6348301a91.4.2026.12.15.16.01.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 16:01:38 -0800 (PST)
Message-ID: <54f0ba52-c044-4fdc-828e-e2b951a1323d@kernel.dk>
Date: Tue, 15 Dec 2026 17:01:38 -0700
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
Subject: Re: [RFC PATCH v2] io_uring/loop: add timeout support for BPF event
 loops
To: Artem Andreenko <miolini@gmail.com>,
 Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org
References: <20261215234658.46299-2-miolini@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261215234658.46299-2-miolini@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 4:46 PM, Artem Andreenko wrote:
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
> Wait expiration uses schedule_hrtimeout_range_clock() with
> HRTIMER_MODE_ABS against a snapshot of ctx->clockid taken under
> uring_lock, only after checking for pending local work and ready CQEs so
> the non-sleeping fast path does no extra clock reads.

Can you send a liburing test and man page update too?

-- 
Jens Axboe

