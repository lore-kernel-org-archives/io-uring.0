Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254995;
	b=r+xJdiLjPDKkisdeEW4P3/dRZ6zKgS111BVwxx/3YNET8BV3SZJqiXkgipmrDblFyip0
	 nM1ukkt2ND5JsGGnIHi3fiZD3QcL0PnI+7cG7hVkW6Ing4jyPnnYUKuExba0ai5I3Up/a
	 UVJO2ODFAt9NCmLv+w49NxhFH/CKy/dd0M6tMf8Aj8l0Nhq8h0IEwTgQmKmORWZhrYRyh
	 XL9zYdKqsx7xqko8/4vN8MfYHhAEfOvArCo+4HZ2x1n+C0IyL5oJ7xHe9urlfqE1pB4R3
	 OOG8QjvpkiDrGeS3u8QPAdGEfEWxU4rEYxC4Y4kpZ1o54EjOUxxDimmZ1B33+Q1fM9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UoHGJnYhLboDYIe+b6GCsAB8aNRzZAgG2V1ptMNd2TU=;
	b=Kk8idh91bEONQo27BOzHDDqc3a5s9o692ihetM7IFD6ago+O+FwSdXjPQlGZ0FifrtBR
	 m4UFn37+uY0zgz+suk8TGlsSy5aNDycxWecX8DzUaHUNK+/SmYTgECbocjThVizxgDPnL
	 Zxc2DuyUrnOUHkHOo5XIPyR84xZvxdQ9AdS1ynji5+Ns2kY6k2x/pgS/nUPlbVETAlVfz
	 1qP85b5UIK1/ZpNBZu9qDYVNid8Lzw1oYhIN+PLDAVAZbpo/Z9jygtHbjVQ3OBfsRJ7fD
	 PxsycS5ygNcr1ffZiVN6yO95HKpAdwVX56UZvR8+bCuqwyzDuSq0tvbR7E3EBliNm3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PfPVgZgs;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7F1606A326
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7F1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PfPVgZgs
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-865e37abe77so2716210a34.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254994; x=1798859794; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UoHGJnYhLboDYIe+b6GCsAB8aNRzZAgG2V1ptMNd2TU=;
        b=PfPVgZgswpo/EZFo0Vv9RBWnslw/yoJld8SxV1H2KN/9Jdnllt/QwyfuIppEhI3/62
         LRxGdnvxl2YzAOMHxhiwdNTpf4AGccLAoJXAgMFPSwcdACpWhfErulMd17BgIIE/lk7E
         Ut4xb6bXsjTvFcymmc45t3MnrijU7BOxAu7mz4ejrHKpI/G17Ezs0OlOX8Mz54FalGLX
         SRZl0LhmtKL8VUmxS1M53nYKehGsXO2mZzUVodBGqiG5107LgXQSOnOnuyfmCqzncvQ9
         IdfB7Ps0D33Pl8XnV1NrrnDJlPhoC+U+FcSfA9Q/EfFpWhxN6Eh1RQApful8LQ4gJp1J
         zdcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254994; x=1798859794;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UoHGJnYhLboDYIe+b6GCsAB8aNRzZAgG2V1ptMNd2TU=;
        b=Es8T62CymsQPWzwCcEB6zrtXCVOEAFva3Y5Mr2TZ20fkAgjDuwRwB6agvUd+QHdeMu
         mkIpx5L1IZvQRMNjjUsVe1HJFDSYUs9Q74hX0Qc48cT+GQZQ2w5QLi1gRuCsUkQNKFbJ
         ZrAhIjRvJWPDVsmFQvG4qLRoMADyoDcxGlXaBiCLhzuzbjnWEy3UKRiYRv0cbVUDCmq+
         BjG9yhuXZCSvCr7388XJW5Gfyj5uNyowJrjIje4VzlbNVTu6aUtfq9kzi4++Q4v+hMCS
         ttvL9lQVMpY3E2p+YY5SD9yiCE1GGHh1QCd7D+QPjLphtA6nDjerGfpLJlLSYGHqNNHu
         Zurg==
X-Gm-Message-State: AB4q+uGvTlFVBuISwq7g71JlQ3hEWJHSkvSUPPYSeCFe2cuveql6ah2a
	kL2YCwvtVvw9VxXFNnLvZIZtnrE91krmuoeTtGa06pwBWiK44QaLQLyR+qAx/EFre/fnYvMwSmz
	o+PJ1974=
