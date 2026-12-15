Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305240;
	b=5tW1j7axO63VuyV3WFSk83FKH4myyyOLdZBMpCfqTjJ4hhujViEReos8BWxRhaXZ2iIc
	 T8jajqUWJLLiQnj9ahLVJLItsMWc/y6WxvG9EAVORrYbcWB5eNiUAAvOEhi7kiihzfr5Z
	 dq3HDkwFlczDebost6vbKHL+ZypY/OvsJxwMMEQRNActrQLd+AxmTjXGSg9sQzUVH6+0F
	 MF5r9AKJWtDOKkuRA7st412IMNZZKrl0RQBgMLDiPM1WNMTno/om1cne2eucYXaREo5mo
	 iduOodN2p5s2cWPeaTg73Xh+MnXXNvvFS/XUEG5PkInwCFE+IOmIzkX3aQxmeleAZwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eXhgAGKOefmdCG+SOQfMCQLrGoWCdQ8eZ6Qiu7Z9oqA=;
	b=wLVc30TxeaXkxQ8pYypcF0vo+a5LILHLwuH9uNSlWQ7ONaAb2dtOH6Ka6YuCMHGk5C2z
	 O6UTnro9zcE41gZDyBPS3cnjhcKuYiEIMufIUT7CGdRuW8B0SrHr47TdBlQtLjT28En8q
	 lQ9xaTkmte73IcRx1yLoThN18gpAjPaDMcNN2RlSyJoNAYE7oqys6uZWfceS8xJrLC1yo
	 ahAjWGRpYojfIwFDVXL7Oh0ljbDDdg42VT9Ulxet69EZplChpDMbSWK0M3J9bBUheQxs5
	 WtG3tumwB3k75wyXS7odxOq4oosd3xQd2pi9m4FaO5ktoUzjaryBDgQBxrte91gqCeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Hb9vV7ph;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8B31606A321
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 03:27:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8B31606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Hb9vV7ph
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cc751eddf25so147839a12.3
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 19:27:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797305239; x=1797910039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXhgAGKOefmdCG+SOQfMCQLrGoWCdQ8eZ6Qiu7Z9oqA=;
        b=Hb9vV7phdDwJuRZGBK7G+VE5rhAwuKIUzh4uhRrJGxVyfOLkp2KEILnh4WL1qu3RuD
         OwKRGPcR7+RGrMW2qBJpe24vhp/J3nx77/gCuFiCfv0QorrpkJwPnuA/XNPJS4jpdgpG
         j8tOEhN2xu9Mn/gUvyoOQnhyWIFuiLgeTsiYtvLRUFUv2aGN0KIon/kGRVbDgauMs0OP
         pVQmsfH9a1WoI8k5nowrZPaTIfUJAhu8TwxbWPZcBspypiqpBYConJ++U7a06S0oYZIc
         fnwes/mwqzDJUsT7FQ+sRdiQI00MHMzEfIwdwFGxwS3LWXfVOz7jIJibw2m/M63yR2mU
         eNzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305239; x=1797910039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXhgAGKOefmdCG+SOQfMCQLrGoWCdQ8eZ6Qiu7Z9oqA=;
        b=XBapmq+gvJSi8pAGPsVuMgwR7snIGJAdjLizFEHu8MYxNPQf7gIt3RLW6LDbIPuOKQ
         A2HfuFWISo8JkgdbY6H/s8Nu4DRTk8twK/BfPUBMKS5L46dcIgBeQR7/q7HlHbbEBntB
         b/rdyNEfwAvpRjvmNI8M1yczQDOUbLyqUAvRASw82fosm1bHV0zNUEMGBM4x0Ies7ljh
         RwZ9imGcKbfLHbMLK7FmNwzNQB1kcIogDQQ6GpsN+uLMql3ezm+gPMKvXYNfwRb+XC0m
         yS+OBzKjzkuXygzPV+EViVjaEpZEKZambVtR67oMqM9QnaJsI/H6TeNSOQFvLIETocir
         EOpg==
