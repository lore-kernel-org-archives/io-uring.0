Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681694;
	b=LLDOOaEJULlB5mkY+gh89al4CyCfrVwQN5xv8AuTe0dH733yTDhBiCIEwYaq03eSNqEc
	 r6AmslXRSRCgRY9k+DPG/U89GMV+lGATueahlsmqK+FTHkBJqd7PoagPgOjVgWchP5+zd
	 97Rp1w8coIfOOZmfyKbi9TY1/DavVo9I5CUmUN+gfp5SUEnKXBHsjp3G1uaJh9e4/A3yP
	 6rEwT1sQkjXPTwUAON96zJOoKdVtqxaL/i1boSBWeTaxx73GlFCwomBheG9qijN3a0Le2
	 vwMcsnzzDx/qwJJn1Y19aec7GkLbzx17hyYy4XqNuhcbQyUCCuZBacgjwAp20R9k9Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681694;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hz19kvC1Kp6x7yTGMbM2jardN11WkCGYkQ3tDTM2t5U=;
	b=go79fvJ3gT+j5sOUBICNH+ASc3Nz2NBNdGsUhRjgicoBGHYvCDUuIWja111mJGdXrEt0
	 1c+IqNeKOcQ++4CQBLBWfTOxGJA+CZkNthieGFJ33S1ZIP4/jpJ+KYWDYbcxpPG3IXvUF
	 g+u22FabArFFO9xdo4jmhXZzjprgWT1l9gPToIY7xjFrH5rVC4whuej9gJL0Mvd2XMs9W
	 S24Yx8OpfwE8AaQ0GKbM1Mch7r+yPB/uMvlTZ1zkTAEZDvZM1j8PiNMBs1zUJX8T7uBxe
	 IOybqDe30Lv+AbOsvOiFzXAipGFZkfd6RiKBTVkBC1F7lwgYpTnxz1H/+pvbsFRClzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XyNRHrod;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C91B1606A33C
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 22:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C91B1606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=XyNRHrod
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8503752eec.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 14:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796681693; x=1797286493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hz19kvC1Kp6x7yTGMbM2jardN11WkCGYkQ3tDTM2t5U=;
        b=XyNRHrod/yAZb1vmWmvHUwobL/+xAK9b5duxhTuILNf2ZtyHRCYuLyNprm3G2T+g5x
         NOv1d1DDRGpxq5h7Hq7SXHqZwibCPIT2+d4E0BYYF+PayGV+VORvZKyL0VCRfRP/Zcg6
         1dsQMrnMIvF+H9TWNOUVciFWbU22QuoAZpmwJZxA0TRz6xl2ONAv8Jbpv/r394MQgQGF
         qNQl+eZpFZFMkh5djR+DRNYS1Zsg3q7LWrTRezxcFtaI5Re8SdAYZqmYE8vPHF5hCm0h
         zFsQ2THVDT729Wbs7rUOW65UnPn1I5e8Eisx6xf+3XH09FBEbCRPAxxgMFJqTFnFlZss
         I0Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681693; x=1797286493;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hz19kvC1Kp6x7yTGMbM2jardN11WkCGYkQ3tDTM2t5U=;
        b=tlt+eH7syXOy+pSadHPnU0Mw3zqHxc+l4n+0BO8UfET+G5F1h7JkdueIpKabfwH9mZ
         qekkIPdd/qRCaBfNG3lOszvfOhUcjrXyQvajt/R8cj7srNXhSwuIvsonUquhRJVE6vQ6
         xu0T1ROGSa+T/7XVSBQOhzjcoyeYD49Jfi+nnT9LyNumB9+FVFdp0RIjOJwNtow/1/cf
         Ch5WrQXw5hckxTI1DXA+Az2zgs0G4spBUvry1EBbvoli5y4zkqBEqTHAld16hTudNlVa
         uZ9olZiDQKnanBvZPn5ArEbpp0LaQWbTcpXa9iuuia9VmCy5X7d99Fa0GjEjh7pvzJAI
         vHLQ==
