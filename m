Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379278;
	b=gUWazHpUDAegPSWrayYpgzTgwdD7C/mSA7IzKtFOmQSpkCvK3zcJ7/mACWUfhNJGKfuy
	 y6d4DKGdvHxb6jSFJIelMfXCqMG+FGwQeBJIhO0jj5Vkvyh5FpMAv8abkiCe1fffo9BI0
	 j8V0XHpK0pUXjfcyq1bgORgFD2U99ITFcHSXiOU/vpV2tmjpFfXGaCX+6lNhCLEC/261o
	 GtTpJolTK9+KNaSSUHcrFn+UgpjtFQegAniHNoFqsu7kpiien6ulARayzk38jaQ1qhDOl
	 vLigdf2qTelkiuc++HoQDIY7IDuKAR3/i//vsoJXEB8Iu10XrLIsRbcm80AzxWQseSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=gKixFVvWCvypt22civ2h8zL0G3NhsfC18NfAyyidW14=;
	b=0KS3YsQGR6xAC1YhWo3qEtzGZc0yRY2e21ye62hbGeAQSg7907mXwW3bfe8Oz8iIm5Bv
	 fWoAyLSAB8gJGrSDLl+u74L/llDY0Vt+6mJGyBybZliIYTaYtuhCjj7wiZvY4Z/+uhhIw
	 kXtCYl84omcV+/D+y1GB7gEIhtLP8p2AafFULESU8VZaPDK7ngLjnaui4Iewy8KShsuFY
	 V87tD6renRoNo7x9zIq7QE5KRNPtRFwqgoOqhMuXu/WInEidtA6JoGHqrd8O9NBEy7WG7
	 V6ZlvOujoFWQps3+2f5GIY6QvFGzm98UERmpReG6EV7iHe/TbTM7r2aY1yIy8ePAj+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sj2c4lf7;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F338606A321
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 00:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F338606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Sj2c4lf7
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5cd9b3131so574911c88.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 16:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379277; x=1797984077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKixFVvWCvypt22civ2h8zL0G3NhsfC18NfAyyidW14=;
        b=Sj2c4lf7MBgs8INUqVg5CjyN8xhREBtF8+n2ZPrdeTpY8XHhf/vgQUX9gZyuay7x1O
         GdCxL916XIHWJt70PYmq7BTELqaveRLwDM5zkTcLWcyVFm/LgoXWPlgLP/SWdThkQzv6
         dTqxwNhDLr6N4UohUTjMw4MuTCR+yzzixQD9Cbe3pZNkX0hCrny65ApxFlT/W3k8e9IJ
         GdwGoYJQGsccYkN5H2+wLkdd6gPM//f+XGJtKR0eli483mFNvlcs7wjf9p2VEAA/Odha
         L/fPg0MrQ6XL5xy2kz5t22H8B0DBxxA6XkEp+Jy7HnOVBNnqixUGcVtznxqJHrkNnVcV
         svvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379277; x=1797984077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKixFVvWCvypt22civ2h8zL0G3NhsfC18NfAyyidW14=;
        b=l9W0WvhRMQ529zobhntNQ3SR/3ylKShgFiaN6C2ntswiYvamSTBViRbpRuea7PxIqv
         xjbUGWRIZ9o5zYOiUKQ7VsLAyeiIf1LJsXnjKiL/vPJySk+QyRpCRUKBrIryPN/AYFzT
         Os+Rkgz3M4ZGYg4NYhE8FT+m1cLmUOy9jd6jD/o5xvWAIhctYsyiAgVdiX3ukF/DF0LL
         T77TXGxfGVccKc+hHgmfuUZi6Y2D3WHa5LikkPtqmpqe0Y6dIbH2UcOYU90/UTD8lmQF
         ++IJ/wbxu8v9Xv7Ypp/a8dh8N5CUhFdOQSLBMXGn/xTrjRLhXmcZrStd2DADp2FCKyjl
         bSKg==
X-Gm-Message-State: AB4q+uHftlAdPWpOJ9nVVYMCi8CU3D0PdCztKj4qc5ey3L05vGv54Z0A
	uPiRrBVOU/y4KI2QdHeqUUGiG3WtT/7ncJViyVW3EWDAdj93k+w3kPqO
