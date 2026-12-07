Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681690;
	b=JQdNzbY5GTtedZQ2dMhXwjo0e18kSnwgLw5zrYZpyexxerUKrm6NhjRvOXAz5QA151Jn
	 lEJPf1l3iIPznsZVsbiA+yh+Ztg0uXlPsxQD74zWBVL/r/H9lkHm2esLlsLhTmiSuVEne
	 w8CUmqunyR4ovwUvmI1PGggpBlXkkWaPG395zi7Z8y7KWKH5LJSoAd05clkxeRpVWDWUK
	 //PIsaNa5OcEWWya0FcYm+9Bt/O9fyslwvyHD2vIabpdfg67oGjQCrn4MrhWZhYFU+ALr
	 cSVd+7KNDTWjsSB/13A3oJH5/L+BTwdSgZSzlK/BP3t4LsyDOLaz+tB0hLeoU3zyY6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ANbvwWLKygS5m5RRMG72XKpwiyRH5fFXt2NI9y37Dcs=;
	b=K9wZQTpxefD0Fh/0N8xUKJBf02iPA2ip0eUiFEIRrfLEmyVXdWoOCq5TLiPe7RskR5X4
	 UMLrm0c50jxerONmx0jpMDJAXsp0Cw5D58XADhEcj4xeogOfg49pQEEgS4QvikeTREPyr
	 3ZKZ7O0Y/OIC8/qyhqrUfDjLLg9F6/AmXKT13+8Fa15SBlWU9sgVbnrj6qhPXnNYDPhaM
	 ErtzCWFlhxm7b6TG9NFxOLIZJY4YLLrA//5zlfRQlTwrqr0wn0fMwKbF1/b4QXrpBk+2h
	 nqnZRVzjU1pOPW25I/hQ80psyF4jlu8TXWxq6/LcL3Jc8K2/hZNmP9Ud4Nqztal8j+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Dq+MJmcY;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B27A0606A330
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 22:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B27A0606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Dq+MJmcY
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b5d60183f9so199057c88.1
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 14:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796681689; x=1797286489; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ANbvwWLKygS5m5RRMG72XKpwiyRH5fFXt2NI9y37Dcs=;
        b=Dq+MJmcYdVClRM1rbXCB7FLg1LcuPEZQZa7vylhaeOMp9Jb4PFVOBrT8tMtG+MBlLQ
         jN2sfRAIxm9PsQAtmguUIleUNzGQmzlphtqQq/Sqy74sy1cR4Kfl7oDKQhh1inLE7gSU
         xczt3971VFdRoYKvKwwa0COzW6lyPRsfhgBeD4Hc4PtXHKQjaAFZLiei86KBda8XOlBx
         h/IxOcXcCh9vpQ3AvnDeZ/iKxGe5SKOr+N4Oz4W6lIilxrZl4m4pbMRje//pedkbBNzQ
         mUINTETkLKANm6tJVj0dtB/ZbFcQkXffEQ8qROKjgfwAcOiiE0kuVUhvSKeh90sxSETE
         x5eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681689; x=1797286489;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ANbvwWLKygS5m5RRMG72XKpwiyRH5fFXt2NI9y37Dcs=;
        b=eoKPo4Q7poWbM4titi6HqkFtsSTlf52E597cxtKKoKNeJdrW+1xOpLS3DMNfLjSpIK
         /sW8Z19m4borqVmb+AxFM5IUFrWyImSbx2g4g6tPam0+c4ANVzzVO2ISdiLrsjcVAbTO
         lLY4dqMmQfMEPH9MMCJ8ai5raJjgFLP0rbQuGm5RGuxnwQti/1J20NjoliDD4FKYILNf
         YWA02RSwSLKPnXV8xcKpmCIfBVIuclvF1ByJ5hFKRgRhMebrP4LCzcRztV50k/MpysnO
         Uc46K9uxDS5gReYQgpVHs2TuyDqTjsGLYoUV5sejb5UhaLbJfcWtsEm/A3NQmcrJPEaW
         ybjw==
