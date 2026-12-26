Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301631;
	b=DueIDg7OwekAUjwko6A1CUO8at1RmpJg48S1QbaIaoZ4CDwuhMlnlB9LbixgHxiDfifp
	 TchfBG4N6f+s9SnlbMDKSEMV+vp43+5h4W6qnCi7uCi5yOryxdsJpzwIKCtOJZfqcM+Mh
	 0lFlUdgFcP+st5PuWUCRwmJHJZsfbRHCFGTRgm77O9FE/0ONpcmPIrsa5H2vL1r6MtG/o
	 xNkmBZE4NWAwVHlvcxT2FbJgzgx6K2I/4lOo0QGS8EfeI1A8iypUImR9n6e9IJ2J3S5om
	 tR/WS2IG3U5uDB7K7RV9lCI1aUbmcNV/3OVMsemk9xiNtz8iZjsHqjEsfD27cN65iXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dEp6wez0e1ifmZBSA+pFyCDHwVATblIBPfoJJUS9B20=;
	b=q+zLePlUeEdblvgHfhVy5IoqtAITYzySRf73ZVuRHDpDXZLynnTDt43Syzyre7zq/4Vl
	 u4zGt6V8ioPBFdQM4ClDI0/S1vmtoYNC10AukeJG2rksUJmoq3BNb1FFPdf36EILiDcrD
	 KgzQTgtW8qhDCxSk8S2fCdPHT8vBnQtlH/TNezTXPTu7UUQTRKqc7/v4L2l5ElBKXOwEY
	 ufGhLSlxPop39k+qeUZvigB/hX6MPz6cEAGAyw3W+vzrL01s4uUZUxxt9F7YugxGggD5O
	 tugKSAH7REOnbh/QnSyrLWH1dIv0XtWQmU2ymyLUozwcRq7s1NenmiuZO4m/jVrE+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XOQAkaSq;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22DE606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 16:13:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E22DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XOQAkaSq
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa699ce1cso6912000eec.1
        for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 08:13:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798301629; x=1798906429; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dEp6wez0e1ifmZBSA+pFyCDHwVATblIBPfoJJUS9B20=;
        b=XOQAkaSqqp0rBWdvg5BfVCJxC1V3AI+hIhXWAk9sqqHW/QEiHWCNC76fm53fWPKADd
         gVL8Vd0pYmoHxVeN82n5nzY30x+EGyILukuFeCD+ThhJGTHe8EJ9SgifE+mlR1DsHg3y
         0Sloo6teiQd+zYymafBUFRGB3VofmjnkEm7hL5DJk1TDJM+YPFeFOUEzUWahxqAhU85u
         z10lSy4UcmFmdlIXGLz+zpfTdm0HcQfuFFjfLCyqzFIvZ0jLunqSW9CUZk52ABZwatLQ
         ZFCUQoTF6huv+Tt1Xh4qJ+jjKrUCFA2NVOtaXaaJLWdRguLFufYpCGnN8Azuk1IGk4uz
         uxdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301629; x=1798906429;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEp6wez0e1ifmZBSA+pFyCDHwVATblIBPfoJJUS9B20=;
        b=vIap2CM17zQXyctwh0ElVV/O4x7bTgcZvi/sSldvd3D/CRy0TIkBET4Qcgn0BAu5mW
         /J9huIc0/lj7nKbCraHsIS60bEITVs5+VwA57N6Yzv/DRK/+2nrif3aJCHVJQm9W6lft
         pmX67Ts3LvcYhy+wTDsLZMUYE5MM1qVszp16tHdddd/aYPe5Wt2WKX3mnnR0mmdSwDdm
         MpEV4yvHwnRxuzgeprDCnNzGfeQ/ADHOXFXwhvjVI8iP397jvJZFYQq5B1YZS6C34FaZ
         ZP6nc2vGbkIsCrXJHT3+Rlg1jOArpV/3uMm+54GkdluJLduaMeGWZe3SXKfQVxRhG39O
         L/sA==
X-Gm-Message-State: AB4q+uFOyE27Lk3l3leSCTOiTI0CkBA9jHuI/Y5TkOFzh9ILrdV9kPjb
	fDSaAcKUECbguWMHcDO6N1pycd1ep6e4nLEzE9XHsParMAybYsnz9sF51eEFhxW0lgM=
