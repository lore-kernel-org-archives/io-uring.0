Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666008;
	b=TMkHbzduM/fSufZJtxqkkrhg3GT0IddwsAg/fxUQiZCsV2jb28SLxoh+Aob8a1HZqPce
	 aeaIAYh6+Oa0XTjuhixpnVKnx7ZZLHjw8gxLLHFvF66LMx83U1O0sMjrqDFFnYFglBK5w
	 EoEzjGdMepsSacZbHD0zTwLYmVig4fWvCGKe+CHddWqh6hdfjHrIf1qqHa1HZZG9vuRvO
	 nZZ+jA247bS08gT2xeocTGCvfM0aItu8L+z0qW3B4hcxpURmJbEtPkq0RzdOyienx0MsV
	 YkznoUQjG+3GMUVLHSfJs0eSW0YbQUsKSMpOlFVInxhQC1fKUzM7aX5l3bWBcfgqCZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666008;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=U89I/GoxC1qtDtZfj3kGcWdlqKDb6PKZX6hJDA8DIrg=;
	b=1Q89WxrxF9cuYikJxqt5Bz60wRRcOfVi/UTIJU7B9X4Zohhq/7pmOXKYDzmHiJ1UvN/X
	 6Wt+KO3CTEJNv1uFJWb8KvjLCdDJ634KF2YngjMTjkuPuken09S7EMtgT22P3K/2YDUO9
	 PVdpgG2mvCNXglJxmMK+i+4DGm+EfTf/lSvEbSwNvkgogJLkx6dE2iLgQxTIKxgHC8Hck
	 J9QEDasf0eB1EusbOVFeZJ3pYjWbm2niByjT63sAp6SSlrR3PMYvJJCRvDB3qNZYrEeEE
	 CtUIy1LW54FbdJjqPecTQIiX1nntYGj+ReV4YLhYRAAz6jMnMZveWoKk6oqNYhMCwmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JP1bDVmW;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF85606A682
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 17:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF85606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JP1bDVmW
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386d1859e1cso82771eec.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 09:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796666008; x=1797270808; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U89I/GoxC1qtDtZfj3kGcWdlqKDb6PKZX6hJDA8DIrg=;
        b=JP1bDVmWNusJ45z/CraGWwQNGcBU/i2UdKH/i89pcokRK9wmyHTrNfZbFxt8BaMZMp
         FQwfB+DIBOvFw+XRnZdpFG2s9NKjDa4gfEEp4ngQ0TpR7kKJTM+s3PiM7q1OguhZLWNW
         PuTvuGFAweRKN1+PGMBbkVja3Dwb8ZwoUDiNpqCrbUIHRaWOwGBW2XcFQZmyWIX8/HuN
         s+o9LvwXy2Syyx4TzoxiXQ4DM5qH40KaI6RvkgPY+fF0FIHqE52+P8BF/abhzowfeyoB
         D30/MPsMJmhs/+rZBw0UAhPPe+fKqIcAx7bGMFXQUgNu0j4xAJ3fR/UV3oQuTV9AQOlQ
         65JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666008; x=1797270808;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U89I/GoxC1qtDtZfj3kGcWdlqKDb6PKZX6hJDA8DIrg=;
        b=wYcUJR4Zr6hJoGlRKWw8mnooOmEba1NEyX6shKnYYTiMsdC3obOaO8BwvepuTkmcFD
         x03SbpiylgRNiNNA7CIQFyZwv+UA8gHoOfGaGFqEevgvL4A1HXS53t5HroRZ6MmlS1qL
         2AsBEst+rgA2wNiKzuqMBrP9EYDfbp5PKirfa+UTPlJn7BTyJYZ1xOD/Qlqd6zHV33m2
         5oUFhh0w/cnxEalIx/NP1iBAbgteAJYSrVyfWEOgVOPMSpyZggavzI3SRYKIDRPM/jCy
         gMypdCvkK8yxNVgLlGvnv5oBE3Yu8ZFI9hRr9E4XcqZSpboh4PmrSf0p5nc7mHpuVZwt
         flcA==
