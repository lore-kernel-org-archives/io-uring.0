Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833784;
	b=NUdcnUQeAv+aie4OdWfOnrcrCLWXPASp63saVylH7/TvF3VCDmtUjD0tnwR+a+PgqCY1
	 pApiKftNJxZC+kkQRl6PQ2h/k4xXv/V4EJ61+Z6KB0WbHnvDTSzcvXsyc8z+L5gpZvrcX
	 ZInLEiBL+xpt8X8HvR/InVTLICr+N/FQROifltz/6pG2BuDG3z3hoOwgSUQSKBOQ+nyHQ
	 6qdWtU2sYoAlEHx6JtEnqCfaPFoMD28QSz384g0ROuxvCkKmUzmbEevi5tmQbrOvee5aN
	 Y8tyjiCY4wN37UTJ9MZLj0zh4nMCfJUozKXBMxH4Zrb1xWXOEaWG2k/XY6AvlDMJ0Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DxUvYNdZ72rPkBoMhl8wCOSyefOa1EEgMV1sbv7uRJY=;
	b=1/eaH+as/85C5KjwBUHGlw6GlbV3NRcEg+aqPHiUkkFmJFtBoZwQCINoxGmJhlN6NUp4
	 fTtLXkHYN1MY6N86LLf3vqUfAez93jGVlLRRKrtQ4VaeRHlxKioB+d5/9lZISXOYHS6PJ
	 mYWuMl4aYfO3iKpD1BfcE/Cu4NqzciUmsUEEV/TwTECcuRpW8GAb07NMcWPKOI1ivC3Bj
	 yD3sCFgGhJnAtDbXgZY0J5meoK0UeV6M3gkdW4fMt+s2Q9O6q/hsN+K9dM65kjDdJ2OD5
	 MrDb1G5G6KBlwMkLWIf9ugX+3MQEhijHa+Y+3pUq8jM+OW3pwsNue2klzIf4z8KTRcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kw5KvsKH;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45159606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45159606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kw5KvsKH
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86652a70a63so5903358a34.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833783; x=1799438583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DxUvYNdZ72rPkBoMhl8wCOSyefOa1EEgMV1sbv7uRJY=;
        b=kw5KvsKH6G3ifQqE/O3anZLD9597Gr8JcGxfGTB0DN/x7OSgr2j+KBnjl5/xyFzp0f
         KEhEOamK3R42Z5KvU+57+HsuFGyASQTLm/YUib6huJ7wJTv3WNrpAxmb/arA2J4KYOt4
         jAVYcKC6tgLrAusEC7973yIh8lGzB4qUO5BCnc3x/Tjlrb25faSvh0J/GZLZ6UVtWkRA
         bZcH28LqbYHuGoEYhRFyXQS4JGzWRnpf+HwO/gwdGjOsDaTtbvSBQbzNuWJ5FCgV9JnA
         AOfCCcjVJ7z6h6fvdpk0a68G+ZHeJ27RwIcOPLMa7V5nPxrgglfa+W2teNOpoxd4hszs
         9eMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833783; x=1799438583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DxUvYNdZ72rPkBoMhl8wCOSyefOa1EEgMV1sbv7uRJY=;
        b=09HWuxllfr309Fii6bK9sM8zAFUaARNi/a+k023FLgtxx7+Ui6j1aSy1OQgN9YA2so
         3wf0+ZcoDWWyEyRb4C/kLr8pEbc4bOdPodTkRrP3N1vcBn8JulSGuB6q+rsPho55EMrZ
         dGDdcAGsBJDvGuemrMlFzYisEiQVuv0+x2zTAFIhRHiiglRcE1OtpZ/bweMkl7FJzWuS
         DnURr/R2D4W9Tn+6IsCHGrgCEdkIMB1JOGDz3qo5hpYHTBi4vOz+NIJxzJzt4gWu6h+r
         rg/sCfLYHg3pkwVB17TRLI8dEPbd5REyL1O8TUVoejhKwJaJBXoMpQMUFlGOc0b2G1lp
         ZN/Q==
X-Gm-Message-State: AB4q+uEaHaOx6T4yfiGV5lxI9AiiUxl/6ZxxS05N+1pDLIfe2IZpYpyA
	BUqHpaxoLubWX+8IifiW3P5cLeqKe5mP6NCsXsy5TkV5Zs96y2+c3IGvOhg1zuiw/CI=
