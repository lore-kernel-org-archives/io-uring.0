Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512374;
	b=okCIeLjMYrJzWyDzquHfXfiwyHUyKKme2mNX8njvykJBMgKqqVnMikvcFHBc1EfUb+Cw
	 33NVnglrju+Qggu5rIcOWVYoD/ri95jKsg+mst88BPK7XlUcDEunFSwSY/DTkxnm00sbG
	 q0C3Ona5VWZBYCGciWP+Z4T+q+J+94lXN5UxAe3N09zyMqr4wavVtzL787BNLxsjSWtPH
	 n2T3mubvRaqFhL8QsJ34oeJuBSFW9gQO9J2GQZMoHT9kwucqOALaEpw1OgqejWNdUJc4W
	 fBRRf11+b1hBOso+Rs2L3icCjMUfvzqlGR4+DIk043PQSNVvECav7Hj4vkCd5sqf55w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c6CmEcbYA7P99vZk0nIxpynlJ7t4ZZiQRWGx1kY/mxY=;
	b=TJS0Il8rgLohsnFriSAuPvYOsqxWxTstt1G8On3A34pVsbIX7EURy/pMQEah9NdYIjro
	 nzif1BzN/Gjw8jB8yfEt0LrcCy+qNtck1Hpo4o9C1kSLxsTwHLSeRLzlJyMoGV/EJaqZh
	 /zo+8ROutDRWrSFU2EuWI4dATHys5ymynRRKLA+acIyS782KXoP6k6MHSCnldYLzicNUW
	 9sqzJ9XOcYMRbaWMEripma45IkxKSjfTNsvChYL7WSUx2Wirp2iCEuDqPzlH4e5kwJxU+
	 qf1b/gLo0xU1q/mWfWzZrYJzXyHZ769KOOCeLS9PY/uMogmm3PkyRsvLMQbWI4UUkOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=b1xSqyL5;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE518606A330
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE518606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=b1xSqyL5
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862b3a39d0dso1054053a34.3
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512373; x=1797117173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c6CmEcbYA7P99vZk0nIxpynlJ7t4ZZiQRWGx1kY/mxY=;
        b=b1xSqyL5ULgI5zB0+p9jVHO5K5hTKg+dNmOx3d6Qd2i0BNuLpeB2q827jCmxFkv7Bb
         7+IktmZlcUt9aXxG26jszJzrKQ6aSadRkWtEWjB0bQz82duTRan/5zapciuyZyKMyRCQ
         k66lJYkpnhwb16HUy46wJdMq4MgbY69qxeS6Oz9e2ySCo/gtDmQdaCbJ8LaLZoKIAR57
         I4Wv2pb2h44XIknoR5sf6Xbmjyc95id64zu9L+jKzRKAH+uQUC3OgaDXn0EN/zJ9Q5ww
         2OSDcOZthGHheXuDNW+MXR10VNyj0FqYq17y3gHBvCOPifwxXR0RmpcZv8CeeS9+8qKQ
         dxBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512373; x=1797117173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c6CmEcbYA7P99vZk0nIxpynlJ7t4ZZiQRWGx1kY/mxY=;
        b=VraDVlG0c1G/EDWW708mZNJMM553JjlVtP/F4zW4aZPWkiiJAeg5+k7YbUtRQKjBpN
         8DDYf+eWpSx4zCbVkmJ0Ii8eRI+W483Q76/tG3imwftoE1Ee2x5unwlqSZOQeGjUEbsG
         nPeL2mBcwtL7bBQo3bP/MLpfqXb2rDd+gZTEDYxelNslOiCkhja2MMcIUGGWfkso1r3G
         U881ztzkKNta/E+Zeo7wAHxUQoiwO9d0SlXCV0k9wMiwVA71oiCUu3BQm3nVmDNGRfG3
         oYQR+3atW1Rer9+S2/hi2dWq/FeQdBex95jqUK/8TymjfPsOaot/SEtQSHjCqqPrwBVy
         cgnQ==
X-Gm-Message-State: APuU4Z8ftxUgcisGDMGKqnEENVwpbplFRHc3//gYmluFCz2UuZrLrQOI
	kgaJtUw2KOpZ/rHdDgOGQObC31aq6KVCMC7ysf0KaA3K3x6J55qB7GB25NpT/iuBY6hWmgfTCdd
	o1E5VLjo=