X-Gm-Message-State: AB4q+uGC+RBfZrqhpxTF4tjQ0nlYxQvWjr8bMo8N9xZi2kd9mOR3NHgB
	zoW5hLVpwMaCTbLNc9fs0CpsEWg5XC+XA2cMbib7OMQguSHypYCBQo3MbqHGk/i+6Nd1DogFheC
	L8oWSZZ8=
X-Gm-Gg: AZFdTZfBEhRxhgbQ8QVGmp0eSJXjbVfBjoohN8148foX6DyJN8JTALRSpPyRhtxw5Ab
	9hm6A3Y6w9nQQUltQFXMzntcnFZiNGSY1JGkQNN/1UfKLv0L+zr1HSbodhOkCVJpKhbyWtM50KS
	/NCK3Cm91aDevAC2J4MOoBbq7Gh4KxQnKP/87z8Fd0NObHAPJNenNqZfTQVhUsMJTHOT1sLGGF+
	k5TFNDO5PTRwz1UxhagBHGTSjI6cJ2pidNxxuGEFOfHqibrRUcFB9TfK4t0iBFIM+CC99oCaJc3
	a6iQd8I5oUMuPIR/vR3Kuof1cd64BSbN2RD1Ojw/MTarrI0pUMcwiVIWybajSC1urS43fUw2Cck
	ViQNg+FFiYKjm2XGxNQdXb1AMEc7HT2ccSxh9QRs08Jh16hHpCyJ1DIif4GX3jmjATO7llJU9Hh
	umAadiDzxjzXkkEbwdFVwXOXtt6BE1VL36JCiI41FNOwr+4o68oD0LA1HBKJPt8l1bewoDLuT6m
	D2/lM2Gv237T9AVoxt34AeyR0iTQRC7JDVvYLsuBtBwNtyB9r+a0AQ8VKc2x1jtnSpJ2Po6O3ew
	zsckD0o51MBMNR/YixQOtLR7XZAJo/9vpVv47SXJa9AAEM3dZZIVVLj+H0r5m3mnS0+rxBmZq22
	48g9AMI9aPTuw/TFbhCLBHV9DoU1+DpRu0p4=
X-Received: by 2002:a17:90a:e7cc:b0:3b4:139d:33ba with SMTP id 98e67ed59e1d1-3b931159efdmr1188015a91.4.1797305238525;
        Mon, 14 Dec 2026 19:27:18 -0800 (PST)
Received: from m5pro ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cad1sm3497675ad.48.2026.12.14.19.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:27:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 1/3] io_uring/waitid: hash requests that wait for a specific pid
Date: Mon, 14 Dec 2026 20:25:56 -0700
Message-ID: <20261215032705.1249856-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215032705.1249856-1-axboe@kernel.dk>
References: <20261215032705.1249856-1-axboe@kernel.dk>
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

Each waitid request has its own entry on the ->wait_chldexit waitqueue
of the task, and a child changing state runs the callback of every one
of them. With a request pending for each of N children, that's N
callbacks per exiting child, run with the waitqueue lock held and
interrupts disabled.

Have requests that wait for a specific pid share a single waitqueue
entry, and hash them on the pid they wait for. A child changing state
then only looks at the requests waiting for it. A hashed request is
linked into its bucket with the waitqueue entry it already has, hence
the request doesn't grow.

With 16,000 long running children and a request by pid for each, a job
server churning short lived jobs goes from 1,900 to 27,000 jobs/sec.
With 32 such servers in one process it goes from not making progress
to 64,000 jobs/sec.

