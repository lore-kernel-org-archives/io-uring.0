Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833924;
	b=dNUEwmkFKDwRAQdVnrjfIZoXUx6FqqzZi0B/tqiNAx2R/1b4rt3JxVaA+22dKAajjsby
	 5r3etM7ot0tIR0jQcIZcGNdY6tYoQh5LXRcGuFIZtt/T7D4EG5Ea3tym6tocdUqwU1UYs
	 KsdT4K6U3TPgKjbuIXAR/6Wgcs1d7eSK+2XRWI+jXKKpZb7u2TnqP5ZXiwmD1u8h/cW35
	 njCcp2uZskgED321s/4Ft3w0f551shSSn0JFc47UJq4oUkjeGWOAflpVoNaeY/GuLtGPA
	 p65SSQPJTY73hrfe4RJbiMyurRJymkw9t3nEXIYVJi+WJ5pRE6NUVIA8n6Cf3EGC4IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ynDwPG9oiZSnvL7RuXLNzbeX2glg4CuA2MB7qrZ1KB4=;
	b=k1kGKnhOS1/EqeYZ/V5SLQArC1ph0YNlWUdbHkFYtj9w6ZltiQoXkFAcSy1UD/GvryIe
	 ooYFgYxUfH9e4TihiplxU/BNt6jwYghwyLzmsXPbWSy4kmqYH3xjdGTle6AF6Z/uRTwot
	 QsTsZxEAKhlXfnMOEQuV/gJX/bzPF68RiHn4KoR6mfH6ztZbzeap9ygpNDl7Vjb/sxuKh
	 RXicdj+zFr4PF07ByuCSoI2X1r+F7QBTfYNveTJKdkQ5e9a70Y/rZI9ayrYE3UJcBUVJa
	 p097KMzbiAFD/Y6ndrsez6hHL1D5CSc1cTg+Q32h2T2+Vtu9fF5mFxphIESWTXS0NCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xiDz3YZG;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE0D606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE0D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=xiDz3YZG
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-580417d2c44so5169637b6e.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833923; x=1799438723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ynDwPG9oiZSnvL7RuXLNzbeX2glg4CuA2MB7qrZ1KB4=;
        b=xiDz3YZGFniWU50bO03I8LL/qWY2m0SCXGFNI64H41J9IkuCXc2FY8+Y3/eIJ1Wwyh
         juTQnlnd6U9tVp7i7LRW4S0lGVB71DqozB2fLrEVZETzhqP3YQoY65xb+GK73ym9NXG2
         0qjam7Ixi4POrbY6o6kJNe57arWKkJ/VX/ghSTAzHO5P+OyM9H9oreL/00/QFARRVw98
         UBJxG+2bYNGtmMs+iG5V+4xFdLJy5Fwe/0hsDjkgdwUI8H85qDRZ6epXq9aM+vD0rG6U
         sqXoWT8ghn7INB4tnmBhAS8cG0kHbt0gtmMuQPkia2s8j2mJaC669DhvKOCj4oSjMCJA
         uV8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833923; x=1799438723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ynDwPG9oiZSnvL7RuXLNzbeX2glg4CuA2MB7qrZ1KB4=;
        b=Fg07lUX4ypaNMk5rxM67hQ5UEseUrjTEnH03HuhQ6rKXxgQEjE44o+xleEWM/6kvfm
         ecl81H9A8unrGbR39TG2jkdlji1wZIGs56yTpf/sAU9heQ51HXtez0BKKGbI64BIHBZf
         Ts2ZeTjH/nt0cPsxQ4bdnbtydVjgrM4gwfHzZiUHtX9izSM8Nfj7Csleix1aRuXlptlG
         b5qC6sco1FKvw/4LsrH584Q4vm/YPclBXViHf/u1cfLt54wRZrZaYo58ZScuedomSIcR
         +ok8XM7PgrqwXvOqd1d8gHc9FeNC4nrj0ACzm+tf7Qx4ZTYKME/kVn3Q9cKnWT3MgoB7
         mq9Q==
X-Gm-Message-State: AB4q+uGrZpuI7V7qgB6HsaA72QgQnQExR4GXlvufa6vdAQsZsCY/rF4a
	5flcgU6rxPZm/xxVUosMvvgfv0tJwilnZOpQpAmxDHuR81ApEacYLZY1wyp9iD9gJonlSnqlKca
	W+uKoE4k=