X-Gm-Gg: AZFdTZdJkiQ3AdaAa9AioK8Gx9uDftJSt8jylP/hk7EtpbN/klXHL7pHw0fUK6slAeg
	qD30t//zII72LvsJ21q+fEdqc3Laob322Djq2TGJnCHSXd7sv5iQuI75JAENJ1HV+oe1mE11ekd
	i09YmZ3Nn32lAYCi2XlaQw81me4N81v4sY++ogKXP7w23F0IJuyCdAREZD3bcIiWKzRtHHNgzXe
	GzPMOquCL6OlIm5L+ul0EiWvpxC8XQ46dT0izoZaSXPUg3Ex3Bf73BQXNlzfB9afOoIFrwwmrEF
	Sq9p6Vzqsev439TVXh3MZVwnWeDOG9FXP4p4ypB+KqL8SkaACaHu2+QtNsrQRotcKMwJxauvpr6
	RzixNbix95jkhCRpI1OXUkPBgqgyHgxPT42UYb+1cekut9c6nvnwAB76kRGBuPuhsLhWLNVmjsa
	qH7xn16x8Fzqe8FkOIZpvdnnIGFgqBxIySW43Ks20QeRmzfzmiWq5z7LuXvRZBXvzJv89niw/D8
	ajMuUNJbbAz4qLgWASUoDNgve3+osKb9oNUbQHbQAa0rTA1ZbAcRoHzEk/hzgpfxvlQWF2oJWNc
	j93WgxmUcYGjVzNY1xkZNycFyUowLRE/Ymnq/ZXZsRVfh0wn/YlgSOk8a+j5s1MjvdujJniVbWp
	sNniZ6U0kXNlMvu07AKgkDHqPF3hwt0wvAh20
X-Received: by 2002:a05:6830:2315:b0:862:bb04:b557 with SMTP id 46e09a7af769-863f898c10amr7061245a34.8.1796512372792;
        Sat, 05 Dec 2026 15:12:52 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f7dd42a8sm6279788a34.0.2026.12.05.15.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 10/13] io_uring/net: restore the cmsg buffer on recvmsg retry
Date: Sat,  5 Dec 2026 23:12:30 +0000
Message-ID: <20261205231233.4140988-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231233.4140988-1-axboe@kernel.dk>
References: <20261205231233.4140988-1-axboe@kernel.dk>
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

From: Chris Mason <mason@kernel.org>

Commit 437e79d6a2a7aba81d56c11198576a72574e6d52 upstream.

A single-shot IORING_OP_RECVMSG that is retried after -EAGAIN can report
the control messages of the failed attempt, and hide those that came
with the data. On an AF_UNIX stream socket with SO_PASSCRED, the caller
gets SCM_CREDENTIALS with pid, uid and gid 0, and never sees the
descriptors that an SCM_RIGHTS message installed.

io_recvmsg() passes the msghdr that was set up at prep to each attempt,
so a failed ->recvmsg() has to leave msg_control and msg_controllen as
they were. recvmsg(2) doesn't depend on that, since it copies the user's
msghdr for each call. unix_stream_read_generic() calls scm_recv_unix()
whatever its result is, with a zeroed scm_cookie if the queue was empty,
and put_cmsg() advances the control buffer. ____sys_recvmsg() then
counts the reported length from where its call started, but the caller
reads from the head of its buffer:

    msg_control = C, msg_controllen = 64

    first attempt, the queue is empty
      put_cmsg(SCM_CREDENTIALS {0, 0, 0}) at C
      msg_control = C + 32, msg_controllen = 32
      return -EAGAIN

    second attempt
      cmsg_ptr = C + 32
      put_cmsg(SCM_CREDENTIALS of the sender) at C + 32
      msg_control = C + 64, msg_controllen = 0
      put_user(msg_control - cmsg_ptr = 32, &umsg->msg_controllen)

The fix used here is to save the control buffer before each attempt, and
to restore it if the attempt fails with -EAGAIN and will be retried.

The tradeoff: with MSG_WAITALL, a retry whose control buffer the failed
attempts had used up went on after a short receive until the data buffer
was full. It now completes short, as every recvmsg with a control buffer
does since commit 78d0d2063bab ("io_uring/net: disable partial retries
for recvmsg with cmsg").

Fixes: e54937963fa2 ("net: remove cmsg restriction from io_uring based send/recvmsg calls")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 retries through io_setup_async_msg(), which copies the
msghdr on the first -EAGAIN. Restore the control buffer before that
call]
---
 io_uring/net.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 3705b50673eb..4f4a386d6a33 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -828,6 +828,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 	int ret, min_ret = 0;
 	bool force_nonblock = issue_flags & IO_URING_F_NONBLOCK;
 	bool mshot_finished = true;
+	void __user *control;
+	size_t controllen;
 
 	sock = sock_from_file(req->file);
 	if (unlikely(!sock))
@@ -876,6 +878,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 
 	kmsg->msg.msg_get_inq = 1;
 	kmsg->msg.msg_inq = -1;
+	control = kmsg->msg.msg_control_user;
+	controllen = kmsg->msg.msg_controllen;
 	if (req->flags & REQ_F_APOLL_MULTISHOT) {
 		ret = io_recvmsg_multishot(sock, sr, kmsg, flags,
 					   &mshot_finished);
@@ -890,6 +894,12 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && force_nonblock) {
+			/*
+			 * Don't depend on the control buffer being untouched, a
+			 * protocol may post a cmsg before it finds no data.
+			 */
+			kmsg->msg.msg_control_user = control;
+			kmsg->msg.msg_controllen = controllen;
 			ret = io_setup_async_msg(req, kmsg, issue_flags);
 			if (ret == -EAGAIN && (issue_flags & IO_URING_F_MULTISHOT)) {
 				io_kbuf_recycle(req, issue_flags);
-- 
2.55.0

