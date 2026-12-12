Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048137;
	b=hYtwd7kVpOdwMB+GqDEJB9UlHyvQ3Bn0N59ErmM171OH6v1Py9ta2o/ENX2tvO8Idp6u
	 NuK9VA53TnAo0Op4fln1adO/UxH+Xfs4DtAGTl50bRt3WQeYbKoh4f4ngqexZU/PUE+Fh
	 4F9L6v2T46ImQOYEnrCsulBiWif8zoPYOxDsX7Or4VNR38ysudYdDD8Vi+mLmIZtHwoJC
	 Jz+6qQH2Hh/4MID9JJYQ7M3H89jqZTb827puF28tYUAeWFtoImBX+OBdJqkYeWF0NQq0r
	 JX7V6stl8xptpDQ7nzp4DrpJjMt1U3m4vJKd4PDSZK9xnxLVfCbGoTyx76HvHSbKVkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048137;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=JusPMIpwB/Ok3I+N37NxNLoC7L4gL9dNXSQTOh1yqzA=;
	b=5QoK8m7SJHoeKbic1LXm+O5mlKuMXmLpjg17T55C/HDXz0yEDRMQS+DYceWvH+N56qBF
	 QWjgWP8ksQFpDYuJdFKFk0pt43s4Ym2+ef3OhnP8AWuDeAZAJi4jmGihmpeEUU3WkgMHX
	 ghgNCytj+nIEIfXZYvGKZbcSPW+V8YOSwjTXfjE+Bxj1RuX3Fm9WdEcHGcEjUu65d+lEv
	 PEz2VzZvZcJf8Tkl2V1wFJgOdhVl0K36MvPuuXMB6x1fAnhtgCPztBGx/VHpsGWYxQpDJ
	 3UlmRnozMGY/y4FbADrcI2IH2RJuvS706TUWD2dCXqAbf6Wb4WYR0T+m3XYOBLhS/Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC49C606A330
	for <io-uring@vger.kernel.org>; Sat, 12 Dec 2026 04:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC49C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from summer05 (unknown [111.199.69.137])
	by APP-01 (Coremail) with SMTP id qwCowACHrvg5xxxrIBvEAg--.2683S5;
	Sat, 12 Dec 2026 12:02:12 +0800 (CST)
From: Weichen Zhang <zhangweichen2026@iscas.ac.cn>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org
Subject: [RFC PATCH 3/3] io_uring: help queued lock owners within worker limits
Date: Sat, 12 Dec 2026 12:02:00 +0800
Message-ID: <4398cdb7a68be69fd005827d156add7457470616.1797005462.git.zhangweichen2026@iscas.ac.cn>
X-Mailer: git-send-email 2.56.0.windows.4
In-Reply-To: <cover.1797005462.git.zhangweichen2026@iscas.ac.cn>
References: <cover.1797005462.git.zhangweichen2026@iscas.ac.cn>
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
X-CM-TRANSID:qwCowACHrvg5xxxrIBvEAg--.2683S5
X-Coremail-Antispam: 1UD129KBjvAXoWfXw1rXFWDGF47Ww4DGF4kWFg_yoW5ur1rAo
	WfX3Waq3W8JFn8AFy8Jw17JFy8Wa1kG3srAr1rCrs8ArnFvryvvw13ur43ZF45J3W09a1x
	GryxW3ySvF18KF97n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYu7k0a2IF6w4kM7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
	I2jVAFwI0_JrWl82xGYIkIc2x26xkF7I0E14v26r1I6r4UM28lY4IEw2IIxxk0rwA2F7IY
	1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20x
	vEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04
	k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18
	MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr4
	1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU59iSJUUUUU==
X-CM-SenderInfo: x2kd0wpzhluxdhqsij2w6l2u1dvotugofq/

A worker can wait for a lock held by a queued virtual thread while every
worker is occupied by another waiter. Let that worker temporarily execute
the queued owner on its own scheduling entity. Return after the required
unlock and unwind nested dependencies in stack order.

Claim the owner with an atomic state transition and leave its work item
in io-wq. The ordinary dequeuer waits for that claim to end. Watch owner
eligibility and lock release so another waiter can help when necessary.
The same protocol covers owners from another submission context.

Connect mutex and rwsem waits and unlocks to this protocol. Track rwsem
readers separately so a writer can help queued read owners as well.

Enable IO_URING_VTHREAD after the execution, scheduling and helping paths
are in place.

Signed-off-by: Weichen Zhang <zhangweichen2026@iscas.ac.cn>
---
 include/linux/rwsem.h  |  12 +-
 init/Kconfig           |   9 +
 io_uring/vthread.c     | 568 ++++++++++++++++++++++++++++++++++++++++-
 kernel/locking/mutex.c |  20 +-
 kernel/locking/rwsem.c | 134 ++++++++--
 5 files changed, 717 insertions(+), 26 deletions(-)

