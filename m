Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833828;
	b=029m6FjOu5ZtOnp/v/0fw6yN1NjdReCmO08HhiUlRFfBdOvE1+W/UDOTz70usq9M6YN4
	 uyqTTtP4FtIoNK8bouo7C32+cbgV5kuDHdk8tcYuhLL+Rd/QZneKM3TpL+pPJJ+CIcZA1
	 FPL2xuYOXub0RGgaIauPKZbFLYykeW33jiRDzk1+LYfvNBBtxc3nF4MEVRORd9sst0hz2
	 IshqPMiG/CW9gaT29QkjTWMsZNQkjrL7EjcpQnhHr/QM2JFbAKlJeiHjrxw9+Umbxu0hx
	 2pwv9NLYk5NcU0XFEB5bhzX8DvBH0b/LmUaZZ5MDCqFB78ppOXKhw5lLcHXHoQ+tHbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Ailmk/K5KSovuZ9fqhMCR8o1pczhilrm0aPVIpZL8I=;
	b=HYox+kb0/lZqPOt8yqeJQ62x9OdagbE62j8pKAzOXYzDB7YjJGkPpI+yUIdyrnF+uhZ8
	 T5F+YtpmJrdo84SbU0ighY59z5KiZj+zXrDiEfm342frNkHDS6/wliGjFm/FX++7S8uzD
	 056qsh42+pe9oLRjz1xWs0HELMRUpPrKiNfYSapPGcDXtmbsTe+ZIvBSAoS8uWmyJ1UKp
	 g89aMPOwvbLTEbm4C5dcm/IgvMFLhBNfx5N5oZTLyRlQx/N5R51dL+Qgyw7slT7esIKhb
	 0YrV2hthbo4zM3FT9xzGI7xZcluz9mT/L87ZfGkg8/EZuYsp/TRimBk0XSgzzkgR7xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z9+FOeTs;
	arc=none smtp.remote-ip=209.85.167.172
Received: from mail-oi1-f172.google.com (mail-oi1-f172.google.com [209.85.167.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F811606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F811606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Z9+FOeTs
Received: by mail-oi1-f172.google.com with SMTP id 5614622812f47-4ed6d69bdfaso5509776b6e.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833827; x=1799438627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Ailmk/K5KSovuZ9fqhMCR8o1pczhilrm0aPVIpZL8I=;
        b=Z9+FOeTssZzaPO2oXUbOseYhioLfs1WfvcEu9Mc+2JxGNES3VCr3JgX09tZM0AI4Sg
         Lkp0cEly5+JBOfflIEN0eJegELEN+Xp83Kc7oLRsdOdVnwsoNUUuuIjujiuSvLDUnGXc
         ZXgfkh7liQ+oZowxU5RnaxYFB6oYPWDS4jJMe+IaDAORsEiXrXW7PbEnrKbXH9/cIexV
         +YBSjo7eDk9rYXwm01JusdsQct76zwSSu3lg8Ot39YpmYaETWuZYnxuL/7lywrKLxBsa
         JwBt4zhIqFaryrr6xZHMkuOk3LY+cDINJr847MtqljQEqe9MKFghKM6Tk+iqqJ95IwSZ
         pk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833827; x=1799438627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Ailmk/K5KSovuZ9fqhMCR8o1pczhilrm0aPVIpZL8I=;
        b=qbpILbuWTaq/XDUdUu3q/WsDC9+GSbjWgkl8Pa0w7i05L9NvUnAWPuTVCs/lOIe/W3
         ctSy5aA1LNUEMS27N4J5kI3sHYAi/qETZALUYn99GYHNoPe9ScDDw+n/4CBtidccp130
         qWip9pnwVKL0yGjhvQGNnfhn2OFprDSLJLO3IgzmXqH75C+YJhxs42jEa6pNQh8QhZWl
         8wf05zz+x0hrWX1Xeq11Y+1qz1p0ugrkoxTCnN2T2a4lhjAht9y+2zNfe+jY8/P1c4+r
         +kbN1Lje7/DAR4YDk869UypgBZI4kg9GxhVQgwHrfLJUaFPl1NFqPe3JdTuGEWXGwtTU
         NRWg==
X-Gm-Message-State: AB4q+uHOWviEOdIrhmEoD984+qcBRKZ9azg7dwEnxoo6aNzX7kF7o/u+
	5YclgLmm3B8SYhdvyqvxVVwyXSLit1w1PTDNYL5pYzIJbLd6ubiLe1R7TGcwdPRG8M3nndKKrSP
	K2GW0YUI=
X-Gm-Gg: AZFdTZfPaeo8MrF2jFEp31+F9yLdCcgpqwKN8FH71KZH9i8miDjbWgtWA0vuVI8gwya
	wrEePrUt6P1S0WTx71riW7+x8hwnWGaPnrFr/+3OlgK19ZOYTnZcf1PqIjB3AtG/Y3ThcZ66NGE
	Dwwl9MQzc5XNwwwiqJhzshd2oFsLLAK8ctRN0I1QVhOMeiKrxbSYE3F91R8BfYvMxg/4B3I005p
	Opp6a2/7oWYjmdoLpWQFr1+smgIwCw87bXc/nvLzb1wRbIC08rVcQm84S4FJyeYVONm3bYEPYkc
	6KrlMg4+qOQtR0JU+YZvYnjJwhrLkXkxwH5d8+AhgR1sHQiLDfxlagAPb2WnELS4/L1CyVC7a4R
	/HfVbhqdKSlzDaxlj0svQkSJuWW/w3KPBq5duU/rqgewi5aZ84PkWth8v4Oz8XnBzclLC2VX6IW
	rqFaqqXCWcVXO9VBQh68NqnSt6f9tVRd7pAC4HYeFXFHXR3chp93vpM1vY5xOUTb17LNuNC6IU4
	dXtlB+mkUW2EDhs/NpzMV+9DaMko+qG7V318Ox2anTJHSXTqex5CmcGSSj/w7fddoXAuNC2J5bM
	ar5hDqI9RnZkMiFUmfrJ0DxIqsx587e8WDGKgSLbBTGwU+CHVY4rQw8w7ncR7tSrA90qCWbgLsB
	9mKXVCGqEk3Dz6xIxUrwpUF404MoM0qkhFRWMkfQ40qloXeJbugjyDv+YJQ==
X-Received: by 2002:a05:6808:f05:b0:567:e971:200c with SMTP id 5614622812f47-589a334ebbemr25797896b6e.41.1798833827190;
        Fri, 01 Jan 2027 12:03:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 02/13] io_uring/net: pass on the wakeup when a polled accept fails
Date: Fri,  1 Jan 2027 20:03:29 +0000
Message-ID: <20270101200340.2877106-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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

Commit e53149d853859d3c3ca9d0b1a12e1c7a6aa923ab upstream.

Accept arms its internal poll with EPOLLEXCLUSIVE, so when a connection
arrives, only one accept request waiting on the listener is woken. If
that request then fails without taking the connection, no other waiter
is told about it, and it remains in the backlog until the next
connection arrives. That happens when:

1) The request is cancelled after the wakeup, but before the task_work
   queued by the wakeup has run. With DEFER_TASKRUN that can be a long
   time. The same goes for ring exit, and for task_work that's run
   with tw.cancel set.

