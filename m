Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798290088;
	b=VfnfLV2bY0GcS8yL1EKJEiiF/58iK1f/4BKXm/bC04gy1L/039o5lS4z6EeeQdzyQpLw
	 scQv3qvNJ/gG+dVhsSBFDITjouT1Re1ey8DodEurL7BfVU9RbG0zDZmq9P0dntkneR1ji
	 2lTCeaPs5ogr66S1WB1zULvQMyq/NrQQm/f9ai9KtQMUuy0/4ZRzun9F35RLcLSBxDhl9
	 PYkQLuagocWb7V7pmgQAQvQDJnvVCSD7bQpaE2lIOgK8TpDPMwfT6jawiB+Whx/wLNpar
	 WVJz2YqXlmJXyJqDovB+uJ9rBuMbClgyYsYiAE7nBU6rhCNzFbigSi6H+D/cc+LrIEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798290088;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d5zpf750070YHRsu16+/w0xmNgSn3/T+GG3G6Lj+jW8=;
	b=o0WigxgAHqchYgCDOKZhuQi1gCMiQu1eKynMIKf+V0Nlg+iAiy+4GTa8lf3kI7Hy5YIG
	 WI08bY6ScERw3qIvtNoxOAqCRPvIIzr37ScliEKuXj2tR8p+F2UoprFNuj7fbp9qIWtIg
	 SwegxCwSkUfbCBeYjYXjUdWOoftlPoEFSyINf83q9/+M/4Fuu9vm+6QkzQ0jyFEkJ/Mnw
	 OqfMk9YesCzOzmYtSVSKHjwUz0cFEkw15TEOrycrmi9l+s7r7Fhf9Lr3fTd50Xc7Aro3A
	 R/n+pjl/0C/zeCBAZbGCdBxYrDn4DBAtmUUCaiqp74gkMXgnQOVG6IOQeznCmGn7qVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hitmux.com;
	spf=pass smtp.mailfrom=hitmux.com;
	dkim=pass header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=GHb8Yg+8;
	arc=none smtp.remote-ip=115.124.28.209
Received: from out28-209.mail.aliyun.com (out28-209.mail.aliyun.com [115.124.28.209])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A3E606A324;
	Sat, 26 Dec 2026 13:01:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59A3E606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hitmux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hitmux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=GHb8Yg+8
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798290075; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=d5zpf750070YHRsu16+/w0xmNgSn3/T+GG3G6Lj+jW8=;
	b=GHb8Yg+8Itlex/cYThOFXbPIp/JMf+1gH4IFdVgfSvp7ecrFTJH9xeGpWV9CafZjxhwSXef6IbKdPYeFmaBgCHrIzJyXgH8WxSRbhc0V/d30kG3egLWQcggBTC5A0bnkU7Y2ycgaCCmGr5NF0CfGtUPoO60lFkC58H4pfxF8bule7Zdz8+cSmUHo0jRaOnau1oILXX8wu7Hk2It5j1++rmalcB21P1KTNFapmvUXTyrVi+jfI9FLGIPEFnba1lmsmFtNgWAp5p2t6vEj5zHKS7ALRqc8nCDvFahtS7EJ7BRuUSkZayp5ZB8wUxUfGZj1wOOHvpefSkPNYO376RQdAQ==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;BR=01201311R121S75rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00147464-0.000153742-0.998372;FP=3266728951877812471|1|1|1|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=ck@hitmux.com;NM=1;PH=DS;RN=3;RT=3;SR=0;TI=SMTPD_---.kWbegQW_1798290073;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kWbegQW_1798290073 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 26 Dec 2026 21:01:14 +0800
From: Cao Kai <ck@hitmux.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] io_uring/timeout: split non-sequence timeouts into separate list
Date: Sat, 26 Dec 2026 21:01:02 +0800
Message-ID: <20261226130103.486775-3-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226130103.486775-1-ck@hitmux.com>
References: <20261226130103.486775-1-ck@hitmux.com>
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

Sequence-based timeouts and non-sequence (pure timer and multishot)
timeouts currently share ctx->timeout_list, with sequence timeouts kept
sorted by target_seq at the head and non-sequence timeouts appended at
the tail.

When many pure or multishot timeouts are armed, inserting a sequence
timeout in io_timeout() walks backwards from the tail of
ctx->timeout_list and must skip every non-sequence entry under the
IRQ-disabled ctx->timeout_lock. Likewise, io_flush_timeouts() and the
empty-sequence check in io_timeout() have to check
io_is_timeout_noseq().

Add a dedicated ctx->timeout_noseq_list for non-sequence and multishot
timeouts, packing cq_last_tm_flush next to timeout_lock so the live
fields remain 56 bytes within a single 64-byte cacheline on non-debug
SMP x86_64 builds (verified with pahole: timeout block occupies offsets
640..695 in cacheline 10 with 8 bytes tail padding, and total
sizeof(struct io_ring_ctx) stays unchanged at 1536 bytes / 24
cachelines while removing one 4-byte internal hole). Keep
ctx->timeout_list strictly for sequence timeouts so insertion and
flushing never inspect non-sequence entries, and factor
__io_timeout_find(), __io_timeouts_armed(), and __io_kill_timeouts() to
walk both lists.

