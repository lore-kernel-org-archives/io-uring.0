Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798326513;
	b=qX5EqP6JMqfl10ot1Wy0PIiqsJJjC0X9I9sYVxRMiXWaQ9nKo4bA6U/ttgh44bz6TvSN
	 chi+0qyoXCwDkRvNS9n/dWLPslarSoCv8ymFDj87oxB5rIGLlXMUOvQdu+OdMVuue4CN3
	 0wqVjJdlYsYItY80cU6XKD70KReOYEpXnhs5JjHyCDBi150nsTeI7QO1alRxXPtz3cxxP
	 LZGoXKlSmF9IV5vK/hRIzeB/1QwJD2IdlG1MYrEMWOG2ugNEPnLGR2LeRtvZrH+uDM0je
	 389uts65fCHkUzTDgMhSeQGkhPLXOBvVjaFn5E1TU+hfkaBSIxd9ddglEz9ncfIFSEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798326513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=oCxoP6/YxKhkRLAGaJQeHiSz67fWypi/mHLxkc/ADlk=;
	b=ZFzr8wn07kwKRYjLatqctGOwPSYQijWYx1qiSOwoDkT4ytTmMMuvSp/K88pR6IIvfUus
	 035zqC51ZrrcrwomXD6bja+8/FG/fIFIX0uqUN3ZC4GBFbaJXJzopu6qQltpdiCrLzSka
	 MxJXgULvGLn8fAJV4CjwYiOmGTLfqcMyRLvK2zfuHk1jqEBqhc9j0YXPiUlHiIagwn+1f
	 MCQg8EX8O9GWtfSYTdG6HOfKCryMeZgCrs5GqL9FGtJut+Pg32ZFJdya4u0IFVNGnP0RO
	 ZT/T3u+dtXNJL4SvBp7nm4pW+rsZAAc45RnZf6XIPpXIjba9bbChf2tMhE4l8eN0RGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BRhnjgUq;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AEC606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 23:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AEC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BRhnjgUq
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38d387cb0a3so776772eec.1
        for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 15:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798326511; x=1798931311; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oCxoP6/YxKhkRLAGaJQeHiSz67fWypi/mHLxkc/ADlk=;
        b=BRhnjgUqcVtJG9TNKOX0S2oKfksgb5N2gKluYcwyP7POFYaznIhhrk6GI1WRaEYNLL
         QryJtx+B9iFCdDdDUt+YcdwoIqcGyN0gKfSYBNaZiu9Y4f+1pVufXdkNblijHU4ik3Lk
         UW+m2sbVacSUKxdnaLnqZvCl6HDWrQNNbK6u3fIai5zmJT7tqLPf7cdmGmIQ/srFMQP0
         cp67Ovf+YAlHEGh54OmbsxqifbLM5/IO8xm8zm9MCHMaZRC+/JFNdClcbh52Gtrt4+6l
         D/6NHitcjAvOEgeWtv4iKcL+u9lRn02Ak2lV47otQENZbfceBd0+giJdi5dLkBT4mhr4
         Kptg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798326511; x=1798931311;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCxoP6/YxKhkRLAGaJQeHiSz67fWypi/mHLxkc/ADlk=;
        b=UTefxJh/uqnjc+O9dUq3cORBzxBxB+H5sdJDf9+Z7p8Cdml6MTaA0MQY/cTYaQZ4jC
         UiBy5cXVIgJT/KH68uAQjeoFIEa7zlQJuJresUc8W58lBit30jPAHjf02Iflc/XOSjqD
         /OsNp+IIlTsEDnlV2eNtPQ+37W5ZcbKKQ6FffC8x9iZZzi0b0CI6lehybqU1gGBLQexG
         WFBSwP9qB9UCF/zpYZ22Iiw/5kOd0TTgqpXHGSlw3RekpuX5gx/3I7w68t2PfRMz1gKp
         rnqTPaxA201mfnZnDaELNkEpKb6mEY9SipMKDG3Li5OR3O+MJhJI4gy92UeW2HGR7aHn
         Xx6w==
