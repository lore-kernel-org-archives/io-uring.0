Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833866;
	b=Xx5abk4XBswx8gEPsnUZCO7yFA3dpv7AWuDrY3xn/zAUYi6g2s43AkxjU9qeoCNSUE3e
	 AZ7zIHu5Xk7jqdlVhJXr9WZDoqvsyJDHIT60CMwWZhI+x5PWkRkD/gY0PpRWDlsB/Og7O
	 QeXoy2dpx8LriJzh+gsIgg5RezrDkBY9SiTJtCFQlITa26kGhqThb/0nqXEgjnk99kqOi
	 cPlg5jZG/QDlyoFE7N/3K0v80AQhPnHTtpJh/8aVh6zrRO7RiyoMYkEzxGl1NX6fcJTIv
	 IDOW4jfK80N7uCKOi+aUV1Lo1s9fqL3hTy9A5S+mD0xquwA+P1FLdXaT77Jg2wOgQoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nuQMtzo4EmzcBXgnZfuvJ5PChQXxU+CjZZc8ZT4dAM0=;
	b=UTUc98iFYFIe1pTuBr+w+xmchZJLfI5Al23KU8D4DQ1494xDHon56cERZ9kLIrZdB9yv
	 gVYzm3YbWRGu76nI8A0QcGo7sUdqV43STcPxrWdYxNMuZ2zxC4MCtc6Zn1KX+/WLy3FJ8
	 t53HeJ0L/PWBI2+p0bHAR4rSkb1oIA9Dvd3Ei7iOtEjzUJHH/fu5GXbaUzvlWfhZQXUMZ
	 ogqj7TlnhI8Xnx6/GyObsGA3zNAJWB6NETIlWF5YCU1rNujc3k6eWg7tSiM+cpaHJ1NMn
	 ePvaKT+zRodhk+bN2TcLCCdd/wqLWkVhPt5eWcW+fny0scq+fECajeYSEOxO9zSd6yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="WE/r793f";
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35F9606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B35F9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WE/r793f
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86652a70a63so5903813a34.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833864; x=1799438664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nuQMtzo4EmzcBXgnZfuvJ5PChQXxU+CjZZc8ZT4dAM0=;
        b=WE/r793fOTqBUQbvNpvauspSr6PNMZtU8Fx8PvPYFqJx9+9hzLeaYe2On0QFm0L+i+
         73B/6OHoVQAFf7OA/InWEQQr61Mf2JZSWXbT7D+hlI9krNTVVHaHwvR/VUV8NngAfRIO
         GP0SIJ4fcQMP71cmZ2YpiiK9rGbH6g4oCMwWMqLoq47dVgEOse9hY5R9MDftIbVnR+5a
         d88CLheZ8xf4jwWcUjMaLCkff/+CbWUCxwKp4IzjuEAfUl/sn3LYKeu/g41MHghK+W1I
         E9ZDxZrdIfbAgBTRA8g/u8uvbAd0lM+70vfGmCnS2K+4/lJJIG/ZeOCRLU3GGLwWh4I0
         oU7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833864; x=1799438664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nuQMtzo4EmzcBXgnZfuvJ5PChQXxU+CjZZc8ZT4dAM0=;
        b=ZP2AXh4OhaIGKhZ0KMzfr1nzTUoy7fzhYyj8NP/eauCM3eIaoiChXZBt8xIRcCKMWy
         OtZFMVx3YbCMHgwF+OZxSUFjociAlt+BAUy4QbnprSd0j95x+mmB3fdwsMHOEc+cCjHh
         JhveOkrSZSSYXXOL2xfPFAbzoFq6O+4EsrWrU00aGbOD+uM+qCc0hjJWuScn3mhlqI/K
         tQzKX87P7Lcikx52l83IXPn9BEmToScKXOuPgmlnhe5SSzLk6hrEu4FTsY3DKUwkTKVj
         ScuACpOdd7qz46uwanc4N93rNri9AgAOO6d6EdSd2HzG/NcYCxVdfwSRvSv6SBfpbUM7
         seBg==
X-Gm-Message-State: AB4q+uEgJ7vabed/h7L9WYOS9pjmhnyBCaJcZ4O777jawGQ/Zt0B1XY1
	liM0zC5kwDhsxRnriJvIwu2kKwB0RBUBfk+ma+OBhcoL8jHF2WWc1mbEpO2kN1GRp+4=
