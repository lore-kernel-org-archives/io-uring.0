Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833917;
	b=DcxQgJGsY4iyaWlOyEs3u8YQTQRSewHZiZiqmk9pwTtpd3REMYwmSZ3JzrJDNmee14Z1
	 HUHMrBitKSTrI5jlfVKaSCbXKurV8fUanXA3ZC65BoPcgHRl0ktPPV3YcO2JgWy8Ij+rQ
	 LAjV3InQ1FFqb/xFSHutukQawaXovkLBf4zRq6Vf6TUz2MHMvEfUJbv2cr7fZP97Ffr2J
	 ui5kAPUyBP84G1ODD5VfByjA95wXgA6GYrtByMKR9BmCgMxCm2tB8ifHVfT5XWq2Jg/Lx
	 yIL/HBzxkkh1GwBCClC9D5uPwdnbwfDMCj+6qcoRSZEcy1kLR1CTF3J3qnbvRoLcsqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ARBgmFUhW/3cKvlZBJvi8mT96AgahkfpRhiAkHuNzCw=;
	b=hnNEgsDAcHuvtP0Ai5GoY0phhSJgmCizF5orPaDE31l198O/tLFYU40EFWgOD3Ozihml
	 hyTL6AeWesq0kLFUZNpIJfzvTt4C0hBNBVjbo+c3otG0eeIj4bj15rpaf1SRSC6wbgGc0
	 fBFd7jd4HsuhDQ9ompwGD6pFLMIWjotZXHrf23NCbY7IA9/qkBwDH4eZrZ1Xotba4CwQO
	 v6Y+sVjgsUOPb/C+zSUV+PU5YgABW5ZWvxS9Di2qovKJLMaXZKYrRAhUHTapNv21sbK2S
	 jfGxkE0IK83AcBizy74NsYGW9m3L9tuj2diUjQQV7qKBUiOI5pn7HAAeGacx+cDTLng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FTsrO8If;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEF6606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FTsrO8If
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57e468d51b1so2537577b6e.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833916; x=1799438716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ARBgmFUhW/3cKvlZBJvi8mT96AgahkfpRhiAkHuNzCw=;
        b=FTsrO8If7seD+vC1oKMkpZBMCnjWaUF4F6GB6u37F0jcNQioucsDvVVoaFXeQywVE4
         VpUxwbpLHG4C602gmKk9eLMvXDrEQR0kQoJExeW1cGbpmJ9Co77aNNWH6N6E77RBjDoT
         erDUnBo9+K/ACmVZDsqcGxhOwQ4Gs7Fb2XXCdNLj5PzoReFRyPJjI0cY/aEG0mhtk/so
         4IrbKN3h5EF1uUqaZbp+fh++ckXB8FHNAd3qPpfUlhinsH2yYDsmwpPnm6tcLUP0fIkj
         vXUurP0mhdxoRH8ltBZFcuiAaT2jf0c0NGDM3YUlxeQ7m+a1YnQBWUWBAhQl2zfnY+88
         nJzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833916; x=1799438716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ARBgmFUhW/3cKvlZBJvi8mT96AgahkfpRhiAkHuNzCw=;
        b=mJZtdDYlAQBVxtngN1aOufbRI6z5gwOo5wKrzyh0Ml2yVQZl1NYSftSNdQrdxf6cpc
         9KFYiAFHL03sb+YLQTlOf61Wmc5Q+D1qLts9kOtTPUfjWg25IDaAqIAYML5MGko8qml3
         2aJQ0ypf3Zkt9EP8DRPGrOltZ5vFGjSxoUh8asEcaupDzheo+RG6dnSc7Mu1K858UyB+
         g+CQ7WW1P78j0s8Z0BNDc5HnH9oA4sbxQSZrGX/HOLX8vqt0KBpneuoSaXGFMS3GU0BW
         W5jcCGbTA9JDjYyoAMAaemKd1/lpyFXiGqqWlvaTiLVJTRcZMpavBa8VssyoOUARiHTL
         OimA==
X-Gm-Message-State: AB4q+uF817q9IpNATMyLtzvqERqJWp2WOD9jHeyUZr2Up4QYB+tq9FMt
	8vMDj8p63zcbXOH25/Z4uGy154mnaKjtxGf1r8vqRwmYpcL648K1GCMO7dNW4gyFsh4=
