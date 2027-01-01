Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833763;
	b=V+avf3OiJCDbV4srzY6Ijs7LezOuWW9aSlK1vvRHx3dvFzttX63gGnhydwp4D5q8KI7h
	 qKPXFdhkC4P4FvnkkA3xS6XAHVz5CAX7bJPTuxEzuWyZGzDbv9PsWQ3CYceM3w1AN5jNG
	 IceHB1Ha9BJ8rYPE8o2NO1Z/AhvnqKO/tWS/c1pYP1etirIyCPwxiwJBptR0En05QyXIl
	 QFC+SXNebZWt91v+Vs4feid5kZ7qgT+DD7qxnopAFWkmOYw6CHdmpNo1OSt6S06hi2UYV
	 XfwgurrjEMfl4HQaydzMGDHNuYnCmlSL/WomGpNooQu6K90bSOfV2YlC7IhRABwv3mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vVN14g5//vQXZQMvzPE11N/IlPtkRwqZZr85V2PYGHQ=;
	b=BxpSnWahUhrfPyipjDxmIMoWv4yJY25Z86qTy6qQNJXIN0Uv6xTf4IvJfWigx676PoMq
	 96rNqEq1vkbZx2pJwVPMwg+SBVpoD/tsyx43in1u+B14/45SbKaPVhpnQVgFbPAJ2Yxxt
	 /2nCDm3jVqWuKN9GTIQH4//0cNEq/ERmgD3fDTSObfjRGyrpL/3xpyA6ezlufPlyEcfnv
	 TlklVXsU1KJy0NSqzn3vQGn5rlJgvgpzPAD5Ey7cmCVGoPjvd+WoNJNxfpHkWVTBCaZFA
	 wrNAyAh5rPibrQxej3uBSSTIYVgFug2GzDYX5i2AFHGcqGcZKKt2bgQko1oQ2dM+1bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wVkr7CB7;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E173606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:02:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E173606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=wVkr7CB7
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71e022635e7so4468633eaf.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:02:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833762; x=1799438562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVN14g5//vQXZQMvzPE11N/IlPtkRwqZZr85V2PYGHQ=;
        b=wVkr7CB7hikXwFJgnoaM5WL0VwZOFnMH44dWLmgtNBWLt/VY6Hggho9biPxVXK04Qa
         d9f62trlJm1Ce9dfPazbQ8rLc7zSNRmgkZs2IBA5W1vwWiVpfYufxEMalRhZU7IWR9HN
         s6OFcY3/WG7vBNFWaqLdYIaEjt4CPnmcWUOD9GpwVbECLie99z+dEtIYtj3fp1/8MFgc
         4VnDSrYJ8Tet+fG5Csp8O+/6UDWp+zbXSgEP8pqzhEjgK/VmKmdoT9mfg33M8rWSA8LM
         VgoQqytoO30y2RmE81y+4dsx9RxZtqzJCBlx3pzhWUtYNEB3CfcHY69zHQ2qk+6y5GAw
         MW8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833762; x=1799438562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vVN14g5//vQXZQMvzPE11N/IlPtkRwqZZr85V2PYGHQ=;
        b=S/+VdEF6vaFIsDgvegE8LuKQICE+pkykSh6D1X6drefqau5X10/ONtgfsi5/rmn/Dn
         Dv846CYyDjvIEs18JpAp+K/qFAuJaepNU9enbnKvCI20+zvDgqIhjPE9qW188nvdjg+G
         jAE1AuORfEXVD3qB6Bwk9uqTAkdlAoaG58PlGdi8GCc7CIR70BGNUpy+G9jSv54cqq5w
         URJXzesas46VBICqsV1CxZfoB9KRSIzktqSumrKmQSlAFTtqMWPPTSdE3u/VhOdGQcst
         A35JRS4HQ65kTJQcc63M0Qw7eVVLhPuqQbCdZrgJFSCPfDUVqV25+x2RFIVLLbujflTk
         3Eug==