X-Gm-Message-State: AB4q+uFd55PgQen31UAelT5krfmzr++6LUzjWGWdP8pN5mKDxk+6oAiQ
	ke2tLSJS0RI62EQ38dTC5lwU3XthO9Nu3SNYtieTDiHSO7lrKjRtOZJ2K9mU/NuvhnM=
X-Gm-Gg: AZFdTZc5xcaseEPvRlxr1RIuX+9xaFlmxQE4voQsUwNaSJv/wCNBZ5/+ps4HwzUPqsT
	TnUPAuP227JNUmWqGu72ib6GknY7SL1T2RXkn/JslINiSKtuJLCvf+e6n4I8Apz7nHAWB+5Q8PE
	rRx+QRWG17I4/lD1E3GU4wqvtB4uce4bj4DdcbQ+EcwP1067sVegcQ2ESJ2ChO6NN2zL3lkoS3R
	nZVoXsjxjTPIhw8WlCaaqqnLjwLhqIQsI1L9Bcq2ZsU0MUyJv2lBqkVOC7L72Au2xJiQGaHpV9Q
	gTK8xZp7n+3qVE7hLUtthdJ4rU+qx86pCwcg4zsPQAnG2xFvlddlxjPUzvvq5BFw97oBjq69cjZ
	P4pJIF6jYx98yRBHbgl70dlb8Fxj2/c+rUM1/YISjvBs9Z/qyuVswpvwc0uGvzydGjvTkz/IUBf
	foATMDvJauTLrOtgcqyh3H/tpcjLXCIBd2GhMNDYXXqkvdZlTwyqmF4YPG7HsinCxNyMHN/TkFT
	AuUdGPZpSeF78y7+yOE99s/JkeQuV8zx3RcNEfsxqTo3CTYY/zVFan5m03aUnJoBUL89GBW4bG7
	OgrT32Fl+vmeXycyzk/JcWSmCfN59BVJ6co0AhHhcRKSbeFYM6OYmBCZZMce5CdLJbBlrMFO5W/
	EAa6dK/vY52M0ayiOrr+rq+QrKW63XBFyUOyB9widhHtIlpIf
X-Received: by 2002:a05:7300:430a:b0:382:2ae3:b1d0 with SMTP id 5a478bee46e88-389abf83f66mr232293eec.13.1796666007605;
        Mon, 07 Dec 2026 09:53:27 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm45003069eec.5.2026.12.07.09.53.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:53:27 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Tao Cui <cui.tao@linux.dev>
Cc: io-uring@vger.kernel.org, Chris Mason <mason@kernel.org>, 
 Caleb Sander Mateos <csander@purestorage.com>, 
 Josef Bacik <josef@toxicpanda.com>, 
 Hang Zhengyang <hang.zhengyang1010@gmail.com>, cuitao@kylinos.cn
In-Reply-To: <20261207083100.467469-1-cui.tao@linux.dev>
References: <20261207083100.467469-1-cui.tao@linux.dev>
Subject: Re: [PATCH v2 0/2] io_uring: account remaining per-ring
 allocations to memcg
Message-Id: <179666600691.41195.14568608721680972076.b4-ty@b4>
Date: Mon, 07 Dec 2026 10:53:26 -0700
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


On Mon, 07 Dec 2026 16:30:58 +0800, Tao Cui wrote:
> Rings and their per-ring objects still allocate with plain GFP_KERNEL,
> so a container can park kernel slab outside memory.max by opening
> rings it never uses.
> 
> v1 carried these two patches in a seven-subsystem memcg series; the
> other pieces went their own ways, so the io_uring ones now come
> standalone.
> 
> [...]

Applied, thanks!

[1/2] io_uring: account the per-ring and task contexts to memcg
      commit: 1cfb42cebc4a0fa8cfc997023706b238bf9128bb
[2/2] io_uring: account the remaining per-object allocations to memcg
      commit: ed5396dbee6eee2c1f913d6bf747ba93a252706c

Best regards,
-- 
Jens Axboe



