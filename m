Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125590;
	b=XxH4/geaGlYmKq5TJgr0ddVE5lFdc4I8w70EKwIazb1+ici4YuOyQzbQsBSzXtpm1aw6
	 0Nw7yU9WkgC6pZIvt6XfxtV/JEALPlLJfWwvHpxpjV7woFBnnKyM04NgFFAOJ0/Sw6On5
	 l44TjgprPoWIw7zZGyugdxvfFebt6QuSfygH8ieM6dc23fPqc1KeschudLMq9KH6NDGyz
	 gWwG4vFv8khaP0E6U/ypZ/rGa9GcfU8I773N/B22R0hC8s2e426i8H2ERjKUuBihyAD9n
	 gjOnSSu83TtKAjXQDQ/p8D2aBjVVeqetq/fBANRViEci6L0Y++452xMJJw/5gI+DpaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=yN2GXJ5fx5SnpjaGqNeD7XihX5zZpTtN6/SjrjPqXmE=;
	b=2K4h7ST662vZQTwKe3rS9GVo+L0egiLf9pDyddM20K3KeBZZs19yP+KlQ9WZG/iS5a+1
	 q2IfPWB36lPXqDq4tuhXw52H5sQ/GNBtrzG3Jiu31WGkS2UuuKub+Wd7d9IAp/U320A1B
	 NwOqKomMhxDDCP9l5YcAJHW3MOty9d4whDlg7ZZJfERD9/0kxJqRKwiQz35TjfoBxipJo
	 034r8EeXdzrCyozYF1T3cwg8a9vXZlCFa0CTbnyHgzaedb39g15erIM0KuxyRxbRZ3ius
	 3K7L8ipgeiuyg8Z91hYpTej+QmRDWzubP5jsnjdaLlCG/wfDVWOMswVtrV8Qj50Q0ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=oETvtjlt;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D66606A31A
	for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 15:19:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=oETvtjlt
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38aa42d64daso4763423eec.0
        for <io-uring@vger.kernel.org>; Thu, 24 Dec 2026 07:19:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798125589; x=1798730389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yN2GXJ5fx5SnpjaGqNeD7XihX5zZpTtN6/SjrjPqXmE=;
        b=oETvtjltE2hvabOPTIDcnlhvQKmhMK/v2/iIYBLjtNA0ZjNzfHDNQyAq2IKT9HfDbG
         0cNpaAbh2uyGMUQFKxD/GSU3Q29tabw9zy1pCtwEnR0iRQvcKgBQuO+UlfKeDMc9CkUh
         zEjgqR6Y45uISYTB/JlpUM79x5DvwUPjSRAp+z2WDu23ZbVTVyj8sZ2ioc4jnef90e1O
         uJqzKzzYgIwNoRtGSKy2evAh+ZbskGe6ta+1mOshzGNt8QHFTm9+ftOC3M1SWpbxp3lE
         vxxxPm5Iu0pfOsQYWzSaS0V/C3k8ONHQ5LQdUHYBpu3wsGMB0BUzBfT1AheD4McUUC9W
         DBNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798125589; x=1798730389;
        h=content-transfer-encoding:content-type:subject:from:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yN2GXJ5fx5SnpjaGqNeD7XihX5zZpTtN6/SjrjPqXmE=;
        b=txQ593bizaFJFV7ZRdtJXi58NmtSqFyVA8d4OfEFn0d1AdLQBsBlDF7/SWzkXTxrO4
         8JV+4ErNmGUXQlYY1FR6+zD54p08OugNSyZ1MVTxVfUGMyCzE/F1LvPX52zcUVMQCZWs
         ss/GVwCBp7g1uiUWCyho6Tjj7NIw1pt/BXhHjBCle9BlG6NOVEqWQwKml6DzS60S6GIb
         GrM/fgKHMKsK42wikIaZCIP7NMv1UnFr0MowRowwOE9TLMdRPszuvClhAPhimGaBPx2b
         0c+99klD0bCRcUY+2/T/XKlUBB9OOjFLyENnr4EuWXzqgfe4xD/toI9HuUpCvwsNzZD1
         O9Ew==
