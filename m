Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833798;
	b=CTEiKLUpKcXNKgOjQ26EkQKrcoYjvg56O1xw34DGsY56UyfHFKRKMX2lOlOQ7LrBnOpE
	 DT/D9ItFPYHSh1fsBciE8TjvF7XrZUF6eZ6nS7N+B35PJlJ05R7kvUyKHonyuaNl6m68P
	 KFfPFXgsDA+YsCmo6OyF3CX29PwpMe4U2sqnDojBY0RIBg/FhVNnsRCj5eQkHHJLcfOHH
	 FjIy9OYOFoTafzqBrltEUqYz1VnlaENuSAXjZ0QUdAcWupRsbudfgbN6P5S80IgHgNGqr
	 325vfarForMO9enTPQxg9m4edX+wp9djUvg1r63cKc/tqrxJE7u9Iy+a3eqfAlBakJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=67ArBJ/UMRKKw8XL+qjK/F6tRLUg1lpgxFVqP0V9Tfs=;
	b=1hGyLiEPHXplYo1HKcf2rKbK+JtYba2AsbtN4om1RCrKL1KkBQOH3dHuqNf6OIZDOjjV
	 7Drp8gRpkId6QJFhVyCsBM8ZP09Qv83UMHbqRfCMCTOv+Rb3a3MJnorwPpPxJaoGw7hoj
	 HkBtiiS4RU4m9iDBMzbmXyCLVIpTvZf6PiWsMWPHhSJ6a9FzWepggcJrUvmG7U3CqCW3W
	 3yX1z4H2zlIomXvGGV25XfYXLrXNBy9pz/o5r6GeU5qFcYToJVX+sUwLqHA67KyWLfQ1g
	 cWufmoN8UciA8NTcxxEAlz+48/n9YH6S+/vYnIN9N1neCPvqcGY268FTBLnmuK+AMmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="sWOmyB9/";
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F435606A688
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F435606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sWOmyB9/
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8654be80da9so6920507a34.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833796; x=1799438596; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67ArBJ/UMRKKw8XL+qjK/F6tRLUg1lpgxFVqP0V9Tfs=;
        b=sWOmyB9/DweuKMZ0E33jZ2p55sRcEQexiwjkx4e8P57uLxHa/gb+Xi+KH+5mBqUSqG
         Nx0bRlYnvqtp+lcHeoBAhhHOyvit12eOGYnjzpFp9Q5w7P35bnQo657A3nGJSvqsoUBZ
         byHqmq4kP353wBcN5dAY6TGhaGElCQxPECFJ8jnyH9nAb58ldqH3b1xJn5xwUEG9FDWI
         0/tit3RzW6Rr9eAQll/RBcFt0QSlABrvmBg1hrjTF/48zMxDRS0lrg0R/JX/qBe/oiXo
         y2te2cDeXIhYrvk/4k8fXavAtsqnJvEnSTGKX+W7q7r9mRZ5uO9A5Ped/9HtnjcE0XWJ
         YRDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833796; x=1799438596;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67ArBJ/UMRKKw8XL+qjK/F6tRLUg1lpgxFVqP0V9Tfs=;
        b=vOJKQGy7SJ0O7BM4HWzqNDOwQOpoBWAhDFkWstDXYpWH2dX5fLUQPXU3up2oc5A3yc
         ppntI9FypAX2O9WyFVT5dLCcIRI/IpubQJ820rPFuiqq5Ua51lSVSGBZT62dsUqmaUiF
         9lBP0BTs9nplPhvifANR+FJ7rzzc0HuydaFfioRF26Jt6/EFVJFVn+nLmN9Y/ATlIo4z
         mvBPdPGSDa75BkldWs8lfHirtkpLe8EXk+Ad9RqcrCcF5xGp79oLpAVsPjxGVKS39Hu0
         SgiX7Wml6hG2pB3aVNKlNglcATsbLLhVSpU6xOFpBt7eC5etz6LBuV+LsOz5oskqKRB8
         vPBA==
X-Gm-Message-State: AB4q+uEbzIPNK2x0T7IY5k9YL+XWXk7ArTnmYdUCFa7lmqshq4I+h+19
	tNE2ohKN/ma46ARc2bzyyhOu0sFVCu/w+9NMXWgIncSSTAAEzrHNCjQ+H25ewMwwr/8=
X-Gm-Gg: AZFdTZfhGBj1Z/9jzwipc3PpAnTPtvqAAmKkZp5R3WxZd7i7xJExvj0KVcITZj7TMyA
	ulbOPBllnLTTlIfrJ8EnNVfF/ZqOFVgp2uv7JPIkElAZqjh4CV5EVL7oIl5zM19OWGpyE61Zn7k
	nF8D2lTs/uD7p8JLqM3nO+UssnnJUzhbbqLIIpvscBm5Pp/uSMKc+SxflogQCpVJrIymdkHnh14
	1sJirQ+h9fyOWEzRsLpVvn7cg3pXgtXIf9U0ERRaAmjqEvI+SN5jLK8MAIkq29o0W/Z+Z8lGxut
	glQ4U08D2w2p23cx7PLA038jHq66VWr1DsPSQNV5/BsPLzgQG4KzvwmX7XSo6F9TKZ1eujXMGY7
	an7O5ncLy0ZjF5cpvN4mVLUt32wjppDfPIiN3RvW1+67/MB6qBB8Cx9+kK9bNcfRQECINz0R7JW
	1whk3wgNzQHZzb1EFnNXdhIVXRVp/VDtIPWzj1CGWtaW8zUnSXGiXevVChSj0ySoDmnIM02f4Tk
	J9HbV9I3eLHUK5zozp/zRBRxNyJ5XK3RwcKPateo3uPp7xfL/8G/9TPIcOEo9eGTnkdMQaN/KCp
	VP4wDzw61/CLNynL7DhixD8w+sGOHckXk4utVw+U4G4IsYFVLSJj9BDQCEVSZS7gLdjezKh8zlF
	YhDVXPb4gQ/XcyIl0B8ZMZr7i+DA4GArnAupL/U8jExm2NHL+BbhXYX/yEw==
X-Received: by 2002:a05:6830:4103:b0:868:8373:155f with SMTP id 46e09a7af769-868837315c0mr9433376a34.23.1798833796693;
        Fri, 01 Jan 2027 12:03:16 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:16 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 10/10] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
Date: Fri,  1 Jan 2027 20:02:57 +0000
Message-ID: <20270101200257.2871077-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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
[axboe: only io_recvmsg() needs it on 6.6. io_recv() has no
io_async_msghdr, it sets up the iter with the remaining length on every
retry]
---
 io_uring/net.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 9dfda4745428..6c253f2b6933 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -148,6 +148,19 @@ static bool io_net_recv_retry(struct socket *sock, int flags)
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
@@ -936,6 +949,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
 			kmsg->uaddr = NULL;
+			io_net_recv_advance(kmsg, min_ret - ret);
 			io_net_kbuf_recyle(req);
 			return io_setup_async_msg(req, kmsg, issue_flags);
 		}
-- 
2.55.0

