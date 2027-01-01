Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833847;
	b=KIPZmHJwDUKPurVN3ToAI2bMLRPY9XNcNOxm4SmDM19kRWKYUcqTkBv5+iolxezVHt4b
	 OnNpUjr9LDg/U5S9gWbxaUuI1tCsTm/g7FiuK3yCj57skGirWoqQWP+9zrOSzBhSM62eJ
	 EsmQBbrlQDrYN81YO9v0D8NAaYSrlJk6e3mIlc6Dd3antVk9CLaWyhhNEEmdcI1Ym/5E+
	 sHkqXvASpNLwOvFjVgj91Sl/VvnKHUr7483J6PDfTpS9MUiHdgawmx4+cuPqOqJfreb9v
	 EXbzmJL5SsrW2E/G03nSYtMa8dU5Yo5SIXg8KXimJO0ibBdyQTTLsLtgsJW557J2pjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Di/qfsSJ7Mw7nOMA5K9mIZ2Fhq49aeAU+7w+zWC7ePQ=;
	b=mfQ9eQ9maXC2vT0KxIJ3A8eeEyU30R+Am9YPXRx/tyEXox63/Px8SxEUhU5nsNRk3sfW
	 GQd+SGcyN+PeRQHInCVu0UBmJLWqdMpjUNg5KlLwLum1JCpfCcUSDjnBM/Yr9+x7w7kYn
	 CQsum0tB+0dyCuQGBNjoz0m9pJPCQjXeDoOt2kFaVYasCOnKi56pox2/twe6/tBQyGDhW
	 xjj+IHH+4l6/km5ZAxNLpulkrYEB7RDtC3Spm5/JAyBU7oxVbitnDxvs6cUvomZ/1bbAR
	 5chy3cSkHmBvbmrZL4SEXBQIpz1DiCFMtML+Gx0i1gfAlim9KFqw+cRngxRYN3E08pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IS9f6m3t;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 031BA606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 031BA606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IS9f6m3t
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-523d251aaa0so2953880fac.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833846; x=1799438646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Di/qfsSJ7Mw7nOMA5K9mIZ2Fhq49aeAU+7w+zWC7ePQ=;
        b=IS9f6m3tMwq/wg22jeBg2jFIxUFfTshHcBg0hHxb4mz8yrSTt48nCEHpV/cu3sVhHs
         rtWEDaqxibUMNkEX16nui5WxfBl7h5YHseNyMg3pgsOG4WChcfMFOdevJvKhIfWuugql
         wp+YNtn8JldzgWT+6nfEyT4zcY7QkHjeZt48Qp0eat96a6uILFmf4h88okulLEz19wts
         iXte+vyo0I4xzEfe1XstGCh+ec4V9EE+NV2kTIR02e0wqkcx800f/7Gy1caGIhf4MRT4
         WXQ4KReaE9gUEMMT4gTEJsz7ovMzna0w8S0m3xje38QZOoNbpnKOIcCTdxNScMCBj9FL
         my+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833846; x=1799438646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Di/qfsSJ7Mw7nOMA5K9mIZ2Fhq49aeAU+7w+zWC7ePQ=;
        b=1FK6lrkYTD4Vev0NB/N2lAEAxbrtBS/eYjvZnrX/gLwuqdUU3thtDF52RktTjO+m9D
         +WfOfkpOlqDlI1JTVMXW0rmsdk6vEYuyxPIFA5Jhq13wLSNG+ZjbyD/ijts2GfRbP9cj
         7MXNJV+vEMYjBMRvbqmSv1sCnU5+5Q3qAxpnVeg7emtD8ydKE1AFS5+MA7vAUMJDfB+m
         q8jzmjhlPppe52rszROHJSVx9k7+sHmv9VzUavPjiI2Idpc4zLAudn2a8cbn+1dd9z92
         ShDdt6XnfaG6UXFyZ5edInHfej6ELCMw3E80RyfItRJFKXUv+03/55+TVUd9zYvnXhfv
         HmcQ==
X-Gm-Message-State: AB4q+uHhx4dQz2BRoPyWvywgMMQCi5Qi9TnrPx6aDFMBexVEuzclBx9l
	OS21jMOMkgw2XR9Vic0+ycBa6M/COL5Qnq+Y86PT4e52IFYWPrhsDk71AkWlt9Wb4k4=
X-Gm-Gg: AZFdTZejLg7nWoivacRZipNcpADmL0BFfPXOkfywSqqjzBEeSEZawYgjxLLLoLN+zif
	yw4J6rscMO6DuIRM6R2mzS35tLOK5bnoa6unW3Oltv68fZh/Ava/6CL6mNfq48vJWYK3YrKG32y
	6EEbgXdPwgdOKdWxIFZIK1wDYeBVBOlEZ7z3vvXUM3Ov/RO8nsLWp49aNy6AkwoEyCfuk/VHzZF
	3T7/oNsGQp5thEVfW1dDSlZTk1wmPt8i8IitvX/H/cBgYdGCmQpmMnPUF3zjlB01+2Z3GEXQV7l
	d1v5DEd+pBtHnXWWr48hoHjqN13RAqi9QFis4bvF+Ee+U+gUDwwgpQhK4JyjH/Iz6bkvw0Zu1rP
	FA8GXhl5Wnjn1zmwHlLskMt9CBS9r7Tao3sWY0ahTUUPkzYt6Yg9m6FL0qiuDThQmSxRbfD4tni
	hvb3Kq274eEHLM9FeCKYCfCsblzOIP8xn70rk97l3WtdCF03c3iFNDSXMPsaTihMJkILtGtlLDC
	/cMIRbLcM/9KssSm67fkP+Cpf6/J4/ostrAOfsk/FbpPGItsnZfETjONvDVk459t1QeBtH0Gpbc
	ceUfmImLTbt3Pm39U4/QoL9dmz43EIJVNjY82HYMEdt5x3u4n3vKgPLoy09tjsLWDEqsNCi+Fl0
	OyhOUq4Docqcg5T3SO7qvKQLmCYtxXLm3a4oOzpln5kh7uhb9HX3iwvFULbUvOP0Pctxjv9+L7x
	KIspc=
X-Received: by 2002:a05:6870:3234:b0:48f:e0f6:c45e with SMTP id 586e51a60fabf-51a78db8106mr25220712fac.44.1798833845951;
        Fri, 01 Jan 2027 12:04:05 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.04.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:05 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 12/13] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
Date: Fri,  1 Jan 2027 20:03:39 +0000
Message-ID: <20270101200340.2877106-13-axboe@kernel.dk>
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
index 01daac5ba1ed..72d0914708a0 100644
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