X-Gm-Gg: AZFdTZfo4b2MVs4OyNi4oOjI4cXA4ungktNwU+PhS4buKi/jc3NWuvR4HBuDU5IVXti
	gxuuMu+wTioB4/UHMEiUupaGSeEIXAkb19XhRey32U7/tosBAnt6DLiG3S1miBCzpL/Za4M9vWV
	13/iwGpta6+1af2T/3WpLEZsBIjQyX3eJQ9b7/aLqzcAGZYmTY6uoBIEAfJJAPqZlZDYOVCc8QJ
	EGTUe8K8CinaoUGGg5zLA3mXh5rCgr+v5OgekNdhERcvTPbqKafcpHEgGCD8C9j2rrOUJEjXvlY
	n8VHn1K7yNdKIH2oMTviLWDKTYNk/pRsnB5f6fIqExniC7JqQdgvmc7VuYzY++2co5C4Pv5JEun
	jKLADloJDz3qcamN58iDWmSCtJ4ymMtEq2sDwaC9iTnSfDTauWVX2zEx3LSTehlTYQ9MDKuSI/2
	Xrhk4YiEtiisoMW91fHzHLCJoTt1FS13i6v8I8lIo2p6zR1zJv1oHQssMIVUlQBhfWTpTMsiDZd
	MlHypOjbf6Y3dI+/dlxlcCy+C/rmviKBkTqBR9ly2A/RO4GYuE15NnGOLT3OUZUlvmefQxPa6R6
	PJ2SqCQdrFc6ApHLf6TIPoukkxUcAJY4d6PQZQR5U0mgcPh9mI6K6xiB8d9qB4cnw4jJFWvcVI3
	k6VwTdqsqhQIyk7vfGjI7GmAgoD5mtV+eJgHbJnwOlX3wH6L4/G8fim2RtKwgAI8uRQ7A6A5+zh
	3SF+Jk+lUAqg1A/UZrQPPFo1q+2kb89HsXyscatT8fIxL+5tqjakhuFJ4pJb/PCDw3WkwPa7qIz
	vcZhu8jTUKbY4PAljzBUX0HZ5qBrE0D2FfODxdpgCI9cdpoKEndppw3Djx52cWmseOgdwatPYAg
	XItqrcF4jtMB17gMBDhaojukZCs9lw==
X-Received: by 2002:a05:7023:ce2:20b0:1b2:6d4d:9d8a with SMTP id a92af1059eb24-1b8e6aa3643mr416057c88.2.1797379276535;
        Tue, 15 Dec 2026 16:01:16 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm7103692c88.4.2026.12.15.16.01.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:01:15 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>
Subject: [RFC PATCH v2 1/2] io_uring: snapshot clockid per wait and drop clock_offset
Date: Tue, 15 Dec 2026 16:01:14 -0800
Message-ID: <20261216000112.77497-5-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216000112.77497-4-miolini@gmail.com>
References: <20261216000112.77497-4-miolini@gmail.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5536; i=miolini@gmail.com; h=from:subject; bh=pyYCxl0wXqt7WNo/ti5JHOAPTJe9c73YPXVb6XAyFd8=; b=owJ4nJvAy8zAJebzwOiZnvnNTMbTakkM2YpXTjzcteDj78tcJhG8///E/f6fsN3zVPEesZzN9 45+WmfzMOltx0QWBjEuBksxRZbG1vlr9e9/9o4pcbOFmcPKBDJEWqSBAQhYGPhyE/NKjXSM9Ey1 DfUMjXQMdIwZuDgFYKor0xgZJn/9tP648GGPdddEjJ17np+Wbt1UGSL1TUm7Iu3FFjX2w4wMf5Q lXn3es+NqWFNIcJnf6fh11y/plnNd1mSZ6tmn7N3LAQBuFFOL
X-Developer-Key: i=miolini@gmail.com; a=openpgp; fpr=81859FAD2FDFF34B5C74463D4CE032E62E37D969
Content-Transfer-Encoding: 8bit

io_register_clock() updates ctx->clock_offset and ctx->clockid under
ctx->uring_lock, while io_cqring_wait() and __io_napi_busy_loop() read
them without holding uring_lock. A concurrent IORING_REGISTER_CLOCK call
can cause a waiter to observe mismatched clockid and clock_offset values
or switch clocks mid-wait.

Since the timekeeper offset is a direct 1:1 function of ctx->clockid,
drop ctx->clock_offset from struct io_ring_ctx, pass clockid directly to
io_get_time(), update ctx->clockid with WRITE_ONCE(), and snapshot
iowq.clockid = READ_ONCE(ctx->clockid) once per io_cqring_wait() cycle so
start_time, timens conversion, NAPI busy polling, and hrtimer setup all
use a consistent clock.