X-Gm-Gg: AZFdTZeJj+l/TiWpeP+3LJxzawNmPNLeyYwjfBkT2yjWQnLkfTzMobi5wP5iilswsN2
	RU0cgIuCwNkaaGJrwMn/biDoFew8opkQ5WUTpXCFmB+/2ywXGg9LqGwvbvDFS1waSnaPrHpuewL
	zNsnTfrPl5nUIXJsmzLtS810zpacZwV9THgmM33RZTr/8yc3FjY0yfjb2qycm1mMRdtvlw3NKZy
	c4Uukdg0030KN4tc23GcVruQwxerNk+YJK/iUYgCSRpD7riW2DT2cwNSkLWGemMl9zCG80P3KPb
	uI3605kV0MNRkryFnYb+ezUSdB+CGBFyOT/4JyFg7cxNUtvT7d02j77JvQBZtW2efu76iAl/eWD
	/FxYUCRBXO8nKtika9xdCXL0bD+7O9dyccHtX9IEMLw3UTqtbZWkKZ1WN6wLPqs37vk3C/GtiVF
	qskYOnidxnIeVb1F49uqCFIAQ/dXAQrgo1kySwJyvdK5FSjZQBiRaCHXrqliZlbVhWH0/xAqjHi
	5RZoYrxykUVqq3KjXVBk5pHnNSbNaJo7EjZWTvRK4y+ahRsRwEOYzR7LPy7t5PgD5vKzhFVK92W
	qiIdXpVpbxFEHKrmteTJqgnULZeLiMZ7GPlQum3H/DrLLT2Eqbylbk4bg4a5ojzeq3hAJL8hLZn
	vVks+6P00mDnNpws4SJz7ghmtyxWMNG9SdaaV6i5qtmzXV8+LjwopUZ3Hpw==
X-Received: by 2002:a05:6830:6809:b0:868:7e67:6bc4 with SMTP id 46e09a7af769-8687e676c0emr9039318a34.5.1798833864649;
        Fri, 01 Jan 2027 12:04:24 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 07/18] io_uring/poll: don't claim a wakeup without getting ownership
Date: Fri,  1 Jan 2027 20:03:59 +0000
Message-ID: <20270101200410.2880912-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Kavish Sathia <kavishwer2301@gmail.com>

Commit 956777df0039358d52c33697e426effef25dd127 upstream.

io_poll_wake() returns 1 even if it didn't get ownership of the request.
That tells the wait queue that an exclusive waiter was woken, so it
doesn't wake another one. But the owner may be about to end the request
without handling the event, and then the wakeup is lost.

With two accepts on one socket, this happens if a client connects after
one is cancelled, but before the task work for the cancel has run. It
also happens if a multishot accept ends with -EMFILE while a second
client connects. The other accept is never woken, even though a
connection is waiting.

Return 0 if we didn't get ownership, so that the next waiter is woken.

A busy multishot accept can now cause one extra waiter to be woken. If
that one finds no connection it re-arms, which counts towards
APOLL_MAX_RETRY.

This doesn't fix the case where a request gets ownership from a wakeup,
and is then cancelled before the task work for that wakeup has run. The
wakeup is still lost there.

Cc: stable@vger.kernel.org
Fixes: aa43477b0402 ("io_uring: poll rework")
Reported-by: Syed Ali (GitHub: xuckless)
Link: https://github.com/axboe/liburing/issues/1704
Assisted-by: LLM
Signed-off-by: Kavish Sathia <kavishwer2301@gmail.com>
Link: https://patch.msgid.link/20261219122836.62140-1-kavishwer2301@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/poll.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index bf7a23726d4f..39967e4734eb 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -453,8 +453,9 @@ static int io_poll_wake(struct wait_queue_entry *wait, unsigned mode, int sync,
 				req->flags &= ~REQ_F_SINGLE_POLL;
 		}
 		__io_poll_execute(req, mask, IOU_F_TWQ_IN_WAKE);
+		return 1;
 	}
-	return 1;
+	return 0;
 }
 
 /* fails only when polling is already completing by the first entry */
-- 
2.55.0