X-Gm-Message-State: AB4q+uHAI4L+bZyorTUNB5aj/klvcPKTE/tZfLRhOYZc+VFSviBqAWxE
	xzwlImN2CGPN4SIzWyRiTHR6H/1A2iB1HpzJ7SQGBqTVMX7b/bsE8h2VTyliXbsMGg/7XoQ+Rbu
	9E4PWzs4=
X-Gm-Gg: AZFdTZdGHWSyDWNHThsvtJGXdB123dCwJSpAnczKyYUEBr3oDtujfe2cjRr3EHjIsDw
	pkrxpSi/oyBwhmfd7u7sWgMTzbZj/Ds5/8YlTq62Y0yPY7OsxqXbLJi9F8THmJuFZwI6DH7B/lm
	Fv9vgQswUGO8OnhKCPu8hB23t+DExum60z9iGuYY1Vcp8roxNJQQpOlWMsLBJ3HbXhQH0llroVT
	vs5I/O9cyzHqX/fj2P85puDfBPLkmAzdTtjfxDRFUE4v3j0U01y80OtfbrsvisK4Sbhie5uUAqT
	TC2GMFOY2wFXm+4/FJcSIQW5fMNnrcgTnjX5VerthdkpRVXpdJnUxAQBeuHzuND8UEBZ44TM3Xp
	ayWE6NDenlm09eyTIPSBHOOORctEiWRAOyquTddBdoWan91vnYYeYbi0K94NrV3zGgeEKMYVFBI
	KsWeEDatyRzT4sljnmPUpATeqJ9SR81RWbu5Bzo2YcZ2KtWOFm39u66lJLx8bCqsexEn/Kig/RC
	63dYuXHwSI1R7b8149n5DROx9rEBXBauSm6Ijco/sMifPpY0Rb1/bV4Vfoahe8nfLvfNVn295i4
	lbDCv3LSrGf3up/uRHiESxDkA9nHfRlciwHUQCaV2UsxutxR0eqJ0nzKuwfNi/5mFf/e3r+Zb0D
	gSOv7RDxA6PG/+XhLSFvmnKOGvUzO0NI4lO0=
X-Received: by 2002:a05:7300:c019:10b0:381:1eb7:938e with SMTP id 5a478bee46e88-38751fc9377mr13407248eec.4.1796681692576;
        Mon, 07 Dec 2026 14:14:52 -0800 (PST)
Received: from m5pro ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm50235987eec.19.2026.12.07.14.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:52 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 5/5] io_uring/net: skip the async msghdr for a plain send
Date: Mon,  7 Dec 2026 15:13:11 -0700
Message-ID: <20261207221437.311540-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207221437.311540-1-axboe@kernel.dk>
References: <20261207221437.311540-1-axboe@kernel.dk>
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

A send with just a buffer and a length has nothing to carry across a
retry that isn't already in io_sr_msg, yet it allocates an
io_async_msghdr from the cache in prep, fills the msghdr through it,
and recycles it on completion. That's a fair chunk of the per request
cost for the common inline completion case, plus a few cache lines.

For IORING_OP_SEND without an address, vectored or registered buffer,
buffer select, bundle or MSG_WAITALL, don't allocate the async data at
all. io_send() sets up a msghdr on its stack and imports the user buffer
from io_sr_msg, which it does again on a retry. The other paths are
unchanged and keep using the async msghdr.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 62 +++++++++++++++++++++++++++++++++++++++++---------
 1 file changed, 51 insertions(+), 11 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index a062593e9ba3..ee73c1151098 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -395,6 +395,28 @@ static int io_sendmsg_setup(struct io_kiocb *req, const struct io_uring_sqe *sqe
 #define SENDMSG_FLAGS (IORING_RECVSEND_POLL_FIRST | IORING_RECVSEND_BUNDLE | \
 			IORING_SEND_VECTORIZED | IORING_RECVSEND_FIXED_BUF)
 
