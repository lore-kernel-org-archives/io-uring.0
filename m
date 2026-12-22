Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974360;
	b=j8EaWevstChrnbbnZFTKV4NC/daWKJO3CdTmw2YYiKx+eaQhRgb4L0bo7SMNoFb7Tz4G
	 RKLELokWLG5QCa+wO+Et84RqVw0dqZTDF3u0wCJd6igrxfmyasMuu5vDXuW2T9KRaz5qi
	 WsuIt7JWVynWOuqKfGLUwDxbJyuUpHwj7bbrNnQnEqbQAAcc9I8LzrwGBZ40lUYiGUZxH
	 OpGr6m/2Q6XO1qdh+J4882l4gkrw2PW6VFqWKvbEm7c8+B7XEcE+waMGdvOTuZZjOOiPa
	 tAqScCxNZqPu3hyTa/3lFrOsuN6Lg9LnhKQWfCE320rJrmXF7Dd+R/THlKBoyG5WSjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=7McehBDTAZy8Hzy3cDSoWs5k7Umj4HegEiAmPGITtHo=;
	b=yCfm1WVeOJWKwtK6ZAOmAu5oilq2OfYaPP9diAQdraxkamAZwhQfCL2sajMCKYFF0AeX
	 B2r0kVVMlZH6H8xCjbxjB78TugNExGgVlhun11p8BtMVe3ICf71rZ8WKisOD1HEFP6yfP
	 DFy2yUwgczCvUT2hSQltxlLF1XDIHVunYNcIdH2YBccjOl70DVWGrMyUwrEE4GHjRtQKC
	 4oZK6bc7vqoNIyGFu0kYQGg0pMdHyuXRryH626eOYS/2Nw/Fcw8RASyNEvWq7oTsgYbMH
	 X+EmU29UeWE88MdOVHojRq5/XQjyK9wzqQSuZeClgXmM1ihrXFhEnyvpWecILyB8tmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="je+LI0/z";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5BF2606A31A
	for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 21:19:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5BF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=je+LI0/z
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2761c69fbso2151126c88.0
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 13:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797974359; x=1798579159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7McehBDTAZy8Hzy3cDSoWs5k7Umj4HegEiAmPGITtHo=;
        b=je+LI0/zFH8ejSL9axLzzwRKp9dT51iaCO1Lboc+nuNGLgVrH+WikCqkAEaYjIDHeF
         0M67VHO0/RYzFZPuq1OMtco1zae0jn59YhWeeVwNbS9Wa3SgiLT6YdDlcYC8JN44Wza2
         tbtll+nrHyS9hSE/6IzzCR8om5x99YFllU72ST+v1V++8g2vY8FQblCCbH8oXPZooXq3
         EPO54gdNEYyM2xeiXxjVHgp05ZDD71r/KTS2L3vgxfi6ucf8h4RcQbBE0HcbTHj354vI
         +HsKWNLqTS4Z5Ltww1xkYhk5HlEReQO393T0rQTtWg4OhPHOvfiQAn1xDqD5CxqW+uJv
         uahQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974359; x=1798579159;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7McehBDTAZy8Hzy3cDSoWs5k7Umj4HegEiAmPGITtHo=;
        b=ZyfnjZMicEstaf4gTdUzbEAZbDJO3kOL+K2PqnLl5Es8J7RsFGIg2HJeqlPKfSVKaE
         xrDQIuY9Ri3HyWJFsz6VFUJFig9UsvhqNLkUBuIn2XPxVBcIeKCEIC+4btfUYWj2e7xq
         MvvwuVFzJWaxQRwla5DLAYlR5O2UQTMFpzV4r/U8HGWCjtVPD5GCoLlUMGxhf9cJVdIr
         z1f/xTSmq9yVdnF/JLmFz4cfYKJLDhROH3pm5hNRWGhlvvg5KtLiR+MTCZwh8Qt20tvl
         FGuB0n6klMHme7V7fc10dyHD1xJ3p6Gx43aTM7rAJoncvW8dxCAeTUQVwAXiGZOljbiv
         pETQ==
X-Gm-Message-State: AB4q+uHeeGocisE90AKoBPf1eHyrcOVRYw7BmvhVFTyukXRJi/SsgwT9
	T+MfyCIaA/ypaLORdtgYyw3nsb4/fWLABRyFXoPetSOR4vQ6r31O5zb/j9agxWlxJmzS93g8RB3
	aYwaEYXI=
X-Gm-Gg: AZFdTZd6xYrBYHzmjDGK88HJ/IriCrWrfKLBRpejwPvHJmBLaILGUDZw8mCcJcc/paa
	a39Dq6NG1cgy+k4bAYSNgR9St63Z+WjEwL/VNUndXs1az6Pj5IGhHL1HiS87a8Ejdet7RbdUem1
	74i6mCnveAtTUcyiVbBxD4D2SwVADKWQ0gSnwFQFNEayi5mUg3gjcpn7uvxoBm9Tto+E3i7zn5h
	AYIHhOiq+UumvKDAvnv+CF8A8eJOtwiM26BUpKeY8WgQxkQa7iG7kKj04gExYmld5tS4NBvwhCZ
	oGWgiT5fsN5kq1lN2stIv/WlhXwpKWx0AC0+SJ05Wyo/GH0vhTOP/wRyd2K2+WFrvwYPhOz9gzs
	xKKELj2nfnQUuzd7IMljk0Gi2aA7y/OV71QTeGkTphogTirRkxEWHl01ndvkwf1ZBMb2QIMfFe4
	63vHrECzmVBZZ4XxZNA0xiT7HOwizzwKejJGiy45MF7QQDuooa0GMsXtNMT6oXKXtAIKdyxNYoP
	g6HLvuj+OiNQ2Z03gNcpGt0qJacPjx0Ezd20bEkHjRBiP26fzg7OHuOvIbCKw30QoTqdiePKUmk
	4IzBL90BD+ELi1qDO445alyBToAx0782Yjq77DDCipqZ5nuN22HL6gw+N3vN+aePaCzWAljQ1Ts
	NbFj/Seg7hcKX7gyny7zFg/tffABurmJ7U4QvlN6xCde98GKqsN9JpyEE0LXMoypn9pXFKu/MeM
	hPxWdgw9sH
X-Received: by 2002:a05:701b:465f:20b0:1b6:1a65:1e81 with SMTP id a92af1059eb24-1c9b7db1136mr3172427c88.22.1797974358662;
        Tue, 22 Dec 2026 13:19:18 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160189a4csm34622512c88.13.2026.12.22.13.19.17
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 13:19:17 -0800 (PST)
Message-ID: <20ebd96a-e82f-4643-a3fe-79bf3a64df1f@kernel.dk>
Date: Tue, 22 Dec 2026 14:19:17 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: io-uring <io-uring@vger.kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH] io_uring/net: pass on the wakeup when a polled accept fails
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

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

diff --git a/io_uring/net.c b/io_uring/net.c
index 5fcf42698b07..f9acced32e9d 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1765,6 +1765,22 @@ int io_accept_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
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
@@ -1801,6 +1817,7 @@ int io_accept(struct io_kiocb *req, unsigned int issue_flags)
 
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
index 9e29638ccd77..0d288bcf45c5 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -660,6 +660,9 @@ const struct io_cold_def io_cold_defs[] = {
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
Jens Axboe

