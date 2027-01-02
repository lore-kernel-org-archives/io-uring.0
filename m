Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886594;
	b=ahMjwbGNwembXerI1nel53j6zv05ibf59a6kHF8dkxecbFyai/mbtR9f2+XQmy7b3dw6
	 C1wy+NGTUgSMSrqEYJCZju15N3LfFlc38KPxuKJgSMYGWWXIvp16mTnMw3O9jSt8foywD
	 ZSwTRYUw+9hrCTAMyXi/qrLXqWC9gk/xn62r5UQz7pdXIm0yNZZG8yYRds9rjKkgB2473
	 4JEhzpGu2A6kKVT/tJIxCCbEKUDelJY5WAFpHLuswZ9k+6+r8AwLp1xB7BdLxqXbPyiwn
	 iKPnelDOFW6gvgGHI5rUimNmf1UHOc01XA3xrz0r1PzX+PXPw45gtOzle2hao1YYjPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XnhbN2xu6HU0n6zjMvJNnE58nHBw37VfvmisTMvHiUs=;
	b=TMcrDkVafbwNDZ5Es6pHMZ4uE8HuHrHtwYLhyMCjBM6P3fyjdkbihqSzbSBA9lqlWrxF
	 mKanV/bNNccQ5JGl91rVSa5e7uEKX2RBQ4AnF1BTZGEBcsdnzWLGfNyvjb5M9zcHJeQSv
	 aprki+nMM9UunkBBQHtzkjjiero2EbMwRb2eBzEbe4LC2MTIFsegtxq3iSG5GoaLTDDxj
	 miS0eMOUdIDhHkntRp9Wyd5+7NOjF6JL0+30vsbBJCMhYWJmPODMmxmgHMgnElC7OqoFD
	 3L6U8po9cTt+S3Kyw/JpFqUsGMILjE2RMdLU96ok1xc1/JZhdR8I7xs0u+DMOQHdm9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfBEVGpL;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 579BF606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 10:43:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 579BF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfBEVGpL
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4f221208eb4so292697f8f.1
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 02:43:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798886592; x=1799491392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XnhbN2xu6HU0n6zjMvJNnE58nHBw37VfvmisTMvHiUs=;
        b=yfBEVGpLxzc81rAC0Lh+e+JWBLypB3Ndf1GJ0sVZAq8r30LZq07eCvcjVcnPLbuQjz
         PqLqMOC5eieR1T9TKLWZZcN2bHxbbWasINNtLAumsDTdWLUS3IHs1iDniewTU2rmaqx/
         yKfNxQNHFzSJkkJWfh8YfGmplwIpuDsPY1m3LsTgd+s7ye3r8x3pyhOKXmdKgmd8TH/g
         Lxsc7Rq0GxQTba/GP71IYqlp+rJeGNL5IYF8a5L1DLxNYkURLiplU1cEJFtQO/+4Yyc6
         7if4m1DSkpCVq+82/7OtwUoYMRcUW9SQioT3tavZWptweKNZrjOtzlgBUd1Qd1DCG00A
         ad6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886592; x=1799491392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XnhbN2xu6HU0n6zjMvJNnE58nHBw37VfvmisTMvHiUs=;
        b=AXtykWseNH9AtXIgYqPOkOu4p6lgJiPzDVZ2hgh9Nc8a+Domer8Fs+s7AFV200bG7O
         on1jw0/VIXl5DdFFxTbuaLMZRcORtvNCvnhxDZ0iyJA4O98xdZWevL192Z+kwrb42EdL
         Fne0rWk86BcdWxNcTNQoJeR6xoyu5CIufU1cZ++jQB12d2cU0Xi2kHslxCJGYHZHJOhF
         ep8R/U+TOtCASuwHY+ENyuJDSRYYyQxES8hofOaluAV5ETzKB+pV8PxgawZQ84nhNapM
         vPjfPR7Lc7sh9grFy7X74N0CATNxcFOc/F4HR2xO5VM9ASUJmJ0FBoEtzO3Ik27v9qJO
         45iQ==
