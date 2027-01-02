Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886289;
	b=zz8PT72uVrQYYsCRMoZ/8CDXoaBImwbzZo7cjbhM1liBmCvLjK9e+d3OrpMyrVNW86h4
	 nPyrbTfSxHWOi+xybbhGJV2FsJ9ueWI+hlkGww16+uUCCxMaAWRd+wxtSALJb0XsLkCJ2
	 zaMU6Y3I6AdGIwYESjAQh5uWWdmCGqPdB9//7V5o2ZGLBuFk6spIYaD44QnSPe44XJe/B
	 wxC4bTAb9YCFT6yGOZV33htSfqJGEsxKf6l7rl8sYThROOmq8/QK+yxkF/B7aIrjrdfjS
	 D/EQf4F0EpD/pv9lNqQa3pebB2kzGZGsmpC8ZDNZlLNhndEV0ysUVV/9ZDhSEuccFeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=drO6EA7pLwKb3MuTotFkJUwGJ03tiULCYcr0lS+QqkI=;
	b=hJ3csABx4+KiK3ofN3Pgx0qAybCxmdUcJ7Y9DEbwiSNo730rK1sd3jBptVuWthA8EEHN
	 qcQsPdMMNTudnvBTk6cmSO64nHSrDOI9ajQwkdr6ROBBAeIYG2sxsvhPjGBlw9qd011tg
	 lUN08WM/rcXe/QVZx2iILl9I/xjGd+T7NP8Qx/pyWb46KQBMfuNDiX5CDhoiSX2Weve5/
	 53QWuuEhoSw+vlnI9hXGz0elyEpC179ShRM35MSv1nImIdI0b7/lN9jgj1X0VuXXrTgpr
	 qz50RxkBcQ8Rg6p0fjFloILk4dJSXDYrZA+IT0b9Amg7r5i0gU1byJKw90z2TfruRWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEP6kTb7;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86C3606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 10:38:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A86C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gEP6kTb7
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f16b07fb09so3074033f8f.3
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 02:38:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798886287; x=1799491087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=drO6EA7pLwKb3MuTotFkJUwGJ03tiULCYcr0lS+QqkI=;
        b=gEP6kTb7LBF0rN1yUzrYItc1UQwPAQGFgWJiw2VMPlGEP4ddW/qmolvfd+kpwCgdQg
         GTxsPJq3VOKE2lF8YWEne7mHfF0f+Yzr1gPjf83PuMxobu7UXY40zp5prdhV0+lKTi/J
         YhvacKCY5dl7ezIPUbJJvwNGZ/Aev4XUnM2x7VPoMAaEu3l3ehE+zlFMnoQhZrflB84r
         tA6MowgRx1+/TcvaRAyEg9HMDi/fUEG55HhAPdTlEEZOFYEnT1Z4SsmbUBKjBHiddJqT
         U/g0aL2BDvMyQgMdgOkNu0DYaUEEa5q23tok9C6H1wKxE18JqBryW7kdRPAygnnx35E4
         QIuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886287; x=1799491087;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drO6EA7pLwKb3MuTotFkJUwGJ03tiULCYcr0lS+QqkI=;
        b=0UIUxkrtvkZsNzNsCRgWwwzJpBFgHRvWhK/URs0UBeqyOuE6w0Dgb1E+8CAd0C8yeB
         CNB1FjBMoZHB8k9MjcqCNeLfkbEoY2uPuFxrL8qHiQ51mhWxuGi/s8aAixJNQRZsANYu
         IWw6lzZ7e4oFLt6stk1Frvy3mUXvCjXktHGRJsQP6MyzeweZ1SvPZCfzIQUVeAJ+RdPX
         q4bHzckIIVU3CBkzkgO6KVpn3k1D8u3+CtbDKrdAoF8uvJRZkaPG/rMLXbCVwnhJaiD6
         BRFXQDUShOU6PkrmRBD4ZaIjDXgrNE3Y00heG2OlYI9YzBVQp9jloWBhn3BNyhKtIDIt
         LFlw==
