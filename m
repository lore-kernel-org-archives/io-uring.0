Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833895;
	b=ofEidWzg9/4qncVO9CaicuJNrgGx3WqI5nLIAmDNvQ3rBTxaXNLfyQedFhPNtwt1nj4T
	 ZecGUYJdD6Vpg/jz98LuSHucKxztzunJ84uiqpwQ9oJRO/iQ9pFnMDICaldIRM6XI9Yc3
	 MlOHOYEMFOCcxv1nDJf+HUDuoJYqZXdAYxJyLXq4ouLxuIL/rzWaOPrGvCLkMT+myuER8
	 HKDICCCPVKrbF0WF6qAd9VwaSYfcnoGwUeU+2xMni3/h5YULS8bDpkVr7jRPGViwDQcRw
	 seAZZPBEer9wRTChEJjpogoFACPuqUxd3hfgRbnoEq6SbfQw+mQQNFnzANh+PoRJF3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833895;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GwM3wP0SxKLEPK8J4o1ApshKQMZj83z61TUp4wz11go=;
	b=ljz3ZAJsamSlZwFzoLWWho60w6wZdlCYTmTTygF7aXlrcuAygfGWxXqO8W5Uo5CorWdx
	 kkBe+ol33K4z2c9gP0rOnwP6JDQ9FjtfNmRFOmbkzkt0hRDrih3p5Oqmey2PR0jAcKt+D
	 0Gy5ykfdJys04ZQJWZnRJponc+nbzY6DcwnpLbBC4zkisQlUtoxWuWC1H+FoAhl8lWNP+
	 NwXFlcYg4H3M4AijP1JSmEFXcMXa6eTLlna/87gEESxDJfh6vnp/WrtTL+mFRGUj0l30q
	 aR483m2cqbDXKyoqer3RfO9oizh1aNkLOTlin7E7nxEeAMnpaBXHpWKl9a54JBccAow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eBv+tcKA;
	arc=none smtp.remote-ip=209.85.167.174
