Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797362342;
	b=XwrvfU84lPNePxdsthLuawu4sm1P2O/ZZUiMQOLbBWu5ngBv5JrRVJN4g80XBN0wWjii
	 blSfn5wtwD2ioGBO1feQZGWoaFjfLHdeFJTvd34M7of32CxAVgh/cQKvVpRWbmkdCfr4X
	 2Imvbciv5OUOpiJI1nBxYNRdUz9wP/IUT3/uM1leOm6P5VTivdSdMjs3R63UTTm5F8yH+
	 he1S/eG6Rc0ZIHW+M/iokg80AMTzqpnIwdEx7DG1jYLIWPGFf1mj2OSTbLkwOocK0g5bp
	 oStk0AmhVvO9H6vBLtkHvVhEuEGNjHiCdtfwRRNHBfd4xOH1nFPnzhiJe5BW5QYqhGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797362342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=8aAq2ourXucbM7aFOTgztgaRNEU1UO6JV+3IdMM0+cw=;
	b=dlAe4UNnra47KAmhUIOhG2rci6q1ZGj24KbAOEMUnxMZ5J5HAc/jChOl8Qy67gEqGxPL
	 3lCrbz5HNLA/xRuJ4ltr039HK/be9aan/a4bjzhTKHZy+T4TEeUPpRowxlFp5pLAHc+Q+
	 vPcJOcWNoG5pFjq3UIU4aP+bw2OntZiVu5KHXxFScTk+nRukj1ut6Xr0n/zAtwMfu34h2
	 /k8Y4zvGK4Wx8Ku1tVE3Vi8fuqNX9s+xkZy3QL5PO91TJ4dCSz3gco/Z4XN/hCtNIC+NZ
	 AGxMeL6HgusX9EzpVNgnHhbKVf2BEjh3PiC+OO/7chY652VQJ7/9dKpyJ5pVSECJgeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dz4kQMOY;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590C9606A31F
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 19:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 590C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dz4kQMOY
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-8649b7326adso769598a34.2
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 11:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797362340; x=1797967140; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8aAq2ourXucbM7aFOTgztgaRNEU1UO6JV+3IdMM0+cw=;
        b=dz4kQMOYm5vHQVQTHeb8OyXHjQndSK2objpH4P9IEe63EEC6VPJ6cx7Qt6qIVUAE5v
         1eZh+gmjWEYDRXjIRCmVrIaMHjqcLfYEdqUcP6iBQgm0MwXWqlxtMEIdWhlom8Big/+7
         IwTT16lU2nvjAAYHh9Pl6pD+hdCJhV5RGzlX/2rnjgdn7RB4NT9/tqsBoxjcsFCuz2p8
         WXURZFgULo6470XrgYlanVsdPYFwTdrfS4sn7zWRRpDxcdgCKLwgT7pKhDOzAE8b2OYP
         FL6lfBUWt9F/k0ZXaQ17M0nSrUi0ux07SHfVJtbVUVsx9TgexGjxHy9tpRTJB8f9rd6g
         jnAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797362340; x=1797967140;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8aAq2ourXucbM7aFOTgztgaRNEU1UO6JV+3IdMM0+cw=;
        b=TOMYJ6HYrbkOeGUqTv9Z/nA0IuGxLdbfOgDZuu36J3spair7QnBknyr8IAuMepb4BY
         YKrCdbba9l4o6NHGILPgLbZfhxvGCej9FggILOjWGZOdrQ+D8YXv+b+sHMrCy/UliZp7
         MHTgxj+5WV2j0XyO7E8uAn138Y8/4jFgQ5rMWqR5gfAHqDAlIvhrKYNuiqDTcQWQJl4w
         fCTRv27nWv2o5+QIdh4L3EVQkXanKjEQhiSKnAqQwFhkxydhiTp+avoZAvV7IMf+8Ji6
         CakWtpUoeCY0ON/K/ZQBrnx67SpzWm+YKnQTZQroKORwb0NIZxwwnyYhM9NaxhOWH6l6
         ge5Q==
