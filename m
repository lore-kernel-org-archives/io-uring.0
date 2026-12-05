Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512289;
	b=fbjmWYAxo49rjRNcY4LECUFIkctKVLNy9m3idT1zl1OH6tf79+odOjPdGrw7hR6CFtzO
	 Urw1f0+qDUMPPbia/jvUgiUP/3/HOZcVqLWvv7vtXMOLuOVbpQL94GI1SGG+JYCIFarh8
	 4VWWMuGTTTy51jGMeXGVbfBtIn2T/fGwd5DA2ZuVaFn8bY3to6RFTYifhIUM85CQyHpcj
	 q7qo/ql3XoEYZmgr02BNZF0VcUzOR/CUCWtDlT1VmeV1+EeGY6l8SYEbA7LoBIuTnD5mr
	 HlWXiVDB6S+E6b+hs45JpbldP7QRQh7JR2TUkLdQMDcZlDiGOI5ThrgNn1bZycHcS8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Doe3JlDtIYs+McwvYW9p0XQMoLf6mgfjhgg6P7WRrlg=;
	b=C1SUX8GV+WQFxcDhL4RJgbqZxYxo3ISbIKUkfOHRnbvHaDpnrjK6800amsIpffk7ZdCX
	 c5yuW+FU3XSmdEIvaJb09OwA5DZNCMmwOOdiERei3EcwqNk9G/OLqhyg6apBScwz8Ka6k
	 KVB4AZi8BMItSvSgDbTirDlmQRPtxmiaWGJB+fjC+vmlGA5qb67/Xomya3pouU14Mu/5I
	 nh0XAIIZcp2vL08swUkGNQlYKjHeYq+iMXOpa5Nw0tiUNUB8MkQVoKNieUcLbhIguhWT2
	 ROMBy3ye4ZqQ8IVmKhIPSJJkPocboe9TfzegfkkYiGlSOTnT3Tkw5X4B8SouayfKq0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k6CKMn+g;
	arc=none smtp.remote-ip=209.85.167.173
