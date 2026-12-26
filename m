Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256579;
	b=vD9oG9HpFhjHzZ3fXrTtYkkgYpZtEnr5RWKFaRWpFgizL+BfS97rpQgsFh2acvsyJUeX
	 Tif1Jcw0XNyEhCA45cqwEXZeoCQpjs4RI73e4t4sKvXxMrD1RpJfUTvcmec7uyRObEN29
	 u0JuBU6WAXDjmk/ajHy1Ag8TD1kX47f1a8/kkXTqp9AYsocQZj0VOm8/hSHIdgLtw4GIT
	 E0WEaJSLPzB2efJWE8V7x1BopfjYrc+F4BDj6vmUTgeSH0Oh/juJ3ToWe0OQL2jC3sx9+
	 jwm8q03WHZtI3dfMNJnbAAWMwpmOBbPZ4436KYHH1oXmsZegwbMFli+wSyeqVHxq2pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256579;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
	b=XoyJtVk0EqW4V3fALp5VoLihn+jwEQRQxXIXTgBOLE/AcyhQstaUJ7P+WiW7LN59DqX6
	 og7S+8tjnZY32axrOxDG2gZY29GPsTbi6nW/YKoiwF91yz74fxjpygrimOGX5+pVI1dlq
	 Xd8H2M3lwF1rpQtdkYtaWKc3YQgMHpmXRk83xM9rWyGrWv/NNdUr6frneRF7uap5RWbZQ
	 Zpv7e15rcnD8e+aBHANT+KdJ/CfwgFdfoFgVWJsoK1A+k9f2LzIf7EwgsRFUYEjPVqFTL
	 4VXHN5qcZbMiGdAJeaof3BBJ5CS62jBPg1EBVfVHyzPDqXldCKMgYu2FQVBgiMQ2DxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PdicO8se;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E827606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E827606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PdicO8se
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-866bd3192b2so774864a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256578; x=1798861378; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
        b=PdicO8seME5CaWpx1PY7NJw3Pdy8Iq5AmOGA988wMpTV5LAaQi3pBEQQZDhqIwSRp0
         GKPWkwye+Io9WCWCTgwf4NyuUDGwSTnDMwiNC/aZogoaZ/jPuWrTbXRfGRC/VD6HiVao
         CrEKxGR+tk48rNTRUBfv6K3buN8QfOUkgvGTbwxhUsVvYhICijVOUSynRbcBw4z/tvbR
         XznAh3arciTscMl53C1darQfTqoc9sMb6yFtbRAdCTMKjbr20EE28dB8kYeI44ZiahzD
         LfKsThzSJbzDLHAw3g5JjcxY44a66ZWqlKgyANF1EorMnmXm0i4AJ8EKgDzB7w+jmCEA
         rxZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256578; x=1798861378;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
        b=fMbcy4cCRNnEReIoAPijmo3yhC77RHLsxzMRwvIlTDFKypV1asbvCTC9w3RXBiVXeu
         0JxSnxsUsgsfcqxE0DeQfgyFMyo3PnaCoelM3gUYEhnc3l9Tkp7f08QtSnS22tqWYi18
         nOiLyNKOha4BIeSuxFEsn1rR5rd/7Po0TedUR0nE5mJgSAiYBbUh+i7jRGY9FMQWwtrM
         IlAs9OuVQ2mnfiWjgQwG4nLrgwUvFYsXtQo1mK96adjJ7yJVWAy82j1Xo+vqeRnI47MX
         Qh2iXOiMVXhbCQQppl3gTgpldl+Qq0Fdgvpbg6RCik3EMjthzYQITMSQddsYPReecW0F
         sb/A==
X-Gm-Message-State: AB4q+uGl58sgxN2Apv1J3AQlwXhwvbf8visqBh3Nb8uvuJV9/0xoXSWp
	g+0C0HqKku5Rxlp/h4PzMJbYWV7dU1TNe3h8mT8IQqVL520y8tdVXB7ashkf3euJSRY=
