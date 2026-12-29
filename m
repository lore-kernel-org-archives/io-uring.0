Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551220;
	b=vX+ET85sRkf/NjGFd2qgzGwGGfPAb6Fg5sHbkLkvn+mjgm03v4A+K/29kobZAcY59fSO
	 qEvuUAz5VYjyVKgxCgDEOFPg7NyFwYJm+BTNLz71BKkovP7HGhMxkMqq6skhNJT2uNqW0
	 fKez3htUB/hJNJ+bn03uv2H5h5aGWhUreDkxIexddoVE4rRoVBSY0miCTCah+OTaXdne3
	 zruz0p7r8b9WVwZVZ8woLTYmZQxCHTwl3pqhhbzpYmWsZZNMc1YY/rzOgq6ILQCWuMKd8
	 5sJ0i8DF8TTTQOpIDcM6IWuncqx2dmsbH0m7/0JAW/z9feW+o1TVZbAAgtq8aL/PYHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=e4YO3GioqknDnKXPxYcjLfmbj9tj2ik4D73u3H9My1o=;
	b=q/a2kRZ73xmoXg9xOPaTxa6FnVmRgEEWfQK9QEsyhqyTKvSHJkoBs+Hb4XR6tLMt8uy0
	 V7DIOr5w0ISmyK8LheasAsTmKPGe3AmpFOBbNq3FiGfSJAZ0pnxfdVZXBBfHqljsyNKHd
	 Jl6+DJiIfUFC4tqZsf9Ns8fLO5gxdOKKZuelGXxI/CqTYrSeYByAIF3Q36obtFO8dSdeD
	 /5q85zQjy6xjgYKiEdU3GcrwxeK6IWCwqCYBnznOjpCbEQJE3HOIp4NLZ8of4svYKR/5w
	 Lz8+dlw3Zm3+lNPirJNGsIZrcM5R+DmqpBaWIc8q2tOngaCvwmb3rFSAPn95wKZsFKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=REtumgDo;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45813606A682
	for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 13:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45813606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=REtumgDo
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so10338655eec.0
        for <io-uring@vger.kernel.org>; Tue, 29 Dec 2026 05:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551219; x=1799156019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e4YO3GioqknDnKXPxYcjLfmbj9tj2ik4D73u3H9My1o=;
        b=REtumgDowEp0XM9gkHLI+ec5sQhLw1EwX4MAfbhuAoN5f3ke2Ei1tyR69V0aWtZ5qX
         7Mfy/7NHMZBbbEp7hu7NpMs8gKfLSp81lfIK/NbwR6owxBJGjlHASOQDk7uYRtqpqM8s
         IdVxXyj4T1JZs1HHzdm66+tGA9cL3x5wZ7lZB3zxCt+MESSPqaUCGPcYhrODuEE4Lx0R
         MhaCBvRDhYS98fLHMVi6BSV/oiU/kvQ1JVBWz8d3bPlvWrUpHWiiAawUHNDjgK+Pjqv4
         xubqpW+3dCep3w2641+3li4Q+n5SkJNIxou5L6zNjPNvk6y1d0Ey7OkrubxNtK08lrsD
         6jUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551219; x=1799156019;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e4YO3GioqknDnKXPxYcjLfmbj9tj2ik4D73u3H9My1o=;
        b=tKhNgc2RqFe7UIEp4ouAUQMo/HEbL6GBZlU/nqyvNAwSNGoXCNGzzrEawIFGqz04PU
         4PbschTKtsw8NxijOVJPkBD0CeHFJDL6HfZyHjx5WQYxJpfJDJuW1vGUOO4kzooUJQsc
         NqRsvxWTx/nJIVMYhVQDCIwjR4h5sSvJwd/18ogJ7THbrIqheEiRqIpYXrgGA4nY1C2B
         iZL/1HOVeV+nfSx2s/8d1wsqQuzrnPMBx4KJrNUCGccnna5ctUDuzKn058Fu9TjXqWSw
         g/mEZp5l2+kucZ78GjJ+ML57akRGBQyxfEA2lPa32xKK2DZpfSMS1oUc+6er4bTh9HOe
         Iq9A==