X-Gm-Gg: AZFdTZcPiYLkWskSoFaL6RqaCvayy/xZaI+LQ8VIMy8dy5zLFXwlzMr+OHDcRX97FwX
	xQAysDcZTlg6skHoy4PxadmDmc+i4wrLww7tXwZwNiwFFsZ/2qUdLFf6zBHmf8ItG8lUlFpJgW/
	ykxnKCj+EQq+RggWoOLum+w0K39h2nG1LjA1Nfmoeq7KwvU5bZfG0U6sZY3xOlABh0vVQJkiv7L
	JsT//GUnaRfVdmhrhf/FJAqz15X8UqZxid4DwfFuYHKXHkTSBaRfciE/3sLqp70S1jlvhaVOQzo
	HStp/frsPIzsRbLdVlG/q4927V+2LkxtQxpYUJVRSw8WUB6PcJqTRxPG5AfGs4TMHpP/MIZ7Foh
	P0qycvYXwGxcVJPbyuhkCVNxhutivfuhw434dYRmtORQABAYXusFjYu6qe7NCekwDpPIknlOoOn
	LrdZFJ+lpfQ9ZekScOAGtOPEUUe/Ub5agNgxvLgNAlBFFMXUxJBJKCmwUL+EH236H3FlnVXtRaA
	6tufUi8Qz6a10oLRMUjwFgxRStnH3UjlPeZOvskJB0ZGJ4MyhBovvCPiRqGrzBUctqElS6g3l1U
	fwBlCTxBmu2+TKKFrbWx9PmsPpBCXiRuLIw2oKoBc5VRBnFhh7LVJAiWf/ZTptKDHzblmGNcUMq
	9ZZJeZPKr+LJ9EAklH994pVcw0zRhq7hNLMkZDTJwJUlh2KYe4KfvaKWy3Q==
X-Received: by 2002:a05:6830:2313:b0:866:62cf:2142 with SMTP id 46e09a7af769-86683ff5fa4mr12545007a34.16.1798254994533;
        Fri, 25 Dec 2026 19:16:34 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 13/13] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
Date: Sat, 26 Dec 2026 03:16:09 +0000
Message-ID: <20261226031609.3146085-14-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

From: Samridh <samridh@modal.com>

Commit 7f8ecf0eea7b8508bc0abe0d9460f9da9663ca2c upstream.

io_net_retry() lets io_recv() and io_recvmsg() retry a short MSG_WAITALL
receive on SOCK_SEQPACKET as well as SOCK_STREAM. On a SOCK_SEQPACKET
socket with records a short receive is a whole record, and recvmsg(2)
returns it even with MSG_WAITALL. The retry appends the next record to
the buffer instead.

With records of 50 and 100 bytes queued on an AF_UNIX SOCK_SEQPACKET
socket and a 120 byte buffer, recvmsg(2) returns 50, while
IORING_OP_RECVMSG returns 120 and drops the last 30 bytes of the second
record. If the second record is 70 bytes it fills the buffer, and a
linked request runs although a short MSG_WAITALL receive fails links.
With one record queued, the request waits for another record or EOF.

Only retry short receives on SOCK_STREAM and AF_ALG. AF_ALG sockets are
SOCK_SEQPACKET but have no records. An skcipher or aead recv(2) waits for
the rest of the data, and io_uring needs the retry to do the same.

Sends keep using io_net_retry(): kcm_sendmsg() can return a short count
for a SOCK_SEQPACKET message and continue it on the next call.

I wrote this patch with help from an AI coding assistant (Claude Code),
then reviewed and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Cc: stable@vger.kernel.org
Signed-off-by: Samridh <samridh@modal.com>
Link: https://patch.msgid.link/20261217-samridh-seqpacket-waitall-v2-1-8b677b928ef8@modal.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 66dcc0aa4c14..f830a728b6b8 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -133,6 +133,18 @@ static bool io_net_retry(struct socket *sock, int flags)
 	return sock->type == SOCK_STREAM || sock->type == SOCK_SEQPACKET;
 }
 
+/*
+ * A short SOCK_SEQPACKET receive is a whole record. Retrying it would append
+ * the next record. AF_ALG is SOCK_SEQPACKET without records and relies on
+ * the retry, so leave it as it was.
+ */
+static bool io_net_recv_retry(struct socket *sock, int flags)
+{
+	if (!(flags & MSG_WAITALL))
+		return false;
+	return sock->type == SOCK_STREAM || sock->sk->sk_family == AF_ALG;
+}
+
 static void io_netmsg_iovec_free(struct io_async_msghdr *kmsg)
 {
 	if (kmsg->free_iov) {
@@ -1118,7 +1130,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 				return IOU_ISSUE_SKIP_COMPLETE;
 			return -EAGAIN;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
@@ -1270,7 +1282,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 				return IOU_ISSUE_SKIP_COMPLETE;
 			return -EAGAIN;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->len -= ret;
 			sr->buf += ret;
-- 
2.55.0

