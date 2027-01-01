Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833925;
	b=HbPi7rnFp5LHd1gRfNkiMGQLNoGV/iNCoN0k99N/UkrMmbLem5jryKUikI/n2gEWIU1H
	 7yT/ute9H25Pq82D2sGI4AmKd49xTuB7wDe2/Wgoy8HYaCspfU9VAuHHiMNtAbpAc0atQ
	 BJ9VGDoFNyuZq37KkXvGkVMzd1yk7C3yspusvyQhQAFwRMs8K1xlFqw584q3+eYW4jpaA
	 Up3sVszZgelamBV02AS2KgbbNaSwFahxkfoaoUHl4/QMa0ONfI+K0nlmIS/n7SL0AzmuA
	 4PaSj1d6u8RdwKsyJ8UFvNvFj8ArF9x62nVKD9dCUNTK5AN9RoRQ/htJdCy7L85QuWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tB7A8+tVZyrYvipagFavWr/lWy0T/JcY8y2rEYGnB9o=;
	b=XbqNZjUz3glA/PTdL1Ns2dWZ62JLAIcG0qk0u/EpcP9HSb2lHt51r+bTTepGgl6L+h6G
	 Z/LQ0THNaiZpif2GhqUYd6g7wHzY4RzJUxx2cuXUx09y4AtCOtDrD4ckC2yeeLkYl2GfA
	 ooBY/gqmiKFVPucU6RZf8kpSv6WtMhnD3sr3EC6N8z1Sffv7PJBiFcX9/ny6wCdkRAqIP
	 5W/yoLppUtOauHO/cy7MCafO7b9O4p/PHGRGGGpnAvmrd3pZZACAxJO+xL70VvjfjQ4gE
	 agPVXSgMh8d5270jQkms9lp4mOpZ5FkWjFyz1HhKwECnBZ0PyvfBFmVv4rujNG2rpGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GRBMx4+o;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32328606A684
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32328606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=GRBMx4+o
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-51f2e9e6987so5271774b6e.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:05:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833924; x=1799438724; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tB7A8+tVZyrYvipagFavWr/lWy0T/JcY8y2rEYGnB9o=;
        b=GRBMx4+oM7+39IYG/3/NT+gG2FyjY5Fhtc1C3EV6YM8v1bN+mSLyCQI5LBjEOu/BM4
         L/45BrBLyROpB3uobHXhnxUQKUT6fPceLebgIbswDPsgPc9Nh8eXKm4dB/VZ/j2axhet
         GWZRtZFQiFV2vCDYrA6A5u/hpdCXqokjXJdAaCQvbIPOvC8/H2sMoWvLdVT6BbUew6jj
         gfgmcqKRaHJI38pHCjdZiXLAsoinTPkVcrKMAXy3In5Ks4NuyDuKHZjGV+yaVwmlXjHM
         INfkTFmyx4u9ySpZ7vQrXFRcvsUzRIcFO7o8C/mIxmJifnEZ4Zmv4KLSZO+CaMfPEYaf
         5Lrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833924; x=1799438724;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tB7A8+tVZyrYvipagFavWr/lWy0T/JcY8y2rEYGnB9o=;
        b=2UqWiFx4mYjYdSuajfa9reWecXaA569ST9mRb7kKKh5nqVqv6qlQJSyGLSJTFpgXiG
         sORx6pm60yw/D+6BLYV2UTfC/g0CbLCz213jAMZOHNxZqFHcIMrxvpmXpVXABNhBDOkU
         9kx68D0Rhr6JtH0nD90ifkLaJgRNjH0ZdG4nsH6X0X30mQ85KzEbI53HwBueTEmT1z6h
         sejOQhFe2QwHiO4ZbOyUHkWLgUlVarP5ISFRdAHQa6j+bP44Cm+SFbK+ex71rCQtC7ft
         PdOFVUt9wSbqRqxqKKWn2MjDNwzEgdMe0aQZcovZhc6XtcjwSd17OgZNp/YtP9p7WbWw
         9voA==
X-Gm-Message-State: AB4q+uG5m49nCmcg2C29s9IY8I/s2F530D367rWdOxcGAl+cYFwKrLEu
	EzMfo4x1IM245BZge7w5mKf/MJkfcGsW162dVma6QbeXW/ZXmFjDyWfEZFp94/G+nLu8RV7lpcE
	KKzXMctY=
X-Gm-Gg: AZFdTZdjeNa/+Yrtm4VQIzp7Ak63M8gEDSwNAUM1ZyGMJ1oDj8K6D+fQu/aG2Wtcuq2
	juVN/DCbLdfpmhowr8KweKG6tqzUj25yv0kEMdAiDgzDm2aZLL/eZ5YOuoO4lnnRN9vcAdFtLHo
	3kqB1Fj0Pa6UQzAunvIIJnsSuVd9cftnXtdqBHT097LYpO+glzGFGKqsYbFx3mbQyWtFSxw3Ssy
	jmFt96o/aZ38AE+oCgRjlauapqso14i3Uh+1wkdOxyVINXZ3YMRTDZKdUZLWkOxF9tan+2KMFXu
	WJu4/fqH59ia8Z6VjyPhQgKyCwT9JFAZScsjWzOHll3VU5SWtk4X5n9+Dv1TqlGTumNBHhFOmSf
	Ih2rHjuDkplrGeU4ngVOHBMLQn75DFK+HZF8SFBjzC/llZ+i31QCDmf5eRrSy/m5FtlkiD/Ijoc
	ZLkN7CWzFUXM43hEk3w1UFORnE/xK1PpueB8HjNG1FK5j0tkuNuGdgBi4LtlN+1h6Pld/9ajsm/
	F7kzZL0QZuF44FPhHOAojK90HN5Q+UtdXeYUvDjrKFv/d7el0J3Yd+arj7e6wfrVmSnr/AxsUUW
	CoRPth5DgSjrMyYkN9bLUTMAooXcYRh8UynrLkw+81yiQt/4thCP0/o9/YkXPejIBvCLIuOetgh
	inH0uOsw9P6ax56ByfNGW0dpyE5VOIp8mTOFSrZfLh1yxvIrjq4JJjCh6kw==
X-Received: by 2002:a05:6808:e89:b0:56d:3258:bafe with SMTP id 5614622812f47-589299372f0mr20572714b6e.6.1798833924228;
        Fri, 01 Jan 2027 12:05:24 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.05.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:05:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 21/21] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
Date: Fri,  1 Jan 2027 20:04:46 +0000
Message-ID: <20270101200446.2885154-22-axboe@kernel.dk>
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
---
 io_uring/net.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index dcffd03444b9..f75e42a6e0ce 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -179,6 +179,19 @@ static bool io_net_recv_retry(struct socket *sock, int flags)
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
 static void io_netmsg_iovec_free(struct io_async_msghdr *kmsg)
 {
 	if (kmsg->vec.iovec)
@@ -1153,6 +1166,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
@@ -1326,6 +1340,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 			sr->len -= ret;
 			sr->buf += ret;
 			sr->done_io += ret;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
-- 
2.55.0

