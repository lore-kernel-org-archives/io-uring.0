Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594669;
	b=ZYWCNjI+i4USQSXqOn2u4fYf2Ei0ATZmAqMQ8bXIsPf2VOqwiu5IvhQGHJD12BrClHeK
	 AvT4WdSbEzXVoxWrcka2FbiiR/TFZgqZ9QhRKcOYFXXLfUFixoB5+H+4BHva8SgAa5GmD
	 3EAFbwR5NfxEW/9BfxH1e9ENynjxSdrhkJT/+7PwzYamzRbvxnCFtfXHniI8JwgBpgQSM
	 EbmXnsqp5a+RUh7qmQNNhYhsqOZ/HMr2vdfEuE5BHSJKYeMZ4dS4+yl94eYXUg3vdNvoT
	 9/D4nxihjYPzS2RARaZmJqH0Z2m5pTFP02Wb2vH6Jo43prMs8HJDWV+mSK2zCoJMVxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=mMuErrACSXD8WtlHiw7RJeBpZnk13MbnPuCj5N51FEU=;
	b=smB27rQmfv94DT7XMYgvSfvHeSe0rDAxwDiz1ojNKgXc9FSwCYM4YqpK0TqCqC/CHqyd
	 hn2oXivIfnAGwviA4iO5tU8wCGhBK/JSm1nPrwkHsVK5VH+q+7hbvR9Uup3Qbch0CoEdF
	 yAoN5/f3HEJNVq+9oQ90clgdjIsDcXIEZX/Kxe66U4zj1PBwSc3L7U6Ry+FM3ft98pNEw
	 1W2GlQxFy7BcZLRjokrdToD/ACsCyt8Mrf2yqK6OXsmfEiCiucMGtmN5bCcZJ+uIEz78N
	 cP1sw1Qv/Yw9RCHrsCSDCtpala7wb6E2Ppkw2qr8NJXoZRsJesIZOVFF3zaedzuN2CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dct1ncBF;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9643E606A32E
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 11:51:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9643E606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dct1ncBF
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ed55f28ac3so359685f8f.2
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 03:51:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797594667; x=1798199467; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mMuErrACSXD8WtlHiw7RJeBpZnk13MbnPuCj5N51FEU=;
        b=dct1ncBF+cOjm+PEEg7KpOwN98lxwP0NqSlg5f/XQk+nvQ7zjivKDK0ODYF65XrtRm
         UMDNPgUBROGHMNzKBeipkXH+Vp5mgulXds11aodJbdcEncNiQjof/kBhRB7zTfVZAfBj
         Wm1/rnhaVb6TD/I4Iz8t9UmvEUDu7xUzBvt4BK8GGx0o4voljOIHzHJVdSWdKyVBAJPv
         T7MsyVgbJt7PFlQ0cPu6BinoGM1lJpJnnONjm2wQNT7XTNYoXTDKryt2422ALqoNlZ/p
         Ryaj5Q9r2M2hRjY5cQBvw0n/juSkOTXa2xy5vi07fALTClS/evNFkoyotKiUxQcAvqCf
         O+aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594667; x=1798199467;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMuErrACSXD8WtlHiw7RJeBpZnk13MbnPuCj5N51FEU=;
        b=Jj5lIJDnzNzfZj8PRK5K9lM540H0T+DTCevKB/y6yxGIsOXqKKm8bB1NiWshVv8tta
         L0OJyFjWNpe/CKNcM0D9NtGXL0fR476kdZpSI5J96QnDEMY4YOF2kyDCVtlVL9/oIUE2
         CiAnpOkXhi8cM3Wtn8hOfDj432uo9O1eQ6ZoyRP5fVNMnCU0B0jDPbuktvzxGaQvNzhS
         yjtU3REImqpSM7HzyWn4jeVwBZitUbKqdWlyv5Ll3UEbR8WbS9rGWIhEJVSC1XYTnigE
         /2GvknR/AJ+2H0xU0q4CX56lBlqMA+XdLH2xEjoivkoj/5LtUufehmnSEP/YF7tMtzoX
         Pi1Q==