X-Forwarded-Encrypted: i=1; AL+hErHtpq1SzKe1rd4T/gNomwBfm2tWk/TOOX4YeuBFxBLOfZfWmaywqBP29CCwszGur8ehhXtu/IWVAA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYZF14KnmdHPcb0ubXZGuJOlkcS87qmEnfdNgNaE/5ruIas2lC
	NPX97POBbImfhSnDRl2mvtTG23Rd+mq2i7RqJHstUrmTV9gmQiFwKuOp8JSB3AORFwI=
X-Gm-Gg: AZFdTZdFdpgV5CdRc2OcYvfcB5fvl70njg3OF4qu0w8cknzhdaI74CqELmEGilh3DwQ
	XF9jAwIgAna6HTKa5X1LOa8x8dKtBYS8+6gAxz/asOgDKe7bUgq00CQRHSdspF+Kxguuzz6UPrc
	Nte0pePrq9UwDggS6fXpAMUDniQFbcsTvyBKHUOlB8xrfBDYYU2X4Ehz9o57rZ6oY/EyygpE1+H
	SwtgyS/CIN5TJeU952GlOtHqukr5TRhuQbVCZjXyKmC8BL/kTI7m5bC0xYUbehAiU1GWnNOsp9z
	198/P6Qs00VLrIKFOHrjYq6KqyFOBWcT5py40buoTRx0bPcFoaoH91TocpMBGEorNRgAGSfFnqp
	zzUFqCV0xzh3TNFFVX4dyn09aUXzwRLefPxZXnejbWFfJTfFYmoa29uhN2AhFdy5zV6SLDF/g5M
	otXEfHpljrr8BRrVOYkj5cqDQmkcMGxI0YDxFCThHr9AEkdQTgORc6zwI3fNKQtwkecWqkyThUk
	4SScG0im/OeyEuYD1Eg7TSuITMVmvW0eC0lI0fqSs8jg+hQhb7ndT6fe3kZVRcPXk9HnUsI/lrG
	fpvthCvUETcfmUZcog+C2KnnEQzTGEcGhwLJTM6a8il9wDhWIsx++BJQglsGT1EyXmorFW/ACrg
	t2pz1Uzi59M6oRznO6bg3sHgUcZJhPvf5Qt1AtiEhpfyZ3eZZK0rSX5LxI7gkVRriUFkIRtOt
X-Received: by 2002:a05:7300:1150:20b0:38d:1c2:d950 with SMTP id 5a478bee46e88-38d01c2dacamr22271596eec.31.1798551219188;
        Tue, 29 Dec 2026 05:33:39 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm77603179eec.15.2026.12.29.05.33.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 05:33:38 -0800 (PST)
Message-ID: <a7783d5f-d462-429c-9ec3-98d6bd3d0548@kernel.dk>
Date: Tue, 29 Dec 2026 06:33:36 -0700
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
Subject: Re: [PATCH] io_uring/sqpoll: fix unused SQPOLL thread spinning on
 32-bit
To: a.dulemata@endian.com
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
References: <20261229-sqpoll-32bit-spin-v1-1-b84c0852c5f4@endian.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261229-sqpoll-32bit-spin-v1-1-b84c0852c5f4@endian.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> NOTICE : I used AI to help with the patch.

Drop this, useless in a commit message as it's obvious.

> Fixes: af5d68f8892f ("io_uring/sqpoll: manage task_work privately")

Not related

> diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
> index 4e31474121..8a3a6c5dc0 100644
> --- a/io_uring/sqpoll.c
> +++ b/io_uring/sqpoll.c
> @@ -304,7 +304,7 @@ static int io_sq_thread(void *data)
>  {
>  	struct io_sq_data *sqd = data;
>  	struct io_ring_ctx *ctx;
> -	unsigned long timeout = 0;
> +	unsigned long timeout = jiffies;

This now causes 64-bit systems to spin for a jiffy on creation, which is
arguably worse. jiffies - 1 would work.

If you resend a v2, cut that commit message down to a single concise
paragraph, something like this does NOT warrant pages of text to explain
the issue.

-- 
Jens Axboe