diff --git a/include/linux/rwsem.h b/include/linux/rwsem.h
index 6a1a7bae5..9062fbe54 100644
--- a/include/linux/rwsem.h
+++ b/include/linux/rwsem.h
@@ -319,16 +319,20 @@ do {								\
  * [ This API should be avoided as much as possible - the
  *   proper abstraction for this case is completions. ]
  */
-extern void down_read_non_owner(struct rw_semaphore *sem) __acquires_shared(sem);
-extern void up_read_non_owner(struct rw_semaphore *sem) __releases_shared(sem);
 #else
 # define down_read_nested(sem, subclass)		down_read(sem)
 # define down_read_killable_nested(sem, subclass)	down_read_killable(sem)
 # define down_write_nest_lock(sem, nest_lock)	down_write(sem)
 # define down_write_nested(sem, subclass)	down_write(sem)
 # define down_write_killable_nested(sem, subclass)	down_write_killable(sem)
-# define down_read_non_owner(sem)		down_read(sem)
-# define up_read_non_owner(sem)			up_read(sem)
+#endif
+
+#if defined(CONFIG_DEBUG_LOCK_ALLOC) || defined(CONFIG_IO_URING_VTHREAD)
+extern void down_read_non_owner(struct rw_semaphore *sem) __acquires_shared(sem);
+extern void up_read_non_owner(struct rw_semaphore *sem) __releases_shared(sem);
+#else
+# define down_read_non_owner(sem) down_read(sem)
+# define up_read_non_owner(sem) up_read(sem)
 #endif
 
 #endif /* _LINUX_RWSEM_H */
diff --git a/init/Kconfig b/init/Kconfig
index 8583d9f06..5e9a1d532 100644
--- a/init/Kconfig
+++ b/init/Kconfig
@@ -934,6 +934,15 @@ config UCLAMP_BUCKETS_COUNT
 
 	  If in doubt, use the default value.
 
+config IO_URING_VTHREAD
+	bool "io_uring speculative execution on virtual threads"
+	depends on X86_64 && IO_URING && SMP && SCHED_PROXY_EXEC
+	help
+	  Issue blockable io_uring requests on pooled kernel virtual threads.
+	  Each virtual thread has a task and kernel stack, and borrows the
+	  scheduling entity of a submitter or io-wq worker. On sleep, the
+	  submitter queues the continuation for a worker to resume.
+
 config SCHED_PROXY_EXEC
 	bool "Proxy Execution"
 	# Avoid some build failures w/ PREEMPT_RT until it can be fixed
diff --git a/io_uring/vthread.c b/io_uring/vthread.c
index 23040ae9c..c4681bb72 100644
--- a/io_uring/vthread.c
+++ b/io_uring/vthread.c
@@ -57,8 +57,236 @@ enum io_vthread_exec_flag {
 	IO_VTHREAD_FULL_WORK,
 };
 
+/* Reader records are published only after acquisition and removed before unlock. */
+static DEFINE_RAW_SPINLOCK(reader_lock);
+static DEFINE_HASHTABLE(reader_owners, 8);
+static DEFINE_HASHTABLE(reader_waiters, 8);
+
+static void reader_notify_sem(struct rw_semaphore *sem,
+			      struct wake_q_head *wake_q)
+{
+	struct io_vthread *v;
+
+	hash_for_each_possible(reader_waiters, v, reader_wait_node,
+			       (unsigned long)sem) {
+		if (v->waiting_read_sem == sem)
+			wake_q_add(wake_q, v->task);
+	}
+}
+
 static void reader_notify(struct io_vthread *v, struct wake_q_head *wake_q)
 {
+	struct io_vthread_reader *r;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&reader_lock, flags);
+	list_for_each_entry(r, &v->readers, v_node)
+		reader_notify_sem(r->sem, wake_q);
+	raw_spin_unlock_irqrestore(&reader_lock, flags);
+}
+
+static void reader_unwait(struct io_vthread *v)
+{
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&reader_lock, flags);
+	if (!hlist_unhashed(&v->reader_wait_node))
+		hash_del(&v->reader_wait_node);
+	v->waiting_read_sem = NULL;
+	raw_spin_unlock_irqrestore(&reader_lock, flags);
+}
+
+static bool reader_owned(struct io_vthread *v, struct rw_semaphore *sem)
+{
+	struct io_vthread_reader *r;
+	unsigned long flags;
+	bool found = false;
+
+	raw_spin_lock_irqsave(&reader_lock, flags);
+	list_for_each_entry(r, &v->readers, v_node) {
+		if (r->sem == sem) {
+			found = true;
+			break;
+		}
+	}
+	raw_spin_unlock_irqrestore(&reader_lock, flags);
+	return found;
+}
+
+static void reader_require_worker(struct io_vthread *v)
+{
+	v->worker_only = true;
+	if (!v->worker) {
+		/* Queue before acquiring an ownerless or unrecorded read lock. */
+		set_current_state(TASK_UNINTERRUPTIBLE);
+		schedule();
+	}
+}
+
+struct io_vthread_reader *io_vthread_read_prepare(struct rw_semaphore *sem,
+						  bool trylock, bool non_owner)
+{
+	struct io_vthread *v;
+	struct io_vthread_reader *r;
+	unsigned long flags;
+	int i;
+
+	v = current->io_vthread;
+	if (!in_task() || !v)
+		return NULL;
+	if (non_owner) {
+		reader_require_worker(v);
+		return NULL;
+	}
+	raw_spin_lock_irqsave(&reader_lock, flags);
+	list_for_each_entry(r, &v->readers, v_node) {
+		if (r->sem == sem) {
+			raw_spin_unlock_irqrestore(&reader_lock, flags);
+			return r;
+		}
+	}
+	raw_spin_unlock_irqrestore(&reader_lock, flags);
+	for (i = 0; i < ARRAY_SIZE(v->inline_readers); i++) {
+		r = &v->inline_readers[i];
+		if (!r->sem)
+			goto found;
+	}
+	r = kzalloc(sizeof(*r), trylock ? GFP_NOWAIT : GFP_NOFS);
+	if (!r) {
+		if (trylock)
+			return ERR_PTR(-ENOMEM);
+		reader_require_worker(v);
+		return NULL;
+	}
+	r->dynamic = true;
+found:
+	r->sem = sem;
+	r->v = v;
+	return r;
+}
+
+void io_vthread_read_acquired(struct io_vthread_reader *r, bool success)
+{
+	unsigned long flags;
+
+	if (!r)
+		return;
+	if (!success) {
+		if (!r->depth) {
+			r->sem = NULL;
+			if (r->dynamic)
+				kfree(r);
+		}
+		return;
+	}
+	raw_spin_lock_irqsave(&reader_lock, flags);
+	if (!r->depth++) {
+		list_add_tail(&r->v_node, &r->v->readers);
+		hash_add(reader_owners, &r->hash_node, (unsigned long)r->sem);
+	}
+	raw_spin_unlock_irqrestore(&reader_lock, flags);
+}
+
+void io_vthread_read_release(struct rw_semaphore *sem)
+{
+	struct io_vthread *v;
+	struct io_vthread_reader *r, *free = NULL;
+	DEFINE_WAKE_Q(wake_q);
+	unsigned long flags;
+
+	v = current->io_vthread;
+	if (!in_task() || !v)
+		return;
+	raw_spin_lock_irqsave(&reader_lock, flags);
+	list_for_each_entry(r, &v->readers, v_node) {
+		if (r->sem != sem)
+			continue;
+		if (!--r->depth) {
+			hash_del(&r->hash_node);
+			list_del(&r->v_node);
+			r->sem = NULL;
+			if (r->dynamic)
+				free = r;
+		}
+		reader_notify_sem(sem, &wake_q);
+		break;
+	}
+	raw_spin_unlock_irqrestore(&reader_lock, flags);
+	kfree(free);
+	wake_up_q(&wake_q);
+}
+
+void io_vthread_write_acquired(struct io_vthread_reader *r, bool success)
+{
+	if (!r)
+		return;
+	if (success)
+		list_add_tail(&r->v_node, &r->v->write_reserves);
+	else
+		io_vthread_read_acquired(r, false);
+}
+
+struct io_vthread_reader *io_vthread_read_downgrade(struct rw_semaphore *sem)
+{
+	struct io_vthread *v;
+	struct io_vthread_reader *r;
+
+	v = current->io_vthread;
+	if (!in_task() || !v)
+		return NULL;
+	list_for_each_entry(r, &v->write_reserves, v_node) {
+		if (r->sem == sem) {
+			list_del(&r->v_node);
+			return r;
+		}
+	}
+	return NULL;
+}
+
+void io_vthread_write_release(struct rw_semaphore *sem)
+{
+	struct io_vthread_reader *r = io_vthread_read_downgrade(sem);
+
+	if (r)
+		io_vthread_read_acquired(r, false);
+}
+
+static bool reader_claim(struct rw_semaphore *sem, struct io_vthread *self)
+{
+	struct io_vthread_reader *r;
+	struct io_vthread *target = NULL;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&reader_lock, flags);
+	if (hlist_unhashed(&self->reader_wait_node)) {
+		self->waiting_read_sem = sem;
+		hash_add(reader_waiters, &self->reader_wait_node,
+			 (unsigned long)sem);
+	}
+	hash_for_each_possible(reader_owners, r, hash_node,
+			       (unsigned long)sem) {
+		unsigned long queued = BIT(IO_VTHREAD_QUEUED);
+
+		if (r->sem != sem || r->v == self)
+			continue;
+		target = r->v;
+		raw_spin_lock(&target->task->pi_lock);
+		if (try_cmpxchg_acquire(&target->exec_flags, &queued,
+					BIT(IO_VTHREAD_QUEUED) |
+						BIT(IO_VTHREAD_RESCUING))) {
+			target->rescue_lock = sem;
+			target->rescue_rwsem = true;
+			target->rescue_reader = true;
+			raw_spin_unlock(&target->task->pi_lock);
+			WRITE_ONCE(self->rescue_next, target);
+			break;
+		}
+		raw_spin_unlock(&target->task->pi_lock);
+	}
+	raw_spin_unlock_irqrestore(&reader_lock, flags);
+	if (!READ_ONCE(self->rescue_next) && io_vthread_rwsem_owner(sem))
+		__set_current_state(TASK_RUNNING);
+	return READ_ONCE(self->rescue_next) != NULL;
 }
 
 /*
@@ -68,6 +296,13 @@ static void reader_notify(struct io_vthread *v, struct wake_q_head *wake_q)
 static void rescue_notify_waiters(struct io_vthread *v, void *lock,
 				  struct wake_q_head *wake_q)
 {
+	struct io_vthread *waiter;
+
+	list_for_each_entry(waiter, &v->rescue_waiters, rescue_watch) {
+		if (lock && waiter->rescue_watch_lock != lock)
+			continue;
+		wake_q_add(wake_q, waiter->task);
+	}
 }
 
 /*
@@ -95,6 +330,150 @@ void io_vthread_work_dequeued(struct io_kiocb *req)
 	BUG_ON(!v || !test_and_clear_bit(IO_VTHREAD_QUEUED, &v->exec_flags));
 }
 
+static void release_rescue(struct io_vthread *v)
+{
+	DEFINE_WAKE_Q(wake_q);
+	unsigned long flags;
+
+	WRITE_ONCE(v->rescue_released, false);
+	v->rescue_parent = NULL;
+	v->rescue_lock = NULL;
+	v->rescue_rwsem = false;
+	v->rescue_reader = false;
+	/* The ordinary worker can release the pool's reference after wakeup. */
+	rcu_read_lock();
+	raw_spin_lock_irqsave(&v->task->pi_lock, flags);
+	clear_bit_unlock(IO_VTHREAD_RESCUING, &v->exec_flags);
+	/* Publish release before inspecting a concurrent native dequeue. */
+	smp_mb__after_atomic();
+	if (test_bit(IO_VTHREAD_QUEUED, &v->exec_flags))
+		rescue_notify_waiters(v, NULL, &wake_q);
+	raw_spin_unlock_irqrestore(&v->task->pi_lock, flags);
+	reader_notify(v, &wake_q);
+	wake_up_bit(&v->exec_flags, IO_VTHREAD_RESCUING);
+	rcu_read_unlock();
+	wake_up_q(&wake_q);
+	if (freezing(v->task))
+		freeze_task(v->task);
+}
+
+static unsigned long rescue_lock_owner(void *lock, bool rwsem)
+{
+	return rwsem ? io_vthread_rwsem_owner(lock) : mutex_get_owner(lock);
+}
+
+static bool rescue_target_owns(struct io_vthread *v)
+{
+	if (v->rescue_reader)
+		return reader_owned(v, v->rescue_lock);
+	return rescue_lock_owner(v->rescue_lock, v->rescue_rwsem) ==
+		(unsigned long)v->task;
+}
+
+static void io_vthread_lock_wait(void *lock, bool rwsem)
+{
+	struct io_vthread *self = current->io_vthread;
+	struct task_struct *host, *owner;
+	struct io_vthread *target;
+	unsigned long queued = BIT(IO_VTHREAD_QUEUED);
+	unsigned long flags;
+
+	/*
+	 * Remember an initial S-side lock sleep. A worker must retry the lock
+	 * loop once rather than waiting for a wake that may require queued V.
+	 */
+	smp_store_release(&self->waiting_lock, lock);
+	if (!self->worker || !self->req ||
+	    (READ_ONCE(self->rescue_released) && !self->worker_only) ||
+	    READ_ONCE(current->migration_disabled) ||
+	    READ_ONCE(current->__state) == TASK_RUNNING)
+		return;
+	host = READ_ONCE(self->carrier);
+	if (!host || !(host->flags & PF_IO_WORKER) || !host->worker_private)
+		return;
+
+	rcu_read_lock();
+	owner = (struct task_struct *)rescue_lock_owner(lock, rwsem);
+	if (!owner && rwsem) {
+		reader_claim(lock, self);
+		goto out;
+	}
+	if (!owner || owner == current)
+		goto out;
+	target = READ_ONCE(owner->io_vthread);
+	if (!target)
+		goto out;
+	raw_spin_lock_irqsave(&owner->pi_lock, flags);
+	if (rescue_lock_owner(lock, rwsem) != (unsigned long)owner) {
+		/* The unlock may have handed the mutex to a different queued V. */
+		__set_current_state(TASK_RUNNING);
+		raw_spin_unlock_irqrestore(&owner->pi_lock, flags);
+		goto out;
+	}
+	if (READ_ONCE(owner->io_vthread) != target ||
+	    READ_ONCE(current->__state) == TASK_RUNNING) {
+		raw_spin_unlock_irqrestore(&owner->pi_lock, flags);
+		goto out;
+	}
+	if (!try_cmpxchg_acquire(&target->exec_flags, &queued,
+				 BIT(IO_VTHREAD_QUEUED) |
+					 BIT(IO_VTHREAD_RESCUING))) {
+		/* In particular the owner may still run on S and queue later. */
+		BUG_ON(self->rescue_watched);
+		get_task_struct(owner);
+		self->rescue_watched = owner;
+		self->rescue_watch_lock = lock;
+		list_add_tail(&self->rescue_watch, &target->rescue_waiters);
+		raw_spin_unlock_irqrestore(&owner->pi_lock, flags);
+		goto out;
+	}
+	raw_spin_unlock_irqrestore(&owner->pi_lock, flags);
+
+	/*
+	 * A sleeping queued target is allowed. vbind waits for its real event
+	 * on this carrier, so it cannot become ready with no worker to run it.
+	 */
+	if (rescue_lock_owner(lock, rwsem) != (unsigned long)owner ||
+	    READ_ONCE(target->done) ||
+	    READ_ONCE(current->__state) == TASK_RUNNING) {
+		release_rescue(target);
+		goto out;
+	}
+	target->rescue_lock = lock;
+	target->rescue_rwsem = rwsem;
+	WRITE_ONCE(self->rescue_next, target);
+out:
+	rcu_read_unlock();
+}
+
+void io_vthread_mutex_wait(struct mutex *lock)
+{
+	io_vthread_lock_wait(lock, false);
+}
+
+void io_vthread_rwsem_wait(struct rw_semaphore *sem)
+{
+	io_vthread_lock_wait(sem, true);
+}
+
+void io_vthread_mutex_unwait(void)
+{
+	struct io_vthread *v = current->io_vthread;
+	struct task_struct *owner = v->rescue_watched;
+	unsigned long flags;
+
+	WRITE_ONCE(v->waiting_lock, NULL);
+	reader_unwait(v);
+	if (!owner)
+		return;
+	raw_spin_lock_irqsave(&owner->pi_lock, flags);
+	list_del_init(&v->rescue_watch);
+	v->rescue_watched = NULL;
+	v->rescue_watch_lock = NULL;
+	raw_spin_unlock_irqrestore(&owner->pi_lock, flags);
+	put_task_struct(owner);
+}
+
 static void retire_rescue_watchers(struct io_vthread *v)
 {
 	struct io_vthread *waiter, *next;
@@ -107,6 +486,145 @@ static void retire_rescue_watchers(struct io_vthread *v)
 	raw_spin_unlock_irqrestore(&v->task->pi_lock, flags);
 }
 