X-Gm-Gg: AZFdTZf6wHxwSjwOzM4FwDouKsNL2UYzWJkAU3PZqUNMFJSOR9qYpJYvMELdh3SACVT
	e/jePrQ7M727/lyWWDqGG2zJuR7gE7s++qsc5KMKxw6DQ/Z+eAKkdi3UWURukj+i+DHWic8wfEN
	8MlLWyxCU72/n2XQwDQ4xHpnCr+7L+lt4l4Pbvswjt8umsL1e2e5wznzVrl8qObvzS2za8wrlMt
	Cc17tgkVEM7D29Kteig/JYUABErbS2lmPGsk+1bllhFKOLL9PKHT4O53ZsBVFIaOlGc3xPq0XSj
	MH6lQAcmIEKa4YB5Txwkrjs8y7cfnQxooiBS5lrNwm/hAAM75loGpX3GyLpmoa29Ps1IBlSjkGb
	p2lXMsvgS00wCdoQ1uDVj4m4oFhXA8I2nDoHEXlWjf0IYCH/g1uNGwDV3GTZMtpAVAAJ7sluHA/
	4Aq0zmJpIfX42BeF5oFJsEpmTb9R6ER5uCPbS3uN/bS5xlBh3qBDHjRqywhg3M5s7vOR8PAPiE1
	gIaDCsVaxnnYHbIonT790d0BstVxpmBU7b1yCOGosL5UZ6wi4Jys8UJ6rhGgVy6+9O6LJ8MhVwR
	8twHPa0EJ31L5Mh3iRfJ48V21CkNLHjB2s4dgQ+lhemqIT/GHvAGifjLb0NC9teeNVTN1gUqljd
	H6Uy7+8lTkQpqxt52sS6OiGXntUDeLBJ0P4Gc0SBWPL2V5m6Fk84JHjRImg==
X-Received: by 2002:a05:6809:744:20b0:58b:f94e:7cb1 with SMTP id 5614622812f47-58bf94e7e9amr15250431b6e.8.1798833916238;
        Fri, 01 Jan 2027 12:05:16 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:15 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 16/21] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:04:41 +0000
Message-ID: <20270101200446.2885154-17-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit f589bf8bcd6ec0e4df2251ceb02eece29b6055e2 upstream.

A connect that returned -EINPROGRESS is retried when its poll entry wakes.
For AF_VSOCK that wakeup is often not about the connect: freeing the packet
that carried the request wakes writers through sock_wfree(). The retry then
finds the socket still in SS_CONNECTING, vsock_connect() returns -EALREADY,
and io_uring completes the request with that error although the connection
is established a moment later.

io_connect() already handles -EBADFD and -EISCONN on such a retry. Treat
-EALREADY as -EINPROGRESS if this request started the connect, so that the
request goes back to waiting. A connect on a socket that something else is
already connecting still fails with -EALREADY.

On x86-64 with vsock_loopback, four processes with 2000 connects each got
-EALREADY for 7849 of 8000 before this change, and all 7849 connected
afterwards. With the change it is 0 of 8000. The same loop with epoll never
fails.

The bug was found, and this patch and its description were written, with
Claude Code, an AI coding tool.

Fixes: 3fb1bd688172 ("io_uring/net: handle -EINPROGRESS correct for IORING_OP_CONNECT")
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Link: https://patch.msgid.link/20261227180545.76213-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index bdaf19adbee2..a29854755130 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1942,6 +1942,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 	file_flags = force_nonblock ? O_NONBLOCK : 0;
 
 	ret = __sys_connect_file(req->file, addr, connect->addr_len, file_flags);
+	/*
+	 * The poll wakeup that led to this retry may have been for something
+	 * else. AF_VSOCK, for one, wakes writers when the packet carrying the
+	 * connect request is freed. The connect is still pending then.
+	 */
+	if (ret == -EALREADY && connect->in_progress)
+		ret = -EINPROGRESS;
 	if ((ret == -EAGAIN || ret == -EINPROGRESS || ret == -ECONNABORTED)
 	    && force_nonblock) {
 		if (ret == -EINPROGRESS) {
-- 
2.55.0