Fixes: 2b8e976b9842 ("io_uring: user registered clockid for wait timeouts")
Signed-off-by: Artem Andreenko <miolini@gmail.com>
---
 include/linux/io_uring_types.h |  1 -
 io_uring/io_uring.c            |  1 -
 io_uring/io_uring.h            | 11 +++++++----
 io_uring/napi.c                |  3 ++-
 io_uring/register.c            |  5 +----
 io_uring/wait.c                |  9 +++++----
 6 files changed, 15 insertions(+), 15 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 1468bcb02..3ffece450 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -347,7 +347,6 @@ struct io_ring_ctx {
 		struct percpu_ref	refs;
 
 		clockid_t		clockid;
-		enum tk_offsets		clock_offset;
 
 		enum task_work_notify_mode	notify_method;
 		unsigned			sq_thread_idle;
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index be5a4f950..e44bf416b 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3252,7 +3252,6 @@ static __cold int io_uring_create(struct io_ctx_config *config)
 		return -ENOMEM;
 
 	ctx->clockid = CLOCK_MONOTONIC;
-	ctx->clock_offset = 0;
 
 	if (!(ctx->flags & IORING_SETUP_NO_SQARRAY))
 		static_branch_deferred_inc(&io_key_has_sqarray);
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index c8592f4ef..b2808222e 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -134,6 +134,7 @@ struct io_wait_queue {
 	unsigned cq_min_tail;
 	unsigned nr_timeouts;
 	int hit_timeout;
+	clockid_t clockid;
 	ktime_t min_timeout;
 	ktime_t timeout;
 	struct hrtimer t;
@@ -578,12 +579,14 @@ static inline bool io_is_uring_cmd(const struct io_kiocb *req)
 	       req->opcode == IORING_OP_URING_CMD128;
 }
 
-static inline ktime_t io_get_time(struct io_ring_ctx *ctx)
+static inline ktime_t io_get_time(clockid_t clockid)
 {
-	if (ctx->clockid == CLOCK_MONOTONIC)
+	switch (clockid) {
+	case CLOCK_BOOTTIME:
+		return ktime_get_boottime();
+	default:
 		return ktime_get();
-
-	return ktime_get_with_offset(ctx->clock_offset);
+	}
 }
 
 enum {
diff --git a/io_uring/napi.c b/io_uring/napi.c
index 0724c6087..2871b416a 100644
--- a/io_uring/napi.c
+++ b/io_uring/napi.c
@@ -367,7 +367,8 @@ void __io_napi_busy_loop(struct io_ring_ctx *ctx, struct io_wait_queue *iowq)
 
 	iowq->napi_busy_poll_dt = READ_ONCE(ctx->napi_busy_poll_dt);
 	if (iowq->timeout != KTIME_MAX) {
-		ktime_t dt = ktime_sub(iowq->timeout, io_get_time(ctx));
+		ktime_t dt = ktime_sub(iowq->timeout,
+				       io_get_time(iowq->clockid));
 
 		/* an absolute timeout may have passed already */
 		dt = max_t(ktime_t, dt, 0);
diff --git a/io_uring/register.c b/io_uring/register.c
index 62f492e64..802cfd6a9 100644
--- a/io_uring/register.c
+++ b/io_uring/register.c
@@ -452,16 +452,13 @@ static int io_register_clock(struct io_ring_ctx *ctx,
 
 	switch (reg.clockid) {
 	case CLOCK_MONOTONIC:
-		ctx->clock_offset = 0;
-		break;
 	case CLOCK_BOOTTIME:
-		ctx->clock_offset = TK_OFFS_BOOT;
 		break;
 	default:
 		return -EINVAL;
 	}
 
-	ctx->clockid = reg.clockid;
+	WRITE_ONCE(ctx->clockid, reg.clockid);
 	return 0;
 }
 
diff --git a/io_uring/wait.c b/io_uring/wait.c
index 367d49d63..584f98b1a 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -170,7 +170,7 @@ static int __io_cqring_wait_schedule(struct io_ring_ctx *ctx,
 	 * only fire to return -ETIME. NAPI busy polling gets here like that.
 	 */
 	if (iowq->timeout != KTIME_MAX &&
-	    ktime_compare(io_get_time(ctx), iowq->timeout) >= 0)
+	    ktime_compare(io_get_time(iowq->clockid), iowq->timeout) >= 0)
 		return -ETIME;
 
 	/*
@@ -181,7 +181,7 @@ static int __io_cqring_wait_schedule(struct io_ring_ctx *ctx,
 	if (ext_arg->iowait && current_pending_io())
 		current->in_iowait = 1;
 	if (iowq->timeout != KTIME_MAX || iowq->min_timeout)
-		ret = io_cqring_schedule_timeout(iowq, ctx->clockid, start_time);
+		ret = io_cqring_schedule_timeout(iowq, iowq->clockid, start_time);
 	else
 		schedule();
 	current->in_iowait = 0;
@@ -250,14 +250,15 @@ int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
 	rings = NULL;
 	iowq.nr_timeouts = atomic_read(&ctx->cq_timeouts);
 	iowq.hit_timeout = 0;
+	iowq.clockid = READ_ONCE(ctx->clockid);
 	iowq.min_timeout = ext_arg->min_time;
 	iowq.timeout = KTIME_MAX;
-	start_time = io_get_time(ctx);
+	start_time = io_get_time(iowq.clockid);
 
 	if (ext_arg->ts_set) {
 		iowq.timeout = timespec64_to_ktime(ext_arg->ts);
 		if (flags & IORING_ENTER_ABS_TIMER)
-			iowq.timeout = timens_ktime_to_host(ctx->clockid,
+			iowq.timeout = timens_ktime_to_host(iowq.clockid,
 							    iowq.timeout);
 		else
 			iowq.timeout = ktime_add(iowq.timeout, start_time);
-- 
2.54.0 (Apple Git-157)