+static void io_vthread_lock_released(void *lock, bool contended, bool rwsem,
+				      bool downgraded)
+{
+	struct io_vthread *v = current->io_vthread;
+
+	if (contended) {
+		DEFINE_WAKE_Q(wake_q);
+		unsigned long flags;
+
+		/*
+		 * The native unlock wakes the first waiter. Another waiter may be
+		 * the only carrier available to help the new owner.
+		 */
+		raw_spin_lock_irqsave(&current->pi_lock, flags);
+		rescue_notify_waiters(v, lock, &wake_q);
+		raw_spin_unlock_irqrestore(&current->pi_lock, flags);
+		wake_up_q(&wake_q);
+	}
+	if (rwsem && (!downgraded || v->rescue_reader) && reader_owned(v, lock))
+		return;
+	if (READ_ONCE(v->rescue_lock) != lock ||
+	    READ_ONCE(v->rescue_rwsem) != rwsem)
+		return;
+	WRITE_ONCE(v->rescue_released, true);
+	/*
+	 * Unlock is also legal inside an atomic section. In that case the
+	 * next legal schedule point (or request completion) returns to W.
+	 */
+	if (!v->worker_only && preemptible() && !rcu_preempt_depth() &&
+	    !READ_ONCE(current->migration_disabled))
+		schedule();
+}
+
+void io_vthread_mutex_released(struct mutex *lock, bool contended)
+{
+	io_vthread_lock_released(lock, contended, false, false);
+}
+
+void io_vthread_rwsem_released(struct rw_semaphore *sem)
+{
+	io_vthread_lock_released(sem, true, true, false);
+}
+
+void io_vthread_rwsem_downgraded(struct rw_semaphore *sem)
+{
+	/* The former write owner is now a registered reader. Retry the parent. */
+	io_vthread_lock_released(sem, true, true, true);
+}
+
+bool io_vthread_freezer_controlled(struct task_struct *task)
+{
+	struct io_vthread *v;
+
+	guard(rcu)();
+	v = READ_ONCE(task->io_vthread);
+	return v && !READ_ONCE(v->carrier) && READ_ONCE(v->control_parked) &&
+		(cgroup_task_frozen(task) ||
+		 (READ_ONCE(task->jobctl) & (JOBCTL_STOPPED | JOBCTL_TRACED)));
+}
+
+static bool pool_needs_drain(struct io_vthread_pool *pool)
+{
+	struct io_vthread *v;
+
+	list_for_each_entry_rcu(v, &pool->all, node) {
+		if (!READ_ONCE(v->freezer_idle) && !frozen(v->task) &&
+		    !io_vthread_freezer_controlled(v->task))
+			return true;
+	}
+	return false;
+}
+
+/*
+ * Freeze only between batches. A queued continuation may own locks and needs
+ * an io-wq carrier to finish. Keep that carrier available until it drains the
+ * continuation. The publisher must quiesce before its worker can freeze.
+ */
+bool io_vthread_freezer_defer(struct task_struct *task)
+{
+	struct io_vthread *v, *root;
+	struct io_vthread_pool *pool;
+	bool controlled;
+
+	guard(rcu)();
+	v = READ_ONCE(task->io_vthread);
+	root = READ_ONCE(task->io_vthread_drain);
+
+	if (v && !READ_ONCE(v->freezer_idle) &&
+	    !io_vthread_freezer_controlled(task))
+		return true;
+	controlled = root && (frozen(root->task) ||
+			      io_vthread_freezer_controlled(root->task));
+	if (root && !READ_ONCE(root->freezer_idle) && !controlled)
+		return true;
+	pool = smp_load_acquire(&task->io_vthread_pool);
+	if (pool && pool_needs_drain(pool))
+		return true;
+	return io_wq_worker_needs_drain(task, controlled);
+}
+EXPORT_SYMBOL_GPL(io_vthread_freezer_defer);
+
+static bool vthread_same_cgroup(struct task_struct *task)
+{
+#ifdef CONFIG_CGROUPS
+	bool same;
+
+	rcu_read_lock();
+	same = task_css_set(task) == task_css_set(current);
+	rcu_read_unlock();
+	return same;
+#else
+	return true;
+#endif
+}
+
+/* Called under siglock; serialize activation with remote freezer state changes. */
+bool io_vthread_freezer_claim(struct task_struct *task)
+{
+	struct io_vthread *v = task->io_vthread;
+	bool ready = true;
+
+	raw_spin_lock(&task->pi_lock);
+	if ((v->freezer_idle || frozen(task)) && freezing(task) &&
+	    !(v->freezer_idle && READ_ONCE(current->io_vthread_drain) == v &&
+	      test_bit(IO_VTHREAD_FULL_WORK, &v->exec_flags) &&
+	      vthread_same_cgroup(task)) &&
+	    !v->stopping && !fatal_signal_pending(task)) {
+		ready = false;
+	} else if (v->freezer_idle || frozen(task)) {
+		WRITE_ONCE(task->__state, TASK_RUNNING);
+		task->saved_state = TASK_RUNNING;
+		WRITE_ONCE(v->freezer_idle, false);
+	}
+	if (ready)
+		WRITE_ONCE(v->control_parked, false);
+	raw_spin_unlock(&task->pi_lock);
+	return ready;
+}
+
 int io_vthread_wake(struct task_struct *p, unsigned int state)
 {
 	struct io_vthread *v;
@@ -607,12 +1125,52 @@ static bool vbind(struct io_vthread *v, bool worker)
  * W keeps its one native work item. A temporarily borrowed V stays on
  * that V's native queue (or is reserved by its normal dequeuer).
  */
-static void run_worker_stack(struct io_vthread *v)
+static void run_worker_stack(struct io_vthread *root)
 {
-	WRITE_ONCE(current->io_vthread_drain, v);
-	while (!READ_ONCE(v->done)) {
-		vbind(v, true);
-		WRITE_ONCE(v->control_yield, false);
+	struct io_vthread *v = root;
+
+	WRITE_ONCE(current->io_vthread_drain, root);
+	while (!READ_ONCE(root->done)) {
+		struct io_vthread *next, *parent;
+
+		if (!vbind(v, true)) {
+			parent = v->rescue_parent;
+			BUG_ON(!parent);
+			release_rescue(v);
+			wake_up_process(parent->task);
+			v = parent;
+			continue;
+		}
+		if (READ_ONCE(v->control_yield)) {
+			WRITE_ONCE(v->control_yield, false);
+			continue;
+		}
+		next = v->rescue_next;
+		if (next) {
+			WRITE_ONCE(v->rescue_next, NULL);
+			if (READ_ONCE(v->task->__state) == TASK_RUNNING ||
+			    !rescue_target_owns(next)) {
+				release_rescue(next);
+				wake_up_process(v->task);
+				continue;
+			}
+			next->rescue_parent = v;
+
+			v = next;
+			continue;
+		}
+		parent = v->rescue_parent;
+		if (!parent)
+			break;
+		BUG_ON(!READ_ONCE(v->rescue_released) && !READ_ONCE(v->done));
+
+		release_rescue(v);
+		/*
+		 * A different waiter may have won the mutex. Re-run the parent's
+		 * normal mutex loop so it can retry against the new owner.
+		 */
+		wake_up_process(parent->task);
+		v = parent;
 	}
 	WRITE_ONCE(current->io_vthread_drain, NULL);
 }
diff --git a/kernel/locking/mutex.c b/kernel/locking/mutex.c
index 942a939ce..667f99aa6 100644
--- a/kernel/locking/mutex.c
+++ b/kernel/locking/mutex.c
@@ -19,6 +19,7 @@
  * Also see Documentation/locking/mutex-design.rst.
  */
 #include <linux/mutex.h>
+#include <linux/io_vthread.h>
 #include <linux/ww_mutex.h>
 #include <linux/sched/signal.h>
 #include <linux/sched/rt.h>
@@ -576,10 +577,19 @@ static noinline void __sched __mutex_unlock_slowpath(struct mutex *lock, unsigne
 void __sched mutex_unlock(struct mutex *lock)
 {
 #ifndef CONFIG_DEBUG_LOCK_ALLOC
-	if (__mutex_unlock_fast(lock))
+	if (__mutex_unlock_fast(lock)) {
+#ifdef CONFIG_IO_URING_VTHREAD
+		if (unlikely(current->io_vthread))
+			io_vthread_mutex_released(lock, false);
+#endif
 		return;
+	}
 #endif
 	__mutex_unlock_slowpath(lock, _RET_IP_);
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (unlikely(current->io_vthread))
+		io_vthread_mutex_released(lock, true);
+#endif
 }
 EXPORT_SYMBOL(mutex_unlock);
 
@@ -723,7 +733,15 @@ __mutex_lock_common(struct mutex *lock, unsigned int state, unsigned int subclas
 
 		raw_spin_unlock_irqrestore_wake(&lock->wait_lock, flags, &wake_q);
 
+#ifdef CONFIG_IO_URING_VTHREAD
+		if (!use_ww_ctx && unlikely(current->io_vthread))
+			io_vthread_mutex_wait(lock);
+#endif
 		schedule_preempt_disabled();
+#ifdef CONFIG_IO_URING_VTHREAD
+		if (!use_ww_ctx && unlikely(current->io_vthread))
+			io_vthread_mutex_unwait();
+#endif
 
 		first = lock->first_waiter == &waiter;
 
diff --git a/kernel/locking/rwsem.c b/kernel/locking/rwsem.c
index b9c180ac1..677cf409d 100644
--- a/kernel/locking/rwsem.c
+++ b/kernel/locking/rwsem.c
@@ -16,6 +16,7 @@
  */
 
 #include <linux/types.h>
+#include <linux/io_vthread.h>
 #include <linux/kernel.h>
 #include <linux/sched.h>
 #include <linux/sched/rt.h>
@@ -1111,7 +1112,15 @@ rwsem_down_read_slowpath(struct rw_semaphore *sem, long count, unsigned int stat
 			/* Ordered by sem->wait_lock against rwsem_mark_wake(). */
 			break;
 		}
+#ifdef CONFIG_IO_URING_VTHREAD
+		if (unlikely(current->io_vthread))
+			io_vthread_rwsem_wait(sem);
+#endif
 		schedule_preempt_disabled();
+#ifdef CONFIG_IO_URING_VTHREAD
+		if (unlikely(current->io_vthread))
+			io_vthread_mutex_unwait();
+#endif
 		lockevent_inc(rwsem_sleep_reader);
 		set_current_state(state);
 	}
@@ -1212,7 +1221,15 @@ rwsem_down_write_slowpath(struct rw_semaphore *sem, int state)
 				goto trylock_again;
 		}
 
+#ifdef CONFIG_IO_URING_VTHREAD
+		if (unlikely(current->io_vthread))
+			io_vthread_rwsem_wait(sem);
+#endif
 		schedule_preempt_disabled();
+#ifdef CONFIG_IO_URING_VTHREAD
+		if (unlikely(current->io_vthread))
+			io_vthread_mutex_unwait();
+#endif
 		lockevent_inc(rwsem_sleep_writer);
 		set_current_state(state);
 trylock_again:
@@ -1570,24 +1587,31 @@ static inline bool is_rwsem_reader_owned(struct rw_semaphore *sem)
 void __sched down_read(struct rw_semaphore *sem)
 	__no_context_analysis
 {
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, false, false);
+
 	might_sleep();
 	rwsem_acquire_read(&sem->dep_map, 0, 0, _RET_IP_);
 
 	LOCK_CONTENDED(sem, __down_read_trylock, __down_read);
+	io_vthread_read_acquired(reader, true);
 }
 EXPORT_SYMBOL(down_read);
 
 int __sched down_read_interruptible(struct rw_semaphore *sem)
 	__no_context_analysis
 {
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, false, false);
+
 	might_sleep();
 	rwsem_acquire_read(&sem->dep_map, 0, 0, _RET_IP_);
 
 	if (LOCK_CONTENDED_RETURN(sem, __down_read_trylock, __down_read_interruptible)) {
 		rwsem_release(&sem->dep_map, _RET_IP_);
+		io_vthread_read_acquired(reader, false);
 		return -EINTR;
 	}
 
+	io_vthread_read_acquired(reader, true);
 	return 0;
 }
 EXPORT_SYMBOL(down_read_interruptible);