X-Gm-Message-State: AB4q+uEVC8gMSCTnfTgl3c51Z6x8uexjvtvRQqPOZKHuD1q4AAUlntGg
	re4MXKDDKqmvzcT1y5bbf8hBm3WY20A7enZiUKSn3AIrcTSHkn0rkkJjldxQ8A==
X-Gm-Gg: AZFdTZfetuNhO4QCM1+RXCXf1ITAfHisGaPS+h8PY+6peU4xlLYVkvSLO1FNY8Xv7Mf
	8z0PMrNH03vWxsEfgNvJ2cmndBrNUFQeTrOZrQ6gqpRfmFR0jRq8IycDRMzRk9ee5u2XO7NKXoB
	+5YYcC8HGwBWQgKmF2N+zab70ScgYFPNNVvyxLyNajDqb8f/48cAsqeedVQzsBUGfwhKO6WE1wX
	bEu+5XZKCv1Ue+VX02X2W8HvIAOzap9HERMQWFjGmOpfVCxhy1R43UK6L8BgTxvZVBZuyuabFjm
	yua8xgZZl7sndKsq774wvflxXZ8JEq387C5FtUphLCEXgwsIe86VDLgtscC3q2BU94WiirG+KJh
	qHhFbsIOIjGRT4zoyiIpm+fIr4MBtCAFvkLn1XbWdH3GDEJZE4Z4J20+uGJFJKli8eIOy9l1Mfv
	BGxxnYuoUn6LCU6RB+IkgTc7+mGQC94mweVBK2TD6Xk0LuW/leo5J/qRBufwPAC1zoZMmQZPZuJ
	RJbVsC5kYEnTXIPoPNKSWY0l6T0hS2/t0Vn+9qHvPA/sMzjUZe3gMVbM8k2eDih0ziNcis7hlyJ
	eET8+oiwGVovxa3b4fb1YaUUosZxrWe+61hn7deOCS2HmX09j9+Fi2mkXfM9GyPUJ8BhC9b4+lk
	bj9AhUps6zjccWcHU6EVWLTek6GNm+a0MoCjswlonaY8kIHAcb6A0pKptBubgtTPneoq65TaS0t
	oHzr1OY7MKK0WIBqJzEJ5flofV
X-Received: by 2002:a05:6000:2c08:b0:4ec:95a2:2e13 with SMTP id ffacd0b85a97d-4ec95a23081mr6688593f8f.20.1797594666831;
        Fri, 18 Dec 2026 03:51:06 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb6d1e21fbsm14915113f8f.47.2026.12.18.03.51.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:51:06 -0800 (PST)
Message-ID: <94f29922-5343-4eac-904a-b4d9a8d97944@gmail.com>
Date: Fri, 18 Dec 2026 11:51:03 +0000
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
From: Pavel Begunkov <asml.silence@gmail.com>
Subject: Re: [RFC PATCH v2] io_uring/loop: add timeout support for BPF event
 loops
To: Artem Andreenko <miolini@gmail.com>
Cc: io-uring@vger.kernel.org
References: <5b8b599d-c8f2-4b12-8918-8eb68da90e48@gmail.com>
 <20261217070224.56209-1-miolini@gmail.com>
Content-Language: en-US
In-Reply-To: <20261217070224.56209-1-miolini@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/17/26 07:02, Artem Andreenko wrote:
> On Wed, 16 Dec 2026 12:38:47 +0000, Pavel Begunkov wrote:
>> Let's hold off, I'll take a look in the evening. The reason I didn't
>> push through same approach is because it wasn't covering all cases.
>> I need to dig out what I had after.
> 
> Sounds good, curious to hear what cases it missed. Happy to rework the
> patch once you dig it up.

https://lore.kernel.org/io-uring/cover.1780395120.git.asml.silence@gmail.com/

Refreshed my memory. This one is from a while back but I wasn't trilled by
how it turned out because it keeps rearming the timer on each schedule,
among other reasons. Especially problematic if implementing some kind of a
time wheel with large enough intervals and/or using large timeouts for
eventual cancellation purposes. And if we keep a timeout armed, it'd be
great to give the program a flexible api to work with it. Trying to work
it around with timeout tracking is also no great, e.g. it'd be hard to
sanely implement it for relative timeouts.