X-Gm-Message-State: AB4q+uFVGcgtymsvECCS3RMngi0KkTez9Qc0axZGNAmlC4QdGbwO4ury
	6C/9zBUlbd075beIQg6BtAQk/029sV0peTlP2B0R5wj2jEFjsxBbpGqCLO+WWaBzeioCExGjiSg
	mLb0wZMk=
X-Gm-Gg: AZFdTZcUe7GQHTgRbIqqscdhuOyTMeEM23iMWjnHhWIKpcBcMnM5E8B0kNajbcGhACI
	R38zkxt62+OnSBkxhs56TaZiBs5bZUHbGBVPaDcACbyPBCpS1fa3zi5UBo2dDeON4PvUR55+pKr
	6X9qxd24r/lodYi0MKfffymbNkNi7Mx4ZBtXnz0lzluyT57o2OmGTL0KjgcE7zu1/bSXSWGLImc
	02nUlMkYPvDBh9yfptbbO3HTjxGxiIfyzDxZuXJ+MF+vej9+lqyDZtfC3M9KauUO87mZk3dEq4m
	ZA7XT6ak9IrqqKNMoFYvfSBq4U/6PHxAw+CawH/6Pr4JNkORSnUNfVdXMJxqjxAz9xx/iIRDcAn
	UoxttFEHV+/dIsBX79QIBGpaGFKjwCDLLW7ZdtwLsWEyOvBmCFG+tWlb4huwvqU3wpMoVXc70bE
	O3eE35DnspOCx2z/aF7+NpgCCDisUd4EYD0YbCD9ff6bnllqb5SzKDbkEZsKaNw7Ys/4p6kF2mY
	uCo27TnBDVyPH5d7i3gxn+QZ0i7tCyzJmgEFCKZV2MfKfFq5mvm3kYYikHOdHKEbr7w0dkzxPQn
	nisW/ih0JQ5xrA9EJ4e/s9fyEa9P7gXxkcfuS/w+zqkUGH6J5vhmo+ZnyOB3hJAmkZdts1JDOE+
	DYl9v6pnDzeoltbAiNVeZS6eYXutTBMEVxJCulHSVoTp8zdS3igCoVb5gp8Npzr/MrkSOH2yV
X-Received: by 2002:a05:7300:d507:b0:386:a8a1:9855 with SMTP id 5a478bee46e88-38b1487aeb9mr13391756eec.1.1798125589029;
        Thu, 24 Dec 2026 07:19:49 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm54069954eec.19.2026.12.24.07.19.48
        for <io-uring@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 07:19:48 -0800 (PST)
Message-ID: <900a2f95-9c3f-4a26-aa16-a21f9687b9a2@kernel.dk>
Date: Thu, 24 Dec 2026 08:19:47 -0700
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
Content-Language: en-US
To: io-uring <io-uring@vger.kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH] io_uring: point the tctx node at the tctx rather than the
 task
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Everyone walking ctx->tctx_list wants the io_uring_task, and gets it
through node->task->io_uring. Store the tctx in the node instead, the
task is tctx->task for the one user that needs it. A node never
outlives its tctx, so the NULL check in io_uring_try_cancel_iowq() can
go as well.

No functional change. This is in preparation for thread identity
handoff, where the tctx moves to a different task: the node then
doesn't need updating.

Signed-off-by: Jens Axboe <axboe@kernel.dk>

---

