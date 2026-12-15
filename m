Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377914;
	b=q2QafLO+aXQKm750FbqxNg4Y9Yq0a3+zWbeXCwqLPOyLfquTUdSRTRo7M4q4TiivqQSM
	 paat/zg5Fi8n1k27vIiPrer5Kg5x9+cRyvSSfJKIRYOZ2yr8QDgyEkdbiXiVAHroYNL9G
	 f4YVj/n9RY15bI4TgM3Cv3zsktJJeKb73NsHnXSv4T72EXWafM7U1JxeWtl49gd5pNNw7
	 foatHd80qqUen4yfkyxjrsdZw1jwR/csGnt1RKCIceP5jxoaHbIBL/pxhfnetUb+Hi+l8
	 RDwdVxBejSjdcmQNeUqt/+GsLCRh+aXsbBKOZUNwXTSCCIUOMxU1z5cM+hOKEgbjSAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=scFfDW2CdocLgCUNGbUqVckWZLCWQGTo5LVFJL6Ob20=;
	b=Rc1KcoQiNzwr30w31yeHFLadzWscSMHo7cWgCMmzqRpgHiinFyntlTi26IEmlmEQh2Nt
	 KjCT9mKrKJzx94O5b7pf1duvhSuSd6HMns5aH5NwHQVzxHugX9SKoIu8J8UvncjarhaWs
	 g2jwydSVhJCsb866UxQyiBxLK/VXP4JPGHcR2dwWFHX/dKYOTvCiX2JbJJfGOCoE98zaT
	 jTN5jqvrwId6euaYIekQC014QZSY/RavjlkzFt5ZQ22VxRT+Mjif+X0H0MdbRLRrHjVbc
	 nYc+gTxRpv9V34924a/Jnlxg98zeuLsTe4XZ+e/1bjnGhOfqDiwP3bwIdJlE/r4Y4+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=esXWihL5;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D0DD606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 23:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D0DD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=esXWihL5
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so602979b3a.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 15:38:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797377913; x=1797982713; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=scFfDW2CdocLgCUNGbUqVckWZLCWQGTo5LVFJL6Ob20=;
        b=esXWihL5XUIcSOFCod94qqH7qiP8oI5qordeR+sgy2AuyEYMAK6avTtiC5OmkWmXIG
         ea5UiEnTmCchRD7PtyPWL8vjyz0eh0I/AYjtgDiI8fo2WwXND3H07/EA/sPj+sP3cQ7+
         SWiycLs3+lfRTzygZK1d8Z+dRI1ybB5Mn+yEnCEuWr61oIplo8bt1A/C0h4qTiVlYng8
         E6c4DZbwFx20V+doauxrXKPue5yGKVGFuosByaqFh+qc7NqNB78kX7DLZ+tZiCMaRIth
         pNnCMLe5wh3kduoOBAWbiTtaFHJ4JX+C5mygnCHASzCvuq4DB4GXWHJlColDgzZfPlK1
         UK1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377913; x=1797982713;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=scFfDW2CdocLgCUNGbUqVckWZLCWQGTo5LVFJL6Ob20=;
        b=I0Xnj8aKYw9XcdRknpFp3oA5q6oIAIb7xJtTB00VwC5l98p/MPOZi91QOnV9WpEd/F
         iFEA3uYQ20W2T7iREx4DoJ2RrbA188SkFqYpcPT2CtPClw2ysEIa4pVeShaxjM9Np4Ii
         wOtgzqca41ySqtXco/EeuDvI7Mn/1IgDQUK+Hl1OT3jfhS1yUqnwW6yj0gcI4O8qDSj5
         l38TJIlXTV+kEWiZK3aqBUj3ugEKo4YvDGB2RPlV+MAjbOIPqRxVLBcTzdS8ndU9YVr2
         R79SYOhsX03kO54Gna5XN68BM/PXmd3uAMqZnKCNafZ7EjHZGvUXVNnBZsYIEhJReYjx
         AU1A==
X-Gm-Message-State: AB4q+uFgH0SZNI51uXfDO21+swdp98UVihiFOMdsOIxxBw4/iogo+1sZ
	IusQZ61FrUEsikgQAmuHieyluDxMJqBvRUsOh553WQvxt7XjRp0nkNN2rEPNOuoNT/Q=
X-Gm-Gg: AZFdTZfhr2xd3ZXj1rT/KbEH2VudMvfkGc9BtGLYdojmph5ocslhyC+F8Z4XboAAFlW
	owpc3bXDsz/QW/EOhhpP/37VM6KTHyiOkCSQEuDLt8xCC8JezZ8odHgN9r/70nvWXDJGzluTHLX
	Omm7w5bFcTMBoWUcxomFJnYwfLB7EPdK/FyVnwcR0GXbc6aEJcp/vidxI796Cxuly9T0hm/7b66
	NeyqZhhay2j7dguAlTT3KiCRGK5huL0GOfWiTYVRu4sUNmZ41K1ZuDSDuJQsr18QRQxLygJ29gx
	rbrmDp9do68s7xowt5XucmaoHF056cwcOa89PYaljh7jrD83iuxAq7pEzYMkxNlI6vhEKt3AP+u
	r9d9Jpb0rcp5aCD2VwWHlpBakUN6ecP6XkiGTiHsQ6u8/AMMEA4PbjEgV5bwiVO9K4Z2rQobQe/
	BqZvfSmhXygpA7LCx6mfJwcRn7A2XTRatZ1q2LYFzY9Nn4V+EnfMcFrhLv68I4o1hsFkKxgcQB7
	iHhb8nP1lMIidTtRvlm7+8w6U9hs+LAb1/veIAqE1NI/uR3BAV5a+7Mfbf/e/fKXvsc0Ra9VwEO
	7OXNg7sgEkS0CKkjCYeF1H7Kq0Zr4sIbWJ+30gqxA8Nb5/kLJ2zKchG58syiLUimtQKcL4OTgPu
	lY8bNQWIMof/r/10oNDnbTRg4GT05AdlJpBhaqlgTOucC6oA1
X-Received: by 2002:a05:6a00:22ce:b0:8e1:1016:481d with SMTP id d2e1a72fcca58-8f08c069e98mr503743b3a.27.1797377912805;
        Tue, 15 Dec 2026 15:38:32 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7ab763bdsm3334770b3a.56.2026.12.15.15.38.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:38:32 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Yichong Chen <chenyichong@uniontech.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, linux-kernel@vger.kernel.org
In-Reply-To: <20261124055416.1641002-1-chenyichong@uniontech.com>
References: <20261124055416.1641002-1-chenyichong@uniontech.com>
Subject: Re: [PATCH] io_uring/wait: clamp min_events as unsigned
Message-Id: <179737791188.173975.2394398477204967300.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:38:31 -0700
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

On Tue, 24 Nov 2026 13:54:16 +0800, Yichong Chen wrote:
> io_cqring_wait() clamps min_events with min_t(int, ...), but
> io_uring_enter() passes the u32 min_complete straight in. Anything above
> INT_MAX is negative by then, so the clamp is a no-op and
> io_should_wake() reads cq.tail + min_events as a positive distance from
> cq.tail. The wait returns 0 with no events available instead of blocking
> for the clamped count; min_complete = 0xffffffff returns immediately,
> while 1 and INT_MAX block for the timeout as expected. Clamp as unsigned,
> as io_iopoll_check() already does.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring/wait: clamp min_events as unsigned
      commit: 9ab21fe7c72251c1deb3c8ae0ca57fae815ea2a9

Best regards,
-- 
Jens Axboe