Below are two patches from my stashes (rebased), which gives more explicit
control to the callback. I had a number of patches playing with some
optimisations and giving better fairness guarantees, but that shouldn't
matter for now. I can send it out or push into a branch if that would
be more convenient. I'd also be curious to hear what works best for your
use case.

==

Pavel Begunkov <asml.silence@gmail.com>
Subject: [PATCH 1/2] io_uring/loop: add a structure for loop state

struct iou_loop_params is BPF accessible, but I'll need to keep extra
state that BPF programs shouldn't see. Add a new structure, which is
just wrapping around the params for now but will be extended later.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
---
  io_uring/loop.c | 22 ++++++++++++++--------
  1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/io_uring/loop.c b/io_uring/loop.c
index 2340459164a1..1681ecc5ad38 100644
--- a/io_uring/loop.c
+++ b/io_uring/loop.c
@@ -4,10 +4,14 @@
  #include "loop.h"
  #include "tctx.h"
  
+struct loop_state {
+	struct iou_loop_params p;
+};
+
  static inline int io_loop_nr_cqes(const struct io_ring_ctx *ctx,
-				  const struct iou_loop_params *lp)
+				  const struct loop_state *ls)
  {
-	return lp->cq_wait_idx - READ_ONCE(ctx->rings->cq.tail);
+	return ls->p.cq_wait_idx - READ_ONCE(ctx->rings->cq.tail);
  }
  
  static inline void io_loop_wait_finish(struct io_ring_ctx *ctx)
@@ -16,13 +20,13 @@ static inline void io_loop_wait_finish(struct io_ring_ctx *ctx)
  	atomic_set(&ctx->cq_wait_nr, IO_CQ_WAKE_INIT);
  }
  
