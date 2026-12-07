Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614523;
	b=V77Ly6Zk2oBJJlRb73r310HqjHMGiM50d6FGYe1r1fNmt9MMuAY/KoQM3Q+wRFXMDDv5
	 3J+/piv09pTWYCyWrlbfEpyNLy7pPwRawNqYkLZwsgKh1po+EEk8Tt1MRS7TyYsbgo5Kn
	 jqauEMOzI5dpTx5MGkjFMOZiRMjO7kfxxMEseY84D6z0cWOcwIZ2b/Os9P+n0g2iPG2VH
	 3oIGq36c8XhvEprrHkpzuicL8/pOlED7iK1zJzWSK5iyL1MfwuPFga2ehCAbayp4PXMJQ
	 jsoxG/Ug9YQm53BDKJI3x5UBDff7IKAnnoTldsEPQN6JSsBjFK6rdHZS+JQ6R/k1Ztw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=m/5r/GtDfYE3wUanlFtSsEU5JyPgDm9WnF9NU7uvpOU=;
	b=WFJz9TQ6rGr3H4JilrmLfUPOqbtj2lxKErK01gICk61A1eJwR/2X2NvMrxELeMopYcRU
	 0VHxJg7pWCMdYbqJOIHvYQYNGNnPRdo+F6ZfonL5mgfIaPYqMVRSXWUYSetr79Oz1DGu+
	 MRLcleYA+UP46WkkV/hBd8c8Z28pnZ54EiKLt58/CJED2JFFvuNlWv58pP10276LrBLUT
	 lWdoZXTJikNs5+cZRzfZC3OVLMcYlviTUKHn+yt/+xMBH80vJgoGQVXsiWneYgHUdIzai
	 UrEC60/kWmJYKdZV8P7B0sYWwkRcDFDNZsEo28GzdWPWUBL90LtTpWLM03aZ9RNfg1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hsOI8y7x;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E59B606A681
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 03:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E59B606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=hsOI8y7x
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3866a784546so4028347eec.0
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 19:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614523; x=1797219323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m/5r/GtDfYE3wUanlFtSsEU5JyPgDm9WnF9NU7uvpOU=;
        b=hsOI8y7x3wJ+PVuW791KilruIyOPQdsDuxQBalLGFtdHaFaCHKuYhcumMXpX+S5ct2
         s3Id9xW/4g4LQ7yBxPKe3y7XTS26NsDtnNZ+Sm26BkYbwDOwBGWEqB22YYzt+OVGSpqd
         gJBx6ISy3GDYj9bbdjanoLCsBnr87D5/9bv1SoeJlX7Jej3CRw/+K0vodyHGNEixDs+a
         P4Uh8H61kbL21aFyc5EEUfND+6vJWABNmpFZYU2XG4Y00nhzDqZSuuk1+69BF0wxH6eF
         Ve9cntN4Hx0oDRkx2hj79RydDsjYmZnGtnnZx8I5vw+ICrqcyJ/VdvJANNntL3KJvBnY
         oyrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614523; x=1797219323;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m/5r/GtDfYE3wUanlFtSsEU5JyPgDm9WnF9NU7uvpOU=;
        b=p0qog3KR9SLghoblH9coTMGmhnS7Qf1TXcB72mk9BaYuz9I+Uo7voZefS+aYvRyO3i
         TtKvSn3NX94zC3rtp0KP7F8qdr82ukaEUhr+a8I8pT+bgShzZqN/XA2L0z/85+v2Jv9N
         wUofyoyP0C+znp34VorD34w6BgsxsMG0yxwtc28bGU0mHicoJq7OcoEMxXl3Q5QmqA1Q
         cQbOiMBZG8/InCFx7i9KK94LE5WBO3XKc7Q1pjc1WmjyfdTUlSJIaUQMhpuUP0HHygv4
         1LeSNpw1BunfRqD47Y5eIxd2gFaco82hKjVjF1MjroXSwYzAESYnxxfPztktiFjtpn2B
         K4SA==