2) The retry fails before the connection is dequeued: -EMFILE from the
   fd allocation, or -ENFILE/-ENOMEM from do_accept() allocating the
   new socket or its file.

Add a ->fail() handler for accept which wakes the listener's waitqueue
again, if the request was polled and the listener still has something
to accept. io_req_defer_failed() calls it for a cancelled request, and
for a oneshot or multishot retry that returns an error from task_work.
For those, a multishot request has been removed from the waitqueue
before ->fail() is called. A do_accept() error is completed with
IOU_COMPLETE rather than through io_req_defer_failed(), call the handler
directly for that. A multishot request is still on the waitqueue then,
but it holds the poll ownership and hence io_poll_wake() doesn't claim
the wakeup for it.

Fixes: 52dd86406dfa ("io_uring: enable EPOLLEXCLUSIVE for accept poll")
Closes: https://github.com/axboe/liburing/issues/1704
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c   | 17 +++++++++++++++++
 io_uring/net.h   |  1 +
 io_uring/opdef.c |  3 +++
 3 files changed, 21 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index fc1585e4d6ef..776ef485a841 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1757,6 +1757,22 @@ int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	return 0;
 }
 
+/*
+ * If an accept fails, it grabbed a wakeup that no other exclusive waiter was
+ * told about. Ensure we pass it on if there's something to accept.
+ */
+void io_accept_fail(struct io_kiocb *req)
+{
+	struct poll_table_struct pt = { ._key = EPOLLIN };
+	struct socket *sock;
+
+	if (!(req->flags & REQ_F_POLLED))
+		return;
+	sock = sock_from_file(req->file);
+	if (sock && vfs_poll(req->file, &pt) & EPOLLIN)
+		wake_up_interruptible_poll(&sock->wq.wait, EPOLLIN | EPOLLRDNORM);
+}
+
 int io_accept(struct io_kiocb *req, unsigned int issue_flags)
 {
 	struct io_accept *accept = io_kiocb_to_cmd(req, struct io_accept);
@@ -1793,6 +1809,7 @@ int io_accept(struct io_kiocb *req, unsigned int issue_flags)
 
 		if (ret == -ERESTARTSYS)
 			ret = -EINTR;
+		io_accept_fail(req);
 	} else if (!fixed) {
 		fd_install(fd, file);
 		ret = fd;
diff --git a/io_uring/net.h b/io_uring/net.h
index 43e5ce5416b7..7aad2b01dca6 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -41,6 +41,7 @@ void io_sendrecv_fail(struct io_kiocb *req);
 
 int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_accept(struct io_kiocb *req, unsigned int issue_flags);
+void io_accept_fail(struct io_kiocb *req);
 
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_socket(struct io_kiocb *req, unsigned int issue_flags);
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index 0a3b684d72d8..11d74f630f45 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -635,6 +635,9 @@ const struct io_cold_def io_cold_defs[] = {
 	},
 	[IORING_OP_ACCEPT] = {
 		.name			= "ACCEPT",
+#if defined(CONFIG_NET)
+		.fail			= io_accept_fail,
+#endif
 	},
 	[IORING_OP_ASYNC_CANCEL] = {
 		.name			= "ASYNC_CANCEL",
-- 
2.55.0