diff --git a/io_uring/cancel.c b/io_uring/cancel.c
index 363f912e6a7d..b20c37e9c8ae 100644
--- a/io_uring/cancel.c
+++ b/io_uring/cancel.c
@@ -209,9 +209,9 @@ static int __io_async_cancel(struct io_cancel_data *cd,
 	ret = -ENOENT;
 	list_for_each_entry(node, &ctx->tctx_list, ctx_node) {
 		/* has been done above, don't count what is running there */
-		if (all && node->task->io_uring == tctx)
+		if (all && node->tctx == tctx)
 			continue;
-		ret = io_async_cancel_one(node->task->io_uring, cd);
+		ret = io_async_cancel_one(node->tctx, cd);
 		if (ret != -ENOENT) {
 			if (!all)
 				break;
@@ -515,13 +515,13 @@ static __cold bool io_uring_try_cancel_iowq(struct io_ring_ctx *ctx)
 	mutex_lock(&ctx->uring_lock);
 	mutex_lock(&ctx->tctx_lock);
 	list_for_each_entry(node, &ctx->tctx_list, ctx_node) {
-		struct io_uring_task *tctx = node->task->io_uring;
+		struct io_uring_task *tctx = node->tctx;
 
 		/*
 		 * io_wq will stay alive while we hold uring_lock, because it's
 		 * killed after ctx nodes, which requires to take the lock.
 		 */
-		if (!tctx || !tctx->io_wq)
+		if (!tctx->io_wq)
 			continue;
 		cret = io_wq_cancel_cb(tctx->io_wq, io_cancel_ctx_cb, ctx, true);
 		ret |= (cret != IO_WQ_CANCEL_NOTFOUND);
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index ce264b385b2a..9f083e29c2e7 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2662,7 +2662,8 @@ static __cold void io_ring_exit_work(struct work_struct *work)
 					ctx_node);
 		/* don't spin on a single task if cancellation failed */
 		list_rotate_left(&ctx->tctx_list);
-		ret = task_work_add(node->task, &exit.task_work, TWA_SIGNAL);
+		ret = task_work_add(node->tctx->task, &exit.task_work,
+				    TWA_SIGNAL);
 		if (WARN_ON_ONCE(ret))
 			continue;
 
diff --git a/io_uring/register.c b/io_uring/register.c
index 6f491ba9c44c..4059b686a47d 100644
--- a/io_uring/register.c
+++ b/io_uring/register.c
@@ -419,7 +419,7 @@ static __cold int io_register_iowq_max_workers(struct io_ring_ctx *ctx,
 	/* now propagate the restriction to all registered users */
 	mutex_lock(&ctx->tctx_lock);
 	list_for_each_entry(node, &ctx->tctx_list, ctx_node) {
-		tctx = node->task->io_uring;
+		tctx = node->tctx;
 		if (WARN_ON_ONCE(!tctx->io_wq))
 			continue;
 
diff --git a/io_uring/tctx.c b/io_uring/tctx.c
index a5fe30993a37..775e07b7bf58 100644
--- a/io_uring/tctx.c
+++ b/io_uring/tctx.c
@@ -127,7 +127,7 @@ static int io_tctx_install_node(struct io_ring_ctx *ctx,
 	if (!node)
 		return -ENOMEM;
 	node->ctx = ctx;
-	node->task = current;
+	node->tctx = tctx;
 
 	ret = xa_err(xa_store(&tctx->xa, (unsigned long)ctx,
 				node, GFP_KERNEL));
@@ -226,7 +226,6 @@ __cold void io_uring_del_tctx_node(unsigned long index)
 	if (!node)
 		return;
 
-	WARN_ON_ONCE(current != node->task);
 	WARN_ON_ONCE(list_empty(&node->ctx_node));
 
 	mutex_lock(&node->ctx->tctx_lock);
diff --git a/io_uring/tctx.h b/io_uring/tctx.h
index 76ad1ad4594e..2f5d77346d7f 100644
--- a/io_uring/tctx.h
+++ b/io_uring/tctx.h
@@ -2,7 +2,7 @@
 
 struct io_tctx_node {
 	struct list_head	ctx_node;
-	struct task_struct	*task;
+	struct io_uring_task	*tctx;
 	struct io_ring_ctx	*ctx;
 };
 
-- 
Jens Axboe

