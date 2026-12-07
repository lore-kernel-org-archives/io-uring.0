Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614658;
	b=Hp/60fdDiFwH+4DIiQ38Z1X58F3mN/wqUO7+QZZnBy3S16cTjr6LL0kybCxULSJCtarO
	 70owZ+LETWTf1trQbBKbnXn2tWSUykDCsi4HsYrtERU1rB8Ub+ICKOz+DIByX9sg9Zw0z
	 V1qSjFSjjgdbqvkpwFwNsOIhLXq2x6Hii6N790G4/Ra0rHZVFYmMwH6qnOBodDtpjC8dL
	 5oHvEuPAb86gBucPNe3SEZG4Sa6S1JMc0m5tI5gWh8j6rAtRD4Swxoyt1VNNMpHLsTVDo
	 SLU8AcmZyp163nnReUjPM5FecpdjXUiiu/amAuP3Yxg9byicUWu6BfdA4ff2/x/NE/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614658;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=5KdSViF7jB5a83+txXkGmUFK3ajKBqWxVh2VpwKMsls=;
	b=DGC5kbKmJJ01qRLDELtNm/OmNgvBhvpGwjpAOdcujFU9tqxgYA6s+S1HmHHAPOiGEX7K
	 SApPo+BzVxvved0hugh9P3Ji26hQeqpIn12761lu2ucY1llqhwloXYhYGkL4FsH7b0nqv
	 Hc2mhBks1aqcIVPIcA3RLaaaR/6yTtQnTT8b+2lsnht3vjeQxdToEFB9vpE78ABta/Rqd
	 ifhpM4Xxnn/6CD+SVwwabGYBtRwFG+PER9y/sJP4eGq25WGLKdcJ1rhWvgwijX/vaMZuV
	 Qtd7hGmOM0VI89jT+WTV25TNGzBxkznCN0iBGRc/tG6WkG3rOVxbaL/JgeoS3lwQMTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tUo7g40P;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30B98606A322
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 03:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30B98606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tUo7g40P
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38747f42472so4677828eec.0
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 19:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614657; x=1797219457; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KdSViF7jB5a83+txXkGmUFK3ajKBqWxVh2VpwKMsls=;
        b=tUo7g40PQEZzAW/ONTYIESjhgR9Hpd2YdOlu4R3dBLhIPAmcxYNF9aRhzJbHKUEpX1
         JGYfxUkvQtqDFzj/2o108CvwT5Lhxsp9NMrWK6LCtW6PHkSF5/FmAqhLNPUwUvdXUJmw
         RQwVrdvCAKz7gpWkS/Kk4PMa2D3hBh+0iJyYbQzqdGeU59mdY9beZ7KSZNQVnrGz5oQv
         tQASoW2Da4twCNgcJBNxQyjfRB47iCOD/CTulOO6cDou6cjvd48rajXMKdMf8BM0adaf
         RHEbqtZobNBn6ze9sXzOfkV63p33sSdCdEs7SOZaSWZdxPkH9pyWRHn4lNuxpWc2824w
         kZ7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614657; x=1797219457;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KdSViF7jB5a83+txXkGmUFK3ajKBqWxVh2VpwKMsls=;
        b=Doe5Ws1fIcOhm2jTK7Zb+8ImIyvN2l20aaUez6i5ahnPcWXHJ6crKIzIjHjFWSEeif
         IUaG9vpXfZ/yww4oaUy8ox/rylUtbGfR2dy7a0Lm0IsshJ/6GRQhoQ4yrTlZn0lE4H31
         0NeWhK114YRZljTv9ocw/Q6P8Pvh7K3ZbHjRiGmwYL4fBmtwT6ovlJfQjpW5MqmSXDW8
         G/U0P58du8bz60wgoBKCe/MQFzehMylk9r/AwXkEoGgYrXP6QfIEc+nUxPDcusYWmb7M
         q5rE9HexD9bSdSEEqccLKNt6xTaMdjRQTemZSbCxKae8TqzbtFDTZMz2IehGJNwRkwKg
         H4Ww==
