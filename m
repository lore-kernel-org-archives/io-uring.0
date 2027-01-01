Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833818;
	b=I7Y30KUGFJTTY+l5righ0fhVfH+Zndof/CZWMoeJJC8BEslnp1PqULmRzs8SO5OpQMMF
	 +p3OYbKON0o4i3kwF3qY269LnrHqp0kPo89g+4RP3or7wE2EUvgeRJHVvy1u79H733tiG
	 DiJN9ysFoR8ePWEXIbLsEcfyDf+W3U+Pj33w1RshzZjFZlJ1vJIK1K1gS+pZpibkKeOUM
	 hZsTZ5L4i+XtrdRBC4Vq7qt7aHqOT85lZ4+KQEe3NkveUqtCycKGuJf40h1m2P1RTBXpk
	 2m/JV1VmxSGHXo/lA0YXHZ2wsiYfcTUz6iicRSrmMKc0gfnL741513B/z5W96nR2U+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dfov1hymVcHhz1jEI+3nnlGyT2XUJs+8gSNbV/6Ulag=;
	b=ayzgclJE3cHi5GRXe3M50dcasipYWV1ZHXJV/yJwkwOw5Y1MLVC25gHX/wnP0LMJONMl
	 KVyffGp/2a4J301tN0SoyBjT1bsWUe1KGKGqUpbfLT5BI5Wgh1t8AY4imN+LocI1lARk7
	 NztChavvKakFMcS2miomjpt547fqRIzhwRMcJtxbKQsnE33Z300lmnM6HPoN3hixukpMf
	 ycVbOx4NoMiRR1XsTlBx1xeqe+DjM7PQdDUFc6eVXdyWWjV+pUwNggVXSARqwU95YZAoi
	 uNiaCdYGvRmbUxtR5eKaCifBNfu3yBiMURvbrT6LBmhH80rGy+NX76L9O1VPOzGe9+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tiaTJY+k;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBFF3606A685
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBFF3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tiaTJY+k
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6df5e315bd1so10760321eaf.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833817; x=1799438617; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dfov1hymVcHhz1jEI+3nnlGyT2XUJs+8gSNbV/6Ulag=;
        b=tiaTJY+kGmI2/1PfbNnFtXm+Eh+HpT5XaQ6s9df0Igjnf8oQN0pL87vwfXZG2Fx3NF
         fxpBYAxFntNfYvuw4I+i7tGrarbkkq0Dkdf2+dIVyWSUA+vTmROqh5jAgyw7pagBBx9O
         jryVDl7l2Yr5tN4iqNfqnRvCr5hhSDT+evIWIF8Ns37y9tVkckYNe+JRY2v0BoGgSTX/
         bkguhleRlYQOM9ubdwor4WWci5RSLRHkibOgySNygNOP4PV/Jw4IY+vUo+QEyUfmKsWd
         hJdm99M070wUgMLf8s51vMGMXCfCptGyam/R+toQ4DGK2P2D3uq5M9YLuU4D0wMpJNaf
         88/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833817; x=1799438617;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Dfov1hymVcHhz1jEI+3nnlGyT2XUJs+8gSNbV/6Ulag=;
        b=0FlDWa3ravG/4KOU2yN5UdRPrm+GW7Yh4x0DYHCapxb7RPr2sNFc8vPSPYa0XJkAfh
         pcUlD2ER545GyrtNNFYLNekYz0/rQXM4Hdw9o1AYoT7MR95J4i/j9QtAH0bMWIjSjbYt
         No6inkc9np9AfdEhHv4zCo/m+EWrm8OcBep+dfUh/qyxoH4qw6qzXPeweJAQ27G9aEYZ
         2wzPmT6KlR7SxVgVnixYy9Vbsut5xhpY+u+XFOBO1N1ixnxZgyvOVztev9bbE9AQ5Qpb
         4LO4wdUkOzcYwFelX5rCvjgvSWdhhGao/2VVyNhtXm6+ZidAEcLEo88l+N2/ON3uNLmw
         7rSw==
X-Gm-Message-State: AB4q+uHFem/23ZgNZKuA3K+I9IqNAjbvY7pqVvcdf5kClJstlsmg5GWs
	5NBzVHCnMLUBw87fIr71J3Wo4eLb+ovARuC2rAr2vq3Jvj8JkhDTlpbUCyv7UEGQ8g4=
X-Gm-Gg: AZFdTZfYFxCFiCDHASFRJDlEtd5a5aR7EG4bFNbDMfGdzbK1T5rA9CycTwrcsTS7dH3
	OWg2ZYTB6I2lrIZ7vYthchkbyfUaZNgV7GuUt7J/OoqWQSL/OrNpfgEw4qXRRqIiUmPTmham99n
	hCRKfFqTII8FATa26fhMCLBqG25zwGzGvqWBiYalzuKvpNTBrJJ0awkxXd5V3IXvMob+kr+/+O7
	tXDxXDZaFN/FOnt8w9htpyz/P6w3ZK0A/T4xYJDEIlgAf1I4mfga9wQhKpk8ud7hEa3CiEcy41T
	bpVGmVitGQPtLSAVqjil22K8Hc53oPfp1tqXB59f39h8t6rGCGHHIYzbAA1jixGmT9yhxaZ8UNa
	v8f3iDF+L3fdWHEOAR2HKrNC0Mb08mNVRd7ga2nd80c6qTBz1g/79CJ2yOBGrbdLnOQKhEghKJ7
	lEx9HkPoyg2VyhaZNUi8/3L0uX5NPQzZ6Ybf/D8D2td3wUhGYXpCkpUHd2kgnsXnsL32loXPQ2n
	Np0HBGHPHVxyDjl+kRr4oqvto7gSDxjkHycCOGApuP4hfXh1JJhbqeQRnTIFHrI3sPic0PNph3l
	8o2Dl/a+yKst3n2ikhF5XbwiAq32eKZygIV+igScBajp0KM3SbJnvgBIpSZnWXTyfAHnSebKONZ
	xXmqUYI5oLZgZhrFWkb1OJXt3bkaY4fT0/dk72eJ5Y3wDaUFKFQur7f56eXCy4iKcXFzizZbHMV
	7wGrQd
X-Received: by 2002:a05:6808:1c0e:b0:594:fb09:8eaa with SMTP id 5614622812f47-594fb0997d4mr12868290b6e.20.1798833816820;
        Fri, 01 Jan 2027 12:03:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:36 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 09/10] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
Date: Fri,  1 Jan 2027 20:03:17 +0000
Message-ID: <20270101200318.2874063-10-axboe@kernel.dk>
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
index 4a6fbb085522..5df8d6d3b8fc 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -136,13 +136,21 @@ static bool io_net_retry(struct socket *sock, int flags)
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