X-Forwarded-Encrypted: i=1; AL+hErE9vqGpfIk18sAfNcnT99FNa/W1R/DRmIDlkrnogmeaQDgW31dgkGdvtjWmcs4iMPbA5m2LQDQOMQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5UfPglRIY+b7hRYGN8zZD1mOdYpLr4TfzLR9LJ6ZsisInLJTw
	/Q6CQkjwgjQHL+8Wcjiz394ZsMang4HN8/ine0VuooFZF5+inagZDCZZbfbVu1DHgMrzl8VO2PV
	feKV0bgc=
X-Gm-Gg: AZFdTZf3jXEZOn0uzd3QfDdX8GP319CnXsqTM7D2BEW42RsFT+4n3W3HP016MoKPIqz
	YDOifEwd5hUtXowZNMj0KAqM/zuBaywzIL2wOhwZoS96qRWT9VxygwHTNnGHyI/OdvZthD9jaN2
	n6lypH+Svq7E5DjcXPaLeB5N19Bl93iVl4w5HuBB70UsdkRvk4XGnwLYqTTFAXG8+Z4bt8te339
	yAAc1rapq/ufPOSNVmiVsSduq7I/VLpC7O2081OXCCO9rrHrO64JWkxyaJkZjftUIuFK7KRq616
	oDsUE5MQulqCyk3xFXDrH0K0FwDXOo1/kAbzeS+MDNZ6jda6olLG/WyLY88ni8HQB6U0kUdJw9n
	oKpF0Vo1Y5qW+qreP65RGmg5Bzr2tgiBp9YQqXPWn9DyWH93saA0QhLXi2zAaGNP3F+6R7kBoZ2
	nKi8kLxOMd6HBzE885tkNlo9Ex5X7xdhQ8120ul7dy5efsdFARP18UEhII1r3Pz08jz7rATm8wc
	W6+wVx8/nS5j32nsiMqr3Q+kqkpYS4XmHpObkoXI3zjlM3zxouXhHcoLloEQpRVXnGDTHnkaYYC
	MSnG61Mys8zlY2C3MpuJOddDAjk3SXSuBpoNyciF68/wDTT0N9/z6UKX/D1Zc7CtleiqoeGrLgL
	0Wm1V0YkpS9htcT4KaManguOYIV9BP2v0lhHJw7DmPrZ6wpDy
X-Received: by 2002:a05:6830:25d6:b0:862:c4ae:7fe2 with SMTP id 46e09a7af769-866195865f4mr316525a34.4.1797362340318;
        Tue, 15 Dec 2026 11:19:00 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d8692sm2902021a34.3.2026.12.15.11.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:18:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, 
 Hao Xu <haoxu@linux.alibaba.com>, Anuj Gupta <anuj20.g@samsung.com>, 
 Mengmeng Zhao <mengmeng.zhao@linux.dev>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261215180229.100214-1-arsenova@a7snv.com>
References: <20261215180229.100214-1-arsenova@a7snv.com>
Subject: Re: [PATCH v3 0/2] io_uring/rw: bound the -EAGAIN/-EOPNOTSUPP
 reissue
Message-Id: <179736233926.106570.6157204846333158818.b4-ty@b4>
Date: Tue, 15 Dec 2026 12:18:59 -0700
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


On Tue, 15 Dec 2026 18:04:27 +0000, Yun Wang wrote:
> A read or write that completes with -EAGAIN or -EOPNOTSUPP from a
> nonblocking attempt is reissued from io-wq. This series fixes two cases
> where that reissue has no bound.
> 
> I found this while testing the ext4 dma-buf series [1] for bugs. A
> direct read into a dma-buf registered buffer that covers [mapped | hole]
> of a sparse file fails with -EOPNOTSUPP at the hole every time. The
> completion runs outside io-wq, so io_rw_should_reissue() lets the
> request be reissued again and again, and the CQE is never posted. An
> 8 KiB read of 4 KiB of data followed by a hole took 348 device reads
> instead of 2 before it returned. A read of 2 MiB of data followed by a
> hole had not returned after 5 seconds and had read 15.6 GiB (15932 MiB)
> from the device by then. Only exiting the ring stops it.
> 
> [...]

Applied, thanks!

[1/2] io_uring/rw: don't reissue requests that were issued blocking
      commit: 0aa299f153e3a2213d602fa60423aa69b71769f4
[2/2] io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
      commit: 01220758f4d15507c2d092ca2af2fcf97307cd2e

Best regards,
-- 
Jens Axboe