X-Gm-Gg: AZFdTZebVwrEl21Ahkcn6nbRsdkgxjb6vAllUGWGgSbqpCCbQSto7DFosacmfQPEKXc
	XFcaVWtcTQYScu3NT3K+qehTBmmt7iWHr/KsX42xiD+cwDEZpFDid+x3HCMj1ud+MDsHA8UFrsB
	hWzYuH4v3fRyAH4XNhQwWMFda3vZ2CnR8TGdu9o8n+ayGx9cuekXUH7RIss2V7KPTCQVsRedOsl
	MwpeEWKF+DyG3aNOriDJ3avV3QF4JUotbZRcwDTXJlJe01HZviJLFSwGZ42WA+SIQfF/8w9vt3/
	5OH/gGoOY4zGpPDZeHVzukxK8yfywnXI23esRkeTJfNhWy9O+iaGi+fCHpneplnlHMwWnvIdOv7
	6D6/Lvr82PMWTuG4gYGdt77F0wMOn9vUYFufDRUu1utfKhO9XzxdOtD9s9BaI2IZgq2Ict12PRZ
	FyAx/uH7NHq/71AclBWDG4TREV6Y5PbraUoFMD5mXrUFEVwFOLKC1f9zdeKVpj6qMvp9Ooyn6xH
	2I9dOii2wS4qYLkXkDSu/flOHCAaiHYsLuPC9XRd2ufD0fm72Ap5TqJJ0o7WI75a3Nb8UlF5emQ
	VVTWBEN3kM7RnYz6yc3/yQxTReeEhgtrCa/ilrCzb5ko/dPDjDmWAikxKBmOf2PrjQUeV5tOFOl
	BLFXF+iaGwZliyZo66e4GveMuSbZZsgV1LPFmeE6FlZZ3eaTioiACpOEz8Qihxm6wjdUI9402Nx
	0FnRM=
X-Received: by 2002:a05:6830:82f6:b0:868:753f:7543 with SMTP id 46e09a7af769-868753f7828mr11532351a34.7.1798833783324;
        Fri, 01 Jan 2027 12:03:03 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:02 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 02/10] io_uring/net: send a blocking connect() that got -EAGAIN straight to io-wq
Date: Fri,  1 Jan 2027 20:02:49 +0000
Message-ID: <20270101200257.2871077-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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

Commit 94fccc794e9c9f14f4cb94902726f579bed336cc upstream.

IORING_OP_CONNECT on a blocking AF_UNIX stream socket gets -EAGAIN from
the nonblocking attempt when the listener's backlog is full. The request
then arms a poll for EPOLLOUT, but an unconnected stream socket reports
EPOLLOUT right away, before the backlog drains. So the poll is ready as
soon as it is armed, the request is retried from task_work, fails with
-EAGAIN again, and so on until the apoll retry limit is hit. Only then
is it punted to io-wq, where the connect sleeps until the listener
accepts.

Commit 71537ed81110 ("io_uring/net: don't retry a non-blocking connect()
that fails with -EAGAIN") handled O_NONBLOCK sockets, by completing the
request. A blocking socket has to wait instead, and the poll can't tell
for how long. Add REQ_F_NO_APOLL, which makes io_arm_poll_handler()
return IO_APOLL_ABORTED, and set it for this case. The request then goes
to io-wq at once, which is where it ended up anyway, and a cancelation
finds it there. -EINPROGRESS and the one -ECONNABORTED retry still use
poll.

Closes: https://github.com/axboe/liburing/issues/1706
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has no io_req_set_flags(), set the flag in req->flags
directly]
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/net.c                 | 6 ++++++
 io_uring/poll.c                | 2 +-
 3 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 6d30a6f49470..0fcd28268e7b 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -431,6 +431,7 @@ enum {
 	REQ_F_SUPPORT_NOWAIT_BIT,
 	REQ_F_ISREG_BIT,
 	REQ_F_CAN_POLL_BIT,
+	REQ_F_NO_APOLL_BIT,
 
 	/* not a real bit, just to check we're not overflowing the space */
 	__REQ_F_LAST_BIT,
@@ -503,6 +504,8 @@ enum {
 	REQ_F_HASH_LOCKED	= IO_REQ_FLAG(REQ_F_HASH_LOCKED_BIT),
 	/* file is pollable */
 	REQ_F_CAN_POLL		= IO_REQ_FLAG(REQ_F_CAN_POLL_BIT),
+	/* a poll on the file doesn't tell when to retry, use io-wq instead */
+	REQ_F_NO_APOLL		= IO_REQ_FLAG(REQ_F_NO_APOLL_BIT),
 };
 
 typedef void (*io_req_tw_func_t)(struct io_kiocb *req, struct io_tw_state *ts);
diff --git a/io_uring/net.c b/io_uring/net.c
index be21db4d6279..54ed63bbe07c 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1613,6 +1613,12 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 			 * with -EAGAIN, like connect(2) does.
 			 */
 			goto out;
+		} else {
+			/*
+			 * Go straight to io-wq and have connect sleep, rather
+			 * than bounce N times. This keeps it discoverable too.
+			 */
+			req->flags |= REQ_F_NO_APOLL;
 		}
 		if (req_has_async_data(req))
 			return -EAGAIN;
diff --git a/io_uring/poll.c b/io_uring/poll.c
index 2a4b575dbdbb..f83d1ea76c8a 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -753,7 +753,7 @@ int io_arm_poll_handler(struct io_kiocb *req, unsigned issue_flags)
 
 	if (!def->pollin && !def->pollout)
 		return IO_APOLL_ABORTED;
-	if (!io_file_can_poll(req))
+	if (!io_file_can_poll(req) || (req->flags & REQ_F_NO_APOLL))
 		return IO_APOLL_ABORTED;
 	if (!(req->flags & REQ_F_APOLL_MULTISHOT))
 		mask |= EPOLLONESHOT;
-- 
2.55.0