X-Gm-Message-State: AB4q+uFVZ+aNuUT+VmZ7kGQI+MSp24F5+MkMoZXXiAwyHyDDhE9eczhX
	y0qssnTz3QFwBaNYP/UISWK01zBZ2f5ITRydxc+UlE5LJ2UFnVJvB7RIuZtc7C0Yeg0=
X-Gm-Gg: AZFdTZfMRr0gocSVyda28HKoYBRk2wWCa0YMc8odzNOPg+iqGuy/0rdEkTQPFu/VsSR
	uojngOkXUV3vkAouK+jmm5dn4i32IgWrOOQBxgAq6fubqVxx2yEjRj9LV7QvCNLcfPot6oDLU/R
	zQWdobKfB75gC0yyN4kulGOwJvQb8fNTedN9lbj8ZWrtdGygLZU1lQaCExZB8mwpxSpg0VM6VVc
	r3+huiAjTniJskf9ppkxyZwCJDRhhk8JHjrI8z9aQpQIAdlcjuaKObOcUfkUN23KsEfoH2wElhF
	xg5K8nw0husnfJJ/49bF8DDZvC4zc8KdWHa7yL260fsuXtCtSq3YG3GcsczSoMgzAv0yENhed7G
	SU/TqX3YQfjXoS7ROuThfg3444jt8HQdfINhz9YPriMrIXyIvBPuymE+ECFBGKNTPkjos0FOs4E
	Bi59iKXjUVAQOWM/fbTj9/0Nbkqu2VgaAQkSiFAyu3wkGcDZYk5OSZBxaKl2iPatix4qmAqzQiY
	/zyAOUycxmMCU08Xy0241F8SbqS26D7fgCNERqIJ3e5fHc2mJ5zy9TTytPPKC7FbyOKNgQIGZaa
	fF8/X5xZSIHNgh2TQ+t0W9RSYSZLIt7CvvkTqltuNKSS/X2plNF94vPuorH6amZaD03pvObVwXV
	qu2GEiWL8vXYHH20rNcGoam3s+WOz7oDxsU05yIrEkuO4fNpn6VGXi3nKeX55M2GbhjedKQlNc8
	EAjxTYjQ==
X-Received: by 2002:a05:6000:3104:b0:4f1:4499:54eb with SMTP id ffacd0b85a97d-4f1449956b0mr47086051f8f.49.1798886592503;
        Sat, 02 Jan 2027 02:43:12 -0800 (PST)
Received: from adethya-Blade-17-2022-RZ09-0423 (cpc88293-woki8-2-0-cust111.6-2.cable.virginm.net. [82.2.64.112])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f188bc7d3asm9126314f8f.20.2027.01.02.02.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:43:12 -0800 (PST)
From: Adethya Srinivasan <adet383@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org
Subject: [PATCH] io_uring/cancel: reap polled IO while waiting for io-wq on exit
Date: Sat,  2 Jan 2027 10:43:08 +0000
Message-ID: <20270102104249.cea380aca628-1-adet383@gmail.com>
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

On group exit, io_uring_cancel_generic() waits for all io-wq workers
before the cancel loop, and only that loop reaps polled IO. A worker that
waits for polled IO, like fallocate in inode_dio_wait() behind an
unreaped O_DIRECT write on an IOPOLL ring, hence never finishes, and
neither does the exit:

  task A (exiting):
    io_wq_exit_workers
    io_uring_cancel_generic
    do_exit
  iou-wrk, state D:
    inode_dio_wait
    ext4_fallocate
    io_fallocate
    io_wq_submit_work