+/*
+ * A send with just a buffer and a length has nothing to carry across a
+ * retry that isn't already in io_sr_msg, so it doesn't need the async
+ * msghdr. io_send() sets one up on the stack instead.
+ */
+static bool io_send_is_plain(struct io_kiocb *req, const struct io_uring_sqe *sqe)
+{
+	struct io_sr_msg *sr = io_kiocb_to_cmd(req, struct io_sr_msg);
+
+	if (sr->flags & (IORING_RECVSEND_FIXED_BUF | IORING_SEND_VECTORIZED |
+			 IORING_RECVSEND_BUNDLE))
+		return false;
+	if (req->flags & REQ_F_BUFFER_SELECT)
+		return false;
+	if (sr->msg_flags & MSG_WAITALL)
+		return false;
+	if (READ_ONCE(sqe->addr2) || READ_ONCE(sqe->__pad3[0]))
+		return false;
+	sr->buf = u64_to_user_ptr(READ_ONCE(sqe->addr));
+	return true;
+}
+
 int io_sendmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 {
 	struct io_sr_msg *sr = io_kiocb_to_cmd(req, struct io_sr_msg);
@@ -430,6 +452,14 @@ int io_sendmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	if (io_is_compat(req->ctx))
 		sr->msg_flags |= MSG_CMSG_COMPAT;
 
+	if (req->opcode == IORING_OP_SEND && io_send_is_plain(req, sqe)) {
+		if (sr->len > MAX_RW_COUNT)
+			sr->len = MAX_RW_COUNT;
+		if (unlikely(!access_ok(sr->buf, sr->len)))
+			return -EFAULT;
+		return 0;
+	}
+
 	if (unlikely(!io_msg_alloc_async(req)))
 		return -ENOMEM;
 	if (req->opcode != IORING_OP_SENDMSG)
@@ -655,6 +685,7 @@ int io_send(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_sr_msg *sr = io_kiocb_to_cmd(req, struct io_sr_msg);
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct io_br_sel sel = { };
+	struct msghdr plain_msg, *msg;
 	struct socket *sock;
 	unsigned flags;
 	int min_ret = 0;
@@ -668,13 +699,21 @@ int io_send(struct io_kiocb *req, unsigned int issue_flags)
 	    (sr->flags & IORING_RECVSEND_POLL_FIRST))
 		return -EAGAIN;
 
-	if (req->flags & REQ_F_IMPORT_BUFFER) {
-		ret = io_import_reg_buf(req, &kmsg->msg.msg_iter,
-					(u64)(uintptr_t)sr->buf, sr->len,
-					ITER_SOURCE, issue_flags);
-		if (unlikely(ret))
-			return ret;
-		io_req_clear_flags(req, REQ_F_IMPORT_BUFFER);
+	if (!kmsg) {
+		/* plain send, see io_send_is_plain() */
+		plain_msg = (struct msghdr) { };
+		msg = &plain_msg;
+		iov_iter_ubuf(&msg->msg_iter, ITER_SOURCE, sr->buf, sr->len);
+	} else {
+		msg = &kmsg->msg;
+		if (req->flags & REQ_F_IMPORT_BUFFER) {
+			ret = io_import_reg_buf(req, &msg->msg_iter,
+						(u64)(uintptr_t)sr->buf, sr->len,
+						ITER_SOURCE, issue_flags);
+			if (unlikely(ret))
+				return ret;
+			io_req_clear_flags(req, REQ_F_IMPORT_BUFFER);
+		}
 	}
 
 	flags = sr->msg_flags;
@@ -695,11 +734,11 @@ int io_send(struct io_kiocb *req, unsigned int issue_flags)
 	 * then we complete the bundle sequence rather than continue on.
 	 */
 	if (flags & MSG_WAITALL || sr->flags & IORING_RECVSEND_BUNDLE)
-		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
+		min_ret = iov_iter_count(&msg->msg_iter);
 
 	flags &= ~MSG_INTERNAL_SENDMSG_FLAGS;
-	kmsg->msg.msg_flags = flags;
-	ret = sock_sendmsg(sock, &kmsg->msg);
+	msg->msg_flags = flags;
+	ret = sock_sendmsg(sock, msg);
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
 			return -EAGAIN;
@@ -723,7 +762,8 @@ int io_send(struct io_kiocb *req, unsigned int issue_flags)
 	if (!io_send_finish(req, kmsg, &sel))
 		goto retry_bundle;
 
-	io_req_msg_cleanup(req, issue_flags);
+	if (kmsg)
+		io_req_msg_cleanup(req, issue_flags);
 	return sel.val;
 }
 
-- 
2.55.0