X-Gm-Gg: AZFdTZenuyg8tCtTywNeZ7qqWBzEDL0Uy+GOWXZJFb/5yX9P7jmmAsTrZlZiptn5Fov
	HcpJ6IB1tSd+S//xK9A0MYSiegv/KooxayNW7ITxRD2B47xP3tiXWn6wYu1gA5bsDcsLb96racu
	aThqz+BD5lw8ZgbAmglnm94jmd5J8dkRgHVmUUM0WaKafmXa0oNjgCKPcUjfRURPdxkieUbpXFO
	G8Zt/VVkcMXsWPazZmdt1TPki89wWVPAacm4HJ1QryGlu1F4thMNWL1ZotDJMNTZNNOc9jh6pDN
	qbRn41rfhuQRLNEUD4HsnqTtK1rkl1stwNXdnAvshWITIIYO1Fnp8dnJ9b+1nqDSR1+72QFRjEF
	AaLLtOvA4wmNMYvS65im5m2PAHyqgGTMOlSIWARomPJCKAOg12Al11RYZSbn9OEb8FLIBagJevg
	GE0Df3H9j1A409HwE9m/A3xQs4Jl+BkWTtbPcPMWlwLLUIPkO3knJR2TaV2W5Yug5c+JLlFnpzx
	Q68uXXekpkHPu/iRKQRDN3WD9niWCtDFUgUZEJeLVHJRPmgF0uBbSKJD9V/DfeeVnmS3nZat5dp
	y5mH0atk9fkjh5GnB9bnSAyLVr6p4K9h7jXJUSizZJtzqQgHCC0EdO45klZqGnjqHP3p+Us2mmw
	x67MaJVtbb/5zRSz8ZqPiHzoPK7Dyawm03F6fLLpo6mWMIOMT0jPwvJ7ppg==
X-Received: by 2002:a05:6830:7198:b0:866:b1c1:6d82 with SMTP id 46e09a7af769-866b1c16e41mr6140034a34.4.1798256578200;
        Fri, 25 Dec 2026 19:42:58 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:57 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 12/24] io_uring/waitid: don't copy siginfo on cancellation
Date: Sat, 26 Dec 2026 03:42:19 +0000
Message-ID: <20261226034232.3326424-13-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

Commit 6a2bf82d9143a219769b077111cf948a151c3f2d upstream.

When an io_uring fd is shared across processes with separate address
spaces (for example via fork(), SCM_RIGHTS, or pidfd_getfd()), canceling
another process's armed IORING_OP_WAITID request with a non-NULL infop
pointer via IORING_OP_ASYNC_CANCEL or IORING_REGISTER_SYNC_CANCEL writes
24 zero bytes to the submitter's infop virtual address inside the
canceling process's own address space.

io_waitid_cancel() calls io_cancel_remove() with io_waitid_cancel_cb(),
which invokes __io_waitid_cancel(req, true) -> io_waitid_complete(req,
-ECANCELED, true) -> io_waitid_finish() -> io_waitid_copy_si(). That
writes six zeroed 32-bit siginfo fields to iw->infop in current->mm (the
canceling process, not req->tctx->task), and __io_waitid_cancel() then
immediately queues -ECANCELED via io_req_queue_tw_complete(), discarding
even any -EFAULT.

Skip io_waitid_finish() in io_waitid_complete() whenever ret ==
-ECANCELED and free the request state via io_waitid_free() instead. This
matches the existing no-copy cancellation paths in io_waitid_cb()
(tw.cancel) and ring teardown (NULL tctx), removes the now-redundant
copy_si parameter and cancel callback wrappers, and leaves normal
completions unchanged since __do_wait() never returns -ECANCELED.