SIGKILL doesn't help. With virtio-blk, where this was tested, the task
stays until something else happens to poll the same hardware queue. From
the code, nvme polls the queue in its timeout handler, so there it
should be a stall of about the I/O timeout. A process gets there by
submitting the write on an IOPOLL ring, not reaping it, submitting the
fallocate on another ring and then exiting. This needs a block device
with poll queues.

Call back into io_uring while waiting for the workers, and reap the
IOPOLL rings that the task has used. Do it on every round, as work that is
still queued may issue more polled IO. SQPOLL rings are left alone, their
thread does the polling. This does not change which queued work gets
canceled.

While waiting, a task that has used an IOPOLL ring now wakes every jiffy,
even if the ring is idle. For a DEFER_TASKRUN ring, reaping also cancels
its local task work, which may now happen while the workers still run. The
task is exiting, so task work that it runs later is canceled as well.

Found by LLM-assisted static review and reproduced in QEMU with virtio-blk.

The Fixes: commit is in no release yet, but is queued for 7.4.y, hence the
version on the stable tag.

Fixes: ecb0532fecca ("io_uring/cancel: let io-wq finish bounded work on process exit")
Cc: stable@vger.kernel.org # 7.4+
Signed-off-by: Adethya Srinivasan <adet383@gmail.com>
---
Tested on axboe io_uring-7.5 at 7608734c1361, x86-64 under QEMU without
KVM, virtio-blk with poll queues, ext4, with KASAN and lockdep
(PROVE_LOCKING) enabled and no reports from either. The hang reproduces
without the patch and not with it, also with two threads whose io-wq
workers wait for each other's polled write. Not tested: nvme, XFS, SQPOLL,
passthrough, liburing tests.