Received: from mail-oi1-f173.google.com (mail-oi1-f173.google.com [209.85.167.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 992F1606A32F
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 992F1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k6CKMn+g
Received: by mail-oi1-f173.google.com with SMTP id 5614622812f47-57297329b3eso1053088b6e.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512287; x=1797117087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Doe3JlDtIYs+McwvYW9p0XQMoLf6mgfjhgg6P7WRrlg=;
        b=k6CKMn+gKQZYCXevm6P20RMWRE7jTEMHTD8xWdI2XnfgphQhRAIqwLdZ9WF2ZCr/6Z
         O3KMNFRpLSnAS86vOwgqlabE79O/B0JwB8LhLl5xdHN6nDyFf3EfZlJLp9KV+HlFSv9L
         4tfrAJ0B7pCAdJMCJxkcmikptJeL75pCYm62gNpQI2ibsTY4Inkfj9RflBG+2YbSQNUt
         bR9rZbCLMxVusYOV9MelcHEorxykkQXPvJiJAGHN7aL3zq8lBHof6lT8wfwAdsZ7J4lA
         JUrrqN8RRoaT4jp4VIe50hBsxpXbsmTe1L5ZbQwvhADbOTTKoZg5FYOo96o1DMQV6juB
         2vbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512287; x=1797117087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Doe3JlDtIYs+McwvYW9p0XQMoLf6mgfjhgg6P7WRrlg=;
        b=pJSJEj380CyI/auo5uPa4Ygz4T63na+RfIousupo5+F64nRKo4wAvib/TwUYjoZhb8
         b1BkDGZGlHTD9ek0EvAxAvD6ODMLJiCcxbOcgJCaVQDU+Wg3cYLqTpQM4xPI1a77qN9w
         6dcHlaXDtClYTRp/EdhE6QcONF3bMDjjn4LPoN4k/8stL/zkNVWIGSllT1RM8ybeS6FJ
         wUrGREsKHUXMb1L0mrTIRUFSqcgxR0ROv7+w84TLSt5Kct4NKCyVGUIQD0c0Sng9hMYR
         II1wtMH4GURkU++qSCLeLn+sTKVkYWzHfrliOZHy75utK7G1aXqyzdIINsG3R8MhRq5y
         ERGw==
X-Gm-Message-State: APuU4Z8lnULaW4t0BAmcV52SnI7WnAued6L9qoG/jGZ/zMhG/4rL2GEp
	FoooSE3gOL7jL16AZQUCFH8B+yaJoVgTcNN0goqsJ5WpymWbZgIJcLFiGgtpKC056e1PhQbspcb
	4og8XAoI=
X-Gm-Gg: AZFdTZdDFfMseNkkCn2E+CMCY8Njtiq3sBsrHpaP68NBilFQvsqexXiLH6dljmB/gls
	gtT+D7dJ3FHRJPAJ3m6Ay0saaspKbEkHMlnqZxBbQp88VojIhnmL0g2pUNNCWfSjuKLUoaznp7n
	xm27iBJXMcGojAygQwk97gMYkrpmfRy5suMGp6lparsrgAD/tLyZJZB4iuTSQ2PQXQ+OVhexYz+
	wQ4mpdMwWCYIxens+RH3LGgUpaXZY45oBx/CVAOJHoyh3/OjsIfqmvr7CMy5OFd4uAEcjhJ0I9o
	Is1902m8VYo0+u96G5hi9dIsaif/agFuzqFRL8jajnj7Ct9oJ+tHEK/f2v1+Be1DP8EzcfNEPSo
	mX/9tLEEGyuXHzk8OUPkB5k8jKStITxZr2PLsKQ6kY9hicR0UPR56Kuxo/bdeYuIw6jluk0nIJA
	5E2wyn3ULNP6fAf/vpEjhcu5YSJ/nT020yIfUCg7jTU4Xy45ZyGkiB2OMnDi2t9poj6zkUjzTyV
	SiM/LOoFnrdUC7V0SBNmMiFKGW9m0t7flxSVnx0ZgZAKdkvMMISHg5ZymYPZQY9pCkh9AL19rTl
	dlajesa78bLj5eD5+1ASyoPyFjvv/QImtIN8AykYGkB1mkHesI9NlWOkurIAEKBpUbYwLfwdiWK
	ZtFNhIlpW0UZKDaYY+IJmjUAi4keTaDHn2QIX
X-Received: by 2002:a05:6808:1916:b0:564:3fe1:2f95 with SMTP id 5614622812f47-57f208316femr5999843b6e.56.1796512287594;
        Sat, 05 Dec 2026 15:11:27 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm4163964b6e.6.2026.12.05.15.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 09/15] io_uring/timeout: flush timeouts outside of the timeout lock
Date: Sat,  5 Dec 2026 23:11:01 +0000
Message-ID: <20261205231107.4023506-10-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231107.4023506-1-axboe@kernel.dk>
References: <20261205231107.4023506-1-axboe@kernel.dk>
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

Commit a9c83a0ab66a5b02e914daed502fb8d3a8d3d619 upstream.

syzbot reports that a recent fix causes nesting issues between the (now)
raw timeoutlock and the eventfd locking:

=============================
[ BUG: Invalid wait context ]
6.13.0-rc4-00080-g9828a4c0901f #29 Not tainted
-----------------------------
kworker/u32:0/68094 is trying to lock:
ffff000014d7a520 (&ctx->wqh#2){..-.}-{3:3}, at: eventfd_signal_mask+0x64/0x180
other info that might help us debug this:
context-{5:5}
6 locks held by kworker/u32:0/68094:
 #0: ffff0000c1d98148 ((wq_completion)iou_exit){+.+.}-{0:0}, at: process_one_work+0x4e8/0xfc0
 #1: ffff80008d927c78 ((work_completion)(&ctx->exit_work)){+.+.}-{0:0}, at: process_one_work+0x53c/0xfc0
 #2: ffff0000c59bc3d8 (&ctx->completion_lock){+.+.}-{3:3}, at: io_kill_timeouts+0x40/0x180
 #3: ffff0000c59bc358 (&ctx->timeout_lock){-.-.}-{2:2}, at: io_kill_timeouts+0x48/0x180
 #4: ffff800085127aa0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire+0x8/0x38
 #5: ffff800085127aa0 (rcu_read_lock){....}-{1:3}, at: rcu_lock_acquire+0x8/0x38
stack backtrace:
CPU: 7 UID: 0 PID: 68094 Comm: kworker/u32:0 Not tainted 6.13.0-rc4-00080-g9828a4c0901f #29
Hardware name: linux,dummy-virt (DT)
Workqueue: iou_exit io_ring_exit_work
Call trace:
 show_stack+0x1c/0x30 (C)
 __dump_stack+0x24/0x30
 dump_stack_lvl+0x60/0x80
 dump_stack+0x14/0x20
 __lock_acquire+0x19f8/0x60c8
 lock_acquire+0x1a4/0x540
 _raw_spin_lock_irqsave+0x90/0xd0
 eventfd_signal_mask+0x64/0x180
 io_eventfd_signal+0x64/0x108
 io_req_local_work_add+0x294/0x430
 __io_req_task_work_add+0x1c0/0x270
 io_kill_timeout+0x1f0/0x288
 io_kill_timeouts+0xd4/0x180
 io_uring_try_cancel_requests+0x2e8/0x388
 io_ring_exit_work+0x150/0x550
 process_one_work+0x5e8/0xfc0
 worker_thread+0x7ec/0xc80
 kthread+0x24c/0x300
 ret_from_fork+0x10/0x20

because after the preempt-rt fix for the timeout lock nesting inside
the io-wq lock, we now have the eventfd spinlock nesting inside the
raw timeout spinlock.

Rather than play whack-a-mole with other nesting on the timeout lock,
split the deletion and killing of timeouts so queueing the task_work
for the timeout cancelations can get done outside of the timeout lock.

Reported-by: syzbot+b1fc199a40b65d601b65@syzkaller.appspotmail.com
Fixes: 020b40f35624 ("io_uring: make ctx->timeout_lock a raw spinlock")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.12 passes the task rather than the tctx to io_kill_timeouts()
and io_match_task()]
---
 io_uring/timeout.c | 45 +++++++++++++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 4d54d2ef4784..2cf9887b4bc9 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -87,7 +87,27 @@ static void io_timeout_complete(struct io_kiocb *req, struct io_tw_state *ts)
 	io_req_task_complete(req, ts);
 }
 
