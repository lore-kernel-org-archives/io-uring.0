Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254990;
	b=XMh7k9JIucS9Q9ykwfz13bxBtIvRPYtIvzVn0/nXwMJC+T9KyjxWeUT+qeqZWXGqZ5Gu
	 lWyRFb2BYeJq/YekD/TTtAkjcn56TJSk8hsizLmZD+JRmVpYE73EWcD222ckgA8GT8DYk
	 LD9taz3R7TE0NOUb8/PyXEPoO8CB4ni/q92c7xnCiRiYWcS3HzTKnAy1w23R+6l+nWhxG
	 ++nhxWcbAt2pcb/oO5yCANRbDhf5k+Huq5OWOPllRWH5cUDtzZqpT8G2/+SNChT4urThy
	 JZ1DyEOkn2w4k6hsVi3ywIoZWHzpx82F35te/3fU9MqlVA3nTWhscBlRewzmdYi42hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+k60OgnkVc4xLonFCbGZZNClGYt3IsjCUK1N4ZZNoTo=;
	b=Zlj242Nzu3j/KvUYot1iCxv/yBGHjpe/qSLfw+ItFbGUfIX34SJ74AeyfEaD1U7IT7Np
	 DiMMZ283AJVI8C9a0xS+mq6CINk4FhSuOPzXSol5+1spver6AxvnO0HQQqwNigT/87C1Q
	 e/eghDx4SCX0bF7zIuOStSKWPUbTD0fZzB2RW0HqaGB40Eb4bJTPXEwg05lPLW4MFR70o
	 fsDlCmbbwJg0I6dZdBzI6IzNKPVuI3LzzYZLIw5PcRfmaS+hqPBzINlOG0O/Xb6wp1Xw+
	 bocLARFDYx9CljzD90pZeGmv1M51GNwW7C0JGe4rLhKJiC9VY8CT05qgc/jQxmfC0fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kARsnj1b;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FBF606A321
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4FBF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kARsnj1b
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-865799869e1so2668806a34.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254989; x=1798859789; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+k60OgnkVc4xLonFCbGZZNClGYt3IsjCUK1N4ZZNoTo=;
        b=kARsnj1bHZdpI+N7/HttQDo9OlRhZ6yzikf4qePYcvwXMreN+cJiM3Skn3EgWvaFHJ
         6ZTszYfw7qejw6eh9DUo93hqRn+K0jx+psKETU6Us3IA4haYG93RfYhisjVLaiYtSZoh
         6INd1pJWiK3/RcYnTHOl+ErVjG9SdqWU4lN0+p4Bg3BB8Lbj2bvyPppE4U2I8bR3y/Z/
         CWa2PdNjYExTlkslfBnFwcSiLsi2tlXVECYru93ULH5NR1dxtp5LgA1J6Ogb8o28sxTf
         srFoJPDt+IrqXsNZFecL24ReMBNP5YwRaB5yjVjh2289vO3xbJOhMiOpStZ7dE+XUhPr
         amnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254989; x=1798859789;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+k60OgnkVc4xLonFCbGZZNClGYt3IsjCUK1N4ZZNoTo=;
        b=b9joiTaRTcz7sW+ByUQF4Ic9YKasbYLnpg3N4WtqCsAquG5gMKbmsiN/gJYxpaIczx
         oj/NVxyLzlhZ0nZrsmqoWCKr9rfkUvuE2FhtitCx1GSzboz31Zor1mlr9PPiIcdhH+Lk
         SVjq9fd8CvxqoLEgNOk+3GMUa3NUlYwabpRYBFkdhm28JlDmH7pnkib8RSGO1lS4P1E4
         UbGaTE0jKkYD38tQtNoS226HqA/HGAUybiDzj9LNp8LQFVw2Tx3Px2eWVfqVUN2GH48E
         jiAjlm2t5AfaEUVuLPBsc6lWgnuTAe2G/Ks98UiYffwWH803p6B8IpCqJyD5HwDY9KYt
         8Pag==
X-Gm-Message-State: AB4q+uF+HUzfUGFmed82tMLXwt/hIjkSAKFpLtIzyaL3Nzwg0itXBCc1
	tacArSUznJmSX66bwHfk2/SVy7cmSH0FZymmLjB1T+NYb8zEbznOh7WFJugpIQJ2Rkxf8Z27MwI
	+qtIXdcU=