X-Gm-Message-State: AB4q+uGd+V1LhandOFzmBDcLyAw4H28moHC8bFUa3wFQg8IdexK7F8+A
	oOP82m0gPtIzZQFwm5nw2GSymQQiEg3vy+SMTzwVpLVoXqjN4IB8M47r
X-Gm-Gg: AZFdTZfAfiGufTykNEkD1UTlkbCrZQRA+swf5YdzGUUDGUm0ICfoRtcvkb5/vC2h5LP
	pMol1BlXcpJNcCX/aCzP/7sR8wj4lyKEZ7VKn6Mq50aQerbxD5Kwn6RKjcXNB7nucKFXoBZ6QM2
	xkk2/swX0b1FRGb+CfcQa0/YpC0S926wMttUV6SPREGXfU7NCoRdN1M9uqXOIRASVTWYDCMryun
	D1ATNd9EB/e06DFQLzCUVpyf2C+/+evmS8LwejeWYUrdR+vxLzIHs5nDrqCRAClcJ6T0rZ/Ulge
	UVY7jZjUtetSbFU8YjliMgH/53BdrH+GDLLWcwb7nao9VyOzMUPeOIP8G6B/GQSQsHA73O7tymR
	QkiGPd1lykAq2SnyFOjzdp+vDBQg7yG9ILuZMBShuT1RQRN65AjtTdjfwhZSPXtYNQf4U9GOg80
	hci63fWOlOAHpOxU7vFXk2UOPE46QMLTSK3dp2j62e0Y/fQkdcmnHBZt15ud4PzSZV369guXdyV
	cGzwJqPlsySN6hx2/sDrHV3nQvgW1wiIBqXjfYGAPckEFEZ1bSmjs0T9kLgz+UQfnD1c7a3JP2K
	UryTX174BTCOmOOjO/RaDy9baISjMrhudA8eN0BwvNaredPeXmDC0pwt8pVu1Jis6QqrEsfwxV6
	wA1UBqJicqw7rGaKUcrEPtEl2qEI3uDp3M3m82q/jvLGBH518ipbBXr0lAk1jdJYaj+rmCmTYMQ
	xP7g+d2g==
X-Received: by 2002:a05:6000:2212:b0:4a6:c3f:9d0e with SMTP id ffacd0b85a97d-4effe7bd457mr56278789f8f.44.1798886287029;
        Sat, 02 Jan 2027 02:38:07 -0800 (PST)
Received: from adethya-Blade-17-2022-RZ09-0423 (cpc88293-woki8-2-0-cust111.6-2.cable.virginm.net. [82.2.64.112])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm80874379f8f.37.2027.01.02.02.38.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:38:06 -0800 (PST)
From: Adethya Srinivasan <adet383@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org
Subject: [PATCH] io_uring: don't spin on ring release for local work we may not run
Date: Sat,  2 Jan 2027 10:37:45 +0000
Message-ID: <20270102103715.065f6fb7a570-1-adet383@gmail.com>
X-Mailer: git-send-email 2.53.0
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

close() of the last reference to a DEFER_TASKRUN ring can spin in
io_ring_ctx_cancel() forever, and SIGKILL does not stop it.