-static bool io_kill_timeout(struct io_kiocb *req, int status)
+static __cold bool io_flush_killed_timeouts(struct list_head *list, int err)
+{
+	if (list_empty(list))
+		return false;
+
+	while (!list_empty(list)) {
+		struct io_timeout *timeout;
+		struct io_kiocb *req;
+
+		timeout = list_first_entry(list, struct io_timeout, list);
+		list_del_init(&timeout->list);
+		req = cmd_to_io_kiocb(timeout);
+		if (err)
+			req_set_fail(req);
+		io_req_queue_tw_complete(req, err);
+	}
+
+	return true;
+}
+
+static void io_kill_timeout(struct io_kiocb *req, struct list_head *list)
 	__must_hold(&req->ctx->timeout_lock)
 {
 	struct io_timeout_data *io = req->async_data;
@@ -95,21 +115,17 @@ static bool io_kill_timeout(struct io_kiocb *req, int status)
 	if (hrtimer_try_to_cancel(&io->timer) != -1) {
 		struct io_timeout *timeout = io_kiocb_to_cmd(req, struct io_timeout);
 
-		if (status)
-			req_set_fail(req);
 		atomic_set(&req->ctx->cq_timeouts,
 			atomic_read(&req->ctx->cq_timeouts) + 1);
-		list_del_init(&timeout->list);
-		io_req_queue_tw_complete(req, status);
-		return true;
+		list_move_tail(&timeout->list, list);
 	}
-	return false;
 }
 
 __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
 {
-	u32 seq;
 	struct io_timeout *timeout, *tmp;
+	LIST_HEAD(list);
+	u32 seq;
 
 	raw_spin_lock_irq(&ctx->timeout_lock);
 	seq = ctx->cached_cq_tail - atomic_read(&ctx->cq_timeouts);
@@ -141,10 +157,11 @@ __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
 		if (events_got < events_needed)
 			break;
 
-		io_kill_timeout(req, 0);
+		io_kill_timeout(req, &list);
 	}
 	ctx->cq_last_tm_flush = seq;
 	raw_spin_unlock_irq(&ctx->timeout_lock);
+	io_flush_killed_timeouts(&list, 0);
 }
 
 static void io_req_tw_fail_links(struct io_kiocb *link, struct io_tw_state *ts)
@@ -719,7 +736,7 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct task_struct *tsk,
 			     bool cancel_all)
 {
 	struct io_timeout *timeout, *tmp;
-	int canceled = 0;
+	LIST_HEAD(list);
 
 	/*
 	 * completion_lock is needed for io_match_task(). Take it before
@@ -730,11 +747,11 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct task_struct *tsk,
 	list_for_each_entry_safe(timeout, tmp, &ctx->timeout_list, list) {
 		struct io_kiocb *req = cmd_to_io_kiocb(timeout);
 
-		if (io_match_task(req, tsk, cancel_all) &&
-		    io_kill_timeout(req, -ECANCELED))
-			canceled++;
+		if (io_match_task(req, tsk, cancel_all))
+			io_kill_timeout(req, &list);
 	}
 	raw_spin_unlock_irq(&ctx->timeout_lock);
 	spin_unlock(&ctx->completion_lock);
-	return canceled != 0;
+
+	return io_flush_killed_timeouts(&list, -ECANCELED);
 }
-- 
2.55.0