@@ -1595,14 +1619,18 @@ EXPORT_SYMBOL(down_read_interruptible);
 int __sched down_read_killable(struct rw_semaphore *sem)
 	__no_context_analysis
 {
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, false, false);
+
 	might_sleep();
 	rwsem_acquire_read(&sem->dep_map, 0, 0, _RET_IP_);
 
 	if (LOCK_CONTENDED_RETURN(sem, __down_read_trylock, __down_read_killable)) {
 		rwsem_release(&sem->dep_map, _RET_IP_);
+		io_vthread_read_acquired(reader, false);
 		return -EINTR;
 	}
 
+	io_vthread_read_acquired(reader, true);
 	return 0;
 }
 EXPORT_SYMBOL(down_read_killable);
@@ -1613,7 +1641,13 @@ EXPORT_SYMBOL(down_read_killable);
 int down_read_trylock(struct rw_semaphore *sem)
 	__no_context_analysis
 {
-	int ret = __down_read_trylock(sem);
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, true, false);
+	int ret;
+
+	if (IS_ERR(reader))
+		return 0;
+	ret = __down_read_trylock(sem);
+	io_vthread_read_acquired(reader, ret == 1);
 
 	if (ret == 1)
 		rwsem_acquire_read(&sem->dep_map, 0, 1, _RET_IP_);