Since commit d2a64291eec3 ("io_uring: don't run canceled local work from
a foreign mm on release"), first released in v7.4-rc4, the closing task
leaves local task_work alone if it doesn't share the submitter's mm,
which is also the case once the submitter thread has exited. The cancel
loop still repeats for as long as io_uring_try_cancel_requests() finds
something. A ublk FETCH command whose request has been started is found
every time: ublk leaves it to the dispatch task_work to deal with, and
that sits in the local work list. The exit work that could run it is
only queued after the loop.

This was reproduced with a ublk server whose queue thread exits while
another thread lives on and drops the last reference to the ring.

End the loop after a cancel pass if local work is pending that the
current task may not run. io_ring_exit_work() runs from a kworker, which
may run it, and finishes the cancelation.

The wait for inflight requests tests this only before it starts. If the
submitter exits during the wait, the task busy loops on the pending work
until it gets a fatal signal. Do the test on each iteration instead.

Found by LLM-assisted static review and reproduced in QEMU.

Fixes: d2a64291eec3 ("io_uring: don't run canceled local work from a foreign mm on release")
Cc: stable@vger.kernel.org # 7.4.x
Signed-off-by: Adethya Srinivasan <adet383@gmail.com>
---
Based on and tested on axboe/io_uring-7.5 at 7608734c1361, x86-64 in QEMU
(software emulation) with KASAN and lockdep. Both spins were seen without
this patch and not with it. The liburing tests, real hardware and stable
trees were not tested. This does not address the separate spin in the same
loop on an io-wq request that can't be canceled.

 io_uring/io_uring.c | 19 ++++++++++++++-----
 io_uring/tw.h       |  6 ++++++
 2 files changed, 20 insertions(+), 5 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 32258191424c..25fb8be68b93 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2558,7 +2558,12 @@ static __cold void io_ring_ctx_cancel(struct io_ring_ctx *ctx)
 		if (ctx->flags & IORING_SETUP_DEFER_TASKRUN)
 			io_cancel_local_task_work(ctx);
 		cond_resched();
-	} while (io_uring_try_cancel_requests(ctx, NULL, IO_CANCEL_ALL));
+		/*
+		 * A request may not be cancelable until local work that we
+		 * may not run here has run. Don't loop on it.
+		 */
+	} while (io_uring_try_cancel_requests(ctx, NULL, IO_CANCEL_ALL) &&
+		 !io_local_work_cancel_blocked(ctx));
 
 	if (sqd) {
 		struct task_struct *tsk;
@@ -2613,16 +2618,20 @@ static __cold void io_ring_ctx_wait_inflight(struct io_ring_ctx *ctx)
 	/* Only wait if this task has attached to the ring */
 	if (!tctx || !xa_load(&tctx->xa, (unsigned long)ctx))
 		return;
-	/* Requests may sit in local work that only exit work can run */
-	if ((ctx->flags & IORING_SETUP_DEFER_TASKRUN) &&
-	    !io_local_work_cancel_allowed(ctx))
-		return;
 	if (atomic_read(&tctx->in_cancel))
 		return;
 
 	while (io_ring_ctx_inflight(ctx) && !fatal_signal_pending(current)) {
 		unsigned int state;
 
+		/*
+		 * Requests may sit in local work that only exit work can run.
+		 * Check each time, as the submitter may exit while we wait.
+		 */
+		if ((ctx->flags & IORING_SETUP_DEFER_TASKRUN) &&
+		    !io_local_work_cancel_allowed(ctx))
+			break;
+
 		if (test_thread_flag(TIF_NOTIFY_SIGNAL)) {
 			clear_notify_signal();
 			if (task_work_pending(current))
diff --git a/io_uring/tw.h b/io_uring/tw.h
index cee4416f64c7..eb1608a42464 100644
--- a/io_uring/tw.h
+++ b/io_uring/tw.h
@@ -81,6 +81,12 @@ static inline bool io_local_work_pending(struct io_ring_ctx *ctx)
 	return !mpscq_empty(&ctx->work_list);
 }
 
+/* Pending local work that only io_ring_exit_work() can cancel for us */
+static inline bool io_local_work_cancel_blocked(struct io_ring_ctx *ctx)
+{
+	return io_local_work_pending(ctx) && !io_local_work_cancel_allowed(ctx);
+}
+
 static inline bool io_task_work_pending(struct io_ring_ctx *ctx)
 {
 	return task_work_pending(current) || io_local_work_pending(ctx);
-- 
2.43.0