X-Forwarded-Encrypted: i=1; AL+hErEP3jdW6qjoQztrNmCaxbU9I7/GfJ1fg9YBHo08NEWBsot/52/OKbmcDKyKbDnKf5HvKWBM4ZC/RA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFPOiDy+4t7Juazvx1fyBYXbJ5pRzbdUKxQ7/V0mgrBDNDoopMw
	uJMkrKCJniuXh+lO1SpB1VWKfZnEA4uy9l6lJnSMrTrbamoAGre7V3EXJRIOUisfBsKx2MpwG3V
	OB9Um1VQ=
X-Gm-Gg: AZFdTZcqdSmpYVUJDv7L9K+QS7Wm/Pv+dqimZWein+jRY2fp19099mRP0h4FIwfroX3
	c/LIL8HbjZVlkSJKvfhYfqKhMT+hafoX94k0nVUanNZVbq8t0oEnKCibaIWOojGj2ehPHoLINkp
	xwKJMYtc43tafH+msn1ENAXthDeu6jETfxt3ikSI7EXADwP7xyuQyPaKSTubf7tMK49yV/VQiLE
	1a0uj7Jnoh45Kc2DkoJsiKIso5Hb/YS3woPfsjKjiDG6pReXyVWxyBLz9bHmuZtCrsJ3rlyIKV8
	/FyjaWbLpile33bhTFuiQiLw4+vkxYAzcEk661JvFpP7Uo9xoqKGB2smy02m/Z1N+RZOlrdlj38
	JKxaaUlq7VM9uSs3K0E2gddSsiS1sAwi4a8q4t/2EbTAuFGD9Xb5pbhPyr1oWa9a1HZuIxTLIf8
	kN933xgZ1b1WdWSohn0iTAfeChOm8Wn5kmThUQDlFbD3UslgyHudhi+bJVTHpDTwWITQzay+u+H
	LTrA4jDfXhwwQSFvt42olhBMJBrYgqjP7H45EvhfE+bvOifzyBsxUuwtsL0SHw31dpAvxJCWQHb
	oKpK+p+j9tY7kB0dka0wXwvoT5+/31Ckx1nAlHnnCD+2acctV8b2Ky4t/R2VuX2Xn0XsPCbgN6g
	NAHQ1BQ7kBJa4Un4LVXD37nsXAsQQfA41TUOzn/UPxw3DDmy4
X-Received: by 2002:a05:7301:1a83:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38752153968mr9911648eec.31.1796614522694;
        Sun, 06 Dec 2026 19:35:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm38829966eec.28.2026.12.06.19.35.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:35:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Andres Berbescu <aberbescu@gmail.com>, io-uring@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261206093502.2059824-1-hang.zhengyang1010@gmail.com>
References: <20261206093502.2059824-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH] io_uring/kbuf: keep ring buffer selection length
 within MAX_RW_COUNT
Message-Id: <179661452197.271878.6862471997266687604.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:35:21 -0700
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


On Sun, 06 Dec 2026 09:35:02 +0000, Hang Zhengyang wrote:
> io_ring_buffer_select() can select a length of 2G or more: ring entries
> have a 32-bit length, and a request length of 0 takes the whole entry.
> When the buffer is committed right away, for a file that can't be polled
> or from io-wq, io_kbuf_commit() takes that length as a negative int. It
> then clears REQ_F_BUFFERS_COMMIT without moving the ring head, and the
> next selection hands out the same buffer again. With one 0x80000000-byte
> buffer in the ring, two reads of a tmpfs file with a length of 0 both
> get the same buffer ID.
> 
> [...]

Applied, thanks!

[1/1] io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
      commit: fcbb9cc2a2a69b28f2769618e633c949348be563

Best regards,
-- 
Jens Axboe



