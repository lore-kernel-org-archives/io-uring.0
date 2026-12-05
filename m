Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512370;
	b=OoTKQAqQyT+cP/fAJFsKzEVOKV0BB6Oz1RaDnGPztbGDC1R3zge1WeLgpjXBQkdzJImL
	 dNzV7iXXK3LN7d0GXQ7DRlCytMOtoR7/zYs75zFDSOYum0+nUiCcWUAPZScbGbLU2wofo
	 ZB6F2EK2XlArHHT+rQPzqj3GsOz043bDkHqj4cYEMVmlQT0Yh7keCf6JanQrdfIK/PC1v
	 IJiKxj2qyKzftirkgkf4MskK3cWiiLO96f7Tia/NN5VNviDhGDVY561yOdEgnVoyVF1E3
	 mFOVIakebF2tEsc4N0huaF31IfQfcST6sS4JPFlvpFOgXNOohZwio/MzPmnVRIGgpdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Rw3n9wupodihY3RCJvwxs2KLezzdvWuVXM4nRUUu60=;
	b=DT7hod+GxlnTVfg3djl1akGvn5QI+Ai7PvVd6WoumCiRVw39JLZU60ADazL/GRVdeS3I
	 XaIqM7cvIkzSjrvGewtzwtsXpo6JqSJFPPI8vMZ+ykGHShB6zyNFGxXRyhHItTTfxWn8K
	 UPuHRF7+uMZPclLy3DPrD/JhOiuNHVBsYApB1c66RzFAwINZUfCxi3e1ont8jmEXdN0cW
	 NoqzOfbOgla1b4W4/jfkihZlVmlxKPu5HhbugpSq3mJrneaPznVBIjGwzS+HBHALCXi5h
	 DuYblxmIEArBctIp+A6M3QM0EdiPE8JHAYLQJKGEh9p/5WLOadH6ddK50V05Jmshmxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pSQnaP00;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71A88606A322
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71A88606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pSQnaP00
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-6e560e00a86so1097355eaf.1
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512369; x=1797117169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Rw3n9wupodihY3RCJvwxs2KLezzdvWuVXM4nRUUu60=;
        b=pSQnaP00+VV6zw4oheut1izUooxmwNnJZ8qat1RgdrF78J0E3oKdraDSTkHg7cYd8T
         mqZXPHwIGplizquwqPgPgtdFWg61kRvk0pbDluRAwfJs2O/Hkwemg6/gR9zddzj9Kpcy
         xO44XNdKs9/UtNQ7dQ0lrJFhuSjTyCVnv9l56tM3tuy3BX96MhdmK1Xtkx0ekhmCnSGb
         b+8wLLM+my4N8vJ8mciKBE7i6/zkaj4Wyz/jsizKdveKuYN4Hc5bVlE19izx+JEkrjb6
         DYRSp1lBcM47Sz2HuGU6++Cxnt5YZZ9GVOttLCwnKCd9GBvnE1eJQfxt5dpX/fgxF1nJ
         gKFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512369; x=1797117169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Rw3n9wupodihY3RCJvwxs2KLezzdvWuVXM4nRUUu60=;
        b=mmNTEtaVA29uILBwlWu6wuqNgV69GV/kfNhuVp16AdEBLka73s7edHUSul7DJOhZYK
         gnZX8XmcSPXIhaEvnp43Fd+D+JjiIZ2MhE4cDDAgovbpr8FLmNVuv1xFAJbKoDdSOScP
         7DGq/C1aHGMlqPLFPdwvU57WxZ4nFECuGKv31Avh3VGOeWEP1JiH7USJ8XQi0cF9MD28
         fXtk0adJnWVFfJkYKSzpEIVySR0lsGjg1LF+ybD9qPKOdFw6orZvnWxFM6050zS7Bvo5
         CDoopTmsszL3aE34Nv08ojNc37QMcntcuHxI8Cl5jtWfO0aZB+tYtoZ39gg3AxE+1/yR
         UbxA==
