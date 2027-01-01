Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833797;
	b=DxWhP/og6HmPpZLDhDMjZZIJL9o3likRxvItnKMyFEcaTceGFW75XW3/xiEvtrZzDdyF
	 FJobBk5GoN5+yA4nf809vcLQvNSC+4mBg+V+0QFjEKvRQb+zFEUnnkWxthjb+F6DTBJnb
	 7a2T6EmIJOCqk3X1WibzjiC9kcjp8KETeCDJAovWxOqa3h3I7mXa3cNYbdilzTUIewbb9
	 7uB7TP/yo7WT0eAF0v7l66PPc3K2cqwtl9LpmHbn3k3GraO4Cn8A4tgO0LZaTO357UD4A
	 B+ULbyWC7c2uEA3qCx9iyQB8bY7eTbhQIeDoA3sFBf1Zwya01ZtiTo00iyT6dFHmCfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833797;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mbFI/bD9MWhEX70QrtqgaCxuueExaxTAC7CQOVC6oyU=;
	b=twKqewL9gYUlzPajlIdejzoRaRYVR/PoRS0HBX66ftaabtOSdY467ExfT/s4M7Ngo1Ri
	 tyPQczoG+j5x4bD9SKhF/zMkqFnkPxclk0kJHBRXzgBDioY9FnmpfBhzUmCmhfTGQwZb0
	 ps0raSYMcsV6eHRcxpw4TPxZw7Mo2T5NIPsjSNACQyc4+F9ILvTzn5VtqEWpLhTO/ZaZ2
	 poBU8LRDzUx+RudUEV9xAKG5RvB2KWPdqD1F+ygpfQ65i3ZZp1XxwNKjtYqINC6WjOQSA
	 jeyF9IbO+R5HiWGrXlCRPxjQOEju5pqZNPVgFYf7PAqOR5W5RGOlj/cPWyMNXbtEGyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g3rX0xut;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C2AB606A687
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C2AB606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=g3rX0xut
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86667bee4d4so5120611a34.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833795; x=1799438595; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mbFI/bD9MWhEX70QrtqgaCxuueExaxTAC7CQOVC6oyU=;
        b=g3rX0xutaMKiesPtTIn/Fkx/33328N/1xdhbqIUWyR8E8zsu/EP+udLmahcWlW5jcw
         fQPluTU7PCIdc87EdpFAWSfE94vqk5TU0HvH2cyRO0aILxogFlxKyZfpcp+P6Oe19Xvz
         9uGPz8KkP+eLGI+avKn9jbwwdE7VEpMvhHOisJPuCJiEaZ88lOgOAld+Mmd1lM0OjFGy
         BmGzcQUHMXboI8T5Co1wlsucdZs6t6fDzuVDCaKwAgQb+mbS25va/AUKV8VkXgLj/KpX
         QneNs9dxlNVZ+SJ6LiZ9lVcBGSEfLRt3V28B4ps1d17p4v8NaUvpUSiWWzT2uWirs+Fd
         iHSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833795; x=1799438595;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mbFI/bD9MWhEX70QrtqgaCxuueExaxTAC7CQOVC6oyU=;
        b=xZe2VKFahb6k4JAmfsRISmVQGK1yqQe9eQAp96IaDJg6XPsaUdGEL4OvHDnrtmF2ou
         5sJC7RpGe/7M9u2Z4zADq5UaYnkkzjp+biQmVqq/TtSQXJyb2+h5LtTBDMc0fsBBEVnr
         0qdV5mGqAzBjswpFFOUg6wWxbOf1sTwDVWhPmDDALWQS55RPsTqoPhIvXzdvUAYkA6Am
         MpdqmwBNvHwq+ZSqDqrkHsQ+soka/F67KORhILX5xZ6OlHKZL1TPGJC5jLXwaS01bkFb
         dSNU6J8k7X3JE3NQNfmAXkNXzya2/X/TS4xhkrLEazI094SKUYtCauLQBVMcbghWaeLT
         7syQ==
X-Gm-Message-State: AB4q+uEKNWOQS65zDWq3VAkkRsZqppzPIeJR0bllNfRlcCYAQmmDrZ9F
	7T34qj6+VDNhLdJmg+Mr6ky+2HFMVE+gc62JpaX3241XL2nlB9MPi4FzLw+Agh80eh4=
X-Gm-Gg: AZFdTZegh7aZTEucm47K10DWyjpiJEOgJLlC55VaAvbf1z6i2wk2PJjl3euJ0AXwsqV
	CQ78wday3UGWGbMdCQFT8CgDga4rIMmhY4z7cI4PV1rXXWxWPIHGYUeNwQNyG5O8bc/NHp8WfHq
	Q4cIioTw66WfszJxI8Sjr8GkV/nF1XUTedlE/xOxIwh9fQYK7fqIU7PBvm6aOiAnqDEPWbaqRUj
	K0BEBCCrN/wH0IxfXrN0LzzSxmTSyiGsb+iapx5iHY56PneDaif7O7jKvUYnyK/IcxQe1ME7+93
	ELaatxZBJFBMsOSjip1z+pRUEtmpK4DfrUvfXvCIjqyFg5b0tb8pUqY5mKKW5wGRSpDG1c0hObu
	Wm0asB0urgdkNL51X7MWHv0k06hz8Uiwb9N5kbHBb7dketBpcNkAdmKh/ZIlW+8ZjKa192cXwgT
	3HFtuJPctR0JLExHuQ/teKzeOTc7nswF4GDi/kBzYl927mGApxOIQmSo6Nvy0SKByNfodgnqLgK
	Nl+fwlCJU1WaRBAyil8gvhbZBO8YeLanegtK4+eISB0lHlR3Rrd4lsUzOJoUJavpRg/eGDJCyMY
	XhKcFjL52IyxtNkOD+AXaEPwraAA010ekyYYVQdV2XYIS1M5qaNHeb0Pv+2+b6PhmByCFIEd2mY
	26GacYnMQ9yZ52UsUXqxMsJ+B9MZHt5l57i4zbRD40UF26QmAlWvBvjqtcw==
X-Received: by 2002:a05:6830:901:b0:868:6f31:dd04 with SMTP id 46e09a7af769-8686f31e4bemr12346535a34.3.1798833795326;
        Fri, 01 Jan 2027 12:03:15 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:14 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 09/10] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
Date: Fri,  1 Jan 2027 20:02:56 +0000
Message-ID: <20270101200257.2871077-10-axboe@kernel.dk>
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
index fdf388035301..9dfda4745428 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -131,13 +131,21 @@ static bool io_net_retry(struct socket *sock, int flags)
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
 
 static void io_netmsg_recycle(struct io_kiocb *req, unsigned int issue_flags)
-- 
2.55.0