X-Gm-Message-State: AB4q+uEig5dRaJRwvO7v3QLp4v6jP8YAjxUKtbGAE3YT+4ojBym/wE9S
	psrx/0avCkRUps9txcS5+MV1NLpY2mnYt3Ptj4PKV5FbgTtJP3zFP+92Jh+rmedMj/c=
X-Gm-Gg: AZFdTZfOv1HDBsQT4uGJsBfykXUObSGKCZ/s8XlC+KEUBbiS/Ptfy/OROvWtLsnwp+b
	igptHjvcxMgBKKCsyvxhsynmGsWcJMqQPynyHszdXEUbUqAfYzs+i8jKcDs4l4cT2r/balSE8nm
	shNyoJPm5dJXWrkX0LPDSqL6nJl2/l1K90B3gHEfmdS/wUjRHCTAOcenqN1V9WewydQRcUTcQpF
	9/aEENbHfYMMUV8BRZi+EB2kG1SWLHEYAkct5A4U0w4dW4s8+8Sd/rcIiE7j6gHLnpI49OEDCMj
	vpnL59W+bf2IHWWZ2fziCpUY7JjliJfFy2ghEtuR4+CADb3Ytzmq8V80bYTxtc9TXTqjO20pziO
	rmauX1WjqIDvxS/ccsBMpezJm6/V0hmC9Er2Tt7Mg7OLZNdkOoWzCiPY1Y7maD5nkY5Jq9mnYeW
	Bn5mZR8cAgDfNNzqzZsQd5eLlnyYTI1bZzpih9BxIr8/f7rKXGxJNsjp4P4L4YRg+S56majNXNU
	JKcAg3tpEGUE+T6uPjPInNC6lDSDCBHYApJKUlccmzyqf6oVv+7TMoTRdkK2b6LHPrlHzyqQEfW
	zm2LZIp2mKl3tdagJU5hYK62l6TCxsfg6enFdW2brJQOtF5kYcC+Y8VvKh7odhAliV/awWH/vGu
	tHuik341zjWdi07m6qxDeUCLxlqutwIREiDp5tY35umOFfNkq9OkVamokIw==
X-Received: by 2002:a05:6820:a65f:10b0:71a:e96b:d51a with SMTP id 006d021491bc7-73ac45c6239mr17503385eaf.21.1798833762512;
        Fri, 01 Jan 2027 12:02:42 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:41 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 2/9] io_uring/net: pass on the wakeup when a polled accept fails
Date: Fri,  1 Jan 2027 20:02:28 +0000
Message-ID: <20270101200235.2868480-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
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
[axboe: 6.1 has no io_cold_defs, set ->fail in io_op_defs. Keep the
req_set_fail() that io_accept() still has there]
---
 io_uring/net.c   | 17 +++++++++++++++++
 io_uring/net.h   |  1 +
 io_uring/opdef.c |  1 +
 3 files changed, 19 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 39e82ce75d51..978120cc9ce0 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1371,6 +1371,22 @@ int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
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
 	struct io_ring_ctx *ctx = req->ctx;
@@ -1406,6 +1422,7 @@ int io_accept(struct io_kiocb *req, unsigned int issue_flags)
 		if (ret == -ERESTARTSYS)
 			ret = -EINTR;
 		req_set_fail(req);
+		io_accept_fail(req);
 	} else if (!fixed) {
 		fd_install(fd, file);
 		ret = fd;
diff --git a/io_uring/net.h b/io_uring/net.h
index 5ffa11bf5d2e..bad171637c54 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -48,6 +48,7 @@ void io_sendrecv_fail(struct io_kiocb *req);
 
 int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_accept(struct io_kiocb *req, unsigned int issue_flags);
+void io_accept_fail(struct io_kiocb *req);
 
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_socket(struct io_kiocb *req, unsigned int issue_flags);
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index 3aa0d65c50e3..e1bcc65f979a 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -210,6 +210,7 @@ const struct io_op_def io_op_defs[] = {
 #if defined(CONFIG_NET)
 		.prep			= io_accept_prep,
 		.issue			= io_accept,
+		.fail			= io_accept_fail,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif
-- 
2.55.0