X-Gm-Message-State: AB4q+uEEcq0a80t6YjqYnxEriCq/kFhyBIH0WFac5NuiEbOREk21YNXc
	1mdgUf2oPq/cwaEbxwWqaXZsiFUThYu+O8iHiIJmhqtslem3VmCiT/HeumEnDDBmKiKVY/fbM96
	oOhJd48U=
X-Gm-Gg: AZFdTZd2EHOqd7E6+zP9eXK4Wso0JTi/zrM+BnKPdpcfqqdZs51lSAdLUaT4JLnkktd
	pj35ZZgTetGfG9+n9qZOAN8vmHMDBSCQetKT1uFauQtEDsVj47WrmAMbu89Bc+intd2hJ36CLTo
	MC8ZkoUbLI4QWot2AY7/Nq+YqIk4xd8jlIfrBaFEIwcbhzU9da/yZsZx3CTQfq3t4Mzg9mUZmRL
	CTflcj+6zZmssYV0Bd6CV+w5C/LF8aXFKq38vLDXsUdNYm0wQdJVenyfMEL3EvhI1BbzeuNBj0O
	SX5dVv5KH69tHP9ltCAOYwiS+Te4pBhocEUX2i2qEHZ/ay4St7KqUjlTZSZ3USoSzIeEJ2SBTlK
	P9OssmJeKYURjffO7pMt8BAnWqqFciIG3lD+Y/S8hhJaVZ/PKYxLMEK25O4URA1CUMmSeluXIMC
	oZOJroGmLhFx1Jda4sOVWb2fxPtlVHU/aEfkEkeq3+fL79Z57SlklQg3koeuz+gydQ+chxuJ2vL
	vzjL0t1z8WTHkIadDsRz+3ZVIEy2+53BLFm1PU4W+rnY0vP381pd4Ku+dNC2zHDvWkdnldsD1hJ
	cJlEWdD3Bh5uwH2vK7+fngGOiP2uyLMH0rStZx1xAdzqrOo69Qc39XfodaqqglfPYCJ67fI9vyP
	cNu3DJod5LBT7kW4l1Ex3InaTGYnAvqpIN4Q=
X-Received: by 2002:a05:7300:b214:b0:380:f32e:d257 with SMTP id 5a478bee46e88-387520b0e11mr15709362eec.13.1796681688648;
        Mon, 07 Dec 2026 14:14:48 -0800 (PST)
Received: from m5pro ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm50235987eec.19.2026.12.07.14.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 1/5] io_uring: split the no-wait case out of io_cqring_wait()
Date: Mon,  7 Dec 2026 15:13:07 -0700
Message-ID: <20261207221437.311540-2-axboe@kernel.dk>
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

For a submit-and-wait, the common case is that the completions are
already in the CQ ring by the time io_cqring_wait() is entered, and it
returns right away. It still pays for the full frame of the wait path,
including the io_wait_queue setup and an RCU read section around the
ring pointer.

Move the wait proper into __io_cqring_wait() and have io_cqring_wait()
do the task_work and overflow checks, then look at the CQ ring and only
call into the slow path if events are short.

The RCU read sections around ->rings go away as well. The ring pointer
only changes through a resize, which requires DEFER_TASKRUN and is done
by the submitter task, and io_allowed_run_tw() already ensures that is
the task waiting.

Signed-off-by:: Jens Axboe <axboe@kernel.dk>
---
 io_uring/wait.c | 71 ++++++++++++++++++++++++++-----------------------
 1 file changed, 38 insertions(+), 33 deletions(-)

diff --git a/io_uring/wait.c b/io_uring/wait.c
index 367d49d631ec..8214c0c3d21c 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -208,37 +208,14 @@ static inline int io_cqring_wait_schedule(struct io_ring_ctx *ctx,
 	return __io_cqring_wait_schedule(ctx, iowq, ext_arg, start_time);
 }
 