@@ -1627,9 +1661,12 @@ EXPORT_SYMBOL(down_read_trylock);
 void __sched down_write(struct rw_semaphore *sem)
 	__no_context_analysis
 {
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, false, false);
+
 	might_sleep();
 	rwsem_acquire(&sem->dep_map, 0, 0, _RET_IP_);
 	LOCK_CONTENDED(sem, __down_write_trylock, __down_write);
+	io_vthread_write_acquired(reader, true);
 }
 EXPORT_SYMBOL(down_write);
 
@@ -1639,15 +1676,19 @@ EXPORT_SYMBOL(down_write);
 int __sched down_write_killable(struct rw_semaphore *sem)
 	__no_context_analysis
 {
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, false, false);
+
 	might_sleep();
 	rwsem_acquire(&sem->dep_map, 0, 0, _RET_IP_);
 
 	if (LOCK_CONTENDED_RETURN(sem, __down_write_trylock,
 				  __down_write_killable)) {
 		rwsem_release(&sem->dep_map, _RET_IP_);
+		io_vthread_write_acquired(reader, false);
 		return -EINTR;
 	}
 
+	io_vthread_write_acquired(reader, true);
 	return 0;
 }
 EXPORT_SYMBOL(down_write_killable);
@@ -1658,7 +1699,13 @@ EXPORT_SYMBOL(down_write_killable);
 int down_write_trylock(struct rw_semaphore *sem)
 	__no_context_analysis
 {
-	int ret = __down_write_trylock(sem);
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, true, false);
+	int ret;
+
+	if (IS_ERR(reader))
+		return 0;
+	ret = __down_write_trylock(sem);
+	io_vthread_write_acquired(reader, ret == 1);
 
 	if (ret == 1)
 		rwsem_acquire(&sem->dep_map, 0, 1, _RET_IP_);
