Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833777;
	b=e6CjOVI6Sm9XiA0cS4vm0X4Lx/FOC16Gj7zaN3zhGVBAmoIWszhHCdnXSy1jf7JsklpR
	 PYjP0fJsMlSy9usHfhdI+1K6ts/y1ET3xZWgShGIgPglqXj5xPzbbyI8U+ePMExPe+Lbq
	 y8UvCveXINHLkb6L+R/TJdkoKmsYRntPKeAn9TaSMMXmSlZMkWV0i77W8US/lHEXP4wdr
	 TZjkhCgIj0kAz3YewCS9tTvkeUa8VnDLpjlxMcDgTJm2g7AMaI7Eu9XYtqwzDXmruLf3Y
	 W+d7WE8hmg/Ccvo+n1ekdZvYQpFauOygs2hKOpRB0IRIi8YVxgdUNlnINvA3JIX2dUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833777;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oly5xF0waGlDyJFY+RBLvHRN6UJOFViCMJGEoxdAlzs=;
	b=GQ3Iyjn+ABgXrFuhuVqmxRT+nNvpPyaThhmYMi3TmtHiyHxT09+STRwAZZ4Jbl9suIdI
	 RIo9vBNxt3mTdQt1qF1Prb7kjvOOTLtqoNTRHQ47CQx7v1UNbn9drGgXMhqJ1QcC5sGyo
	 eFcVQalQBbx90HvOO6J1qPSjXqgsoiDMH0O5Bx7rsaXVItfc7z5ApgkfMKLnHDD011Hri
	 DaFo4UxtYa9Dx4uyaf+D1fVxojbQ9lAzGBDC4gqOurtFwfUSqWrKXm260Dg6m92QiZmnV
	 3GZZsj2XywUK3NC2sgHZby3S290O15zj1joWqhaiurGUlmEbNbDd57svFG2JQfL5J0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="gF/c20ff";
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4ECC606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4ECC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gF/c20ff
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-513bdb69fa2so6030355fac.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833776; x=1799438576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oly5xF0waGlDyJFY+RBLvHRN6UJOFViCMJGEoxdAlzs=;
        b=gF/c20ffVTsoWl0aXsjKJWJYK9LHGjgUqWAaGVK2+UJb5cTlQ7C9vtQhZSHdlnTPSS
         LRzJOUVe44+LN8cAQkcgnc5/aMolofJ1qBq0GRVPOBYBzPIu0Y0s072YdTyfmqYk3RBF
         yXhYXDuj7iULXYaIpdFJJ+yCKDQvJenSpTJmI24acdpH5JPQGjquKtSlwsHga+L6NS1s
         a72wsfuApVlhxeataM3BTEmzEKvPnobxCrc9g2UpYUV4paSuNS/BKm/aBRSQCoDLD92m
         leOcK7PMUyVruMAMPkxBh8WSu45xY54ARqc08MyzD5O1yPsmyIsgGxGtX1yUmxhQGN+S
         nd3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833776; x=1799438576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oly5xF0waGlDyJFY+RBLvHRN6UJOFViCMJGEoxdAlzs=;
        b=T4R15ZkOQW3rkFQLWeihYoaJNM6P5/aSibRZLJeTFK6X/xARKPcnweuFYF4Dc43YgA
         dMDJhdu/2aazHHSnRXqLmgisWvmprVmlY/OE2RiM8RFbjtUZXEwp8IoU1IiypDvMYbGz
         7sAZw2a1x4eo10JdDR1ubknrAt00jnp82blPU7DZ+W2qHm42G88PZv1Z/2IOwyc4EXpq
         DTYgjIjw7FkIXTtPiYHKhuLo+5a/JuJcnPyTNsuZBfBY1VsU5VkBNcErQKPXrBZBgjui
         beWMv2u7nbqQ9GgEdJFYtROqQ6PqmG3QITI3+n+dlZyV1TSbLllzmNmciz4K/OR/dZEE
         +F4g==
X-Gm-Message-State: AB4q+uHjqJ5p4YR0bhjPcMlN+OYLFO3sKj6vI6Lep2k6b04M6YApD2KH
	HBq119M0nY+TX6EXfD/NVmdxJWXAXm7T/ux8ooUo36jADPj8H6w8HJJbs0ngRsXD70udILwqr79
	qp7qze2E=