X-Gm-Message-State: AB4q+uHK+4+3jnMW4//pQApgV1W1QPlLG63TCkjvqkl77iUxndV9aT3P
	a9MNFb9M2wr3B681kYNS2CnKtE2DZAL17BdyWdzR26DKkTPrFl5Hjsg0AnbFBvZVcK2NcEVb9L0
	C8s12R30=
X-Gm-Gg: AZFdTZd/la0oiFGI4LF12N2ZgFJq77XQH3cjvxuTPJutZZ4VmGMHT2ufLPHS89C4An4
	5WiER54VTaOnUuu4oDRQBuoDGARjp17zzdAdE4TBs/oGrNEhMTF1acxes1YYOgXe6gPpOvtjMlV
	m3iVqMvV+THwUlXgmQJm6nzAZle+7U118tcZEQIdx5UIRrhrBndCGv2h5TFbJJcPlp3HWrN/y6+
	yqwKqG8c7xgafaBZWczfHBwsAk7ylIvmc44Rcjup6jFkGr6xFfQWpJNrDfxE8yljReUuCcpkIwv
	3p6+OkbUgyi1ricwn9Kii6DuqhFUBn9oVJjnULWmCRh7bTOPYEcLC5krRBFtxHhcD66JTqd26hD
	cPuw3aX5O1CboLt9UqVX2ujW6yMfmRG2107qsOg1FY1e5IXQDJ9bQO3r9ks+UvMHKJXLLhv11+K
	FlRqwWn6RjFFfBkxMWbuJm9nDGe8otaQRqjNxngj/f+kPqh5arnxXWNaTKTuhXIbirgRdwIJGlm
	zCyI6OK+tBTuAuYWV9gd5IABsBNTug/fGAqRnUMvXzQAmHzsn2JU6MRMVbTdtmx+Sh9mWxMbZkO
	mcj7VW75VTpW7bhvANLrmwzZxY5WpBgE/z18p2LD+qKTbn58Ihe2mDb9q+u6LNAAbfgDD93tUZz
	hLGpZ/RFEjqKDK5fkpC7cOHMHgyQFrvuiRvV3DwjEwveyDGI4Nqo7bdTly1hTnO875PaYOv0/
X-Received: by 2002:a05:7301:607:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-38b27a6d4e2mr25320594eec.11.1798326511189;
        Sat, 26 Dec 2026 15:08:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm89846075eec.24.2026.12.26.15.08.30
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 26 Dec 2026 15:08:30 -0800 (PST)
Message-ID: <2ac2c7bd-8fd4-46de-af77-130a1030db79@kernel.dk>
Date: Sat, 26 Dec 2026 16:08:30 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: io-uring <io-uring@vger.kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH] io_uring/kbuf: add consumption alignment for incremental
 buffers
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

With IOU_PBUF_RING_INC, each use of a buffer starts where the previous
one ended. For a stream that's what you want, but for datagrams, where
each completion is a full message, it means that every message after
the first starts at whatever offset the lengths of the previous ones
add up to. An application that wants to parse a message in place, eg
by casting it to a struct, then has to deal with unaligned data or
copy it first.

Add an inc_align field to struct io_uring_buf_reg. If set, it must be
a power of 2 and the ring must be registered with IOU_PBUF_RING_INC.
The length consumed from the buffer is then rounded up to a multiple
of it, or to what's left of the buffer if that's less, so that the next
use of the buffer starts aligned if the buffer itself is. cqe->res is
unchanged and still holds the actual length of the transfer, the
application rounds it up the same way to find the next one.

The padding is only charged to the buffer, not to the transfer. A
transfer that spans multiple buffers only has its last part padded, and
a buffer that's used up by the padding is retired like any other fully
consumed buffer, without IORING_CQE_F_BUF_MORE set. min_left is checked
against what's left after the padding.

For multishot recvmsg the header is placed at the start of the selected
buffer, so that's what gets aligned. The name, control data and payload
that follow it are aligned as well if the application picks msg_namelen
and msg_controllen as multiples of the alignment.

A bundle receive that filled what it asked for is retried, and appends
to the same completion, if the socket has more data. As the first part
is padded when it is committed, that would leave a gap in the middle of
the data that cqe->res doesn't account for. Don't append to a receive
if consumption from its buffer group is padded, post the completion
instead. From io-wq the buffer is committed at selection time and the
buffer list isn't known at that point, look it up again in that case.