Fixes: f31ecf671ddc ("io_uring: add IORING_OP_WAITID support")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 include/linux/io_uring_types.h |   1 +
 io_uring/io_uring.c            |   1 +
 io_uring/waitid.c              | 219 ++++++++++++++++++++++++++++++---
 3 files changed, 205 insertions(+), 16 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 1468bcb02893..1f8d41c291db 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -473,6 +473,7 @@ struct io_ring_ctx {
 	struct list_head	cq_overflow_list;
 
 	struct hlist_head	waitid_list;
+	struct list_head	waitid_pids;
 
 #ifdef CONFIG_FUTEX
 	struct hlist_head	futex_list;
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 1af4bffbb6d1..1bd30a321942 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -286,6 +286,7 @@ static __cold struct io_ring_ctx *io_ring_ctx_alloc(struct io_uring_params *p)
 	mutex_init(&ctx->tctx_lock);
 	ctx->submit_state.free_list.next = NULL;
 	INIT_HLIST_HEAD(&ctx->waitid_list);
+	INIT_LIST_HEAD(&ctx->waitid_pids);
 	xa_init_flags(&ctx->zcrx_ctxs, XA_FLAGS_ALLOC);
 #ifdef CONFIG_FUTEX
 	INIT_HLIST_HEAD(&ctx->futex_list);
diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 7ebf73053de6..562825282f1e 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -7,6 +7,7 @@
 #include <linux/fs.h>
 #include <linux/file.h>
 #include <linux/compat.h>
+#include <linux/hash.h>
 #include <linux/io_uring.h>
 
 #include <uapi/linux/io_uring.h>
@@ -31,16 +32,196 @@ struct io_waitid {
 	struct wait_queue_head *head;
 	struct siginfo __user *infop;
 	struct waitid_info info;
+	bool hashed;
 };
 
+/*
+ * Requests that wait for a specific pid share a single entry on the
+ * ->wait_chldexit waitqueue and are hashed on that pid, so that a child
+ * changing state only looks at the requests waiting for it, rather than
+ * run a callback for every pending request. A hashed request is linked into
+ * its bucket with its own waitqueue entry, which is otherwise unused. There's
+ * one of these per waitqueue that the requests of a ring wait on.
+ *
+ * ->list and ->nr are protected by ->uring_lock, the hash table by the
+ * waitqueue lock.
+ */
+struct io_waitid_pids {
+	struct list_head	list;
+	struct wait_queue_entry	wqe;
+	struct wait_queue_head	*head;
+	struct list_head	*hash;
+	unsigned int		hash_bits;
+	unsigned int		nr;
+};
+
+#define IO_WAITID_HASH_MIN_BITS	6
+#define IO_WAITID_HASH_MAX_BITS	16
+
+static void io_waitid_wake(struct io_kiocb *req);
+
+static struct list_head *io_waitid_pids_bucket(struct io_waitid_pids *wp,
+						struct pid *pid)
+{
+	return &wp->hash[hash_ptr(pid, wp->hash_bits)];
+}
+
+/* all tasks that may issue or complete a request share this */
+static struct wait_queue_head *io_waitid_head(struct io_kiocb *req)
+{
+	return &req->tctx->task->signal->wait_chldexit;
+}
+
+static int io_waitid_pids_wake(struct wait_queue_entry *wait,
+			       unsigned int mode, int sync, void *key)
+{
+	struct io_waitid_pids *wp = container_of(wait, struct io_waitid_pids, wqe);
+	struct task_struct *p = key;
+	struct pid *pid = task_pid(p);
+	struct wait_queue_entry *wqe, *tmp;
+
+	list_for_each_entry_safe(wqe, tmp, io_waitid_pids_bucket(wp, pid), entry) {
+		struct wait_opts *wo = container_of(wqe, struct wait_opts, child_wait);
+		struct io_waitid_async *iwa = container_of(wo, struct io_waitid_async, wo);
+
+		if (wo->wo_pid != pid)
+			continue;
+		if (!pid_child_should_wake(wo, p))
+			continue;
+		list_del_init(&wqe->entry);
+		io_waitid_wake(iwa->req);
+	}
+	return 0;
+}
+
+static struct list_head *io_waitid_pids_alloc_hash(unsigned int bits)
+{
+	struct list_head *hash;
+	unsigned int i;
+
+	hash = kvmalloc_array(1U << bits, sizeof(*hash), GFP_KERNEL_ACCOUNT);
+	if (hash) {
+		for (i = 0; i < (1U << bits); i++)
+			INIT_LIST_HEAD(&hash[i]);
+	}
+	return hash;
+}
+
+/* double the table if there are more requests than buckets, best effort */
+static void io_waitid_pids_grow(struct io_waitid_pids *wp)
+{
+	unsigned int i, bits = wp->hash_bits + 1;
+	struct list_head *hash, *old;
+
+	if (wp->nr <= (1U << wp->hash_bits) || bits > IO_WAITID_HASH_MAX_BITS)
+		return;
+	hash = io_waitid_pids_alloc_hash(bits);
+	if (!hash)
+		return;
+
+	spin_lock_irq(&wp->head->lock);
+	for (i = 0; i < (1U << wp->hash_bits); i++) {
+		struct wait_queue_entry *wqe, *tmp;
+
+		list_for_each_entry_safe(wqe, tmp, &wp->hash[i], entry) {
+			struct wait_opts *wo;
+
+			wo = container_of(wqe, struct wait_opts, child_wait);
+			list_move(&wqe->entry,
+				  &hash[hash_ptr(wo->wo_pid, bits)]);
+		}
+	}
+	old = wp->hash;
+	wp->hash = hash;
+	wp->hash_bits = bits;
+	spin_unlock_irq(&wp->head->lock);
+	kvfree(old);
+}
+
+static struct io_waitid_pids *io_waitid_pids_find(struct io_kiocb *req)
+{
+	struct wait_queue_head *head = io_waitid_head(req);
+	struct io_waitid_pids *wp;
+
+	lockdep_assert_held(&req->ctx->uring_lock);
+
+	list_for_each_entry(wp, &req->ctx->waitid_pids, list) {
+		if (wp->head == head)
+			return wp;
+	}
+	return NULL;
+}
+
+/* returns false on failure, the request then uses an entry of its own */
+static bool io_waitid_pids_get(struct io_kiocb *req)
+{
+	struct io_waitid_pids *wp;
+
+	wp = io_waitid_pids_find(req);
+	if (wp)
+		goto found;
+
+	wp = kzalloc_obj(*wp, GFP_KERNEL_ACCOUNT);
+	if (!wp)
+		return false;
+	wp->hash_bits = IO_WAITID_HASH_MIN_BITS;
+	wp->hash = io_waitid_pids_alloc_hash(wp->hash_bits);
+	if (!wp->hash) {
+		kfree(wp);
+		return false;
+	}
+	wp->head = io_waitid_head(req);
+	init_waitqueue_func_entry(&wp->wqe, io_waitid_pids_wake);
+	list_add(&wp->list, &req->ctx->waitid_pids);
+	add_wait_queue(wp->head, &wp->wqe);
+found:
+	wp->nr++;
+	io_waitid_pids_grow(wp);
+	return true;
+}
+
+static void io_waitid_pids_put(struct io_kiocb *req)
+{
+	struct io_waitid_pids *wp = io_waitid_pids_find(req);
+
+	if (WARN_ON_ONCE(!wp) || --wp->nr)
+		return;
+	remove_wait_queue(wp->head, &wp->wqe);
+	list_del(&wp->list);
+	kvfree(wp->hash);
+	kfree(wp);
+}
+
 static void io_waitid_free(struct io_kiocb *req)
 {
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 	struct io_waitid_async *iwa = req->async_data;
 
+	if (iw->hashed)
+		io_waitid_pids_put(req);
 	put_pid(iwa->wo.wo_pid);
 	io_req_async_data_free(req);
 }
 
+static void io_waitid_arm(struct io_kiocb *req)
+{
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+	struct io_waitid_async *iwa = req->async_data;
+	struct io_waitid_pids *wp;
+
+	iw->head = io_waitid_head(req);
+	if (!iw->hashed) {
+		add_wait_queue(iw->head, &iwa->wo.child_wait);
+		return;
+	}
+
+	wp = io_waitid_pids_find(req);
+	spin_lock_irq(&iw->head->lock);
+	list_add(&iwa->wo.child_wait.entry,
+		 io_waitid_pids_bucket(wp, iwa->wo.wo_pid));
+	spin_unlock_irq(&iw->head->lock);
+}
+
 static bool io_waitid_compat_copy_si(struct io_waitid *iw, int signo)
 {
 	struct compat_siginfo __user *infop;
@@ -230,8 +411,7 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 		/* Don't retry if cancel found it meanwhile */
 		ret = -ECANCELED;
 		if (!(atomic_read(&iw->refs) & IO_WAITID_CANCEL_FLAG)) {
-			iw->head = &current->signal->wait_chldexit;
-			add_wait_queue(iw->head, &iwa->wo.child_wait);
+			io_waitid_arm(req);
 			ret = __do_wait(&iwa->wo);
 			if (ret == -ERESTARTSYS) {
 				/* retry armed, drop our ref */
@@ -246,19 +426,10 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 	io_req_task_complete(tw_req, tw);
 }
 
-static int io_waitid_wait(struct wait_queue_entry *wait, unsigned mode,
-			  int sync, void *key)
+/* called with the waitqueue lock held and the request off the waitqueue */
+static void io_waitid_wake(struct io_kiocb *req)
 {
-	struct wait_opts *wo = container_of(wait, struct wait_opts, child_wait);
-	struct io_waitid_async *iwa = container_of(wo, struct io_waitid_async, wo);
-	struct io_kiocb *req = iwa->req;
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
-	struct task_struct *p = key;
-
-	if (!pid_child_should_wake(wo, p))
-		return 0;
-
-	list_del_init(&wait->entry);
 
 	/*
 	 * Cancel or issue is in progress. Leave ->head alone, so that whoever
@@ -266,13 +437,27 @@ static int io_waitid_wait(struct wait_queue_entry *wait, unsigned mode,
 	 * before it can complete and free it.
 	 */
 	if (atomic_fetch_inc(&iw->refs) & IO_WAITID_REF_MASK)
-		return 1;
+		return;
 
 	/* pairs with the smp_load_acquire() in io_waitid_remove_wq() */
 	smp_store_release(&iw->head, NULL);
 
 	req->io_task_work.func = io_waitid_cb;
 	__io_req_task_work_add(req, IOU_F_TWQ_IN_WAKE);
+}
+
+static int io_waitid_wait(struct wait_queue_entry *wait, unsigned mode,
+			  int sync, void *key)
+{
+	struct wait_opts *wo = container_of(wait, struct wait_opts, child_wait);
+	struct io_waitid_async *iwa = container_of(wo, struct io_waitid_async, wo);
+	struct task_struct *p = key;
+
+	if (!pid_child_should_wake(wo, p))
+		return 0;
+
+	list_del_init(&wait->entry);
+	io_waitid_wake(iwa->req);
 	return 1;
 }
 
@@ -288,6 +473,7 @@ int io_waitid_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	if (unlikely(!iwa))
 		return -ENOMEM;
 	iwa->req = req;
+	iw->hashed = false;
 
 	iw->which = READ_ONCE(sqe->len);
 	iw->upid = READ_ONCE(sqe->fd);
@@ -329,12 +515,13 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 	 * iw->head is valid under the ring lock, and as long as the request
 	 * is on the waitid_list where cancelations may find it.
 	 */
-	iw->head = &current->signal->wait_chldexit;
 	hlist_add_head(&req->hash_node, &ctx->waitid_list);
 
 	init_waitqueue_func_entry(&iwa->wo.child_wait, io_waitid_wait);
 	iwa->wo.child_wait.private = req->tctx->task;
-	add_wait_queue(iw->head, &iwa->wo.child_wait);
+	if (iwa->wo.wo_type == PIDTYPE_PID && iwa->wo.wo_pid)
+		iw->hashed = io_waitid_pids_get(req);
+	io_waitid_arm(req);
 
 	ret = __do_wait(&iwa->wo);
 	if (ret == -ERESTARTSYS) {
-- 
2.55.0