X-Gm-Message-State: APuU4Z8v5W0D24OIiUKfVj/nY+R1sPyPnt8yQ37tSgkN9MOp5cCa9mGN
	jyFgtTJVuO0bW4ZF0oGA8ryKcqaLjnIwmAMu7PrABmZv2SPZHAFPBB2ywBWv2pXyj8I=
X-Gm-Gg: AZFdTZfg1GqmZxKVS553d4tjHCVIO/7p4rT2B4ubsF1C1ZrqoSpXfFaHpi4KjxmhZCR
	Envw3kySo+/SarMKIOsQK6wiX62ZhQM5FiBpTMKESFtc1fAeV5/dKc94rla7JiM4Vv+P9JK5ui8
	X5HQ5uSW9Ekrzzw8ReczX6SWJxoOCqTXFxgpUsWMIAFGAgSM4WtC/PDoz74sDLfZMOK4NKH7p03
	IbJuy5R4ZZYeOTf8Z28AZn8/hillCHYXpP5yI0W1jpBhtFhZk3vfw2GT0UEx/iF8X3hVKIWkf7O
	5oyFzxo/psP+ZPq/YD+hqsCbgvqZkLt7hk2wM1NsbW4XocBGuyn/Qicf84pf2z++cPSmy24MSSO
	dLPzVgw352gAHQUys0oJ42gJ6all6UOS8N+16XksR0u3scCk0Wn5y9llS3q7nFiRXdePaIggkXj
	4tLOsJqDecjB4HDtP2skBM2CJKmHOkeYClDIoRhrAb0Qa52pmxPZHvXfil3m0ubofSP+ujo8miZ
	x0lmGscOrVVu0B/kzMDtnoGCJTVZC8AclDSbqmGxp02YViURD/1PSaNIyp2xhk634MMJ9DbTFH6
	yO2SUMd48d8t5EgH+QoLtzsW95B/FSPQ3lERdpjeXIxkovhVwsQSeIfEYcMgzKwrnOHDfATCyOX
	D2/zMa3s3sx4U+rNx4YffHNLKpqUOh5rhfYHf
X-Received: by 2002:a05:6820:c751:b0:71a:ee95:bfe6 with SMTP id 006d021491bc7-71bf20524bfmr3658052eaf.35.1796512369459;
        Sat, 05 Dec 2026 15:12:49 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f7dd42a8sm6279788a34.0.2026.12.05.15.12.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:12:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 08/13] io_uring/timeout: flush timeouts outside of the timeout lock
Date: Sat,  5 Dec 2026 23:12:28 +0000
Message-ID: <20261205231233.4140988-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231233.4140988-1-axboe@kernel.dk>
References: <20261205231233.4140988-1-axboe@kernel.dk>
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
[axboe: 6.6 passes the task rather than the tctx to io_kill_timeouts()
and io_match_task()]
---
 io_uring/timeout.c | 45 +++++++++++++++++++++++++++++++--------------
 1 file changed, 31 insertions(+), 14 deletions(-)

diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 9c536c797a4c..f9dbdfd3e776 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -91,7 +91,27 @@ static void io_timeout_complete(struct io_kiocb *req, struct io_tw_state *ts)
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
@@ -99,21 +119,17 @@ static bool io_kill_timeout(struct io_kiocb *req, int status)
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
@@ -145,10 +161,11 @@ __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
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
@@ -722,7 +739,7 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct task_struct *tsk,
 			     bool cancel_all)
 {
 	struct io_timeout *timeout, *tmp;
-	int canceled = 0;
+	LIST_HEAD(list);
 
 	/*
 	 * completion_lock is needed for io_match_task(). Take it before
@@ -733,11 +750,11 @@ __cold bool io_kill_timeouts(struct io_ring_ctx *ctx, struct task_struct *tsk,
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