@@ -1674,7 +1721,12 @@ void up_read(struct rw_semaphore *sem)
 	__no_context_analysis
 {
 	rwsem_release(&sem->dep_map, _RET_IP_);
+	io_vthread_read_release(sem);
 	__up_read(sem);
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (unlikely(current->io_vthread))
+		io_vthread_rwsem_released(sem);
+#endif
 }
 EXPORT_SYMBOL(up_read);
 
@@ -1685,7 +1737,12 @@ void up_write(struct rw_semaphore *sem)
 	__no_context_analysis
 {
 	rwsem_release(&sem->dep_map, _RET_IP_);
+	io_vthread_write_release(sem);
 	__up_write(sem);
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (unlikely(current->io_vthread))
+		io_vthread_rwsem_released(sem);
+#endif
 }
 EXPORT_SYMBOL(up_write);
 
@@ -1695,33 +1752,62 @@ EXPORT_SYMBOL(up_write);
 void downgrade_write(struct rw_semaphore *sem)
 	__no_context_analysis
 {
+	struct io_vthread_reader *reader = io_vthread_read_downgrade(sem);
+
 	lock_downgrade(&sem->dep_map, _RET_IP_);
 	__downgrade_write(sem);
+	io_vthread_read_acquired(reader, true);
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (unlikely(current->io_vthread))
+		io_vthread_rwsem_downgraded(sem);
+#endif
 }
 EXPORT_SYMBOL(downgrade_write);
 