X-Forwarded-Encrypted: i=1; AL+hErG31gxvs2Ga9niM8OcjJprygLKR+aLFsakKH4DFcAUPJzU0ucgs0FHL2Ob2S8lbtC4rJaGGYQVnHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFWhCrlG3ykmWh3HYaYrPagtT/yjoHNs5pocce+B9OhYmGML/nu
	8BE+RCYyMQmTjR1yqq80YmqaZ2g8hUxbCNz6CAQ8eRQbvBmpMNpxLrCORH+oUIWUFgc=
X-Gm-Gg: AZFdTZdoXs1LL6TYL3RhIYKonb+zlwfu5UwMo5TudeTIj91DdVAgXSgWYntTWdK06xn
	5WcChA6SkqphnIKDN56PeSELUJqZNsMEypkDrhylo1wj6xt2u4W5xgCt5f4tXhOwMu+JhG+lhye
	oGOKM4QzNbSk5zEZbHwdo4UmxYN88x9s1/0JnvJbNIY1jEQ2E7RpH0jIUzWXYBlzsZL57TnXJXO
	35QycNBBb0k0jmC1nEFZsQc2Sm8bG6FuteQHPJKsLTWS6WY/Zn1nRK/hkKrJdStJHGy3bi/3N2y
	N3Qq2yzt3xeQLNExjSObfUACHR2L5w5AccRejL3A05xgb2na86gjvsYp2TbAj2LE+LSr5yLVYvx
	3omOCaTPsABuORwTX2sbd8bjk+DZzYHPetKeBbEWsUF26Mdj9Aj9cWhCPR3QPaH8ndZc4k1OzxK
	jNxm3Kvqbt5ymo27csoRWMhNdY3YkS4W493FDrf7NGWsutZFa0DieWSM/mXO434tzB+OKkOLS66
	xAV1X1CoJaZyusinMeST6iDOPM2DkYKbURteUglb9XXZQxDNAKj0WBXhe+qmuSYB94JqnMJz9ue
	SviDh9k4QvF5jAWLwNzZw/7Zh/TThKu31macBoP+QhEcmy904VlJVu0+R+RpeAV3wnWoTmH8aQ7
	RDCNOZXpVWnt8jC5Tzsmc/otkvYW/yfwDe8dXr/nLUqFYkyuL
X-Received: by 2002:a05:7300:8a:b0:386:c724:cc68 with SMTP id 5a478bee46e88-38751fc4e22mr9919296eec.2.1796614657228;
        Sun, 06 Dec 2026 19:37:37 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm40309280eec.25.2026.12.06.19.37.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:37:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Andres Berbescu <aberbescu@gmail.com>, io-uring@vger.kernel.org
In-Reply-To: <20261206093507.2059837-1-hang.zhengyang1010@gmail.com>
References: <20261206093507.2059837-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH liburing] test/buf-ring: test ring buffers of 2G or
 more
Message-Id: <179661465665.273576.16916227883268678217.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:37:36 -0700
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


On Sun, 06 Dec 2026 09:35:07 +0000, Hang Zhengyang wrote:
> Put one buffer of 0x80000000 or 0xffffffff bytes in a ring and select it
> twice with a length of 0: by reads of a regular file, without and with
> IOSQE_ASYNC, and by recvs with IOSQE_ASYNC. These commit the buffer when
> it is selected, so the second request must fail with -ENOBUFS.
> 
> >From 6.12 on, without the kernel patch "io_uring/kbuf: keep ring buffer
> selection length within MAX_RW_COUNT", the second request gets the same
> buffer again and all six cases fail.
> 
> [...]

Applied, thanks!

[1/1] test/buf-ring: test ring buffers of 2G or more
      commit: 744b50921612a8c00c6ffa0594275b6467aa357c

Best regards,
-- 
Jens Axboe



