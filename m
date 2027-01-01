Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833859;
	b=S4D0i7hEI1fW6x92wb36v/7cXIZzvRi4eereuUHKbSNR0IGiFXstgyZwwJ8BkZKaSqCA
	 3aMn+K445LQjPJBpNrQ1sfkVSEdZLwRY0cRwtTm0LVh9UPf7en+JNrKNBJUimEBgg/40s
	 7j3lz95nZvYk7ujjX0UkR3RUZ69xGsx6+4DpDspGeO+HFuiDVAw1RxWOB0qlSRukt/B1S
	 9urItNGdqsVDweFmpn+jAGX9su+8o7nZVVdHsue0bo2HC5gP0LA7keMN7qbV0x+TkPWWm
	 3BsUaLSu+g/3qDsk3+n2aTyY1QBhiWlsMVZzOquUtualh5Fuu6rX50idu34d6SwnROg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QDQWvVozhXd/bBouMq2yfn4ZnhibYm3ItGTSj9bwuyE=;
	b=h5bdzbW3v8sXaIx1WgfOOj5a82SZxMUNjf49Zys1gMW3OQFOV2HXfiyK3WoA3Z7K6pUw
	 KeqV7kVRhEGuDoWLMO42A6Ivj0Ey8ILvBRaSAz9KRMf03R/I75/RK0+6aPRT0RpyfqPDd
	 d6F85b7bC+qYJF5aRDGUbNci57/b8aZRGmUO5CCr+WA7VZOe/XLrHXjO5etUxYB/J85I7
	 kU7NxJuT9Euftbf5bxTi3+AtuHerp0N7l7HC+08+O1Ar92edI3k/oTpTOcclX3tiDEbXt
	 eQExY4IplY1Z8ypwr8JUkzJ1FgH5dG86hzW9OpuKYySW3NeYx9/uTrXbPkyReeLG2Zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yIMUGDoX;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E12B606A686
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E12B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=yIMUGDoX
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-868794f0d31so1818088a34.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833857; x=1799438657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QDQWvVozhXd/bBouMq2yfn4ZnhibYm3ItGTSj9bwuyE=;
        b=yIMUGDoXNLyVPZ3TJHuaCSeTiC84s395KFTuXYaD6hcTexuIrbXi7F28zbRXXIoGRw
         NtO3NV/O/UfP5wynMjCRuOxhpVjz7DxvnWU6e5toT0uOKJ+pDm+56lzDjA/GBJJSA6nI
         bwup2OuuzzDVydT8OKUey6P57CdoF3fbrAHY81yhYFWWvL5JeIPPOQxLw8XRq2shIwcL
         AuAu7aSKh+jCRkW9iBcw/pK4oH0J7ZqRfV4YthbLwQxTWcBNSdiKN2Z6q2yi0whGQ5lb
         ssTWdnjhfu31iXaqNQvqwI3haCI3tFuXzZem87P1/jXzQua3skff/C8lnhcORRMwNAsz
         ubcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833857; x=1799438657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QDQWvVozhXd/bBouMq2yfn4ZnhibYm3ItGTSj9bwuyE=;
        b=rA+QqXSwjyJfXjbpd3wG5yilucO/EEcISIDhep7o+hvcif8j/96wRDXvfEVUiyAWLr
         WFVMXxnnESTyIb4i14v1/eCvJeRqdgpJzM/6vrfJHYdiK8hLiRylv4vKtvXYvywIYSBO
         Uje4+TYDF553MWI8QVY3wFL1Jf6lowVMTR3/QDCgqrUGw88NuaOhBh12bLlQaF8hsTnY
         cLLnwNQ8J5nvVZmsnFpAOR6keo4npV0y03CegPCSxMGyW1f3bLpegw58we0V1d/fN4HH
         wPgXe6AFEpzX9UN/cfuM8RN94owhGlZmRW6uL00MXz+QRpdGyaIIDF0XEOxb/GH2Kmk7
         4RpQ==
X-Gm-Message-State: AB4q+uE6S0hDSCXeK3nuybGuCi8E1mTIaad7Lw3WgBtl2F000QQZaBe5
	dhU1YaNfgY0V0O/nbKXSXPrpTK0M26Kca+FQvdeWDTGs3WzxNkm1UrvMrR8zEBIHS3+EKOuxWp8
	KrAFw+n4=
X-Gm-Gg: AZFdTZd2ojaTG4UDOY9FaXuWY+dQqYzLvTmofVwMiqRxUX9uLVy/H9xhmWpVX9otUoW
	81g4VYeqNoMO8SpHDIUIe3inGYpm/97taCP+RORT6w6Rzbpmv1IWERtd1NrJjTkkZ/21TaxDGi+
	0i6nmkxGLbGZpwxKHiylQ1SLHQ6tKtZAMeqitQIFn26TVbokrbrluV2VDnfBbZ3teyxTZ42AMw5
	YchRFkzIgN+Gac8cDG3JZ4DzvAEIUrhXkIjNG5TeIa4P5W0nxC0teUuOvXCvlc5k0EOVujc8qi8
	T3M7RTkKJLSFO6UJs5BIiF9dSQcGAwt+vDQsflzHzljqstyRvCd8BQ0VokuTtc+i+Fc25cTov1Z
	6wfNaZ7JnV1k2yerSwwC7BtI9wbcavz2sJQ/5nO0BfNn+jgXn6lFmh0zIVwH9GxwKxCKwDdazB4
	gyVH7A6QEn3BLov5sOkCvao9W6a4UrdGU03jQK9v1e6F+5g+p94FDRS8ct4fJoFouu67EtAxY+Y
	IIJZTPZzwS2yKzk5ZDbwuRv8nsmat1xqM2QfxwL6qBUnzgWPBVhYelsncHKS4qxxe1XWcg2ldKT
	vVNBJMl44ABs0pmnnsFfVSAPoYz13qIBn5yL9VlDKA5qBrZOO4NnYChxIW9XmOfMchIbZu9p2mn
	E2K4G3nXqdxAMzBPGb+RFiQbDiDZdTF2mM+Dv5U0SRQqEmlk9/U12SlzXfKo=
X-Received: by 2002:a05:6830:34a3:b0:868:a6e0:2a17 with SMTP id 46e09a7af769-868a6e02afcmr1369983a34.14.1798833857546;
        Fri, 01 Jan 2027 12:04:17 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 03/18] io_uring/net: pass on the wakeup when a polled accept fails
Date: Fri,  1 Jan 2027 20:03:55 +0000
Message-ID: <20270101200410.2880912-4-axboe@kernel.dk>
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
index 14f7357a480e..10543a431d9c 100644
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