-static void io_loop_wait(struct io_ring_ctx *ctx, struct iou_loop_params *lp,
+static void io_loop_wait(struct io_ring_ctx *ctx, struct loop_state *ls,
  			 unsigned nr_wait)
  {
  	io_cq_wait_arm(ctx, nr_wait);
  
  	if (unlikely(io_local_work_pending(ctx) ||
-		     io_loop_nr_cqes(ctx, lp) <= 0) ||
+		     io_loop_nr_cqes(ctx, ls) <= 0) ||
  		     READ_ONCE(ctx->check_cq)) {
  		io_loop_wait_finish(ctx);
  		return;
@@ -36,7 +40,9 @@ static void io_loop_wait(struct io_ring_ctx *ctx, struct iou_loop_params *lp,
  
  static int __io_run_loop(struct io_ring_ctx *ctx)
  {
-	struct iou_loop_params lp = {};
+	struct loop_state ls;
+
+	memset(&ls.p, 0, sizeof(ls.p));
  
  	while (true) {
  		int nr_wait, step_res;
@@ -44,15 +50,15 @@ static int __io_run_loop(struct io_ring_ctx *ctx)
  		if (unlikely(!ctx->loop_step))
  			return -EFAULT;
  
-		step_res = ctx->loop_step(io_loop_mangle_ctx(ctx), &lp);
+		step_res = ctx->loop_step(io_loop_mangle_ctx(ctx), &ls.p);
  		if (step_res == IOU_LOOP_STOP)
  			break;
  		if (step_res != IOU_LOOP_CONTINUE)
  			return -EINVAL;
  
-		nr_wait = io_loop_nr_cqes(ctx, &lp);
+		nr_wait = io_loop_nr_cqes(ctx, &ls);
  		if (nr_wait > 0)
-			io_loop_wait(ctx, &lp, nr_wait);
+			io_loop_wait(ctx, &ls, nr_wait);
  		else
  			nr_wait = 0;
  
-- 
2.56.1


From: Pavel Begunkov <asml.silence@gmail.com>
Subject: [PATCH 2/2] io_uring/loop: introduce wait timeouts

Implement timeouts for bpf-ops/loop. After a timer is set,  it's kept
alive for the entire loop processing and not cancelled after each
waiting attempt. The user (step callback implementation) has a finer
control, where it can request to set/update a timer, cancel it, or let
the previous timer (if any) continue to tick. It's controlled by setting
io_loop_params::timer_cmd to one of the IOU_LOOP_TIMER_CMD_*. When the
timer fires, it sets IOU_LOOP_FLAG_TIMED_OUT in io_loop_params::flags,
which should be cleared by the user.

Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
---
  io_uring/bpf-ops.c |   9 ++++
  io_uring/loop.c    | 102 +++++++++++++++++++++++++++++++++++++++------
  io_uring/loop.h    |  27 ++++++++++++
  io_uring/wait.c    |   8 ----
  io_uring/wait.h    |   9 ++++
  5 files changed, 134 insertions(+), 21 deletions(-)

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index dfa93144b090..a11cf90e65a4 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -109,6 +109,15 @@ static int bpf_io_btf_struct_access(struct bpf_verifier_log *log,
  	if (t == loop_params_type) {
  		if (off + size <= offsetofend(struct iou_loop_params, cq_wait_idx))
  			return SCALAR_VALUE;
+		if (off >= offsetof(struct iou_loop_params, timeout_ns) &&
+		    off + size <= offsetofend(struct iou_loop_params, timeout_ns))
+			return SCALAR_VALUE;
+		if (off >= offsetof(struct iou_loop_params, flags) &&
+		    off + size <= offsetofend(struct iou_loop_params, flags))
+			return SCALAR_VALUE;
+		if (off >= offsetof(struct iou_loop_params, timer_cmd) &&
+		    off + size <= offsetofend(struct iou_loop_params, timer_cmd))
+			return SCALAR_VALUE;
  	}
  
  	return -EACCES;
diff --git a/io_uring/loop.c b/io_uring/loop.c
index 1681ecc5ad38..37605135fe92 100644
--- a/io_uring/loop.c
+++ b/io_uring/loop.c
@@ -4,18 +4,72 @@
  #include "loop.h"
  #include "tctx.h"
  
+#define IOU_LOOP_TIMER_CMD_MASK (IOU_LOOP_TIMER_FLAG_ABS - 1)
+
  struct loop_state {
  	struct iou_loop_params p;
+	struct task_struct *task;
+	struct hrtimer timer;
+	bool timer_scheduled;
+	bool timeout_hit;
+	bool waiting;
  };
  
+static inline enum hrtimer_mode timer_mode(void)
+{
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && rt_or_dl_task_policy(current))
+		return HRTIMER_MODE_ABS_HARD;
+	return HRTIMER_MODE_ABS;
+}
+
+static enum hrtimer_restart loop_timer_cb(struct hrtimer *timer)
+{
+	struct loop_state *ls = container_of(timer, struct loop_state, timer);
+
+	WRITE_ONCE(ls->timeout_hit, true);
+
+	/*
+	 * Avoid sprurious wakeups while processing tw. Pairs with the memory
+	 * barrier implied by io_cq_wait_arm().
+	 */
+	smp_mb();
+	if (READ_ONCE(ls->waiting))
+		wake_up_process(ls->task);
+	return HRTIMER_NORESTART;
+}
+
+static inline void cancel_timeout(struct loop_state *ls)
+{
+	if (ls->timer_scheduled) {
+		hrtimer_cancel(&ls->timer);
+		ls->timer_scheduled = false;
+		ls->timeout_hit = false;
+	}
+	ls->p.flags &= ~IOU_LOOP_FLAG_TIMED_OUT;
+}
+
+static inline void set_timeout(struct io_ring_ctx *ctx, struct loop_state *ls)
+{
+	ktime_t timeout = ls->p.timeout_ns;
+
+	WARN_ON_ONCE(ls->timer_scheduled);
+
+	if (!(ls->p.timer_cmd & IOU_LOOP_TIMER_FLAG_ABS))
+		timeout += io_get_time(ctx);
+	hrtimer_set_expires_range_ns(&ls->timer, timeout, 0);
+	hrtimer_start_expires(&ls->timer, io_cqring_timer_mode());
+}
+
  static inline int io_loop_nr_cqes(const struct io_ring_ctx *ctx,
  				  const struct loop_state *ls)
  {
  	return ls->p.cq_wait_idx - READ_ONCE(ctx->rings->cq.tail);
  }
  
-static inline void io_loop_wait_finish(struct io_ring_ctx *ctx)
+static inline void io_loop_wait_finish(struct io_ring_ctx *ctx,
+					struct loop_state *ls)
  {
+	WRITE_ONCE(ls->waiting, false);
  	__set_current_state(TASK_RUNNING);
  	atomic_set(&ctx->cq_wait_nr, IO_CQ_WAKE_INIT);
  }
@@ -23,42 +77,53 @@ static inline void io_loop_wait_finish(struct io_ring_ctx *ctx)
  static void io_loop_wait(struct io_ring_ctx *ctx, struct loop_state *ls,
  			 unsigned nr_wait)
  {
+	WRITE_ONCE(ls->waiting, true);
  	io_cq_wait_arm(ctx, nr_wait);
  
  	if (unlikely(io_local_work_pending(ctx) ||
  		     io_loop_nr_cqes(ctx, ls) <= 0) ||
-		     READ_ONCE(ctx->check_cq)) {
-		io_loop_wait_finish(ctx);
+		     READ_ONCE(ctx->check_cq) ||
+		     READ_ONCE(ls->timeout_hit)) {
+		io_loop_wait_finish(ctx, ls);
  		return;
  	}
  
  	mutex_unlock(&ctx->uring_lock);
  	schedule();
-	io_loop_wait_finish(ctx);
+	io_loop_wait_finish(ctx, ls);
  	mutex_lock(&ctx->uring_lock);
  }
  
-static int __io_run_loop(struct io_ring_ctx *ctx)
+static inline int __io_run_loop(struct io_ring_ctx *ctx, struct loop_state *ls)
  {
-	struct loop_state ls;
-
-	memset(&ls.p, 0, sizeof(ls.p));
-
  	while (true) {
  		int nr_wait, step_res;
  
  		if (unlikely(!ctx->loop_step))
  			return -EFAULT;
+		if (READ_ONCE(ls->timeout_hit))
+			ls->p.flags |= IOU_LOOP_FLAG_TIMED_OUT;
  
-		step_res = ctx->loop_step(io_loop_mangle_ctx(ctx), &ls.p);
+		step_res = ctx->loop_step(io_loop_mangle_ctx(ctx), &ls->p);
  		if (step_res == IOU_LOOP_STOP)
  			break;
  		if (step_res != IOU_LOOP_CONTINUE)
  			return -EINVAL;
  
-		nr_wait = io_loop_nr_cqes(ctx, &ls);
+		if (ls->p.timer_cmd) {
+			u16 cmd = ls->p.timer_cmd & IOU_LOOP_TIMER_CMD_MASK;
+
+			if (cmd > IOU_LOOP_TIMER_CMD_UPDATE)
+				return -EINVAL;
+			cancel_timeout(ls);
+			if (cmd == IOU_LOOP_TIMER_CMD_UPDATE)
+				set_timeout(ctx, ls);
+			ls->p.timer_cmd = 0;
+		}
+
+		nr_wait = io_loop_nr_cqes(ctx, ls);
  		if (nr_wait > 0)
-			io_loop_wait(ctx, &ls, nr_wait);
+			io_loop_wait(ctx, ls, nr_wait);
  		else
  			nr_wait = 0;
  
@@ -80,6 +145,7 @@ static int __io_run_loop(struct io_ring_ctx *ctx)
  
  int io_run_loop(struct io_ring_ctx *ctx)
  {
+	struct loop_state ls;
  	int ret;
  
  	ret = io_uring_add_tctx_node(ctx);
@@ -89,8 +155,18 @@ int io_run_loop(struct io_ring_ctx *ctx)
  	if (!io_allowed_run_tw(ctx))
  		return -EEXIST;
  
+	memset(&ls.p, 0, sizeof(ls.p));
+	ls.task = current;
+	ls.timer_scheduled = false;
+	ls.timeout_hit = false;
+	hrtimer_setup_on_stack(&ls.timer, loop_timer_cb,
+				ctx->clockid, timer_mode());
+
  	mutex_lock(&ctx->uring_lock);
-	ret = __io_run_loop(ctx);
+	ret = __io_run_loop(ctx, &ls);
+
+	cancel_timeout(&ls);
+	destroy_hrtimer_on_stack(&ls.timer);
  	mutex_unlock(&ctx->uring_lock);
  	return ret;
  }
diff --git a/io_uring/loop.h b/io_uring/loop.h
index 4dd4fb3aefef..7b259adc0e6d 100644
--- a/io_uring/loop.h
+++ b/io_uring/loop.h
@@ -10,6 +10,33 @@ struct iou_loop_params {
  	 * woken up earlier.
  	 */
  	__u32			cq_wait_idx;
+	/* see IOU_LOOP_TIMER_CMD_* */
+	__u16			timer_cmd;
+	/* see IOU_LOOP_FLAG_* */
+	__u16			flags;
+	__u64			timeout_ns;
+};
+
+enum {
+	/* Interpret timeout_ns as an absolute deadline */
+	IOU_LOOP_TIMER_FLAG_ABS = (1 << 15),
+
+};
+
+enum {
+	IOU_LOOP_TIMER_CMD_NONE = 0,
+	/* Cancel currently scheduled timeout, if any */
+	IOU_LOOP_TIMER_CMD_CANCEL,
+	/* Update or start a timeout */
+	IOU_LOOP_TIMER_CMD_UPDATE,
+
+	IOU_LOOP_TIMER_CMD_UPDATE_ABS = IOU_LOOP_TIMER_CMD_UPDATE |
+					IOU_LOOP_TIMER_FLAG_ABS,
+};
+
+enum {
+	/* The timeout has expired. The user is responsible for clearing it. */
+	IOU_LOOP_FLAG_TIMED_OUT		= 1 << 0,
  };
  
  enum {
diff --git a/io_uring/wait.c b/io_uring/wait.c
index 367d49d631ec..fd5fc2bc966d 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -121,14 +121,6 @@ static enum hrtimer_restart io_cqring_min_timer_wakeup(struct hrtimer *timer)
  	return io_cqring_timer_wakeup(timer);
  }
  
-/* Same policy as for hrtimer sleepers, see __hrtimer_setup_sleeper(). */
-static enum hrtimer_mode io_cqring_timer_mode(void)
-{
-	if (IS_ENABLED(CONFIG_PREEMPT_RT) && rt_or_dl_task_policy(current))
-		return HRTIMER_MODE_ABS_HARD;
-	return HRTIMER_MODE_ABS;
-}
-
  static int io_cqring_schedule_timeout(struct io_wait_queue *iowq,
  				      clockid_t clock_id, ktime_t start_time)
  {
diff --git a/io_uring/wait.h b/io_uring/wait.h
index eb5ae8a6fc94..b977d141c3f4 100644
--- a/io_uring/wait.h
+++ b/io_uring/wait.h
@@ -3,6 +3,7 @@
  #define IOU_WAIT_H
  
  #include <linux/io_uring_types.h>
+#include <linux/hrtimer.h>
  
  /*
   * ->cq_wait_nr is armed with the number of lazy task_work adds the waiter
@@ -67,4 +68,12 @@ static inline unsigned io_cqring_events(struct io_ring_ctx *ctx)
  	return __io_cqring_events(ctx);
  }
  
+/* Same policy as for hrtimer sleepers, see __hrtimer_setup_sleeper(). */
+static inline enum hrtimer_mode io_cqring_timer_mode(void)
+{
+	if (IS_ENABLED(CONFIG_PREEMPT_RT) && rt_or_dl_task_policy(current))
+		return HRTIMER_MODE_ABS_HARD;
+	return HRTIMER_MODE_ABS;
+}
+
  #endif
-- 
2.56.1