Two things this does not fix:

 - Polled IO on a ring that no exiting thread still has in its tctx, e.g.
   one only used by a thread that exited earlier, is still not reaped
   (from the code, not tested). Relatedly, a single thread that exits on
   its own with the requests above hangs with and without this patch, as it
   waits in io_uring_clean_tctx().

 - Queued buffered writes can still fail with -EINTR at process exit.

   256 IOSQE_ASYNC writes to ext4, default worker limit: 0 to 116 failed
   per run on 7608734c1361 without this patch, 0 to 140 with it (6 runs
   each of exit_group() and SIGKILL per kernel).

   Writes queued behind the only bounded worker, which was blocked in a
   FIFO open, all failed at exit_group(): 80 of 80 (5 runs of 16) each for
   ext4, ext4 with IOSQE_ASYNC and tmpfs with IOSQE_ASYNC. This ran on
   7608734c1361, also with the signal added by 63c103279a95 ("io_uring/io-wq:
   don't lose the signal that ends work") removed, with the same result. It
   did not run with this patch; from the code, the patch does not change
   that case, as there is no IOPOLL ring to reap.

   The cause, from code reading only, is generic_perform_write() seeing the
   SIGKILL that is pending for the io-wq workers. If so, ecb0532fecca does
   not get queued buffered writes through in these cases.

 io_uring/cancel.c | 30 +++++++++++++++++++++++++++++-
 io_uring/io-wq.c  | 14 +++++++++++---
 io_uring/io-wq.h  |  2 +-
 3 files changed, 41 insertions(+), 5 deletions(-)

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index b20c37e9c8ae..a7ee4118a0c4 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -640,6 +640,32 @@ static bool io_tctx_cancel_done(struct io_uring_task *tctx, bool cancel_all,
 	return !group_exit || tctx_inflight_exit(tctx) <= 0;
 }
 
+/*
+ * Polled IO only completes when it is polled for, and an io-wq worker may wait
+ * for it, for example in inode_dio_wait(). Reap it for all rings that @data
+ * has used, except SQPOLL ones, where the SQPOLL thread does that. Returns
+ * true if there are such rings.
+ */
+static __cold bool io_uring_reap_tctx_iopoll(void *data)
+{
+	struct io_uring_task *tctx = data;
+	struct io_tctx_node *node;
+	unsigned long index;
+	bool ret = false;
+
+	xa_for_each(&tctx->xa, index, node) {
+		struct io_ring_ctx *ctx = node->ctx;
+
+		if (!(ctx->flags & IORING_SETUP_IOPOLL) || ctx->sq_data)
+			continue;
+		ret = true;
+		/* unlocked check, the caller calls again */
+		if (!data_race(list_empty(&ctx->iopoll_list)))
+			io_iopoll_try_reap_events(ctx);
+	}
+	return ret;
+}
+
 /*
  * Find any io_uring ctx that this task has registered or done IO on, and cancel
  * requests. @sqd should be not-null IFF it's an SQPOLL thread cancellation.
@@ -671,9 +697,11 @@ __cold void io_uring_cancel_generic(bool cancel_all, struct io_sq_data *sqd)
 	/*
 	 * Let io-wq finish bounded work first, like regular file writes that
 	 * are queued. It's gone before anything it may arm gets canceled.
+	 * Keep reaping polled IO meanwhile, the work may be waiting for it.
 	 */
 	if (group_exit && tctx->io_wq)
-		io_wq_exit_workers(tctx->io_wq);
+		io_wq_exit_workers(tctx->io_wq, io_uring_reap_tctx_iopoll,
+				   tctx);
 	if (cancel_all)
 		flags = IO_CANCEL_ALL;
 	else if (group_exit)
diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 9c6167e0484f..f4a79b39de05 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -1491,8 +1491,12 @@ static void io_wq_show_stuck_workers(struct io_wq *wq)
 /*
  * Workers finish the bounded work that is queued before they exit, and cancel
  * the rest. May be called more than once.
+ *
+ * A worker may wait for something that only the caller can provide, like the
+ * completion of polled IO. ->poll() is called while waiting for them, and
+ * returns true if it has to be called again soon.
  */
-void io_wq_exit_workers(struct io_wq *wq)
+void io_wq_exit_workers(struct io_wq *wq, bool (*poll)(void *), void *data)
 {
 	unsigned long timeout, warn_timeout;
 
@@ -1521,7 +1525,11 @@ void io_wq_exit_workers(struct io_wq *wq)
 		timeout = MAX_SCHEDULE_TIMEOUT;
 	warn_timeout = jiffies + IO_URING_EXIT_WAIT_MAX;
 	do {
-		if (wait_for_completion_timeout(&wq->worker_done, timeout))
+		unsigned long wait = timeout;
+
+		if (poll && poll(data))
+			wait = 1;
+		if (wait_for_completion_timeout(&wq->worker_done, wait))
 			break;
 		if (time_after(jiffies, warn_timeout))
 			DO_ONCE_LITE(io_wq_show_stuck_workers, wq);
@@ -1552,7 +1560,7 @@ void io_wq_put_and_exit(struct io_wq *wq)
 {
 	WARN_ON_ONCE(!test_bit(IO_WQ_BIT_EXIT, &wq->state));
 
-	io_wq_exit_workers(wq);
+	io_wq_exit_workers(wq, NULL, NULL);
 	io_wq_destroy(wq);
 }
 
diff --git a/io_uring/io-wq.h b/io_uring/io-wq.h
index 4103c6b46565..ee75de0b3e74 100644
--- a/io_uring/io-wq.h
+++ b/io_uring/io-wq.h
@@ -41,7 +41,7 @@ struct io_wq_data {
 
 struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data);
 void io_wq_exit_start(struct io_wq *wq);
-void io_wq_exit_workers(struct io_wq *wq);
+void io_wq_exit_workers(struct io_wq *wq, bool (*poll)(void *), void *data);
 void io_wq_put_and_exit(struct io_wq *wq);
 void io_wq_set_exit_on_idle(struct io_wq *wq, bool enable);
 

base-commit: 7608734c1361e30b96e21a0d55cb599f4c7abd6a
-- 
2.43.0

