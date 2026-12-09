Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786528;
	b=JUwGTxKVLMyTBJN7s636gOyL7luZIXkqRHlJKLhNMk+YZiIPG/DMp99acInQg2YBvnbs
	 /QHkdI0FEiNeootG/a0DkzmHpiGzCbFfHZ0sqSqkyOQVphDQXv17dWi8C4MxuOyJK9AKm
	 +96e/iFot54lzg54xbQdQSIY5213DpPCpmeAIsHwU7aGbAFkaTy0dMk1G5s79SAkxNCtF
	 g5irfi5f2xdxtCJDRQoP8UI1aGquei1ewcj3+l/swXh4ABnqDFrK0Rsd/HGq5kfIvRM43
	 OruCPc28muEGMlFXRQY7v2cdeIrBIVQ2F4RezlkT9NVy37IEjrRdI7hnNB3GlXrLVtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786528;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=wcrPmDpg3wKYMtMeeXxGCx57St/Kfk8W0KZUXZEzIPI=;
	b=YaYKFcaSpqe495uN6x3YtWaJOtfJPAWxQ0zForMfK8vLMBZ8K9ozoQdH7oMLn0X0l7+j
	 +mR3XZRUWp8hUbSBjNoNVKwgBcTc8SPT3UH5INywhnm5Qfg8J3q6HGiGxihjMymdJinBO
	 NFw378HsSU8Eo0RPZ1HAtxHvdBG/4UUJZwufk2leKMBMHDvw+5hH23cnZuifMKDIcxXDD
	 XTBBF2BjoOpsUmMwfzpKhr5GINx7wW3rFXp8XZPGMzF0TMH+nP/Et7FyhkAVYaUsOGf7B
	 e9mfb/8bkoM4SR4kc8Qyed7paU75rG8Lm78wjITxp4fZX9yzJSgfSmH8UZsmmQtHcVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=q6er04hq;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74141606A333
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 03:22:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74141606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=q6er04hq
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so975932eec.0
        for <io-uring@vger.kernel.org>; Tue, 08 Dec 2026 19:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796786527; x=1797391327; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wcrPmDpg3wKYMtMeeXxGCx57St/Kfk8W0KZUXZEzIPI=;
        b=q6er04hqJXxIvM6t3fl/1CYyb68UBkBGeVXoJcajDVHx9g/F7WGMFrD4WjMPtV82pt
         Sh2umQHZUD4GrHdwxO5d2LCCAtEOkbxGf9ux/uJa5XnEIz9iGjV9/QsD2V2Yuxs7Db2P
         T2Q+LdpjaAV75xWqrHyAXaIStbsCe1pi7BcVI7U8FZaxXdwUdWYWNJF3t2Z0CruU3zRM
         62EsDz+2e7yap3/WgnVO0mTsd3an4KUkhncEcpxrTXPvCjgJN9wRcee22f/vgK0YzNMa
         3BQ4vpjOWaIIJsIBnlMoOHYbYM+bnfwQFvHl98pJP5yQTNZZxDsSKm3/Bz35FImG57cn
         uUNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796786527; x=1797391327;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wcrPmDpg3wKYMtMeeXxGCx57St/Kfk8W0KZUXZEzIPI=;
        b=z+JAjMPKo3OetNIAtva0rK00NfCxQPZHIurGDPHauJY9Di9t5CxC8cGOcdY/1LZUDI
         tRlShIkJENS42Ixm+tA46Hhdz14HaflHiFgS0p907Uuya9F0FF+Wy52ntsyjSPbXqu4R
         pFIEL8y8N8YxAV2LsxFuoT7qerol2fknydqA1nn2pv4pCdmgEZ2r/bFk2UI6SZfB4uHm
         ZhxYZcIWuOegS4n43hZ5QG8EvBHyBS/PUH+HV7LDb7iQqtDoBBDJlyWV0KKrh2SYj9ZG
         gx7kqVidI3qbCnEgmR1IidfZRN9NLwJVd7cu2ucXD7n6Ti1V1YrTE0HUv7Z/CSNzZ2px
         CCbg==
