Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833849;
	b=bJuxyjpnbVSpT0aP7RSvLMWe6b4rANOS029ntgUpe7F6OpUGUne2x7vvrfRM/eGcQk4n
	 VcP/C1CJg6f2gq87o+2sjFa19E0BBPfSFWsX8okyn7egDQkRIB9MIC3JiGIrv9j5IDTq0
	 N/SH7t/SQ0Q/tjZ0o+zrwihnkxkZfqwKMfO5PjPz/6IXI4ood9kka75oVSMe/PaHt+Aiq
	 YjR4UY9ZdpCaXUqvQ88u74IU8is9ElhCJ2uNjMXw32LhJgSeRcgaWsKfaOF2cB5nYzyGz
	 x2kiiMcJ1DM0iG9+fQuZfcj/z1erNNE4cCnu9l+h5eY9rjyqZsiMUjNrgMOa+WKmhvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JAEK+ZsjWuQfVxMFEL4ufTA0GYzcyZIpV9FmPgDEw0A=;
	b=OyH9bWmVvh8XADjJpbfY7IScKz24kRerI02tZDIMp36LVlUQreAAbIMHAOagZlard+Lp
	 uQYzbHNib8+rU+s06jyhJkF79tC3Uq2ZQudb6/YnBval+OJvV1FabKjLQFx/8KOx+R2Zv
	 L/G7aLVaSRgiDUTmEyn2/03hfwaX9zi78vpOeUgAZ6h5jbYH97wEzAGDc2eYNNBkH006u
	 1RCKlqmZDiOxKPmCY1zHk+q+O9qUzz2q7zlAsgEXqKt6qO2z3qq3PPggb01Ak01aHep7m
	 CNUC+XugHKnR3Me/9mn6Uf/oz/C1Pgl3JLqD+KZZguFFFW1kH+syWJ7N5txNSx4gf6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HXiXpHZa;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D8CC606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D8CC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HXiXpHZa
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-46556b9e02cso7140739fac.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833847; x=1799438647; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JAEK+ZsjWuQfVxMFEL4ufTA0GYzcyZIpV9FmPgDEw0A=;
        b=HXiXpHZaI3fD/0n8Bj/2Bk77173xLShu6GvHUeHtLDniEfzLDNGwSOcdoDinMk9wN0
         mpQaz9NlDo5xyYftoAjFDQVebVAbblI0XZUFvwPxUUvwQAbY7dhJhYb+YHNjphtZvVPv
         Zx8f1VdGG3C+HZsqHydVAtefwfCqzQq6YuKRY8wXObgVy8ihczi+tt6XnPkAWoqAvhYq
         sv9ZFs8mfr3ruelXzVXOXkmif0DOnl9eqCH22lm311v/0cQI6yi0qu1fSnxmHeAT9Sas
         Eb2Dxe2VxeR3w+Kbiw2iPPzDe4dhSLtvabTGehqGAPQjUxDz/Ek3LtDW9XMR7UWj/Epx
         1iJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833847; x=1799438647;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JAEK+ZsjWuQfVxMFEL4ufTA0GYzcyZIpV9FmPgDEw0A=;
        b=nh4WZySFqb3cwUmHuFprjyTmxz2h+o9DP99emf/G/YdHp3LxaAMlB/kwGzHritdo9u
         mWwpw6gmdeQhXLFZ2f8b31wpxmq7ArJ2Vh+sV+qjFr8l6wBVKKp7eA0/BAexq/l2Xl7U
         l/xr0IFxuxG/n9YgNbUD89SmRuJ80dTJEuuZ2mDuHmxnHKvMiBgK14YkKkbhqf3N644b
         gdGI/k3Nd85nXWDAn6Y7e4zXl51N51RuDZdpp22mytU8FkrvVjUzvr8u1qag4GjtByMv
         x8zJDo0ct4nQehLQD4bV6oy5BwoAZ1tTL6L+4uqsLZRyZYKpVT1uM6rHEkFxoac99iN4
         Q2lw==
X-Gm-Message-State: AB4q+uFzNBONbbNxDvt6yufjTBlWzUUvWWPcvSv1glE3QCpKGbDi6kmw
	MoXVfi3+2s/a9tuMmkwseF3LpnWWGkBgzsDpWjYZbF2CMuoJcQWFqTWTvwlIdhZ1LUyRaOPcohR
	BMkGAbXo=
X-Gm-Gg: AZFdTZfEcQHuCe83vw7LpLQdScrFmT1BWTK9KTR+X7m6eZ9aCHCkdITH6aclhxjvpWK
	lG6W1gSpFfAaRAcrXYiy9M5SANlvgnyB+biV33o0RWBo7loF6sFK2xcLuS4V65/TwE0dspP0VXV
	/qchVBzzXRhFDnHkKedtT4DWCZJwYRNZNTN4rdxTskDQMgtp14dVtMZbDY/h0OiOWAf6BnwmgjD
	0yjcLzlgqn5+wqzlJTu2eP2oAScQREMLeyyppSH2q028EZqM/XxSoxWOeC/HFw+SnM9wBNmdgN4
	CEwmifJMdcrGOUtl+WO/BR0lUHPJzPVRFqM9pr7IOQLNwxjJ9Bah2Dz+beqX1yyDzfti22hp/CI
	spC+kqSNTO2Ucg/s0nwkEijwuYmV77RSK4NA6ttO5jcd6uP9ES9borIlrLG17EJ3QFuz4JOR4WB
	PeQgbB9aWojKW6k9vI/qyxutmgRsdayWG0Y0P2kPXDmnZpVFp+GfVOut7hY/lvIkKwSdOjyrGwd
	Dph+cnAoNrXzpGG19PjqjM9hE3r0WW+UoArQKdoJy10ibt980ErhTjthTr5+MK5Zh351/XYkLyh
	hz03zc3OM/af4mdzUjrXNQNPR3Jrmm+BiIAvs2fDcB1jtzUJtg4RAcq0xIZke/86nweFth7iz/i
	W7jf2v3QBr0FNdhmtG5+ZavdElfsfDgVsFrdlsAZnIUIvVvUkswwDQZDzuUdULwF5b6WCqQ9C6l
	/8iog=
X-Received: by 2002:a05:6870:a414:b0:4fa:6207:bc6d with SMTP id 586e51a60fabf-51982ba9987mr22089860fac.32.1798833847665;
        Fri, 01 Jan 2027 12:04:07 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.04.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:06 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 13/13] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
Date: Fri,  1 Jan 2027 20:03:40 +0000
Message-ID: <20270101200340.2877106-14-axboe@kernel.dk>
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
index 72d0914708a0..bf8eec118d52 100644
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
@@ -1151,6 +1164,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
@@ -1312,6 +1326,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 			sr->len -= ret;
 			sr->buf += ret;
 			sr->done_io += ret;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
-- 
2.55.0