Verified with dedicated multishot, sequence-to-noseq update, process
exit, and ring teardown tests as well as liburing timeout regression
tests (all IORING_OP_TIMEOUT tests passing; only min-timeout-wait.t
hit host scheduling jitter on its tight wall-clock bound in KVM,
matching baseline). In a 4-vCPU KVM VM pinned to CPU 0 (warmup + 11
runs, submitting and flushing a sequence timeout alongside N armed
non-sequence/multishot timers, measured on top of patch 1):

  N=256:   3.50 us -> 1.51 us (-56.9%; baseline 2.96 us)
  N=1024:  9.07 us -> 1.24 us (-86.3%; baseline 8.24 us)
  N=4096: 80.41 us -> 1.45 us (-98.2%; baseline 86.67 us)

Signed-off-by: Cao Kai <ck@hitmux.com>
---
 include/linux/io_uring_types.h |  5 +-
 io_uring/io_uring.c            |  1 +
 io_uring/timeout.c             | 83 ++++++++++++++++++++++------------
 3 files changed, 59 insertions(+), 30 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 7a835113e..7f07c3647 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -463,9 +463,12 @@ struct io_ring_ctx {
 	/* timeouts */
 	struct {
 		raw_spinlock_t		timeout_lock;
+		unsigned int		cq_last_tm_flush;
+		/* sequence timeouts, sorted by target_seq */
 		struct list_head	timeout_list;
+		/* non-sequence and multishot timeouts */
+		struct list_head	timeout_noseq_list;
 		struct list_head	ltimeout_list;
-		unsigned		cq_last_tm_flush;
 	} ____cacheline_aligned_in_smp;
 
 	spinlock_t		completion_lock;
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e04c86901..73d64eb43 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -280,6 +280,7 @@ static __cold struct io_ring_ctx *io_ring_ctx_alloc(struct io_uring_params *p)
 	INIT_LIST_HEAD(&ctx->iopoll_list);
 	INIT_LIST_HEAD(&ctx->defer_list);
 	INIT_LIST_HEAD(&ctx->timeout_list);
+	INIT_LIST_HEAD(&ctx->timeout_noseq_list);
 	INIT_LIST_HEAD(&ctx->ltimeout_list);
 	mpscq_init(&ctx->work_list, &ctx->work_head);
 	INIT_LIST_HEAD(&ctx->tctx_list);
diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 6584ac14a..73e3cbc34 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -119,7 +119,7 @@ static void io_timeout_complete(struct io_tw_req tw_req, io_tw_token_t tw)
 		    io_req_post_cqe(req, -ETIME, IORING_CQE_F_MORE)) {
 			/* re-arm timer */
 			raw_spin_lock_irq(&ctx->timeout_lock);
-			list_add(&timeout->list, ctx->timeout_list.prev);
+			list_add_tail(&timeout->list, &ctx->timeout_noseq_list);
 			hrtimer_start(&data->timer, data->time, data->mode);
 			raw_spin_unlock_irq(&ctx->timeout_lock);
 			return;
@@ -184,9 +184,6 @@ __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 		u32 events_needed, events_got;
 
-		if (io_is_timeout_noseq(req))
-			break;
-
 		/*
 		 * Since seq can easily wrap around over time, subtract
 		 * the last seq at which timeouts were flushed before comparing.
@@ -330,13 +327,12 @@ static enum hrtimer_restart io_timeout_fn(struct hrtimer *timer)
 	return HRTIMER_NORESTART;
 }
 
-static struct io_kiocb *io_timeout_find(struct io_ring_ctx *ctx,
-					struct io_cancel_data *cd)
-	__must_hold(&ctx->timeout_lock)
+static struct io_kiocb *__io_timeout_find(struct list_head *list,
+					  struct io_cancel_data *cd)
 {
 	struct io_timeout *timeout;
 
-	list_for_each_entry(timeout, &ctx->timeout_list, list) {
+	list_for_each_entry(timeout, list, list) {
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 
 		if (io_cancel_req_match(req, cd))
@@ -345,6 +341,18 @@ static struct io_kiocb *io_timeout_find(struct io_ring_ctx *ctx,
 	return NULL;
 }
 
+static struct io_kiocb *io_timeout_find(struct io_ring_ctx *ctx,
+					struct io_cancel_data *cd)
+	__must_hold(&ctx->timeout_lock)
+{
+	struct io_kiocb *req;
+
+	req = __io_timeout_find(&ctx->timeout_list, cd);
+	if (!req)
+		req = __io_timeout_find(&ctx->timeout_noseq_list, cd);
+	return req;
+}
+
 static struct io_kiocb *io_timeout_extract(struct io_ring_ctx *ctx,
 					   struct io_cancel_data *cd)
 	__must_hold(&ctx->timeout_lock)
@@ -518,7 +526,7 @@ static int io_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
 		time = timens_ktime_to_host(io_timeout_get_clock(data), time);
 	data->time = time;
 
-	list_move_tail(&timeout->list, &ctx->timeout_list);
+	list_move_tail(&timeout->list, &ctx->timeout_noseq_list);
 	hrtimer_setup(&data->timer, io_timeout_fn, io_timeout_get_clock(data), mode);
 	hrtimer_start(&data->timer, data->time, mode);
 	return 0;
@@ -689,7 +697,6 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_timeout *timeout = io_kiocb_to_cmd(req, struct io_timeout);
 	struct io_ring_ctx *ctx = req->ctx;
 	struct io_timeout_data *data = req->async_data;
-	struct io_timeout *first;
 	struct list_head *entry;
 	u32 tail, base, off = timeout->off;
 
@@ -708,7 +715,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 * a pure timeout request, sequence isn't used.
 	 */
 	if (io_is_timeout_noseq(req)) {
-		entry = ctx->timeout_list.prev;
+		entry = ctx->timeout_noseq_list.prev;
 		goto add;
 	}
 
@@ -720,9 +727,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 * timeouts waiting for one. CQEs may have been posted since the last
 	 * flush, and a target that has been reached must not fall behind it.
 	 */
-	first = list_first_entry_or_null(&ctx->timeout_list, struct io_timeout,
-					 list);
-	if (!first || io_is_timeout_noseq(cmd_to_io_kiocb(first)))
+	if (list_empty(&ctx->timeout_list))
 		ctx->cq_last_tm_flush = tail;
 	base = ctx->cq_last_tm_flush;
 
@@ -741,10 +746,7 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 	 */
 	list_for_each_prev(entry, &ctx->timeout_list) {
 		struct io_timeout *nextt = list_entry(entry, struct io_timeout, list);
-		struct io_kiocb *nxt = cmd_to_io_kiocb(nextt);
 
-		if (io_is_timeout_noseq(nxt))
-			continue;
 		/* no target is behind the last flush, see io_flush_timeouts() */
 		if (timeout->target_seq - base >= nextt->target_seq - base)
 			break;
@@ -795,29 +797,55 @@ static bool io_match_task(struct io_kiocb *head, struct io_uring_task *tctx,
 	return false;
 }
 
-__cold unsigned int io_timeouts_armed(struct io_ring_ctx *ctx,
-				      struct io_uring_task *tctx)
+static __cold unsigned int __io_timeouts_armed(struct list_head *list,
+					       struct io_uring_task *tctx)
 {
 	struct io_timeout *timeout;
 	unsigned int nr = 0;
 
-	guard(mutex)(&ctx->uring_lock);
-	raw_spin_lock_irq(&ctx->timeout_lock);
-	list_for_each_entry(timeout, &ctx->timeout_list, list) {
+	list_for_each_entry(timeout, list, list) {
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 
 		if (req->tctx == tctx)
 			nr += io_linked_nr(req);
 	}
+	return nr;
+}
+
+__cold unsigned int io_timeouts_armed(struct io_ring_ctx *ctx,
+				      struct io_uring_task *tctx)
+{
+	unsigned int nr;
+
+	guard(mutex)(&ctx->uring_lock);
+	raw_spin_lock_irq(&ctx->timeout_lock);
+	nr = __io_timeouts_armed(&ctx->timeout_list, tctx);
+	nr += __io_timeouts_armed(&ctx->timeout_noseq_list, tctx);
 	raw_spin_unlock_irq(&ctx->timeout_lock);
 	return nr;
 }
 
+static __cold void __io_kill_timeouts(struct io_ring_ctx *ctx,
+				      struct list_head *timeout_list,
+				      struct io_uring_task *tctx,
+				      bool cancel_all, struct list_head *list)
+	__must_hold(&ctx->timeout_lock)
+{
+	struct io_timeout *timeout, *tmp;
+
+	lockdep_assert_held(&ctx->timeout_lock);
+	list_for_each_entry_safe(timeout, tmp, timeout_list, list) {
+		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
+
+		if (io_match_task(req, tctx, cancel_all))
+			io_kill_timeout(req, list);
+	}
+}
+
 /* Returns true if we found and killed one or more timeouts */
 __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct io_uring_task *tctx,
 			     bool cancel_all)
 {
-	struct io_timeout *timeout, *tmp;
 	LIST_HEAD(list);
 
 	/*
@@ -826,12 +854,9 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct io_uring_task *tctx
 	 */
 	spin_lock(&ctx->completion_lock);
 	raw_spin_lock_irq(&ctx->timeout_lock);
-	list_for_each_entry_safe(timeout, tmp, &ctx->timeout_list, list) {
-		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
-
-		if (io_match_task(req, tctx, cancel_all))
-			io_kill_timeout(req, &list);
-	}
+	__io_kill_timeouts(ctx, &ctx->timeout_list, tctx, cancel_all, &list);
+	__io_kill_timeouts(ctx, &ctx->timeout_noseq_list, tctx, cancel_all,
+			   &list);
 	raw_spin_unlock_irq(&ctx->timeout_lock);
 	spin_unlock(&ctx->completion_lock);
 
-- 
2.47.3