X-Forwarded-Encrypted: i=1; AL+hErHtuyq5T1x8iHSRTH6paEOENlTgsWnrzOoGf6pVvEAjvQVY1Hx0vGGU0tkpDh1YgRUCexu2KWF4sw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGM/6VgD/NCvVk1t9x1mO1pcvPmVlstQr8ToL3VdFezIU9rcnR0
	aTmShVsFTVy5JyuiAO75QyjtxQcCBhAQczyVKxNh0pGyZIk3Sj+wVJ56DtENgI0ycn2AjZNO8NW
	6IaaAgVo=
X-Gm-Gg: AZFdTZdIKeov4ZG8zgIajSYHv5t1xFiDcNZAmqehBfo5+Ummwcdp7MCLFIq43WphV9j
	vb2Mo42dt1scFzYh7b5x5hqW31Q1u8wgC9d/bfJijJcz7Vb3Api53M44wvCK2zxJ1PFi1HqrIgf
	P38hwi4kGd6gKZATMtNSTqoZLhIBIaMIa8h3PeLPEv11s5aP4GdErNqtO9f5t3l+ehkf0R5JzZa
	NhIDfsFnWvwEFjok6pABTGc0wg3q/2qLesWhs+CGx5Y71+MBVKPMOWKGD5hmvO1m3z7Kc4ACqmV
	4ev5SzFKlASrMd2LXq+RXvzzQv6gNvSlm1J41XlfUpoJ7trYwdqeqFtmew+8T9DSDqz8qXVvqre
	xPpgYpLntzuW+1SZY3wxcPoyGSRYrDQaf+NwK10BxQQNlcgmYtJ+zbE9gfp2SSNgoxsS0JY9/lJ
	edf5mc9KYEkK3YBRHrKkFILu4ALESq262A2DkRCzobz0ZX+QchhTSYwlyL28vBPJXgCjYkMPREY
	J0MMVua9+4VqXyVHiFI8zZpJbZZjJeH2bzpQUIwAr6l7SybRtHU0KWMfLq7Els0yqi6UKPuI4PL
	l3M+C8nfouR6YffwY1N3mNBx5mqCg8CeNlBRJTpyP6K9ry4PNLPov5OjknlDvDqpDpcLc5TFsDO
	3szM5jz+f03ygFL3CDDugDdtVpk5YxEgPEZ5nPQWURP7Tx6DK
X-Received: by 2002:a05:693c:20c3:10b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389bc2bbd68mr1284465eec.0.1796786527603;
        Tue, 08 Dec 2026 19:22:07 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becacae2sm6626247eec.3.2026.12.08.19.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:22:06 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261207005157.2228682-1-hang.zhengyang1010@gmail.com>
References: <20261207005157.2228682-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/zcrx: check the DMA address alignment of
 large rx buffers
Message-Id: <179678652608.15559.2115083885193596464.b4-ty@b4>
Date: Tue, 08 Dec 2026 20:22:06 -0700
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


On Mon, 07 Dec 2026 00:51:57 +0000, Hang Zhengyang wrote:
> With rx_buf_len set, io_area_max_shift() checks that every DMA segment
> of the area is a multiple of the buffer size, but not that it starts
> aligned to it. io_populate_area_dma() cuts niovs from the segment
> start, so they all inherit the misalignment. For example, without an
> IOMMU, a 1MB user area that starts 64K into a 2MB huge page is a single
> segment. It is accepted with an rx_buf_len of 128K, and its niovs are
> only 64K aligned. A dma-buf can have the same layout.
> 
> [...]

Applied, thanks!

[1/1] io_uring/zcrx: check the DMA address alignment of large rx buffers
      commit: 75f65139881db1995dff3c25c5802b1d9b5e3cd6

Best regards,
-- 
Jens Axboe