+#ifdef CONFIG_IO_URING_VTHREAD
+unsigned long io_vthread_rwsem_owner(struct rw_semaphore *sem)
+{
+#ifndef CONFIG_PREEMPT_RT
+	unsigned long owner = atomic_long_read(&sem->owner);
+	/* Reader ownership is a hint, not a complete owner list. */
+	if (owner & RWSEM_READER_OWNED)
+		return 0;
+	return owner & ~RWSEM_OWNER_FLAGS_MASK;
+#else
+	return 0;
+#endif
+}
+#endif
+
 #ifdef CONFIG_DEBUG_LOCK_ALLOC
 
 void down_read_nested(struct rw_semaphore *sem, int subclass)
 	__no_context_analysis
 {
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, false, false);
+
 	might_sleep();
 	rwsem_acquire_read(&sem->dep_map, subclass, 0, _RET_IP_);
 	LOCK_CONTENDED(sem, __down_read_trylock, __down_read);
+	io_vthread_read_acquired(reader, true);
 }
 EXPORT_SYMBOL(down_read_nested);
 
 int down_read_killable_nested(struct rw_semaphore *sem, int subclass)
 	__no_context_analysis
 {
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, false, false);
+
 	might_sleep();
 	rwsem_acquire_read(&sem->dep_map, subclass, 0, _RET_IP_);
 
 	if (LOCK_CONTENDED_RETURN(sem, __down_read_trylock, __down_read_killable)) {
 		rwsem_release(&sem->dep_map, _RET_IP_);
+		io_vthread_read_acquired(reader, false);
 		return -EINTR;
 	}
 
