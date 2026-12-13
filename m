Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199415;
	b=Q5iz88fB1xtKDIQoffqx252nc829lHrhDomRCgq8t62TylonlC34On37uaj8tBhYrCfO
	 KAo1cxgiU/aBQcAyfOyc2JD9x61l8j8tuptYqezdRxpm21Af3JaivwoqSfNKhk+F40Nxi
	 813RRBtBXvt7EBIa9yMNikFVYQrlrGd9JCRlmdT3g53du2UDyZx1P1VEYYzy98/T0kKWi
	 LSJOvZlr/FcQ0bc4YJyAEVNG4odqAAxigVtpygcQv2a8ewuJAqx2+8GZ0n819K0lL2AEc
	 4dGbEVCT57FgUu0Y5gkprGPljK0WzZk6WJ1daqswOnI87Wxm7nuITu9gR0B1ZZu4Frw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YOBJMyC9OfUQUlipZOJWtvIC/+7R/LI4jCQnK9zKyew=;
	b=KLIvWG22YRIwiDBN5MxmCXMX3g7vBa2co9nZXRbjgYUJ2dXREnWRn+YeVysjrwlcruwY
	 hMkfnfHy9Sg6zn/rcE8RN2N/k43FQGUqoVllmyH7gVC2zeY22OHuug750mvCd2+gC4Xm4
	 iuEjxqihcOe0fsxgGIYe42B7H9iqXNLQgP5rLu/cTPsK/wxVMGB7LAx5Uj88lEZtC8wxh
	 ki92Siy+zc0k5EnPS4XY6axqqTSF6VMfNb3i2VSqUVdKt0OyZyN+iJ7mqbd0RLMDKmK+C
	 aRXzlEF0jrJX9s77GLmntsf4ia8kVFQz5t1HmP681FIlraak0oybs14jQ281WBQn0/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iM4UGRln;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B46F606A31D
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B46F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=iM4UGRln
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86103aaac12so1310485a34.0
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199414; x=1797804214; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YOBJMyC9OfUQUlipZOJWtvIC/+7R/LI4jCQnK9zKyew=;
        b=iM4UGRln5AiD2vTWXe0gNSMYd2LcnQfUv4GKl09UB92d3Cc8MUeTQeMh9aC/9c5GnO
         HbqYyy1bt7ZzzxXufFj5qWVaGRk7IszQjXCmgLmVM+4fhpftON84ryhn63bF+ZDvqsnU
         yufddAV4Qw13kb8v3sTU6d8alX/hqdBXIcLSSXxBmZkwhygJAmTm/hnrPWnYLuF/Cvw5
         I86YkoFauChVIQLDZDx2UXB72BUzO/dwHoemoFeCWUfFBXfKQiPs6QgKWo9NDoPwJEvB
         aJLweGN4CybeQHqHhBLHfQIF3z08KmLrdZr529rPdCcd7YFtC3/mhPB6vBdAaLcIWUv6
         bYqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199414; x=1797804214;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YOBJMyC9OfUQUlipZOJWtvIC/+7R/LI4jCQnK9zKyew=;
        b=lN/tLMp38UDjmXM7gQusZLhJ5ozQyyEchoKaNOkIjkqrJGH6Ut88FniISApr0uS/Oy
         lnCVPg60QsAZQLJxhL6jAgiITO72A758uZj0sYV5ZEJl0QfptiQ4KKs9PvQz/vTvZZbb
         lXJtJds5iLhtfllueZ6JfqY4/f2l4m2mGOWqHRY7ruWgWXM6uX6Jq4dftxJ/rsHFUQhu
         /Ft+ev332KsTwwIRFCvTexcQXaOwtiNUXXKVV+x408IEbretkuCoFMimLp5DUxFCfGHJ
         BPMbIHUqbqWgYhzFrCEkTYGuQ29jJ8AR+g16Rn1LRsolceWydWmJ7L9CJTuNEh6eIp0A
         1JEA==
X-Gm-Message-State: APuU4Z/bVTueNdcEeOd2Y+10y3JzZHU21guK4RUcjc4CIUwQcDEHgjVV
	LjtmAh7jZQh7EmgTUpBJqb1Nyu8Z2xc+3GsTdxGuQ5tLsVcSUEGOeHmETl08he3A0Bg=