X-Gm-Gg: AZFdTZfMiGyo4QJ77FhyMHF3M6zKX/8opUXjwFYrvKpHWyAhSgMvY07DLD+Mup+P/Vm
	jR9rawr3tVPAqscKs+t4hPa6RsRHxncfjCIW8ghnvKlkV3I8ZMU49lY2m7mj9Yc37mkyxRzIyZ4
	nrljo9hLCSqfQjciUrpfQhBQJg+U5TiVbRbIahqTW2ZICiLuyrEPoHnzpET4CNP3lP0GluOfSbe
	hC7nDxRNsGA3RZB6XUJ2pmHV9hxCfUHvhnBDPAAh6AS7XvQdFZjVPSpDlUb0gA8JXnePFBnA1qW
	iTqPUQTuCqus6tqvx2J7/K+ZxpAuVPOFt8JSsrxlw9OsDZB7guPJnKlLEKQ+FblJETg4Vk1D+DG
	1xHzGHPyL18zabzvvTmI2lQ2XFGcRdNi87ef9vs0+6PnqFYVUcgyysioRjYMjft+Sty6iYjPmmp
	a33x1Af9LhZ7Htky02i/EhVGeX615gUWjou0A+w8BiDFsoFVJmZl9YW4ephpJPUk5kHoPUU4QLV
	OYUyH/xkS6iOuJu9Tu3y5cXSF2+uTdomXbKIpP2uyoFhahvrsUaoMWchRjL523IV35ZhcibUA4j
	jxQoxjWc5cfiFTYfR+7BBUDvmaY+GTdhmrc0HxRWPteEpT2d4++ZbAFjMM6mM4VPtZE3aPJxNos
	Df8f9DVJxNVC0tQBo2jEsn5cniq6WQZQW7k62sZVz/Jzi8gGSVBQBx2YhRQ4=
X-Received: by 2002:a05:6870:e0c8:b0:531:cd90:6654 with SMTP id 586e51a60fabf-531cd9069b4mr4267137fac.2.1798833775656;
        Fri, 01 Jan 2027 12:02:55 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 9/9] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
Date: Fri,  1 Jan 2027 20:02:35 +0000
Message-ID: <20270101200235.2868480-10-axboe@kernel.dk>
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

From: David Zhuang <i@dz.ax>

Commit eae26529a6c2d16296a5d0f4c0a6214a57c3ce7a upstream.

With MSG_TRUNC, TCP, MPTCP and SMC discard the data instead of copying it
and don't advance the iterator. If such a receive also has MSG_WAITALL set
and comes up short, the retry uses the iterator as it is and asks for the
full length again, not just for the missing bytes. It discards data beyond
the requested length, and if there isn't enough of that, the request
doesn't complete.

With 4 bytes queued, 6 more sent 50 ms later and a length of 8:

  recv(2)               returns 8, 2 bytes left in the socket
  IORING_OP_RECV        doesn't complete, 0 bytes left in the socket

Advance the iterator before the retry if the protocol didn't. This doesn't
change receives that copy the data, as the iterator is then already where
it should be. AF_UNIX and AF_VSOCK stream sockets do that even with
MSG_TRUNC.

IORING_OP_RECVMSG has had this problem since the retry was added.
IORING_OP_RECV got it when it began to keep the iterator across retries.
Before that, each retry set it up again with the remaining length.

No application is known to be affected.

The problem was found with the help of AI coding assistants (Claude Code
among them), which also wrote the reproducer, this patch and the
changelog, and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Fixes: 4a3223f7bfda ("io_uring/net: switch io_recv() to using io_async_msghdr")
Cc: stable@vger.kernel.org
Signed-off-by: David Zhuang <i@dz.ax>
Link: https://patch.msgid.link/20261229-iouring-waitall-v2-2-5f6509f55e4f@dz.ax
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: only io_recvmsg() needs it on 6.1. io_recv() has no
io_async_msghdr, it sets up the iter with the remaining length on every
retry]
---
 io_uring/net.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 4125d7c87971..8d12f37ab39a 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -127,6 +127,19 @@ static bool io_net_recv_retry(struct socket *sock, int flags)
 	return sock->type == SOCK_STREAM;
 }
 
+/*
+ * With MSG_TRUNC, protocols like TCP discard the data rather than copy it, and
+ * leave the iter where it was. Advance it for them, so that a retry asks only
+ * for the bytes that are still missing.
+ */
+static void io_net_recv_advance(struct io_async_msghdr *kmsg, size_t missing)
+{
+	size_t count = iov_iter_count(&kmsg->msg.msg_iter);
+
+	if (count > missing)
+		iov_iter_advance(&kmsg->msg.msg_iter, count - missing);
+}
+
 static void io_netmsg_recycle(struct io_kiocb *req, unsigned int issue_flags)
 {
 	struct io_async_msghdr *hdr = req->async_data;
@@ -886,6 +899,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			req->flags |= REQ_F_PARTIAL_IO;
 			return io_setup_async_msg(req, kmsg, issue_flags);
 		}
-- 
2.55.0