Verified with scripts/checkpatch.pl --strict, W=1 builds on x86_64 SMP
and UP configs, and a paired QEMU test covering cross-process
SYNC_CANCEL and ASYNC_CANCEL cases alongside normal waitid controls (a
reproducer is available privately to maintainers on request).

Fixes: f31ecf671ddc ("io_uring: add IORING_OP_WAITID support")
Cc: stable@vger.kernel.org
Assisted-by: Perfloop
Signed-off-by: Tomás Senart <ts@perfloop.ai>
Link: https://patch.msgid.link/20261214-byhh-waitid-cancel-siginfo-v2-1-37fe34ef9997@perfloop.ai
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/waitid.c | 28 +++++++++-------------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 986fb46639e8..de130a586141 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -126,7 +126,7 @@ static void io_waitid_remove_wq(struct io_kiocb *req)
 	}
 }
 
-static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
+static void io_waitid_complete(struct io_kiocb *req, int ret)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 
@@ -138,7 +138,7 @@ static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
 
-	if (copy_si)
+	if (ret != -ECANCELED)
 		ret = io_waitid_finish(req, ret);
 	else
 		io_waitid_free(req);
@@ -147,7 +147,7 @@ static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
 	io_req_set_res(req, ret, 0);
 }
 
-static bool __io_waitid_cancel(struct io_kiocb *req, bool copy_si)
+static bool __io_waitid_cancel(struct io_kiocb *req)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 
@@ -166,32 +166,22 @@ static bool __io_waitid_cancel(struct io_kiocb *req, bool copy_si)
 	if (atomic_fetch_inc(&iw->refs) & IO_WAITID_REF_MASK)
 		return false;
 
-	io_waitid_complete(req, -ECANCELED, copy_si);
+	io_waitid_complete(req, -ECANCELED);
 	io_req_queue_tw_complete(req, -ECANCELED);
 	return true;
 }
 
-static bool io_waitid_cancel_cb(struct io_kiocb *req)
-{
-	return __io_waitid_cancel(req, true);
-}
-
-static bool io_waitid_cancel_nocopy_cb(struct io_kiocb *req)
-{
-	return __io_waitid_cancel(req, false);
-}
-
 int io_waitid_cancel(struct io_ring_ctx *ctx, struct io_cancel_data *cd,
 		     unsigned int issue_flags)
 {
-	return io_cancel_remove(ctx, cd, issue_flags, &ctx->waitid_list, io_waitid_cancel_cb);
+	return io_cancel_remove(ctx, cd, issue_flags, &ctx->waitid_list, __io_waitid_cancel);
 }
 
 bool io_waitid_remove_all(struct io_ring_ctx *ctx, struct io_uring_task *tctx,
 			  bool cancel_all)
 {
 	return io_cancel_remove_all(ctx, tctx, &ctx->waitid_list, cancel_all,
-				       tctx ? io_waitid_cancel_cb : io_waitid_cancel_nocopy_cb);
+				    __io_waitid_cancel);
 }
 
 static inline bool io_waitid_drop_issue_ref(struct io_kiocb *req)
@@ -221,7 +211,7 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 
 	io_tw_lock(ctx, tw);
 	if (unlikely(tw.cancel)) {
-		io_waitid_complete(req, -ECANCELED, false);
+		io_waitid_complete(req, -ECANCELED);
 		io_req_task_complete(tw_req, tw);
 		return;
 	}
@@ -252,7 +242,7 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 		}
 	}
 
-	io_waitid_complete(req, ret, true);
+	io_waitid_complete(req, ret);
 	io_req_task_complete(tw_req, tw);
 }
 
@@ -354,7 +344,7 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 		 */
 		if (!io_waitid_drop_issue_ref(req)) {
 			if (io_wq_cancel_seen(req, issue_flags))
-				__io_waitid_cancel(req, true);
+				__io_waitid_cancel(req);
 			io_ring_submit_unlock(ctx, issue_flags);
 			return IOU_ISSUE_SKIP_COMPLETE;
 		}
-- 
2.55.0

