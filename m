Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833811;
	b=WM4ZniO8FLSrXWwrbhYlBCDWUpi6jrkePlw7LHLdvalBSw89bk7F0b+Uy8eHzpBeLURC
	 ZZUahdWiARlsfPEfMHsETEt+ju0ST1acvYMDDlaixxr8ht1EheiDG+6ph0gd0nsDayqzd
	 2EhpgKTw9F9fXlIBEj+oBF7NEt+3nghkVNVF3WeZnUjK1YiPLoH8oo93te69qQGIiI3FR
	 GeC9bKZYUAK8I5TI4tgZQLBgkcuOYcre5aG5slyPC7uXWGpsVx8cFBqDxDzVzakG3antt
	 4MbmtQVt1FkxC0dhqK2/ZGam6RjLymZBfa7AaoItRh5LCUosTqVzEgO9UsR+GN1wdjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y5qoq2gp47NJ3i1W4666GUV+xHVvC/aGh6ki3pIRjaQ=;
	b=1XwUXNU3UhuG8b/EpfvPRLcgkL0AQ/x5bDIGI2fhByOtXRC23GrRNhsrNI++dv3rF2iD
	 xnyaW5XOP5Y5sjk2U6FxBQSL0+rVSwqkUHgpe4gm+sLyEgKBRp1Vtx+GnUaYcbuz4B2jC
	 DFJfaBXUWmSLVGuaP962awFxmBFamb6p13cQ190tRhwp4W0dVkmmO32PEn132xwClW2ir
	 rXQrmDuo1rl9xz/Lwu0+IwZNe8wcHsb+tKK6YKdkLqsOwA+WAVWxdSo925knvQzLYBtNQ
	 At8UoVHBGDQU8DnoLJmDXYZoKFSlsmirN5Aa7omcaDlR16x6meBQWFN5heAbVvc1SAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cGaGcBl5;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 279D2606A687
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 279D2606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cGaGcBl5
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-59b8249ad02so226465b6e.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833810; x=1799438610; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y5qoq2gp47NJ3i1W4666GUV+xHVvC/aGh6ki3pIRjaQ=;
        b=cGaGcBl5+bX9+bcHuk5o7DTqnIHZn40+zzfNxUjWAMyXHHq37A8owdZbuISvuAatVL
         QzuuQBStF63qePYWMC5xVvMVUxQsnkG38qA+/h9MuT5kMDtj1ycRj1t7VJfkwsD1lz3V
         65QBfkYnGEW6QylL+/9u1Y1EihtLYHzaRMjD2Z6CPgdaiV8kJigWwBa58xo1SAKbG3AL
         AtobNMgYLOFZRHjIAY9Fv62tkudAy6lDp3L/OORljyl0UZ2jmPsqCUK2zwUTvg44FYjc
         6Hanbm50Pj/FCIHyK8oMXlCWfYaByLKihhABgV1+7Zt81BKl8zXqKz/IYhK9cJITTfCW
         hDlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833810; x=1799438610;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y5qoq2gp47NJ3i1W4666GUV+xHVvC/aGh6ki3pIRjaQ=;
        b=RWCADmBrGZy3uFtHK+oYmhkJThm7cS7MIKARNvn3MOxx482b+OvOd7PKu8kcpttef0
         rLRLLz5dfay14bwoYnb5yd6/WD4eGuEmGyPEoaFTWYeul1eHGSiyFaOHJscK2YJ6Y1rX
         VY/ekAF5v+IGA3SSQGkaxMOUCRUPeCez4eXZec/S6H371MtqEnrWe/PH1BnVsvdff0qJ
         MI4m+iKs8kI+YQJ05NTUm72xqmib2n/KZ9540ENU2iOer/Im8zSLu7Y8LxkRX/1lf5IU
         MD+opEg0cpLb3t6oj+NyKwAD8a/aEcZ2pQpBt9wxNINMwLP9efYrI/SSSTOhqsy1uuTP
         JdEg==
X-Gm-Message-State: AB4q+uG7++L/dcy7QOiRy8pqhE3vDXZf2uBZCp43KCqeP9V8tEIRVxol
	cz5zUnJvqCUUOq9hYcAvk0IGKC2Mz8I60gcQioBkIdGe5Nod/K+c7ssmq6QDOHbN/PqMoGKxUSA
	KFELtQZg=