Link: https://github.com/axboe/liburing/issues/1657
Suggested-by: David 'equinox' Lamparter <equinox@diac24.net>
Signed-off-by: Jens Axboe <axboe@kernel.dk>

---

Been sitting on this for a while due to lack of response, but it makes
sense regardless so let's flush it out.

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 6dbefdee8ab8..8111b8ea97d8 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -624,6 +624,7 @@ enum {
 	REQ_F_BUFFERS_COMMIT_BIT,
 	REQ_F_BUF_NODE_BIT,
 	REQ_F_BUF_MORE_BIT,
+	REQ_F_BUF_PADDED_BIT,
 	REQ_F_HAS_METADATA_BIT,
 	REQ_F_IMPORT_BUFFER_BIT,
 	REQ_F_SQE_COPIED_BIT,
@@ -714,6 +715,8 @@ enum {
 	REQ_F_BUF_NODE		= IO_REQ_FLAG(REQ_F_BUF_NODE_BIT),
 	/* incremental buffer consumption, more space available */
 	REQ_F_BUF_MORE		= IO_REQ_FLAG(REQ_F_BUF_MORE_BIT),
+	/* incremental buffer consumption was padded for alignment */
+	REQ_F_BUF_PADDED	= IO_REQ_FLAG(REQ_F_BUF_PADDED_BIT),
 	/* request has read/write metadata assigned */
 	REQ_F_HAS_METADATA	= IO_REQ_FLAG(REQ_F_HAS_METADATA_BIT),
 	/*
diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index e232fa264e82..c3d0745ad5e6 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -973,7 +973,16 @@ struct io_uring_buf_reg {
 	__u16	bgid;
 	__u16	flags;
 	__u32	min_left;
-	__u32	resv[5];
+	/*
+	 * For IOU_PBUF_RING_INC only: if non-zero, must be a power of 2. Each
+	 * use of a buffer then consumes its length rounded up to a multiple
+	 * of this, so that the next use starts aligned. cqe->res is still the
+	 * actual length, the application must round it up the same way to
+	 * find where the next use of the buffer starts.
+	 */
+	__u16	inc_align;
+	__u16	resv2;
+	__u32	resv[4];
 };
 
 /* argument for IORING_REGISTER_PBUF_STATUS */
diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index af375f7b3efe..69fca03cef24 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -33,12 +33,16 @@ struct io_provide_buf {
 	__u16				bid;
 };
 
-static bool io_kbuf_inc_commit(struct io_buffer_list *bl, int len)
+static bool io_kbuf_inc_commit(struct io_kiocb *req, struct io_buffer_list *bl,
+			       int len)
 {
 	/* No data consumed, return false early to avoid consuming the buffer */
 	if (!len)
 		return false;
 
+	if (bl->inc_align_mask)
+		io_req_set_flags(req, REQ_F_BUF_PADDED);
+
 	while (len) {
 		struct io_uring_buf *buf;
 		u32 buf_len, this_len;
@@ -46,6 +50,12 @@ static bool io_kbuf_inc_commit(struct io_buffer_list *bl, int len)
 		buf = io_ring_head_to_buf(bl->buf_ring, bl->head, bl->mask);
 		buf_len = READ_ONCE(buf->len);
 		this_len = min_t(u32, len, buf_len);
+		len -= this_len;
+		/*
+		 * Charge the padding to the buffer, but not to the transfer.
+		 * The mask is 0 if no alignment was asked for.
+		 */
+		this_len = min_t(u32, ALIGN(this_len, bl->inc_align_mask + 1), buf_len);
 		buf_len -= this_len;
 		/* Stop looping for invalid buffer length of 0 */
 		if (buf_len > bl->min_left_sub_one || !this_len) {
@@ -55,7 +65,6 @@ static bool io_kbuf_inc_commit(struct io_buffer_list *bl, int len)
 		}
 		WRITE_ONCE(buf->len, 0);
 		bl->head++;
-		len -= this_len;
 	}
 	return true;
 }
@@ -71,7 +80,7 @@ bool io_kbuf_commit(struct io_kiocb *req,
 	if (unlikely(len < 0))
 		return true;
 	if (bl->flags & IOBL_INC)
-		return io_kbuf_inc_commit(bl, len);
+		return io_kbuf_inc_commit(req, bl, len);
 	bl->head += nr;
 	return true;
 }
@@ -650,7 +659,7 @@ int io_register_pbuf_ring(struct io_ring_ctx *ctx, void __user *arg)
 
 	if (copy_from_user(&reg, arg, sizeof(reg)))
 		return -EFAULT;
-	if (!mem_is_zero(reg.resv, sizeof(reg.resv)))
+	if (reg.resv2 || !mem_is_zero(reg.resv, sizeof(reg.resv)))
 		return -EINVAL;
 	if (reg.flags & ~(IOU_PBUF_RING_MMAP | IOU_PBUF_RING_INC))
 		return -EINVAL;
@@ -663,6 +672,13 @@ int io_register_pbuf_ring(struct io_ring_ctx *ctx, void __user *arg)
 	/* minimum left byte count is a property of incremental buffers */
 	if (!(reg.flags & IOU_PBUF_RING_INC) && reg.min_left)
 		return -EINVAL;
+	/* consumption alignment, must be a power of 2 */
+	if (reg.inc_align) {
+		if (!(reg.flags & IOU_PBUF_RING_INC))
+			return -EINVAL;
+		if (!is_power_of_2(reg.inc_align))
+			return -EINVAL;
+	}
 
 	bl = io_buffer_get_list(ctx, reg.bgid);
 	if (bl) {
@@ -712,6 +728,8 @@ int io_register_pbuf_ring(struct io_ring_ctx *ctx, void __user *arg)
 	bl->buf_ring = br;
 	if (reg.min_left)
 		bl->min_left_sub_one = reg.min_left - 1;
+	if (reg.inc_align)
+		bl->inc_align_mask = reg.inc_align - 1;
 	if (reg.flags & IOU_PBUF_RING_INC)
 		bl->flags |= IOBL_INC;
 	ret = io_buffer_add_list(ctx, bl, reg.bgid);
diff --git a/io_uring/kbuf.h b/io_uring/kbuf.h
index 3073b686f9fc..c8d9a4fd2c2d 100644
--- a/io_uring/kbuf.h
+++ b/io_uring/kbuf.h
@@ -32,6 +32,13 @@ struct io_buffer_list {
 
 	__u16 flags;
 
+	/*
+	 * If set, the amount consumed from an incrementally consumed buffer
+	 * is rounded up to a multiple of this mask plus one, so that the
+	 * next use of the buffer starts aligned.
+	 */
+	__u16 inc_align_mask;
+
 	/*
 	 * minimum required amount to be left to reuse an incrementally
 	 * consumed buffer. If less than this is left at consumption time,
diff --git a/io_uring/net.c b/io_uring/net.c
index f9acced32e9d..0444516a5fb5 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -216,7 +216,7 @@ static inline void io_mshot_prep_retry(struct io_kiocb *req,
 {
 	struct io_sr_msg *sr = io_kiocb_to_cmd(req, struct io_sr_msg);
 
-	io_req_clear_flags(req, REQ_F_BL_EMPTY);
+	io_req_clear_flags(req, REQ_F_BL_EMPTY | REQ_F_BUF_PADDED);
 	sr->done_io = 0;
 	sr->flags &= ~IORING_RECV_RETRY_CLEAR;
 	sr->len = sr->mshot_len;
@@ -971,6 +971,7 @@ static inline bool io_recv_finish(struct io_kiocb *req,
 		 * append to this one
 		 */
 		if (!(sr->flags & IORING_RECV_NO_RETRY) &&
+		    !(req->flags & REQ_F_BUF_PADDED) &&
 		    kmsg->msg.msg_inq > 1 && this_ret > 0 &&
 		    !iov_iter_count(&kmsg->msg.msg_iter)) {
 			req->cqe.flags = cflags & ~CQE_F_MASK;

-- 
Jens Axboe