+	io_vthread_read_acquired(reader, true);
 	return 0;
 }
 EXPORT_SYMBOL(down_read_killable_nested);
@@ -1729,52 +1815,68 @@ EXPORT_SYMBOL(down_read_killable_nested);
 void _down_write_nest_lock(struct rw_semaphore *sem, struct lockdep_map *nest)
 	__no_context_analysis
 {
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, false, false);
+
 	might_sleep();
 	rwsem_acquire_nest(&sem->dep_map, 0, 0, nest, _RET_IP_);
 	LOCK_CONTENDED(sem, __down_write_trylock, __down_write);
+	io_vthread_write_acquired(reader, true);
 }
 EXPORT_SYMBOL(_down_write_nest_lock);
 
-void down_read_non_owner(struct rw_semaphore *sem)
-	__no_context_analysis
-{
-	might_sleep();
-	__down_read(sem);
-	/*
-	 * The owner value for a reader-owned lock is mostly for debugging
-	 * purpose only and is not critical to the correct functioning of
-	 * rwsem. So it is perfectly fine to set it in a preempt-enabled
-	 * context here.
-	 */
-	__rwsem_set_reader_owned(sem, NULL);
-}
-EXPORT_SYMBOL(down_read_non_owner);
 
 void down_write_nested(struct rw_semaphore *sem, int subclass)
 	__no_context_analysis
 {
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, false, false);
+
 	might_sleep();
 	rwsem_acquire(&sem->dep_map, subclass, 0, _RET_IP_);
 	LOCK_CONTENDED(sem, __down_write_trylock, __down_write);
+	io_vthread_write_acquired(reader, true);
 }
 EXPORT_SYMBOL(down_write_nested);
 
 int __sched down_write_killable_nested(struct rw_semaphore *sem, int subclass)
 	__no_context_analysis
 {
+	struct io_vthread_reader *reader = io_vthread_read_prepare(sem, false, false);
+
 	might_sleep();
 	rwsem_acquire(&sem->dep_map, subclass, 0, _RET_IP_);
 
 	if (LOCK_CONTENDED_RETURN(sem, __down_write_trylock,
 				  __down_write_killable)) {
 		rwsem_release(&sem->dep_map, _RET_IP_);
+		io_vthread_write_acquired(reader, false);
 		return -EINTR;
 	}
 
+	io_vthread_write_acquired(reader, true);
 	return 0;
 }
 EXPORT_SYMBOL(down_write_killable_nested);
 
+
+#endif
+
+#if defined(CONFIG_DEBUG_LOCK_ALLOC) || defined(CONFIG_IO_URING_VTHREAD)
+void down_read_non_owner(struct rw_semaphore *sem)
+	__no_context_analysis
+{
+	might_sleep();
+	io_vthread_read_prepare(sem, false, true);
+	__down_read(sem);
+	/*
+	 * The owner value for a reader-owned lock is mostly for debugging
+	 * purpose only and is not critical to the correct functioning of
+	 * rwsem. So it is perfectly fine to set it in a preempt-enabled
+	 * context here.
+	 */
+	__rwsem_set_reader_owned(sem, NULL);
+}
+EXPORT_SYMBOL(down_read_non_owner);
+
 void up_read_non_owner(struct rw_semaphore *sem)
 	__no_context_analysis
 {
-- 
2.43.0