X-Gm-Gg: AZFdTZd/ONBcAlVci7Nsphbdpqtw5GGz8FKRqQ3CuHrc20Io7gQwfBk5xJ5HHd50Jt+
	8Mi4DAr+lLF3A/pC9quBJzmhzJwP/dr/Epo1MSoWy733vtl6kTkHzI4PYW+6hgislcv9+P1p+PW
	GMr7EA+ixM/77P8MmHnBxrsAAMTMTSti09dEp2jG+4j7FMy/VTEfsSngw8nTLww6RLqb79chVUS
	CSW2QzVd2aBfPOxjqDVON9gYhpEpqUVPKTiVbFxCJsES9Ufnz7lA04bu6P4ppqk4xXb0i3hD7wa
	pWPDheQq5hnPoowacVN+YmXI1EloH+MzUh02Fw+kwUqn28U3dLYITYY4a66vSaU4uSAiriDfcK+
	nDuVTHfT7odWyDOkoGxPeOUx9NixLGjv1HA1Za73DLifY2elw2zwZRKo7jvpraITM9k6mcJ5r0j
	r77BztbQ/V0b3Gyesle6vtD270i0f6KmJF0n6v1gXKnCkHycChDtQKRFeWQrxQL3UqrQEbTr64u
	T/7Gd3AkSxIoYGMY6+4J7yK0WDiver5e1fGlODtRqx/RK24jJZnN4qAYlxm8z8aj2/BNS/19yIu
	awZbWS7I4oQ6EojRSfAN6hZxkW9jbgeU6w4aUOnJNR4huaKsa33UPcnfUyK821D1nvJijZOlHEs
	169HhKndJQKgLMaJHJ56Abj7aYeqGSaUByO8+lhGzC2zr/Q//1FGteLMxmg==
X-Received: by 2002:a05:6808:238c:b0:59a:dd5:e815 with SMTP id 5614622812f47-59a0dd5eaa2mr4032330b6e.31.1798833810206;
        Fri, 01 Jan 2027 12:03:30 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 05/10] io_uring/poll: don't reissue a request that is still queued
Date: Fri,  1 Jan 2027 20:03:13 +0000
Message-ID: <20270101200318.2874063-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200318.2874063-1-axboe@kernel.dk>
References: <20270101200318.2874063-1-axboe@kernel.dk>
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

Commit aa744f9b77bf1b604b8cba9648cd487541c02113 upstream.

A read of a nonblocking signalfd ends with -EAGAIN after 127 signals that
the signalfd does not want. signalfd_notify() wakes the waitqueue for every
signal and without a mask. io_poll_check_events() then finds no event and
reissues the request, and each round uses up one of the APOLL_MAX_RETRY
attempts.

The reissue is for a request that io_poll_wake() removed from the waitqueue
and that nothing would wake again. It only removes a one-shot entry if the
wakeup has a mask. After a wakeup without one, the request is still queued
and can go on waiting, as a multishot request does.

Only reissue if an entry of the request is gone. A wakeup with a mask whose
event someone else took is still reissued and counted, and so is a file
that reports an event but cannot make progress.

Fixes: 6e5aedb9324a ("io_uring/poll: attempt request issue after racy poll wakeup")
Assisted-by: Claude:claude-opus-5-6
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Link: https://patch.msgid.link/20261228223547.67226-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.12 has no local 'events' variable in io_poll_check_events(),
test req->apoll_events as the existing check does]
---
 io_uring/poll.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/io_uring/poll.c b/io_uring/poll.c
index eee71634d590..e2d1aa61b371 100644
--- a/io_uring/poll.c
+++ b/io_uring/poll.c
@@ -264,6 +264,19 @@ static inline void io_poll_execute(struct io_kiocb *req, int res,
 		__io_poll_execute(req, res, tw_flags);
 }
 
+/*
+ * io_poll_wake() removes the entry of a one-shot poll that it got a mask for,
+ * but not one that was woken without a mask. Must own the request.
+ */
+static bool io_poll_still_queued(struct io_kiocb *req)
+{
+	struct io_poll *poll = io_poll_get_double(req);
+
+	if (poll && !READ_ONCE(poll->head))
+		return false;
+	return READ_ONCE(io_poll_get_single(req)->head);
+}
+
 /*
  * All poll tw should go through this. Checks for poll events, manages
  * references, does rewait, etc.
@@ -324,8 +337,12 @@ static int io_poll_check_events(struct io_kiocb *req, struct io_tw_state *ts)
 			 * should be safe and attempt a reissue.
 			 */
 			if (unlikely(!req->cqe.res)) {
-				/* Multishot armed need not reissue */
-				if (!(req->apoll_events & EPOLLONESHOT))
+				/*
+				 * Multishot armed need not reissue, and neither
+				 * does a request that no wakeup has removed.
+				 */
+				if (!(req->apoll_events & EPOLLONESHOT) ||
+				    io_poll_still_queued(req))
 					continue;
 				return IOU_POLL_REISSUE;
 			}
-- 
2.55.0