X-Gm-Gg: AZFdTZcfaVR+teJcOKSBOMNNCnM03t+l3wRWbgehea6cO9o/Ed5QEp949dTCIDNYf3G
	oXggZH0bNw4FUCSDrtVbJQ6X2WqP6gd6nR8ir12acZZl/FOHBJz8cjWwKvzboLsjqx2OI6NcWVy
	U3in8cDelZjq4qM/DhZ0PZJhV3l9hsmxg2ZptKzd3hz0/wr9TDvwZSjVBkZQCbqrQhPQKnbtuUn
	B6jngr1sOuLvZgAhS/vKn2qHS1ESswxJ8Ixoy/1bhM0pyGecuAWh5XNpK3/IzkDyGjLkHMNNs0p
	VdV8lTg8bD/28YEpPhSzPj+8S9Ek/082qGhGzUpGcuZJekACXi5e9xTVGBMWsH2ZLgH1UcksH4H
	4P6rb4gFS5Cb8RzVsg3aAhda+dJSXvb6zFZXpLpBX3Bhn0bdLcjnDSSayH8PwqkNLYe0GT67Z1X
	b8c6qlIAFwxbNkeF+NygOXYBxzqSgX+mGyanE+5+n1qK2ddCgBmWeUiIni6aGeoUtXWnV31D5LH
	sR5+PiKoqx0GQdCoJS8zZEziTbWtDUcQRR+zpoEKXYuertRCNVnBah/huv4TMwAmQM8BaaXdiwy
	ouVVeqZXLGujaOgYAsVmItgWYZ1ngKbWFJLp3SilJ7r4G2q3RU0j6zQz/NGSHZYrZOiP5sYLySu
	CNsfxOmVtXQZHsaqbpFrOj82VeEXAa/8h+0/PUqo8Z4aZJUn0P9nk56e3wW6b8gn96vYA1hFn
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38b2783ccdfmr22236462eec.9.1798301629008;
        Sat, 26 Dec 2026 08:13:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm31787471eec.12.2026.12.26.08.13.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 08:13:48 -0800 (PST)
Message-ID: <abdcdc5e-af9e-49ea-9d2b-ea87d2a2e56d@kernel.dk>
Date: Sat, 26 Dec 2026 09:13:47 -0700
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
Subject: Re: [PATCH 0/2] io_uring/timeout: avoid redundant scans on timeout
 lists
To: Cao Kai <ck@hitmux.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261226130103.486775-1-ck@hitmux.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261226130103.486775-1-ck@hitmux.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 6:01 AM, Cao Kai wrote:
> This two-patch series removes two unnecessary O(N) list traversals under
> the IRQ-disabled ctx->timeout_lock in io_uring/timeout.c:
> 
>   1. io_timeout_update() currently locates the target request via
>      io_timeout_find() and then calls io_timeout_extract(), which runs
>      io_timeout_find() a second time while ctx->timeout_lock is held
>      continuously. Cancel the hrtimer directly on the located request
>      and reposition it with list_move_tail().
> 
>   2. Sequence timeouts and non-sequence/multishot timeouts currently
>      share ctx->timeout_list, forcing sequence insertion in io_timeout()
>      to walk backwards past all armed non-sequence entries. Split
>      non-sequence and multishot timeouts into ctx->timeout_noseq_list
>      while packing cq_last_tm_flush next to timeout_lock so the timeout
>      block stays 56 bytes within a single 64-byte cacheline and
>      sizeof(struct io_ring_ctx) remains unchanged at 1536 bytes.
> 
> Verified with custom timeout/update/multishot/exit tests, cross-CPU
> -EALREADY race tests, liburing timeout regression tests, and pinned
> KVM microbenchmarks showing ~44-50% latency reduction for patch 1 and
> eliminating the O(N) scan over armed non-sequence/multishot timers
> (~1.2-1.5 us flat up to N=4096) for patch 2.

Both of these look good - patch 1 is a recent thing, patch 2 goes back a
while. I'll toss some testing at these and get them properly annotated
with Fixes tags.

-- 
Jens Axboe
