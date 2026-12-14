Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242940;
	b=NVWLY1CbgO9qRgkp6OuDmo+wgPSut4thI4fG/PZhOO8MYqfqypc8Pfbgt3Qw4yH6vs61
	 FEJI8d6r6kItzCtxSOWYA8dbwfCIISW66SlnNlFOaMKCVk/VxtDd4lbPQe/minjUheRCk
	 S7vA8duI3K/SYKRk2Sx8R9hxW9V8ETKQk7v3hWK+clhj7RqQpPG5d/7v7UAoPeMkNLvrq
	 XYoQVLYt3fb7FZGaXmJw/b0z4soLDNiLCBg7xgZIEgQmL1vY2bHXiV/Fd5neZPLB7rcqb
	 TEjncT1gcXhpAX8y0mPWu5i7RKBKTKFBByDaVxzvFHJosFtUXj6xiUpASXlwd2IwHQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242940;
	h=DMARC-Filter:DKIM-Signature:User-Agent:Subject:Content-Type:
	 References:X-Original-From:To:From:Date:Message-Id:Mime-Version:Cc:
	 X-Lms-Return-Path:Content-Transfer-Encoding:In-Reply-To;
	bh=pM2lDHXfzqxIU10dHb0kZJsxPEXdQCgr/Fn0zPnDb2g=;
	b=Gkhogq8BuQ6vgqIJcFpTYa4OuiohqRfgF6gs8hHgJqdqlwhfAlxKS2W1xKnZ42HPdkwu
	 +HO7LqAgkrTWhNQMOPfC9Y/qcPbYtr9Kj24UCy8cYjqKac2koUvXPKvbfdLyeVBmzr2vR
	 sXN+eR7Y1IQSVLwdMEjqH+MTkYsfUbeHo1rYUxcMF3mb/cYE78pewW6MVJol3hej1i1BR
	 faspQapSVatEOVHIB/tgnWgD9+OyyQGuTk1DzDn01mu5l+laT0QMhX2Ijv+LZRJfQwvFT
	 5JBxP3/RgkMmSD5EG72KHVHdg3BHxeeseIY2l2aLutMgXXgv+HOwj9AhEKjghtEb95Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=NMP2sexq;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FADA606A338
	for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 10:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FADA606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=NMP2sexq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797242934; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=pM2lDHXfzqxIU10dHb0kZJsxPEXdQCgr/Fn0zPnDb2g=;
 b=NMP2sexqJkQrIjtlnpJ4ax3wMG7XreuRzPvzmlJutoC/1Bz0zN/Cg1OLFxOimfti2A4yBc
 4VUAZ2dyXZQc48NeYbCaZsbG3aSVFA9/cYFgZgXBFGrezpPU5lM4+4Bd6SfL0wdAnT7KMm
 HdSIkM4EjPNdKtORZjNUjgxZdG0u7fTjygMWHyzraY9FrFvwurg9FyNsZza2H3k6Tkz920
 UxDUcjhaP82RzvJ9jsbRZ0MOKN+lyyRsEt/WlXYB+X4V/PrhiOOPNbt/XAbALrjQAGSHYy
 jcLZfsIxHonzUL4XdqYV/de2jLUrqZYwDHg6Ob+K9crRFLA3U1Ht+wrnSLnM2w==
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] io_uring/sqpoll: stop SQE submission during teardown
Content-Type: text/plain; charset=UTF-8
References: <20261210160535.54513-1-zhaogongyi@bytedance.com> <20261210160535.54513-2-zhaogongyi@bytedance.com> <5342e532-9935-4106-b8e7-b39e69fa1a0d@kernel.dk>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
To: "Jens Axboe" <axboe@kernel.dk>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Date: Mon, 14 Dec 2026 18:08:40 +0800
Message-Id: <26e8f0fc-d07b-4012-a33f-8b6b0251fcc6@bytedance.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Cc: <io-uring@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Lms-Return-Path: <lba+26b1fc034+bc58c2+vger.kernel.org+zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit
In-Reply-To: <5342e532-9935-4106-b8e7-b39e69fa1a0d@kernel.dk>

Hi Jens,

On 12/12/26 5:14 AM, Jens Axboe wrote:
> Blindly tossing in new members and not paying attention to the struct
> layout is a huge no-no! Please check and think about this, there's
> actually gaps in there you could use. As it sits, you're blasting state
> across two cachelines that was a single one before.

Putting the bool after int_flags pushes the read-mostly group into a
second cache line on x86-64 with 64-byte alignment. I'll move the flag
into padding in the submission group and check the resulting layout
with pahole before posting v2.

> That said, I really dislike this patch in general... And I have a really
> hard time seeing how this could ever return into a hung task problem? Is
> this an LLM thing, or is this something you actually saw in practice? 

I reproduced the close-path hung-task warning on 7.4-rc6 in x86 QEMU
with hung_task_timeout_secs set to 60. I used LLM assistance in the
analysis and drafting. My earlier explanation in terms of mutex
starvation was incorrect.

The original syzkaller report showed io_uring_release() blocked for
more than 122 seconds in io_ring_ctx_wait_and_kill(). The report
identified the SQPOLL thread as the likely lock owner, with
io_queue_deferred() under io_submit_sqes() on its stack.

In a separate instrumented baseline run, I measured a close-path
wait of 71 seconds for ->uring_lock. At the 60-second threshold,
the close-path warning appeared in 2/2 baseline runs and 0/2 runs
with this patch alone, with six minutes of observation per run.
I saw no close-path warning in the runs at the default 120-second
threshold.

The stacks are consistent with close waiting behind a long SQPOLL
submission batch. The eight-SQE cap applies when the SQPOLL thread
services multiple rings. With a single ring, the batch can run up to
the ring's SQ depth under ->uring_lock.

The stop flag lets teardown ask the in-progress batch to end between
SQEs. The batch still runs its normal submission cleanup and commits
the SQ head before releasing the lock. percpu_ref_kill() stays under
->uring_lock, and SQPOLL continues to reap IOPOLL completions.

Thanks,
Gongyi