X-Gm-Gg: AZFdTZcxCIS9acyEdvuxShNOTaAPbCN25zZZkeyD97Z0yyQ/44MN0qKasNJoPatzH66
	nEsywM0GMrssL7SGrQ9MBPQuvG6YpowcX/71pHsEE3HWaHGD6vpERL0eOnqYouIicBMCbTZjhyR
	t3nKPqW/OvvVB/9B+40J6CkA/o3X6EZ8HXk6/fSZvSprYJkpqE/LMOlNwaSvBoizGrPtIVhXJeh
	NI66Acxou7eLL9TfK39eLZ9uKXSENnG8h0O66cnpRtbiL4Swffub+EqS9irBU/5yUOLvdG/kxLr
	F6h8ZjGHi0eeMp5P9WDixsbA4/T3zauKKA8oVhJ0X7lq4O3aSWxiQbrz8yyUp/OXnR5MXOsVPoT
	jnKyKe3KqENqGXRY9En2K40KNVMa0YN/ROMLL5L/TKaNZAXxh9op6AKvG8EyXNuNe3+RhBB5YQq
	DpmSy3D0tzufphxGzaMA0eA2cInxCHCkJPYK2k2UHfREN8K/pXGVq0w68152mMQ0mOmRw0w9YpP
	CoLHHgoLiuN4tlEVlC14ILK2ZFrqJhVXTKDflOXe8gE6uGGOHMXrkp6aAZ3iMuP2OBk91zSugMB
	rmZTYe//xxpg8J+6Mvk4BjEaLGv3VY5ZHhQxcWBH+0Pa363xJklWcNDE9Tis4ouxGa2Uk3tfuNr
	q2qFpyimAtB3cRzRltQUH+lWgBnfY+9tR+Y0OD5VUR2hqTXpvGmg65JXsrA==
X-Received: by 2002:a05:6830:4388:b0:846:7d51:d9d7 with SMTP id 46e09a7af769-866840b5558mr11703283a34.28.1798254988926;
        Fri, 25 Dec 2026 19:16:28 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:28 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 10/13] io_uring/waitid: don't copy siginfo on cancellation
Date: Sat, 26 Dec 2026 03:16:06 +0000
Message-ID: <20261226031609.3146085-11-axboe@kernel.dk>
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
[axboe: 6.12 has no io_cancel_remove() helpers and no cancel callback
wrappers: drop the copy_si argument from the open-coded cancel loops in
io_waitid_cancel() and io_waitid_remove_all() instead. Task_work
callbacks take the io_kiocb and use io_should_terminate_tw()]
---
 io_uring/waitid.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index f783ca1b4c19..75af9be8a6b0 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -132,7 +132,7 @@ static void io_waitid_remove_wq(struct io_kiocb *req)
 	}
 }
 
-static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
+static void io_waitid_complete(struct io_kiocb *req, int ret)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 
@@ -144,7 +144,7 @@ static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
 
-	if (copy_si)
+	if (ret != -ECANCELED)
 		ret = io_waitid_finish(req, ret);
 	else
 		io_waitid_free(req);
@@ -153,8 +153,7 @@ static void io_waitid_complete(struct io_kiocb *req, int ret, bool copy_si)
 	io_req_set_res(req, ret, 0);
 }
 
-static bool __io_waitid_cancel(struct io_ring_ctx *ctx, struct io_kiocb *req,
-			       bool copy_si)
+static bool __io_waitid_cancel(struct io_ring_ctx *ctx, struct io_kiocb *req)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 
@@ -173,7 +172,7 @@ static bool __io_waitid_cancel(struct io_ring_ctx *ctx, struct io_kiocb *req,
 	if (atomic_fetch_inc(&iw->refs) & IO_WAITID_REF_MASK)
 		return false;
 
-	io_waitid_complete(req, -ECANCELED, copy_si);
+	io_waitid_complete(req, -ECANCELED);
 	io_req_queue_tw_complete(req, -ECANCELED);
 	return true;
 }
@@ -193,7 +192,7 @@ int io_waitid_cancel(struct io_ring_ctx *ctx, struct io_cancel_data *cd,
 		if (req->cqe.user_data != cd->data &&
 		    !(cd->flags & IORING_ASYNC_CANCEL_ANY))
 			continue;
-		if (__io_waitid_cancel(ctx, req, true))
+		if (__io_waitid_cancel(ctx, req))
 			nr++;
 		if (!(cd->flags & IORING_ASYNC_CANCEL_ALL))
 			break;
@@ -219,7 +218,7 @@ bool io_waitid_remove_all(struct io_ring_ctx *ctx, struct task_struct *task,
 		if (!io_match_task_safe(req, task, cancel_all))
 			continue;
 		hlist_del_init(&req->hash_node);
-		__io_waitid_cancel(ctx, req, task != NULL);
+		__io_waitid_cancel(ctx, req);
 		found = true;
 	}
 
@@ -252,7 +251,7 @@ static void io_waitid_cb(struct io_kiocb *req, struct io_tw_state *ts)
 
 	io_tw_lock(ctx, ts);
 	if (unlikely(io_should_terminate_tw(ctx))) {
-		io_waitid_complete(req, -ECANCELED, false);
+		io_waitid_complete(req, -ECANCELED);
 		io_req_task_complete(req, ts);
 		return;
 	}
@@ -283,7 +282,7 @@ static void io_waitid_cb(struct io_kiocb *req, struct io_tw_state *ts)
 		}
 	}
 
-	io_waitid_complete(req, ret, true);
+	io_waitid_complete(req, ret);
 	io_req_task_complete(req, ts);
 }
 
@@ -385,7 +384,7 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 		 */
 		if (!io_waitid_drop_issue_ref(req)) {
 			if (io_wq_cancel_seen(req, issue_flags))
-				__io_waitid_cancel(ctx, req, true);
+				__io_waitid_cancel(ctx, req);
 			io_ring_submit_unlock(ctx, issue_flags);
 			return IOU_ISSUE_SKIP_COMPLETE;
 		}
-- 
2.55.0