Received: from mail-oi1-f174.google.com (mail-oi1-f174.google.com [209.85.167.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06716606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06716606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eBv+tcKA
Received: by mail-oi1-f174.google.com with SMTP id 5614622812f47-586dfbe4e2fso5767667b6e.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833894; x=1799438694; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GwM3wP0SxKLEPK8J4o1ApshKQMZj83z61TUp4wz11go=;
        b=eBv+tcKA3LO2PZO65PhKRFVNC4H9vbK4qos8A924BYOburEW3jWtWjwhpU0vBTeVQs
         L0ljWAW5ODulBa9j9TxyQRs8feDQS0OA0aar0TIz6VCPuG73cCWDBSvPypOVVymJPZCu
         wTC0Jnan8aw0zr0bMUNPpzQG1bo30CMEj1Gxxg5FCCEAH4TZ8vh39Nt8KOhhPa1q7qI0
         81CWQ6uLVQsl7fIRBFPos1XD5Tyf/+97BEBtJwb/VsaNmpFZCDDIwegeRYRdnFf0r6Pp
         VYGWHUMk3SSSK9oHT8UpRJSVuVY3/rT2NWeAhI7IT4zBGI8guAT7y1hcmCRa6BhLoKXO
         dJSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833894; x=1799438694;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwM3wP0SxKLEPK8J4o1ApshKQMZj83z61TUp4wz11go=;
        b=KhvDTASu5aFuPiaBVhax2vfkhkc9Tv3nlub+GtHA4iFcaUqnUjL5161cAMb4m333JH
         oYiXQSXPzKxoJlR0uWQ6MUI6Y94sPOruH1YzHUGTtWGEh9Y6zG3O/CBNxsqCfR+FCN93
         ljYzaujC4xPP0gQp0JNEXxIvepqjOu9j7YNkIT3IHeKb2i5SPbUoUSnj7ejoGgjKWWNk
         lLwWZHVNpCbt7VW+zLSWRnZFlMPJDN96KL4Abo87ZwfA2InRYxmvNP2QJJ1yIKdEMKLJ
         GzMDv94eVvuaa3LNRlgsLBFOBZT6QuVdKkRr1CddpJgVlptv/9PNsNg/M0cYxhJ5fo7B
         l3tw==
X-Gm-Message-State: AB4q+uGnWSmagaOkT4/tNUJh/QcFdPs2hVQFkjVq6t5B9klnMqGuEFVF
	4RgIyNIm78SUgJ13rGrVe5Rs8u76ak6AE3VOdRTtSitOIJwCykotoGLq/odSKf4mMRs=
X-Gm-Gg: AZFdTZdUKsBBNXE44lxfbiHV+ZOVjCLoLRuRcvvhI7lxrcKfPAsVT+NetxlgvhWYs3E
	UgGmQ1QRadro7wO6KEALXi/A28jie/W0ULxjtu0mOik/O9G9L5d1FH38d7wxLgDiK4V8zX8iBoP
	T4HtyOYtpfqaP3ZCoIRXgqrh0Rt2ay85mlEwrNh+hkefwHUIfNYTtWmcWsEmUTvrokjJm1HY5WC
	xNOE0c4yZX6zmC0qkg2hSSzfAqCD/0vLR/aN81mPDK1Al3JST8WZfupFQlN0gcAQsoUbWaAu1cM
	YKEKD3HzlYgByMwxgmroX5Yqmn2iWSjjTFVZWA2XpnyYPlV/nUW3b/MrIRB7sxv6CYKELauOL75
	GAcmB/aKZblKHs74KsZbAyaFYdYmguHmjWNSUgTNgAOCHHzfpMq34O7jPA1i64QM/bphwraPzPx
	EC8b7eEOrEF5MuDuiT1v99xyhVoiqVrINoyhHVIojekCba89uxfoqQoyYB22BaqJkK8HdbdHwlW
	/qe72R8N2G+5efyhIZSslSWvQKJS2nlx62zH4yTilkKUvdzEbYY1wU3Hc0QrIK6TPmEeMFXLYBg
	qVqnQeesuNmIbHZcs31R3eS/S+O61tE8pqjxPLMYVoA9D6dRzJ6bAmnDgmnZJ0wEfXMxvcJtbwv
	FQCe13/x38araqZWpCtOnon5MBYw5CdTNxGOebp89kyGQqobZKqlqdYcICMCdbqXOY9GH+X+JuP
	Tixmg=
X-Received: by 2002:a05:6808:c187:b0:588:2622:1199 with SMTP id 5614622812f47-5899f1fb77dmr27432480b6e.67.1798833894053;
        Fri, 01 Jan 2027 12:04:54 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 03/21] io_uring/net: pass on the wakeup when a polled accept fails
Date: Fri,  1 Jan 2027 20:04:28 +0000
Message-ID: <20270101200446.2885154-4-axboe@kernel.dk>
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
index cb1b7fa39127..a7415ba2d24b 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1721,6 +1721,22 @@ int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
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
@@ -1757,6 +1773,7 @@ int io_accept(struct io_kiocb *req, unsigned int issue_flags)
 
 		if (ret == -ERESTARTSYS)
 			ret = -EINTR;
+		io_accept_fail(req);
 	} else if (!fixed) {
 		fd_install(fd, file);
 		ret = fd;
diff --git a/io_uring/net.h b/io_uring/net.h
index 51fda715d3c0..d9d3bd5bbaca 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -42,6 +42,7 @@ void io_sendrecv_fail(struct io_kiocb *req);
 
 int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_accept(struct io_kiocb *req, unsigned int issue_flags);
+void io_accept_fail(struct io_kiocb *req);
 
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_socket(struct io_kiocb *req, unsigned int issue_flags);
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index cf3aa2242cd7..a3b0c305d9ec 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -651,6 +651,9 @@ const struct io_cold_def io_cold_defs[] = {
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