-/*
- * Wait until events become available, if we don't already have some. The
- * application must reap them itself, as they reside on the shared cq ring.
- */
-int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
-		   struct ext_arg *ext_arg)
+static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
+				     u32 flags, struct ext_arg *ext_arg)
 {
+	struct io_rings *rings = ctx->rings;
 	struct io_wait_queue iowq;
-	struct io_rings *rings;
 	ktime_t start_time;
 	int ret, nr_wait;
 
-	min_events = min_t(int, min_events, ctx->cq_entries);
-
-	if (!io_allowed_run_tw(ctx))
-		return -EEXIST;
-	if (io_local_work_pending(ctx))
-		io_run_local_work(ctx, min_events,
-				  max(IO_LOCAL_TW_DEFAULT_MAX, min_events));
-	io_run_task_work();
-
-	if (unlikely(test_bit(IO_CHECK_CQ_OVERFLOW_BIT, &ctx->check_cq)))
-		io_cqring_do_overflow_flush(ctx);
-
-	rcu_read_lock();
-	rings = io_get_rings(ctx);
-	if (__io_cqring_events_user(ctx) >= min_events) {
-		rcu_read_unlock();
-		return 0;
-	}
-
 	init_waitqueue_func_entry(&iowq.wq, io_wake_function);
 	iowq.wq.private = current;
 	INIT_LIST_HEAD(&iowq.wq.entry);
@@ -246,8 +223,6 @@ int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
 	iowq.cq_tail = READ_ONCE(rings->cq.head) + min_events;
 	iowq.cq_min_tail = READ_ONCE(rings->cq.tail);
 	nr_wait = (int) iowq.cq_tail - READ_ONCE(rings->cq.tail);
-	rcu_read_unlock();
-	rings = NULL;
 	iowq.nr_timeouts = atomic_read(&ctx->cq_timeouts);
 	iowq.hit_timeout = 0;
 	iowq.min_timeout = ext_arg->min_time;
@@ -342,9 +317,7 @@ int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
 
 		/* if min timeout has been hit, don't reset wait count */
 		if (!iowq.hit_timeout)
-			scoped_guard(rcu)
-				nr_wait = (int) iowq.cq_tail -
-						READ_ONCE(io_get_rings(ctx)->cq.tail);
+			nr_wait = (int) iowq.cq_tail - READ_ONCE(rings->cq.tail);
 		else
 			nr_wait = 1;
 	} while (1);
@@ -353,6 +326,38 @@ int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
 		finish_wait(&ctx->cq_wait, &iowq.wq);
 	restore_saved_sigmask_unless(ret == -EINTR);
 
-	guard(rcu)();
-	return READ_ONCE(io_get_rings(ctx)->cq.head) == READ_ONCE(io_get_rings(ctx)->cq.tail) ? ret : 0;
+	return READ_ONCE(rings->cq.head) == READ_ONCE(rings->cq.tail) ? ret : 0;
+}
+
+/*
+ * Wait until events become available, if we don't already have some. The
+ * application must reap them itself, as they reside on the shared cq ring.
+ *
+ * ->rings is read without RCU here and in __io_cqring_wait(): it only ever
+ * changes through a resize, which requires DEFER_TASKRUN and is done by the
+ * submitter task, which io_allowed_run_tw() ensures is the waiting task.
+ */
+int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
+		   struct ext_arg *ext_arg)
+{
+	struct io_rings *rings;
+
+	min_events = min_t(int, min_events, ctx->cq_entries);
+
+	if (!io_allowed_run_tw(ctx))
+		return -EEXIST;
+	if (io_local_work_pending(ctx))
+		io_run_local_work(ctx, min_events,
+				  max(IO_LOCAL_TW_DEFAULT_MAX, min_events));
+	io_run_task_work();
+
+	if (unlikely(test_bit(IO_CHECK_CQ_OVERFLOW_BIT, &ctx->check_cq)))
+		io_cqring_do_overflow_flush(ctx);
+
+	/* Common for submit-and-wait: don't set up wait state if we're done */
+	rings = ctx->rings;
+	if (READ_ONCE(rings->cq.tail) - READ_ONCE(rings->cq.head) >= min_events)
+		return 0;
+
+	return __io_cqring_wait(ctx, min_events, flags, ext_arg);
 }
-- 
2.55.0

