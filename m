Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254943;
	b=K65gcuzvwahdvoJ75vqWJBCwrn2oJ3BqKJZMad7ihoDBY8LG5CGShUjjW1T4xXHEb3+3
	 hQ8baO0+EQexJ3V735jiE1PdA4+BcZpsR44MjiWSCrTk8auuw/bEK1m6HIr/31ZOUWdCO
	 4oo3UqZZVk3VFrJ2qDDTgbpL0vbRanavIWRvwY3pewggPYmxy2Vf0CGmiUoXImrlZfHe1
	 Gk0Ul6IYnkpBSUIEy36gQ92P48FjceRZRndW7b+OYesH8ZK9g3bHsvZeism+HWe/Yi6wT
	 lQUfHzGZb5BY7rHr2Nv6o/hkmn4lLfZTvGzbSvMUuFvyVcRSAqVrPA/or6fdQCtijUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254943;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
	b=ABYnPbyBtAU8NQnM1/ifyy+bRVU9EFxG3tmxi75EtYUUzQZwlbIMu8Eqwy3CAhcExcUZ
	 3ov+qWnvKOZLT8j0m+tXGjc2dgtV4Yu3pxPEZ/A1HWbPrSPggOf5lzRWBKQJMfCOwhRal
	 CeG/biUzGs+vLspFgfBT3G3Mi/iwNWULkxEGMBTXoqzVzG8NjQaocHZmwIYAXd4nEL/SN
	 7PAyTbrb9IjeAyxHKGkQkIC4kuwEhQoJDO/O6VvdsPtqPrrdDNQBeqzjX8W4hYO2xSeZv
	 1IxvLq7zHdn4i0dFiaNzo/xvuceGIkQqihCBbWrV4SbRsLV6HcOAFLwQKdERM1upirA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TLYmbZGi;
	arc=none smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E18606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36E18606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TLYmbZGi
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-483a66818edso1970930fac.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254942; x=1798859742; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
        b=TLYmbZGiX/wiUDbXscf0txpDlMfsHbpF91tbTVz4ALCaPUCBOEFcz4K5PZIHuFK4Jz
         fPKJHFzCVJP9z5V2q6dMl4pLtTv+BH/83lPM4SMRUODZvpncGCXvgdTQnUF+F5f9p3KO
         IFhWpN2+ErLcBCYOi+XcLig7T6/h/8vcYtyKwNl2QzSwypMEbEB+O51Rm2Nfq+LzW/gI
         voqO0lMsb92wu5BjRFnCGC/UprDGvC4efZHPtS7nHnpZUcJYjLdBQkrABwGdkD5sEyDu
         QENHOIv8MdeuH3SLZAcCXTvC0Czcp3BhNZxisYeA+ByiowR8w0QAHWBp5mdKmgJ/oD75
         rhAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254942; x=1798859742;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXmxaeZLXUUiJklyYPHpO+nlUJEKgePO+kpV4K3p+qI=;
        b=yA+dmbS5k61x7Ab7gQiWYbFxWeQRYsJ/fozQe/Zd7HnX5KmJGpIVYvZqyMqAAVS2JY
         v7xYVpI8OmCzCoYyoy1JJmRlJ2Z6caCqibeFgGnWjRVCmtLc7XXxzPytg9aerW0cb8gr
         WomwHttkru55scnk9Y7dSeFfILylsjtCJNyp+H62YO/xIXvF7wPJDsR0a0wvSKVQn5Yv
         V8S1GLwNTyP+NzUiYQZrbFSVnzE934LF+8nS4Y8SKjqecg3/iGlWQKFexMi0cD0vduYy
         ukFbmljQccSsOUjDv3HLoyA1MrZnpsbQkCfSHCXTick/XXkH69Js/f4Qhh7c3mLXtxNW
         IMiA==
X-Gm-Message-State: AB4q+uGEX/VLHNossv8dToIw+Fux6lxqGOFZNAZrJY5PIKO8QIMQu95l
	VQIcX7qrie1TrhskNT4nfqNModNY0aTGbsH4NZ6Cqfdd31RqAWIX1rBWxy4C88ISb8I=
X-Gm-Gg: AZFdTZc4wAPDvQ1E57c9nL1Xb8m05NZY/foClqdeyIvEbg9a/D7uYdbHnYrOBSzCxnh
	fZM6q00gyGmnustaZCplpXuziufS0GrXnhEASSz4xaWC4f/rsB6plFOkESBciBMtsX9gX5WpH3s
	F2bmnQI4F71D4b0BCWSI1qBNd03Vt8B5fguxeJo1FtWHsKiOLoFk9rr6CM9RrjVP9nJo76xWec9
	Bmgos6H4ZqmoZOzY78aKajxZFixCtS8hTSOAIvlsOfsXOgQFVYx3oNldvMV+PZ7S9od9NpCu7EZ
	1sAXvlQ1ULmmIeA7mp9ZGgYw5V8DpHbebeLC6IKD9fZeQjLi6ixNV+lfRZD8epObs3wCyZUM372
	4qPn6ILRLpcCo35HMQywUSmdhfA+2X6AKFKrCfwgtVlNLP/OhAMcCyDNvBWOzEfiCvAPZKx+xzC
	hHm8lMqMFL01tRrsRedYhqqN9VZE2KXvC20n8Ci0xRks9xDi1l+W/rqKJ4+bTTDLAkQcKqhAT4p
	4TosZCuHHjICRUGY9UrwYyDupvjK00SY+VLx8CQayLefkiq5n1H5t0tyLWYF6CSdaDnfJbwIz9I
	mwxcugtEjzdECqGcXTbxsSI6sHPlvJ0zpJJR8sXqz59xJQu0copO+bZTXBA9a7c5CEo+XTqxein
	fvR3Gl2+0T6oKWKWAoiaDPo1nrgFjAb1QkmPv87VN9jHbAhGDqFIVKReDgA==
X-Received: by 2002:a05:6871:441a:b0:518:7dc7:fd42 with SMTP id 586e51a60fabf-51a787d87fcmr11383553fac.49.1798254942171;
        Fri, 25 Dec 2026 19:15:42 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:41 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 08/17] io_uring/waitid: don't copy siginfo on cancellation
Date: Sat, 26 Dec 2026 03:15:10 +0000
Message-ID: <20261226031519.3145372-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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