X-Gm-Gg: AZFdTZfG8jk6Ph+EQ4KREUHlHim2yTG+sT1fpGuQF2y7c2JvAYS7wab4pcgePDf0mZw
	5d7ISV4hhIqDw7WixRGx08pyqM2fOtzHy7poN1NoEKy37q9sYZuPmHeTY1y7y0dWWZvLjUmY86h
	K4U2WTtFjkbNl3BJLo8absBeX4uUr+iczcFWZhvL+uy54oc4BUAJD5K42O5aYDLEhVFgkE8IBPS
	gmlpcrYKCs9PynR7sJN7tcUsrpggK9PDUDCXO4JxSSfn3QOLVlXVpzl69tG9qNXdzKzDUhkxvAK
	wZ8laEAq0+OkafhyQoPRJpciK0yUGl2tN2atwU9wQeGATCIgnIBUURr8rqLhWQs18tTF1S+YxC5
	YKo9qQ1/kB1MKpNnMy255kAgYoyup217FPxye5DXSHx4Elh2QapE0nFebTMguAy4ISNhotSI/hN
	FOvdxlg/r5SrMvdq++Zgv2k1ToGg0sHIge5LUO5GgUdNdZPCCEUiwjaFz2ZujvnZvCvX3qBC+FJ
	S2GRPXK4CnWVHejHJ/gK/rk+PvqC6qW71ge1wt6Nx5vn30DtqeIOepbRtu1Cr3RcB4Ta+N0kXAw
	lrVXBnuxOfh1MCSmyVTz5hal2q9Kq4GJ9ZJa4jym7Or6eAmb2Ha+Pk8VziazO71HvTl2jmmYDUT
	viUjwqZKxdugScT6DfssGzDoi8AJSv5FUlaYy8Q==
X-Received: by 2002:a05:6830:230f:b0:862:a53e:6f51 with SMTP id 46e09a7af769-8646c53b98amr5313896a34.11.1797199414399;
        Sun, 13 Dec 2026 14:03:34 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:33 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 2/5] io_uring/net: recheck buffer exhaustion after bundled receives
Date: Sun, 13 Dec 2026 22:03:26 +0000
Message-ID: <20261213220329.2620146-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220329.2620146-1-axboe@kernel.dk>
References: <20261213220329.2620146-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Tomás Senart <ts@perfloop.ai>

Commit 493c207696962f0914aadeaf14ae6e423f34bfce upstream.

A bundle preview can reach the published tail without consuming all of
its buffers. A short receive into an incremental buffer can leave that
same buffer available, yet REQ_F_BL_EMPTY ends the multishot request
without IORING_CQE_F_MORE. A short receive can also leave unused
ordinary ring entries from a multi-entry preview.

Validate the empty hint against the committed head before ending a
bundled receive. Keep the ring check in kbuf and leave buffer
consumption and the other receive completion paths unchanged. An empty
hint left by an -EAGAIN attempt also no longer ends the request after
the application adds buffers.

This affects single-shot bundles too: with 8192 bytes queued and one 64
KiB incremental buffer, a receive with len 4096 now returns 8192 instead
of stopping at 4096. With len 2048 and a 6144-byte multishot limit, the
first two completions keep MORE and the third is terminal, instead of
requiring a new SQE for each completion.

Commit 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties
the buffer ring") also made these bounded receives end early, so this is
in part a v7.4-rc1 regression. Real exhaustion and other terminal
conditions still end the request. No CPU or latency improvement is
claimed.

Tested the bounded cases in QEMU with the liburing-based
recv-bundle-exhaustion.c reproducer. Bundle/incremental testing was also
performed in QEMU on master and for-next.

Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Fixes: ae98dbf43d75 ("io_uring/kbuf: add support for incremental buffer consumption")
Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Tomás Senart <ts@perfloop.ai>
Link: https://patch.msgid.link/20261210-hjct-bundle-exhaustion-v1-1-d2cb10e55d91@perfloop.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/kbuf.h | 12 ++++++++++++
 io_uring/net.c  |  2 +-
 2 files changed, 13 insertions(+), 1 deletion(-)

diff --git a/io_uring/kbuf.h b/io_uring/kbuf.h
index 95c9137550a7..ed28b7f02a6b 100644
--- a/io_uring/kbuf.h
+++ b/io_uring/kbuf.h
@@ -120,6 +120,18 @@ struct io_buffer_list *io_pbuf_get_bl(struct io_ring_ctx *ctx,
 				      unsigned long bgid);
 int io_pbuf_mmap(struct file *file, struct vm_area_struct *vma);
 
+/* Validate a selection's empty hint after committing the consumed buffers. */
+static inline bool io_kbuf_is_empty(struct io_kiocb *req,
+				    struct io_buffer_list *bl)
+{
+	if (!(req->flags & REQ_F_BL_EMPTY))
+		return false;
+	if (!bl || !(bl->flags & IOBL_BUF_RING))
+		return true;
+	/* Paired with the producer's release-store of the tail. */
+	return bl->head == smp_load_acquire(&bl->buf_ring->tail);
+}
+
 static inline bool io_kbuf_recycle_ring(struct io_kiocb *req,
 					struct io_buffer_list *bl)
 {
diff --git a/io_uring/net.c b/io_uring/net.c
index 6564d24e49c2..db693e150c03 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -889,7 +889,7 @@ static inline bool io_recv_finish(struct io_kiocb *req,
 		if (sr->retry_flags & IO_SR_MSG_RETRY)
 			cflags = req->cqe.flags | (cflags & CQE_F_MASK);
 		/* bundle with no more immediate buffers, we're done */
-		if (req->flags & REQ_F_BL_EMPTY)
+		if (io_kbuf_is_empty(req, sel->buf_list))
 			goto finish;
 		/*
 		 * If more is available AND it was a full transfer, retry and
-- 
2.55.0