X-Gm-Gg: AZFdTZedeXXawjW4TeZNuTyatD2BOtUQKQNaiUyvtMi36GQzTeJ3FXRdEVuYEEPPytQ
	ydOTORn9oQZfWXo7e3olfLo/fAEQlkG1yaJ0lYWPOragubq1I0ZHQzcH4V6s8hkBbG07moLj7NA
	Kb2wPeF+xq+MhhIIeXG+BZSlL1gCudgx0K8xk0ZVZqCktsbLM27w+Ani9fq4hFv7a8XBpIafMWM
	5aEDNeEAYq6CLlJ0lb8+uUi+6YBGy7wRE1xIuMU3FhBdZZTAtWX3kBnGKfqOZY/ZGwjVocI70pw
	u6b9VQ8C/3sRPxpBD4K9XUToUvIJmyEYQP4OmswQ2BCNklzvMq1XVBAIjY24cIpFGgM8U8o2mhN
	FwB1dzW6L85gPJAgU3yrXWHy27wPM5bLf1rBGhni5KYFPLva1piNs6qs3Jtku4XbN2P3yvCDa5R
	RGulIHIX/RozzRnb7Ns6/di0qZVALflLcIkBQOuFrJP8dMPlOvaP8uycojKbylGUiwGiUngpZZy
	tBk87HmVhB+K0+HMQ+jIwWF/oYpYvmwkTOdXJFlHRlRR4IRpdOmSqUsnqrRINj1aCYncjmvTS77
	zveGosQNhgahzwVaJ8+Zh2P7PFe/4tLNe+DfDEuIVLb9hT5U9KkWBspHE7G2Ii7tNvy+GlcBwWb
	62koOCCb/LaHx2iW5edVcLP6YpeEUJJYOCbOm2QEm/6uS045qY3pqBsNs0g==
X-Received: by 2002:a05:6808:3a16:b0:587:604f:7964 with SMTP id 5614622812f47-589a2d3c9a9mr30723003b6e.25.1798833922657;
        Fri, 01 Jan 2027 12:05:22 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 20/21] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
Date: Fri,  1 Jan 2027 20:04:45 +0000
Message-ID: <20270101200446.2885154-21-axboe@kernel.dk>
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

From: David Zhuang <i@dz.ax>

Commit 4c25bd97ff9cfd044e7dfa67f0faa5c667ce84cf upstream.

If a MSG_WAITALL receive on a stream socket comes up short, io_recv() and
io_recvmsg() retry it to get the rest. With MSG_PEEK the data is still
queued, so the retry copies the same bytes again, right after the first
copy. The request then completes with data that was never sent.

With "AAAA" queued, "BBBB" sent 50 ms later and an 8 byte buffer:

  recv(2), TCP          8  AAAABBBB
  recv(2), AF_UNIX      4  AAAA
  IORING_OP_RECV        8  AAAAAAAA  (both)

If MSG_TRUNC is set as well, TCP copies nothing and doesn't advance the
iterator, so the retries keep adding up. An 8 byte receive returned 520.

Don't retry if MSG_PEEK is set. The request now returns what was queued.
recv(2) does the same on AF_UNIX, but on TCP it waits for the full length.
A short peek that would have been retried now fails an IOSQE_IO_LINK
chain. IORING_OP_RECVMSG with control space already skips the retry, and
can complete short with its link intact. That doesn't change.

This includes sockets with SO_PEEK_OFF set, where each peek continues
where the last one ended. TCP and AF_UNIX return the right data there
even with the retry. But the peeked data keeps the socket readable, so an
inline receive could use up all its poll retries in a loop before it
blocked in io-wq. With IOSQE_ASYNC it could collect the full length
without that loop. Both can now return short, with the offset after the
bytes that were peeked. Also, an offset that is set need not be used:
MSG_OOB on TCP, kTLS and sockets on a BPF sockmap ingress path ignore it,
and there the retry repeats the data.

AF_ALG keeps the retry. It ignores MSG_PEEK and doesn't leave the data it
returned queued. A cipher whose input arrives in parts needs the retry to
return the full length.

The problem was found with the help of AI coding assistants (Claude Code
among them), which also wrote the reproducer, this patch and the
changelog, and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Cc: stable@vger.kernel.org
Signed-off-by: David Zhuang <i@dz.ax>
Link: https://patch.msgid.link/20261229-iouring-waitall-v2-1-5f6509f55e4f@dz.ax
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index a29854755130..dcffd03444b9 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -162,13 +162,21 @@ static bool io_net_retry(struct socket *sock, int flags)
 /*
  * A short SOCK_SEQPACKET receive is a whole record. Retrying it would append
  * the next record. AF_ALG is SOCK_SEQPACKET without records and relies on
- * the retry, so leave it as it was.
+ * the retry, so leave it as it was. This includes MSG_PEEK, which AF_ALG
+ * ignores.
+ *
+ * Elsewhere a peek leaves the data queued, and a retry could return the same
+ * data again.
  */
 static bool io_net_recv_retry(struct socket *sock, int flags)
 {
 	if (!(flags & MSG_WAITALL))
 		return false;
-	return sock->type == SOCK_STREAM || sock->sk->sk_family == AF_ALG;
+	if (sock->sk->sk_family == AF_ALG)
+		return true;
+	if (flags & MSG_PEEK)
+		return false;
+	return sock->type == SOCK_STREAM;
 }
 
 static void io_netmsg_iovec_free(struct io_async_msghdr *kmsg)
-- 
2.55.0

