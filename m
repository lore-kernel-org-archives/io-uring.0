Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048141;
	b=n5w+NuvgwORdZOhgaCgHRm2+ncvUtS1F2mmMtziXKuCZCxnfJDqbqPRlshrPqjq43da4
	 rooGuRdxhPorsWN2ol4eQO1qs8pGv43o1KebDysHfwPdhp+rPtmpb7kjk2hfYC0x9ZE7R
	 hEYVMXUYWPU76KxdPA0MB2FRR5R4w2+lfMocPnSMb4rEHJ1XZZek09OrreHJfPes9eH+W
	 prePOn3Nt3+4GHUuKgEuCJk4XVyrtoQrQA637qq+AqEHtoDOQq6r2NF+43LbJmkiFlWpS
	 4qPQat3tCAoQhDvD6vgtjGeSipxLiPj2xOSzqc0RjEn5w/A7qnxeDjLh81Tn0jKh13Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048141;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=g4NguYYvPAVr9hFYYcUmawh5lQfOrJm7KOi2ls9ezVo=;
	b=auwvMGZGVyiaoWqUDGKaw75Nx/scjjJiYp81aiwrJb4XmDhwgj3d0qJ/xWYirO9ypwTh
	 eOlk5QzHSwt7qBOCzKcP+P00cwC+/NmWXsIEw0txLsJfheh9eA9NvEweCX+1upgg4brNi
	 7bpqeBymrl4kncmDfSA9bvM/Jgi+Jo1/nQmFlkjY+l7Lp0+jhzVyP20ipeFbdZ3iUWDuZ
	 bg4tG/aE0SPGqUTeE2FHHYmeOsvdOyAbqr5AQdhwcY33DulusRgO2zVYc3Zi3TmnFGwKd
	 GNf33Ls532rZFohECcAzCqbgTBhe0ukMbnS9LP2whADjeLmWict+2iMmWw2pIfiRRUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 762F6606A31A
	for <io-uring@vger.kernel.org>; Sat, 12 Dec 2026 04:02:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 762F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from summer05 (unknown [111.199.69.137])
	by APP-01 (Coremail) with SMTP id qwCowACHrvg5xxxrIBvEAg--.2683S3;
	Sat, 12 Dec 2026 12:02:09 +0800 (CST)
From: Weichen Zhang <zhangweichen2026@iscas.ac.cn>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org
Subject: [RFC PATCH 1/3] io_uring: issue speculative IO on kernel virtual threads
Date: Sat, 12 Dec 2026 12:01:58 +0800
Message-ID: <bd54305c66ae0bd7dc6730f371ecea05b9eab72a.1797005462.git.zhangweichen2026@iscas.ac.cn>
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
X-CM-TRANSID:qwCowACHrvg5xxxrIBvEAg--.2683S3
X-Coremail-Antispam: 1UD129KBjvAXoWDArWkWFW8tw1fKF13Ww1DAwb_yoW3WrW5Wo
	WfXan8Xr1xGryUt3ykKrn7tF1j9395Kas7Jr1rurs8ZF1Ivw1kZ3sxKw43XF17XF1FgF43
	ZryxWw40va18tFn3n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYA7k0a2IF6w4kM7kC6x804xWl14x267AKxVWUJVW8JwAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
	I2jVAFwI0_Jr4l82xGYIkIc2x26xkF7I0E14v26r18M28lY4IEw2IIxxk0rwA2F7IY1VAK
	z4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7
	CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF
	7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcVAaY2
	xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0Ex4A2
	jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20x
	vY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I
	3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr41lIx
	AIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAI
	cVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2js
	IEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU5mg4DUUUUU==
X-CM-SenderInfo: x2kd0wpzhluxdhqsij2w6l2u1dvotugofq/

Run blockable requests on pooled kernel virtual threads. Each has a
task_struct and kernel stack and borrows its caller's scheduling entity.
The submitter enters a virtual thread directly and issues the batch until
it completes or sleeps. On sleep, queue that continuation on io-wq and
continue the remaining batch on another virtual thread. A worker resumes
the saved execution when it dequeues the request.

Keep the task, stack and lock ownership across a change of carrier. Batch
synchronous completions through the submitter. Wrap complete blockable
worker requests in a virtual thread through the same issue interface.

This patch introduces the workflow and interfaces. The following patches
provide carrier scheduling and lock-owner helping before enabling the
Kconfig option.

Reuse the blockable opcode classification and submission refactoring from
Jens Axboe's thread identity handoff RFC.

Link: https://lore.kernel.org/io-uring/20260911154148.644489-1-axboe@kernel.dk/

Signed-off-by: Weichen Zhang <zhangweichen2026@iscas.ac.cn>
---
 fs/coredump.c                  |   8 +
 fs/exec.c                      |   3 +
 include/linux/io_uring_types.h |   6 +-
 include/linux/io_vthread.h     | 204 ++++++++
 io_uring/Makefile              |   1 +
 io_uring/eventfd.c             |   4 +-
 io_uring/io-wq.c               | 112 ++++-
 io_uring/io-wq.h               |   4 +
 io_uring/io_uring.c            | 395 +++++++++++----
 io_uring/io_uring.h            |   2 +
 io_uring/opdef.c               |  29 ++
 io_uring/opdef.h               |   2 +
 io_uring/rw.c                  |  13 +-
 io_uring/rw.h                  |   2 +
 io_uring/tctx.c                |   2 +
 io_uring/vthread.c             | 880 +++++++++++++++++++++++++++++++++
 kernel/exit.c                  |   7 +
 17 files changed, 1575 insertions(+), 99 deletions(-)
 create mode 100644 include/linux/io_vthread.h
 create mode 100644 io_uring/vthread.c

diff --git a/fs/coredump.c b/fs/coredump.c
index 6114839f5..ce5a6221e 100644
--- a/fs/coredump.c
+++ b/fs/coredump.c
@@ -17,6 +17,7 @@
 #include <linux/key.h>
 #include <linux/personality.h>
 #include <linux/binfmts.h>
+#include <linux/io_vthread.h>
 #include <linux/coredump.h>
 #include <linux/sort.h>
 #include <linux/sched/coredump.h>
@@ -494,6 +495,11 @@ static int zap_process(struct signal_struct *signal, int exit_code)
 		if (t != current && !(t->flags & PF_POSTCOREDUMP)) {
 			sigaddset(&t->pending.signal, SIGKILL);
 			signal_wake_up(t, 1);
+#ifdef CONFIG_IO_URING_VTHREAD
+			/* The pool owner drains this kernel virtual thread. */
+			if (READ_ONCE(t->io_vthread))
+				continue;
+#endif
 			nr++;
 		}
 	}
@@ -1188,6 +1194,8 @@ void vfs_coredump(const kernel_siginfo_t *siginfo)
 	if (coredump_force_suid_safe(&cprm))
 		cred->fsuid = GLOBAL_ROOT_UID;
 
+	io_vthread_prepare_exit();
+
 	if (coredump_wait(siginfo->si_signo, &core_state) < 0)
 		return;
 
diff --git a/fs/exec.c b/fs/exec.c
index 745f6eb52..2a333c4a2 100644
--- a/fs/exec.c
+++ b/fs/exec.c
@@ -64,6 +64,7 @@
 #include <linux/compat.h>
 #include <linux/vmalloc.h>
 #include <linux/io_uring.h>
+#include <linux/io_vthread.h>
 #include <linux/syscall_user_dispatch.h>
 #include <linux/coredump.h>
 #include <linux/time_namespace.h>
@@ -1148,6 +1149,8 @@ int begin_new_exec(struct linux_binprm * bprm)
 	 */
 	bprm->point_of_no_return = true;
 
+	io_vthread_prepare_exec();
+
 	/* Make this the only thread in the thread group */
 	retval = de_thread(me);
 	if (retval)
diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 39629ee77..624019c12 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -296,7 +296,7 @@ struct io_submit_state {
 	bool			need_plug;
 	bool			cq_flush;
 	unsigned short		submit_nr;
-	struct blk_plug		plug;
+	struct blk_plug		*plug;
 };
 
 struct io_alloc_cache {
@@ -761,6 +761,10 @@ struct io_kiocb {
 		struct file		*file;
 		struct io_cmd_data	cmd;
 	};
+#ifdef CONFIG_IO_URING_VTHREAD
+	struct list_head vthread_node;
+	struct io_vthread *io_vthread;
+#endif
 
 	u8				opcode;
 	/* polled IO has completed */
diff --git a/include/linux/io_vthread.h b/include/linux/io_vthread.h
new file mode 100644
index 000000000..48c28cf90
--- /dev/null
+++ b/include/linux/io_vthread.h
@@ -0,0 +1,204 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _LINUX_IO_URING_VTHREAD_H
+#define _LINUX_IO_URING_VTHREAD_H
+#include <linux/types.h>
+#include <linux/atomic.h>
+#include <linux/list.h>
+#include <linux/rcupdate.h>
+#include <linux/sched.h>
+struct task_struct;
+struct mutex;
+struct rw_semaphore;
+struct wake_q_head;
+struct io_kiocb;
+struct io_ring_ctx;
+struct io_vthread_pool;
+struct io_vthread_reader;
+struct io_vthread;
+#ifdef CONFIG_IO_URING_VTHREAD
+struct io_vthread_reader {
+	struct hlist_node hash_node;
+	struct list_head v_node;
+	struct rw_semaphore *sem;
+	struct io_vthread *v;
+	unsigned int depth;
+	bool dynamic;
+};
+#endif
+#ifdef CONFIG_IO_URING_VTHREAD
+struct io_vthread {
+	struct list_head node, idle_node;
+	struct list_head pending, completed, cq_completed;
+	struct rcu_head rcu;
+	struct task_struct *task, *carrier;
+	struct task_struct *account_task;
+	bool carrier_memstall, carrier_iowait;
+	struct io_kiocb *req;
+	struct io_vthread_pool *pool;
+	atomic_t wake_pending;
+	unsigned long exec_flags;
+	struct io_vthread *rescue_next, *rescue_parent;
+	void *rescue_lock;
+	void *waiting_lock;
+	bool rescue_rwsem;
+	struct list_head rescue_waiters, rescue_watch;
+	struct task_struct *rescue_watched;
+	void *rescue_watch_lock;
+	bool rescue_released;
+	bool busy, done, worker, stopping, sleeping;
+	bool batch_cqe, defer_cqe;
+	bool reissue_pending, worker_only, rescue_reader, control_parked;
+	bool control_yield, freezer_idle;
+	struct list_head readers, write_reserves;
+	struct hlist_node reader_wait_node;
+	struct rw_semaphore *waiting_read_sem;
+	struct io_vthread_reader inline_readers[8];
+};
+struct io_vthread_reader *io_vthread_read_prepare(struct rw_semaphore *sem,
+					       bool trylock, bool non_owner);
+void io_vthread_read_acquired(struct io_vthread_reader *reader, bool success);
+void io_vthread_read_release(struct rw_semaphore *sem);
+void io_vthread_write_acquired(struct io_vthread_reader *reader, bool success);
+void io_vthread_write_release(struct rw_semaphore *sem);
+struct io_vthread_reader *io_vthread_read_downgrade(struct rw_semaphore *sem);
+void io_vthread_control_park(struct task_struct *task);
+bool io_vthread_control_resume(struct task_struct *task);
+void io_vthread_control_wake(void);
+bool io_vthread_freezer_defer(struct task_struct *task);
+bool io_vthread_freezer_controlled(struct task_struct *task);
+bool io_wq_worker_needs_drain(struct task_struct *task, bool controlled);
+bool io_vthread_freezer_claim(struct task_struct *task);
+void io_vthread_prepare_exec(void);
+void io_vthread_prepare_exit(void);
+bool io_vthread_current_is_worker(void);
+bool io_vthread_cancel_work(struct io_kiocb *req);
+bool io_vthread_defer_reissue(struct io_kiocb *req);
+void sched_io_vthread_enter(void);
+int io_vthread_wake(struct task_struct *task, unsigned int state);
+bool io_vthread_defer_carrier_wake(struct task_struct *carrier);
+void io_vthread_pool_exit(struct task_struct *owner);
+void io_vthread_after_switch(struct task_struct *prev);
+void io_vthread_worker_sleep(struct task_struct *task);
+void io_vthread_worker_run(struct task_struct *task);
+void io_vthread_mutex_wait(struct mutex *lock);
+void io_vthread_rwsem_wait(struct rw_semaphore *sem);
+void io_vthread_rwsem_released(struct rw_semaphore *sem);
+void io_vthread_rwsem_downgraded(struct rw_semaphore *sem);
+unsigned long io_vthread_rwsem_owner(struct rw_semaphore *sem);
+void io_vthread_mutex_unwait(void);
+void io_vthread_mutex_released(struct mutex *lock, bool contended);
+void io_vthread_work_queued(struct io_kiocb *req, struct wake_q_head *wake_q);
+void io_vthread_work_dequeued(struct io_kiocb *req);
+bool io_vthread_stage(struct io_kiocb *req, unsigned int flags);
+bool io_vthread_stage_retry(struct io_kiocb *req, unsigned int flags);
+void io_vthread_batch(struct list_head *batch, struct list_head *completed,
+		      bool batch_cqe);
+void io_vthread_collect_cq(struct io_ring_ctx *ctx,
+			   struct list_head *completed);
+void io_vthread_post_cqe(struct io_kiocb *req);
+bool io_vthread_worker(struct io_kiocb *req);
+void io_vthread_run_req(struct io_kiocb *req);
+#else
+static inline struct io_vthread_reader *
+io_vthread_read_prepare(struct rw_semaphore *sem, bool trylock, bool non_owner)
+{
+	return NULL;
+}
+static inline void io_vthread_read_acquired(struct io_vthread_reader *r, bool ok) { }
+static inline void io_vthread_read_release(struct rw_semaphore *sem) { }
+static inline void io_vthread_write_acquired(struct io_vthread_reader *r, bool ok) { }
+static inline void io_vthread_write_release(struct rw_semaphore *sem) { }
+static inline struct io_vthread_reader *io_vthread_read_downgrade(struct rw_semaphore *sem)
+{
+	return NULL;
+}
+static inline void io_vthread_control_wake(void) { }
+static inline bool io_vthread_freezer_defer(struct task_struct *task)
+{
+	return false;
+}
+static inline bool io_vthread_freezer_controlled(struct task_struct *task)
+{
+	return false;
+}
+static inline void io_vthread_prepare_exit(void)
+{
+}
+static inline void io_vthread_prepare_exec(void)
+{
+}
+static inline bool io_vthread_current_is_worker(void)
+{
+	return false;
+}
+static inline bool io_vthread_cancel_work(struct io_kiocb *req)
+{
+	return false;
+}
+static inline bool io_vthread_defer_reissue(struct io_kiocb *req)
+{
+	return false;
+}
+static inline void io_vthread_pool_exit(struct task_struct *t)
+{
+}
+static inline void io_vthread_after_switch(struct task_struct *t)
+{
+}
+static inline void io_vthread_worker_sleep(struct task_struct *t)
+{
+}
+static inline void io_vthread_worker_run(struct task_struct *t)
+{
+}
+static inline void io_vthread_work_queued(struct io_kiocb *r,
+					  struct wake_q_head *w)
+{
+}
+static inline void io_vthread_work_dequeued(struct io_kiocb *r)
+{
+}
+static inline bool io_vthread_stage(struct io_kiocb *r, unsigned int f)
+{
+	return false;
+}
+static inline bool io_vthread_stage_retry(struct io_kiocb *r, unsigned int f)
+{
+	return false;
+}
+static inline bool io_vthread_worker(struct io_kiocb *r)
+{
+	return false;
+}
+#endif
+/* A V issues blocking IO on either kind of carrier. IRQ completion is separate. */
+static inline bool io_vthread_current_is_issuer(void)
+{
+#ifdef CONFIG_IO_URING_VTHREAD
+	return in_task() && current->io_vthread;
+#else
+	return false;
+#endif
+}
+
+/* The caller pins the live task, or holds RCU while sampling rq->curr. */
+static inline struct task_struct *io_vthread_account_task(struct task_struct *task)
+{
+#ifdef CONFIG_IO_URING_VTHREAD
+	struct io_vthread *v = READ_ONCE(task->io_vthread);
+	struct task_struct *owner = v ? READ_ONCE(v->account_task) : NULL;
+
+	if (owner)
+		return owner;
+#endif
+	return task;
+}
+
+#if defined(CONFIG_IO_URING_VTHREAD) && defined(CONFIG_PSI)
+void io_vthread_psi_bind(struct task_struct *task);
+void io_vthread_psi_unbind(struct task_struct *task);
+#else
+static inline void io_vthread_psi_bind(struct task_struct *task) { }
+static inline void io_vthread_psi_unbind(struct task_struct *task) { }
+#endif
+#endif
diff --git a/io_uring/Makefile b/io_uring/Makefile
index c54e328d1..b7a1161ac 100644
--- a/io_uring/Makefile
+++ b/io_uring/Makefile
@@ -6,6 +6,7 @@ ifdef CONFIG_GCOV_PROFILE_URING
 GCOV_PROFILE := y
 endif
 
+obj-$(CONFIG_IO_URING_VTHREAD)	+= vthread.o
 obj-$(CONFIG_IO_URING)		+= io_uring.o opdef.o kbuf.o rsrc.o notif.o \
 					tctx.o filetable.o rw.o poll.o \
 					tw.o wait.o eventfd.o uring_cmd.o \
diff --git a/io_uring/eventfd.c b/io_uring/eventfd.c
index 63fe6e5d7..7d35e295c 100644
--- a/io_uring/eventfd.c
+++ b/io_uring/eventfd.c
@@ -6,6 +6,7 @@
 #include <linux/eventfd.h>
 #include <linux/eventpoll.h>
 #include <linux/io_uring.h>
+#include <linux/io_vthread.h>
 #include <linux/io_uring_types.h>
 
 #include "io-wq.h"
@@ -70,7 +71,8 @@ static bool __io_eventfd_signal(struct io_ev_fd *ev_fd, bool defer)
  */
 static bool io_eventfd_trigger(struct io_ev_fd *ev_fd)
 {
-	return !ev_fd->eventfd_async || io_wq_current_is_worker();
+	return !ev_fd->eventfd_async || io_wq_current_is_worker() ||
+	       io_vthread_current_is_worker();
 }
 
 void io_eventfd_signal(struct io_ring_ctx *ctx, bool cqe_event, bool defer)
diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 2ca223e47..99b8db3b8 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -20,6 +20,10 @@
 #include <linux/sched/sysctl.h>
 #include <uapi/linux/io_uring.h>
 #include <linux/kcov.h>
+#include <linux/sched/wake_q.h>
+#include <linux/io_vthread.h>
+#include <linux/freezer.h>
+#include <linux/cgroup.h>
 
 #include "io-wq.h"
 #include "slist.h"
@@ -56,6 +60,9 @@ struct io_worker {
 	struct io_wq_acct *acct;
 
 	struct io_wq_work *cur_work;
+#ifdef CONFIG_IO_URING_VTHREAD
+	bool vthread_running;
+#endif
 	raw_spinlock_t lock;
 
 	struct completion ref_done;
@@ -87,6 +94,7 @@ struct io_wq_acct {
 	unsigned nr_workers;
 	unsigned max_workers;
 	atomic_t nr_running;
+	atomic_t nr_vthread_pending;
 
 	/**
 	 * The list of free workers.  Protected by #workers_lock
@@ -115,6 +123,9 @@ enum {
  * Per io_wq state
   */
 struct io_wq {
+#ifdef CONFIG_IO_URING_VTHREAD
+	struct rcu_head rcu;
+#endif
 	unsigned long state;
 
 	struct io_wq_hash *hash;
@@ -135,6 +146,25 @@ struct io_wq {
 	cpumask_var_t cpu_mask;
 };
 
+#ifdef CONFIG_IO_URING_VTHREAD
+bool io_wq_worker_needs_drain(struct task_struct *task, bool controlled)
+{
+	struct io_worker *worker;
+
+	if (!(task->flags & PF_IO_WORKER))
+		return false;
+	worker = READ_ONCE(task->worker_private);
+	if (!worker || controlled || cgroup_task_frozen(task) ||
+	    (READ_ONCE(task->__state) & (__TASK_STOPPED | __TASK_TRACED)))
+		return false;
+	/* A frozen publisher cannot introduce another active continuation. */
+	if (freezing(worker->wq->task) && !frozen(worker->wq->task))
+		return true;
+	return READ_ONCE(worker->vthread_running) ||
+		atomic_read(&worker->acct->nr_vthread_pending);
+}
+#endif
+
 static enum cpuhp_state io_wq_online;
 
 struct io_cb_cancel_data {
@@ -143,6 +173,7 @@ struct io_cb_cancel_data {
 	int nr_running;
 	int nr_pending;
 	bool cancel_all;
+	bool vthread_force;
 };
 
 static bool create_io_worker(struct io_wq *wq, struct io_wq_acct *acct);
@@ -261,7 +292,8 @@ static void io_worker_exit(struct io_worker *worker)
 	 * inc/dec running calls that could happen as part of exit from
 	 * touching 'worker'.
 	 */
-	current->worker_private = NULL;
+	WRITE_ONCE(current->worker_private, NULL);
+	io_vthread_pool_exit(current);
 
 	kfree_rcu(worker, rcu);
 	io_worker_ref_put(wq);
@@ -586,6 +618,10 @@ static struct io_wq_work *io_get_next_work(struct io_wq_acct *acct,
 static void io_assign_current_work(struct io_worker *worker,
 				   struct io_wq_work *work)
 {
+#ifdef CONFIG_IO_URING_VTHREAD
+	WRITE_ONCE(worker->vthread_running,
+		   work && (atomic_read(&work->flags) & IO_WQ_WORK_VTHREAD));
+#endif
 	if (work) {
 		io_run_task_work();
 		cond_resched();
@@ -617,6 +653,14 @@ static void io_worker_handle_work(struct io_wq_acct *acct,
 		 */
 		work = io_get_next_work(acct, wq);
 		if (work) {
+			if (atomic_read(&work->flags) & IO_WQ_WORK_VTHREAD) {
+#ifdef CONFIG_IO_URING_VTHREAD
+				WRITE_ONCE(worker->vthread_running, true);
+#endif
+				atomic_dec(&acct->nr_vthread_pending);
+				io_vthread_work_dequeued(container_of(
+					work, struct io_kiocb, work));
+			}
 			/*
 			 * Make sure cancelation can find this, even before
 			 * it becomes the active work. That avoids a window
@@ -733,6 +777,15 @@ static int io_wq_worker(void *data)
 		raw_spin_unlock(&acct->workers_lock);
 		if (io_run_task_work())
 			continue;
+#ifdef CONFIG_IO_URING_VTHREAD
+		/* A deferred freeze need not have left a fake signal pending. */
+		try_to_freeze();
+		if (freezing(current)) {
+			/* Recheck publisher quiescence without the ordinary idle timeout. */
+			schedule_timeout(1);
+			continue;
+		}
+#endif
 		ret = schedule_timeout(WORKER_IDLE_TIMEOUT);
 		if (signal_pending(current)) {
 			struct ksignal ksig;
@@ -870,6 +923,7 @@ static void create_worker_cont(struct callback_head *cb)
 			struct io_cb_cancel_data match = {
 				.fn		= io_wq_work_match_all,
 				.cancel_all	= true,
+				.vthread_force = true,
 			};
 
 			raw_spin_unlock(&acct->workers_lock);
@@ -1040,6 +1094,7 @@ void io_wq_enqueue(struct io_wq *wq, struct io_wq_work *work)
 		.cancel_all	= false,
 	};
 	bool do_create;
+	DEFINE_WAKE_Q(rescue_wakes);
 
 	/*
 	 * If io-wq is exiting for this task, or if the request has explicitly
@@ -1053,8 +1108,16 @@ void io_wq_enqueue(struct io_wq *wq, struct io_wq_work *work)
 
 	raw_spin_lock(&acct->lock);
 	io_wq_insert_work(wq, acct, work, work_flags);
+	if (work_flags & IO_WQ_WORK_VTHREAD) {
+		atomic_inc(&acct->nr_vthread_pending);
+		io_vthread_work_queued(container_of(work, struct io_kiocb,
+						    work),
+				       &rescue_wakes);
+	}
 	clear_bit(IO_ACCT_STALLED_BIT, &acct->flags);
 	raw_spin_unlock(&acct->lock);
+	if (!wake_q_empty(&rescue_wakes))
+		wake_up_q(&rescue_wakes);
 
 	rcu_read_lock();
 	do_create = !io_acct_activate_free_worker(acct);
@@ -1075,7 +1138,8 @@ void io_wq_enqueue(struct io_wq *wq, struct io_wq_work *work)
 		}
 		raw_spin_unlock(&acct->workers_lock);
 
-		/* fatal condition, failed to create the first worker */
+		/* A half-executed request cannot be discarded as unstarted. */
+		match.vthread_force = true;
 		io_acct_cancel_pending_work(wq, acct, &match);
 	}
 }
@@ -1098,7 +1162,8 @@ static bool __io_wq_worker_cancel(struct io_worker *worker,
 {
 	if (work && match->fn(work, match->data)) {
 		atomic_or(IO_WQ_WORK_CANCEL, &work->flags);
-		__set_notify_signal(worker->task);
+		if (!io_vthread_cancel_work(container_of(work, struct io_kiocb, work)))
+			__set_notify_signal(worker->task);
 		return true;
 	}
 
@@ -1153,6 +1218,21 @@ static bool io_acct_cancel_pending_work(struct io_wq *wq,
 		work = container_of(node, struct io_wq_work, list);
 		if (!match->fn(work, match->data))
 			continue;
+		if (atomic_read(&work->flags) & IO_WQ_WORK_VTHREAD) {
+			if (!match->vthread_force) {
+				atomic_or(IO_WQ_WORK_CANCEL, &work->flags);
+				io_vthread_cancel_work(container_of(work, struct io_kiocb, work));
+				match->nr_running++;
+				if (!match->cancel_all) {
+					raw_spin_unlock(&acct->lock);
+					return true;
+				}
+				continue;
+			}
+			atomic_dec(&acct->nr_vthread_pending);
+			io_vthread_work_dequeued(
+				container_of(work, struct io_kiocb, work));
+		}
 		io_wq_remove_pending(wq, acct, work, prev);
 		raw_spin_unlock(&acct->lock);
 		io_run_cancel(work, wq);
@@ -1223,8 +1303,12 @@ enum io_wq_cancel io_wq_cancel_cb(struct io_wq *wq, work_cancel_fn *cancel,
 	 * we'll find a work item regardless of state.
 	 */
 	io_wq_cancel_pending_work(wq, &match);
-	if (match.nr_pending && !match.cancel_all)
-		return IO_WQ_CANCEL_OK;
+	if (!match.cancel_all) {
+		if (match.nr_pending)
+			return IO_WQ_CANCEL_OK;
+		if (match.nr_running)
+			return IO_WQ_CANCEL_RUNNING;
+	}
 
 	io_wq_cancel_running_work(wq, &match);
 	if (match.nr_running && !match.cancel_all)
@@ -1382,22 +1466,40 @@ static void io_wq_exit_workers(struct io_wq *wq)
 	list_del_init(&wq->wait.entry);
 	spin_unlock_irq(&wq->hash->wait.lock);
 
+#ifndef CONFIG_IO_URING_VTHREAD
 	put_task_struct(wq->task);
 	wq->task = NULL;
+#endif
 }
 
+#ifdef CONFIG_IO_URING_VTHREAD
+static void io_wq_free_rcu(struct rcu_head *rcu)
+{
+	struct io_wq *wq = container_of(rcu, struct io_wq, rcu);
+
+	/* Freezer readers retain both the queue and its publisher through RCU. */
+	put_task_struct(wq->task);
+	kfree(wq);
+}
+#endif
+
 static void io_wq_destroy(struct io_wq *wq)
 {
 	struct io_cb_cancel_data match = {
 		.fn		= io_wq_work_match_all,
 		.cancel_all	= true,
+		.vthread_force = true,
 	};
 
 	cpuhp_state_remove_instance_nocalls(io_wq_online, &wq->cpuhp_node);
 	io_wq_cancel_pending_work(wq, &match);
 	free_cpumask_var(wq->cpu_mask);
 	io_wq_put_hash(wq->hash);
+#ifdef CONFIG_IO_URING_VTHREAD
+	call_rcu(&wq->rcu, io_wq_free_rcu);
+#else
 	kfree(wq);
+#endif
 }
 
 void io_wq_put_and_exit(struct io_wq *wq)
diff --git a/io_uring/io-wq.h b/io_uring/io-wq.h
index 42f00a47a..6dafd3e59 100644
--- a/io_uring/io-wq.h
+++ b/io_uring/io-wq.h
@@ -7,6 +7,8 @@
 
 struct io_wq;
 
+#define IO_WQ_WORK_VTHREAD (1U << 6)
+
 enum {
 	IO_WQ_WORK_CANCEL	= 1,
 	IO_WQ_WORK_HASHED	= 2,
@@ -16,6 +18,8 @@ enum {
 	IO_WQ_HASH_SHIFT	= 24,	/* upper 8 bits are used for hash key */
 };
 
+#define IO_WQ_HASH_MASK (0xffU << IO_WQ_HASH_SHIFT)
+
 enum io_wq_cancel {
 	IO_WQ_CANCEL_OK,	/* cancelled before started */
 	IO_WQ_CANCEL_RUNNING,	/* found, running, and attempted cancelled */
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 61053421d..11282ea12 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -98,6 +98,7 @@
 #include "wait.h"
 #include "bpf_filter.h"
 #include "loop.h"
+#include <linux/io_vthread.h>
 
 #define SQE_COMMON_FLAGS (IOSQE_FIXED_FILE | IOSQE_IO_LINK | \
 			  IOSQE_IO_HARDLINK | IOSQE_ASYNC)
@@ -119,7 +120,7 @@
 /* requests with any of those set should undergo io_disarm_next() */
 #define IO_DISARM_MASK (REQ_F_ARM_LTIMEOUT | REQ_F_LINK_TIMEOUT | REQ_F_FAIL)
 
-static void io_queue_sqe(struct io_kiocb *req, unsigned int extra_flags);
+static int io_queue_sqe(struct io_kiocb *req, unsigned int extra_flags);
 static void __io_req_caches_free(struct io_ring_ctx *ctx);
 
 static __read_mostly DEFINE_STATIC_KEY_DEFERRED_FALSE(io_key_has_sqarray, HZ);
@@ -420,6 +421,19 @@ void io_queue_iowq(struct io_kiocb *req)
 
 	/* init ->work of the whole link before punting */
 	io_prep_async_link(req);
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (req->io_vthread) {
+		/*
+		 * The issue path has already started without an io-wq hash claim.
+		 * Do not acquire that serialization after taking request locks.
+		 * Keep worker class, cancellation and other independent flags.
+		 */
+		atomic_andnot(IO_WQ_WORK_HASHED | IO_WQ_HASH_MASK,
+			      &req->work.flags);
+		atomic_or(IO_WQ_WORK_CONCURRENT | IO_WQ_WORK_VTHREAD,
+			  &req->work.flags);
+	}
+#endif
 
 	/*
 	 * Not expected to happen, but if we do have a bug where this _can_
@@ -1093,8 +1107,10 @@ static void io_free_batch_list(struct io_ring_ctx *ctx,
 		if (unlikely(req->flags & IO_REQ_CLEAN_SLOW_FLAGS)) {
 			if (req->flags & REQ_F_REISSUE) {
 				node = req->comp_list.next;
-				req->flags &= ~REQ_F_REISSUE;
-				io_queue_iowq(req);
+				if (!io_vthread_defer_reissue(req)) {
+					req->flags &= ~REQ_F_REISSUE;
+					io_queue_iowq(req);
+				}
 				continue;
 			}
 			if (req->flags & REQ_F_REFCOUNT) {
@@ -1406,9 +1422,24 @@ static int io_issue_sqe(struct io_kiocb *req, unsigned int issue_flags)
 	if (unlikely(!io_assign_file(req, def, issue_flags)))
 		return -EBADF;
 
+	if (io_vthread_stage(req, issue_flags))
+		return 0;
+
+	if ((issue_flags & IO_URING_F_INLINE) &&
+	    (req->flags & REQ_F_FORCE_ASYNC))
+		return -EAGAIN;
 	ret = __io_issue_sqe(req, issue_flags, def);
 
 	if (ret == IOU_COMPLETE) {
+#ifdef CONFIG_IO_URING_VTHREAD
+		struct io_vthread *f = req->io_vthread;
+
+		if (f && f == current->io_vthread && f->batch_cqe &&
+		    !READ_ONCE(f->worker) && !(req->flags & REQ_F_REISSUE)) {
+			f->defer_cqe = true;
+			return 0;
+		}
+#endif
 		if (issue_flags & IO_URING_F_COMPLETE_DEFER)
 			io_req_complete_defer(req);
 		else
@@ -1426,6 +1457,35 @@ static int io_issue_sqe(struct io_kiocb *req, unsigned int issue_flags)
 	return ret;
 }
 
+#ifdef CONFIG_IO_URING_VTHREAD
+/* S owns the deferred list and holds the normal submit-state lock. */
+void io_vthread_collect_cq(struct io_ring_ctx *ctx, struct list_head *completed)
+{
+	struct io_kiocb *req, *next;
+
+	lockdep_assert_held(&ctx->uring_lock);
+	list_for_each_entry_safe(req, next, completed, vthread_node) {
+		list_del_init(&req->vthread_node);
+		/* The completion still owns its original reference. */
+		req_ref_put(req);
+		io_req_complete_defer(req);
+	}
+}
+
+void io_vthread_post_cqe(struct io_kiocb *req)
+{
+	io_req_complete_post(req, IO_URING_F_UNLOCKED | IO_URING_F_IOWQ);
+}
+
+void io_vthread_run_req(struct io_kiocb *req)
+{
+	int ret = io_issue_sqe(req, IO_URING_F_UNLOCKED | IO_URING_F_IOWQ);
+
+	if (ret)
+		io_req_task_queue_fail(req, ret);
+}
+#endif
+
 int io_poll_issue(struct io_kiocb *req, io_tw_token_t tw)
 {
 	const unsigned int issue_flags = IO_URING_F_NONBLOCK |
@@ -1463,20 +1523,15 @@ struct io_wq_work *io_wq_free_work(struct io_wq_work *work)
 	return nxt ? &nxt->work : NULL;
 }
 
-void io_wq_submit_work(struct io_wq_work *work)
+/* The unchanged native worker issue path, reusable on a stable V stack. */
+void io_wq_issue_work(struct io_kiocb *req)
 {
-	struct io_kiocb *req = container_of(work, struct io_kiocb, work);
+	struct io_wq_work *work = &req->work;
 	const struct io_issue_def *def = &io_issue_defs[req->opcode];
 	unsigned int issue_flags = IO_URING_F_UNLOCKED | IO_URING_F_IOWQ;
 	bool needs_poll = false;
 	int ret = 0, err = -ECANCELED;
 
-	/* one will be dropped by io_wq_free_work() after returning to io-wq */
-	if (!(req->flags & REQ_F_REFCOUNT))
-		__io_req_set_refcount(req, 2);
-	else
-		req_ref_get(req);
-
 	/* either cancelled or io-wq is dying, so don't touch tctx->iowq */
 	if (atomic_read(&work->flags) & IO_WQ_WORK_CANCEL) {
 fail:
@@ -1559,6 +1614,22 @@ void io_wq_submit_work(struct io_wq_work *work)
 		io_req_task_queue_fail(req, ret);
 }
 
+void io_wq_submit_work(struct io_wq_work *work)
+{
+	struct io_kiocb *req = container_of(work, struct io_kiocb, work);
+
+	/* one will be dropped by io_wq_free_work() after returning to io-wq */
+	if (!(req->flags & REQ_F_REFCOUNT))
+		__io_req_set_refcount(req, 2);
+	else
+		req_ref_get(req);
+
+	if (io_vthread_worker(req))
+		return;
+
+	io_wq_issue_work(req);
+}
+
 inline struct file *io_file_get_fixed(struct io_kiocb *req, int fd,
 				      unsigned int issue_flags)
 {
@@ -1590,7 +1661,7 @@ struct file *io_file_get_normal(struct io_kiocb *req, int fd)
 	return file;
 }
 
-static int io_req_sqe_copy(struct io_kiocb *req, unsigned int issue_flags)
+int io_req_sqe_copy(struct io_kiocb *req, unsigned int issue_flags)
 {
 	const struct io_cold_def *def = &io_cold_defs[req->opcode];
 
@@ -1623,14 +1694,19 @@ static void io_queue_async(struct io_kiocb *req, unsigned int issue_flags, int r
 		io_req_task_queue(req);
 		break;
 	case IO_APOLL_ABORTED:
-		io_queue_iowq(req);
+		/*
+		 * The ordinary NOWAIT attempt has already failed. Keep all
+		 * existing poll/NOWAIT/link restrictions, then try on V.
+		 */
+		if (!io_vthread_stage_retry(req, issue_flags))
+			io_queue_iowq(req);
 		break;
 	case IO_APOLL_OK:
 		break;
 	}
 }
 
-static inline void io_queue_sqe(struct io_kiocb *req, unsigned int extra_flags)
+static inline int io_queue_sqe(struct io_kiocb *req, unsigned int extra_flags)
 	__must_hold(&req->ctx->uring_lock)
 {
 	unsigned int issue_flags = IO_URING_F_NONBLOCK |
@@ -1638,6 +1714,8 @@ static inline void io_queue_sqe(struct io_kiocb *req, unsigned int extra_flags)
 	int ret;
 
 	ret = io_issue_sqe(req, issue_flags);
+	if (unlikely(ret == -EIOCBQUEUED))
+		return ret;
 
 	/*
 	 * We async punt it if the file wasn't marked NOWAIT, or if the file
@@ -1645,6 +1723,7 @@ static inline void io_queue_sqe(struct io_kiocb *req, unsigned int extra_flags)
 	 */
 	if (unlikely(ret))
 		io_queue_async(req, issue_flags, ret);
+	return 0;
 }
 
 static void io_queue_sqe_fallback(struct io_kiocb *req)
@@ -1726,6 +1805,10 @@ static int io_init_req(struct io_ring_ctx *ctx, struct io_kiocb *req,
 	unsigned int sqe_flags;
 	int personality;
 
+#ifdef CONFIG_IO_URING_VTHREAD
+	req->io_vthread = NULL;
+	INIT_LIST_HEAD(&req->vthread_node);
+#endif
 	req->ctx = ctx;
 	req->opcode = READ_ONCE(sqe->opcode);
 	/* same numerical values with corresponding REQ_F_*, safe to copy */
@@ -1810,7 +1893,7 @@ static int io_init_req(struct io_ring_ctx *ctx, struct io_kiocb *req,
 		if (state->need_plug && def->plug) {
 			state->plug_started = true;
 			state->need_plug = false;
-			blk_start_plug_nr_ios(&state->plug, state->submit_nr);
+			blk_start_plug_nr_ios(state->plug, state->submit_nr);
 		}
 	}
 
@@ -1870,6 +1953,22 @@ static __cold int io_submit_fail_init(const struct io_uring_sqe *sqe,
 	return 0;
 }
 
+/* a blockable force-async request issued inline beats an io-wq punt */
+static bool io_req_force_async(struct io_kiocb *req)
+{
+	if (req->flags & REQ_F_FAIL)
+		return true;
+	if (!(req->flags & REQ_F_FORCE_ASYNC))
+		return false;
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (current->io_vthread_batch &&
+	    !(req->ctx->int_flags & IO_RING_F_DRAIN_ACTIVE) &&
+	    io_issue_defs[req->opcode].blockable)
+		return false;
+#endif
+	return true;
+}
+
 static inline int io_submit_sqe(struct io_ring_ctx *ctx, struct io_kiocb *req,
 			 const struct io_uring_sqe *sqe, unsigned int *left)
 	__must_hold(&ctx->uring_lock)
@@ -1907,7 +2006,7 @@ static inline int io_submit_sqe(struct io_ring_ctx *ctx, struct io_kiocb *req,
 		/* last request of the link, flush it */
 		req = link->head;
 		link->head = NULL;
-		if (req->flags & (REQ_F_FORCE_ASYNC | REQ_F_FAIL))
+		if (io_req_force_async(req))
 			goto fallback;
 
 	} else if (unlikely(req->flags & (IO_REQ_LINK_FLAGS |
@@ -1915,43 +2014,53 @@ static inline int io_submit_sqe(struct io_ring_ctx *ctx, struct io_kiocb *req,
 		if (req->flags & IO_REQ_LINK_FLAGS) {
 			link->head = req;
 			link->last = req;
-		} else {
+			return 0;
+		}
+		if (io_req_force_async(req)) {
 fallback:
 			io_queue_sqe_fallback(req);
+			return 0;
 		}
-		return 0;
 	}
 
-	io_queue_sqe(req, IO_URING_F_INLINE);
-	return 0;
+	return io_queue_sqe(req, IO_URING_F_INLINE);
 }
 
 /*
  * Batched submission is done, ensure local IO is flushed out.
  */
-static void io_submit_state_end(struct io_ring_ctx *ctx)
+static void io_submit_state_end(struct io_ring_ctx *ctx,
+				struct io_wq_work_list *completed)
 {
 	struct io_submit_state *state = &ctx->submit_state;
 
 	if (unlikely(state->link.head))
 		io_queue_sqe_fallback(state->link.head);
-	/* flush only after queuing links as they can generate completions */
-	io_submit_flush_completions(ctx);
+	/* Auxiliary CQEs may already occupy ring slots. Publish those here. */
+	if (completed && !state->cq_flush) {
+		*completed = state->compl_reqs;
+		INIT_WQ_LIST(&state->compl_reqs);
+	} else {
+		/* Flush only after queuing links, which can generate completions. */
+		io_submit_flush_completions(ctx);
+	}
 	if (state->plug_started)
-		blk_finish_plug(&state->plug);
+		blk_finish_plug(state->plug);
 }
 
 /*
  * Start submission side cache.
  */
 static void io_submit_state_start(struct io_submit_state *state,
-				  unsigned int max_ios)
+				  struct blk_plug *plug, unsigned int max_ios)
 {
 	state->plug_started = false;
 	state->need_plug = max_ios > 2;
 	state->submit_nr = max_ios;
 	/* set only head, no need to init link_last in advance */
 	state->link.head = NULL;
+	/* on the submitter's stack, the block layer caches current->plug */
+	state->plug = plug;
 }
 
 static void io_commit_sqring(struct io_ring_ctx *ctx)
@@ -2010,12 +2119,36 @@ static bool io_get_sqe(struct io_ring_ctx *ctx, const struct io_uring_sqe **sqe)
 	return true;
 }
 
+static int io_submit_sqes_end(struct io_ring_ctx *ctx, unsigned int entries,
+			      unsigned int left,
+			      struct io_wq_work_list *completed)
+	__must_hold(&ctx->uring_lock)
+{
+	int ret = entries;
+
+	if (unlikely(left)) {
+		ret -= left;
+		/* try again if it submitted nothing and can't allocate a req */
+		if (!ret && io_req_cache_empty(ctx))
+			ret = -EAGAIN;
+		current->io_uring->cached_refs += left;
+	}
+
+	io_submit_state_end(ctx, completed);
+	/* Commit SQ ring head once we've consumed and submitted all SQEs */
+	io_commit_sqring(ctx);
+	return ret;
+}
+
 int io_submit_sqes(struct io_ring_ctx *ctx, unsigned int nr)
 	__must_hold(&ctx->uring_lock)
 {
 	unsigned int entries;
 	unsigned int left;
-	int ret;
+	struct blk_plug plug;
+#ifdef CONFIG_IO_URING_VTHREAD
+	LIST_HEAD(vbatch);
+#endif
 
 	if (ctx->flags & IORING_SETUP_SQ_REWIND)
 		entries = ctx->sq_entries;
@@ -2026,13 +2159,18 @@ int io_submit_sqes(struct io_ring_ctx *ctx, unsigned int nr)
 	if (unlikely(!entries))
 		return 0;
 
-	ret = left = entries;
+	left = entries;
+#ifdef CONFIG_IO_URING_VTHREAD
+	BUG_ON(current->io_vthread_batch);
+	current->io_vthread_batch = &vbatch;
+#endif
 	io_get_task_refs(left);
-	io_submit_state_start(&ctx->submit_state, left);
+	io_submit_state_start(&ctx->submit_state, &plug, left);
 
 	do {
 		const struct io_uring_sqe *sqe;
 		struct io_kiocb *req;
+		int ret;
 
 		if (unlikely(!io_alloc_req(ctx, &req)))
 			break;
@@ -2041,29 +2179,61 @@ int io_submit_sqes(struct io_ring_ctx *ctx, unsigned int nr)
 			break;
 		}
 
+		ret = io_submit_sqe(ctx, req, sqe, &left);
 		/*
 		 * Continue submitting even for sqe failure if the
 		 * ring was setup with IORING_SETUP_SUBMIT_ALL
 		 */
-		if (unlikely(io_submit_sqe(ctx, req, sqe, &left)) &&
-		    !(ctx->flags & IORING_SETUP_SUBMIT_ALL)) {
+		if (unlikely(ret) && !(ctx->flags & IORING_SETUP_SUBMIT_ALL)) {
 			left--;
 			break;
 		}
 	} while (--left);
 
-	if (unlikely(left)) {
-		ret -= left;
-		/* try again if it submitted nothing and can't allocate a req */
-		if (!ret && io_req_cache_empty(ctx))
-			ret = -EAGAIN;
-		current->io_uring->cached_refs += left;
-	}
+#ifdef CONFIG_IO_URING_VTHREAD
+	{
+		struct io_wq_work_list inline_completed = {};
+		bool run_f = !list_empty(&vbatch);
+		bool batch_cqe = run_f && entries - left > 1;
+		int result;
+
+		current->io_vthread_batch = NULL;
+		result = io_submit_sqes_end(ctx, entries, left,
+					    batch_cqe ? &inline_completed :
+							NULL);
+		if (run_f) {
+			LIST_HEAD(completed);
 
-	io_submit_state_end(ctx);
-	 /* Commit SQ ring head once we've consumed and submitted all SQEs */
-	io_commit_sqring(ctx);
-	return ret;
+			/*
+			 * Keep this submission's completions private while other callers
+			 * can acquire uring_lock and use the ring's submit state.
+			 */
+			mutex_unlock(&ctx->uring_lock);
+			io_vthread_batch(&vbatch, &completed, batch_cqe);
+			mutex_lock(&ctx->uring_lock);
+			if (batch_cqe) {
+				if (!wq_list_empty(&inline_completed)) {
+					struct io_wq_work_list *list =
+						&ctx->submit_state.compl_reqs;
+
+					if (wq_list_empty(list)) {
+						*list = inline_completed;
+					} else {
+						list->last->next =
+							inline_completed.first;
+						list->last =
+							inline_completed.last;
+					}
+				}
+				io_vthread_collect_cq(ctx, &completed);
+				io_submit_flush_completions(ctx);
+			}
+		}
+		return result;
+	}
+#else
+	return io_submit_sqes_end(ctx, entries, left, NULL);
+#endif
 }
 
 static void io_rings_free(struct io_ring_ctx *ctx)
@@ -2582,6 +2752,94 @@ struct file *io_uring_ctx_get_file(unsigned int fd, bool registered)
 	return ERR_PTR(-EOPNOTSUPP);
 }
 
+static int io_iopoll_getevents(struct io_ring_ctx *ctx, u32 min_complete,
+			       u32 flags, const void __user *argp, size_t argsz)
+	__must_hold(&ctx->uring_lock)
+{
+	int ret;
+
+	ret = io_validate_ext_arg(ctx, flags, argp, argsz);
+	if (likely(!ret))
+		return io_iopoll_check(ctx, min_complete);
+	return ret;
+}
+
+static int io_wait_getevents(struct io_ring_ctx *ctx, u32 min_complete,
+			     u32 flags, const void __user *argp, size_t argsz)
+{
+	struct ext_arg ext_arg = { .argsz = argsz };
+	int ret;
+
+	ret = io_get_ext_arg(ctx, flags, argp, &ext_arg);
+	if (likely(!ret))
+		return io_cqring_wait(ctx, min_complete, flags, &ext_arg);
+	return ret;
+}
+
+static int io_getevents_ret(struct io_ring_ctx *ctx, int ret, int ret2)
+{
+	if (ret)
+		return ret;
+	/*
+	 * EBADR indicates that one or more CQE were dropped. Once the user has
+	 * been informed we can clear the bit as they are obviously ok with
+	 * those drops.
+	 */
+	if (unlikely(ret2 == -EBADR))
+		clear_bit(IO_CHECK_CQ_DROPPED_BIT, &ctx->check_cq);
+	return ret2;
+}
+
+static int io_uring_getevents(struct io_ring_ctx *ctx, int ret,
+			      u32 min_complete, u32 flags,
+			      const void __user *argp, size_t argsz)
+{
+	int ret2;
+
+	if (ctx->int_flags & IO_RING_F_SYSCALL_IOPOLL) {
+		/*
+		 * We disallow the app entering submit/complete with polling,
+		 * but we still need to lock the ring to prevent racing with
+		 * polled issue that got punted to a workqueue.
+		 */
+		mutex_lock(&ctx->uring_lock);
+		ret2 = io_iopoll_getevents(ctx, min_complete, flags, argp,
+					   argsz);
+		mutex_unlock(&ctx->uring_lock);
+	} else {
+		ret2 = io_wait_getevents(ctx, min_complete, flags, argp, argsz);
+	}
+	return io_getevents_ret(ctx, ret, ret2);
+}
+
+/* Finish an io_uring_enter() call that submitted and holds the uring_lock */
+static int io_uring_enter_finish(struct io_ring_ctx *ctx, int ret,
+				 u32 min_complete, u32 flags,
+				 const void __user *argp, size_t argsz)
+{
+	int ret2;
+
+	if (!(flags & IORING_ENTER_GETEVENTS)) {
+		mutex_unlock(&ctx->uring_lock);
+		return ret;
+	}
+
+	if (ctx->int_flags & IO_RING_F_SYSCALL_IOPOLL) {
+		ret2 = io_iopoll_getevents(ctx, min_complete, flags, argp,
+					   argsz);
+		mutex_unlock(&ctx->uring_lock);
+	} else {
+		/*
+		 * Ignore errors, we'll soon call io_cqring_wait() and it
+		 * should handle ownership problems if any.
+		 */
+		if (ctx->flags & IORING_SETUP_DEFER_TASKRUN)
+			(void)io_run_local_work_locked(ctx, min_complete);
+		mutex_unlock(&ctx->uring_lock);
+		ret2 = io_wait_getevents(ctx, min_complete, flags, argp, argsz);
+	}
+	return io_getevents_ret(ctx, ret, ret2);
+}
 
 SYSCALL_DEFINE6(io_uring_enter, unsigned int, fd, u32, to_submit,
 		u32, min_complete, u32, flags, const void __user *, argp,
@@ -2639,57 +2897,14 @@ SYSCALL_DEFINE6(io_uring_enter, unsigned int, fd, u32, to_submit,
 			mutex_unlock(&ctx->uring_lock);
 			goto out;
 		}
-		if (flags & IORING_ENTER_GETEVENTS) {
-			if (ctx->int_flags & IO_RING_F_SYSCALL_IOPOLL)
-				goto iopoll_locked;
-			/*
-			 * Ignore errors, we'll soon call io_cqring_wait() and
-			 * it should handle ownership problems if any.
-			 */
-			if (ctx->flags & IORING_SETUP_DEFER_TASKRUN)
-				(void)io_run_local_work_locked(ctx, min_complete);
-		}
-		mutex_unlock(&ctx->uring_lock);
+		ret = io_uring_enter_finish(ctx, ret, min_complete, flags, argp,
+					    argsz);
+		goto out;
 	}
 
-	if (flags & IORING_ENTER_GETEVENTS) {
-		int ret2;
-
-		if (ctx->int_flags & IO_RING_F_SYSCALL_IOPOLL) {
-			/*
-			 * We disallow the app entering submit/complete with
-			 * polling, but we still need to lock the ring to
-			 * prevent racing with polled issue that got punted to
-			 * a workqueue.
-			 */
-			mutex_lock(&ctx->uring_lock);
-iopoll_locked:
-			ret2 = io_validate_ext_arg(ctx, flags, argp, argsz);
-			if (likely(!ret2))
-				ret2 = io_iopoll_check(ctx, min_complete);
-			mutex_unlock(&ctx->uring_lock);
-		} else {
-			struct ext_arg ext_arg = { .argsz = argsz };
-
-			ret2 = io_get_ext_arg(ctx, flags, argp, &ext_arg);
-			if (likely(!ret2))
-				ret2 = io_cqring_wait(ctx, min_complete, flags,
-						      &ext_arg);
-		}
-
-		if (!ret) {
-			ret = ret2;
-
-			/*
-			 * EBADR indicates that one or more CQE were dropped.
-			 * Once the user has been informed we can clear the bit
-			 * as they are obviously ok with those drops.
-			 */
-			if (unlikely(ret2 == -EBADR))
-				clear_bit(IO_CHECK_CQ_DROPPED_BIT,
-					  &ctx->check_cq);
-		}
-	}
+	if (flags & IORING_ENTER_GETEVENTS)
+		ret = io_uring_getevents(ctx, ret, min_complete, flags, argp,
+					 argsz);
 out:
 	if (!(flags & IORING_ENTER_REGISTERED_RING))
 		fput(file);
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index 896aab1ed..520a293b2 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -206,11 +206,13 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx);
 
 struct io_wq_work *io_wq_free_work(struct io_wq_work *work);
 void io_wq_submit_work(struct io_wq_work *work);
+void io_wq_issue_work(struct io_kiocb *req);
 
 void io_free_req(struct io_kiocb *req);
 void io_queue_next(struct io_kiocb *req);
 void io_task_refs_refill(struct io_uring_task *tctx);
 bool __io_alloc_req_refill(struct io_ring_ctx *ctx);
+int io_req_sqe_copy(struct io_kiocb *req, unsigned int issue_flags);
 
 void io_activate_pollwq(struct io_ring_ctx *ctx);
 void io_restriction_clone(struct io_restriction *dst, struct io_restriction *src);
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index cf3aa2242..fa07a2b94 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -69,6 +69,7 @@ const struct io_issue_def io_issue_defs[] = {
 		.iopoll			= 1,
 		.vectored		= 1,
 		.async_size		= sizeof(struct io_async_rw),
+		.blockable		= 1,
 		.prep			= io_prep_readv,
 		.issue			= io_read,
 	},
@@ -83,12 +84,14 @@ const struct io_issue_def io_issue_defs[] = {
 		.iopoll			= 1,
 		.vectored		= 1,
 		.async_size		= sizeof(struct io_async_rw),
+		.blockable		= 1,
 		.prep			= io_prep_writev,
 		.issue			= io_write,
 	},
 	[IORING_OP_FSYNC] = {
 		.needs_file		= 1,
 		.audit_skip		= 1,
+		.blockable		= 1,
 		.prep			= io_fsync_prep,
 		.issue			= io_fsync,
 	},
@@ -101,6 +104,7 @@ const struct io_issue_def io_issue_defs[] = {
 		.ioprio			= 1,
 		.iopoll			= 1,
 		.async_size		= sizeof(struct io_async_rw),
+		.blockable		= 1,
 		.prep			= io_prep_read_fixed,
 		.issue			= io_read_fixed,
 	},
@@ -114,6 +118,7 @@ const struct io_issue_def io_issue_defs[] = {
 		.ioprio			= 1,
 		.iopoll			= 1,
 		.async_size		= sizeof(struct io_async_rw),
+		.blockable		= 1,
 		.prep			= io_prep_write_fixed,
 		.issue			= io_write_fixed,
 	},
@@ -132,6 +137,7 @@ const struct io_issue_def io_issue_defs[] = {
 	[IORING_OP_SYNC_FILE_RANGE] = {
 		.needs_file		= 1,
 		.audit_skip		= 1,
+		.blockable		= 1,
 		.prep			= io_sfr_prep,
 		.issue			= io_sync_file_range,
 	},
@@ -215,16 +221,19 @@ const struct io_issue_def io_issue_defs[] = {
 	[IORING_OP_FALLOCATE] = {
 		.needs_file		= 1,
 		.hash_reg_file          = 1,
+		.blockable		= 1,
 		.prep			= io_fallocate_prep,
 		.issue			= io_fallocate,
 	},
 	[IORING_OP_OPENAT] = {
 		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, open),
+		.blockable		= 1,
 		.prep			= io_openat_prep,
 		.issue			= io_openat,
 		.filter_populate	= io_openat_bpf_populate,
 	},
 	[IORING_OP_CLOSE] = {
+		.blockable		= 1,
 		.prep			= io_close_prep,
 		.issue			= io_close,
 	},
@@ -236,6 +245,7 @@ const struct io_issue_def io_issue_defs[] = {
 	},
 	[IORING_OP_STATX] = {
 		.audit_skip		= 1,
+		.blockable		= 1,
 		.prep			= io_statx_prep,
 		.issue			= io_statx,
 	},
@@ -249,6 +259,7 @@ const struct io_issue_def io_issue_defs[] = {
 		.ioprio			= 1,
 		.iopoll			= 1,
 		.async_size		= sizeof(struct io_async_rw),
+		.blockable		= 1,
 		.prep			= io_prep_read,
 		.issue			= io_read,
 	},
@@ -262,17 +273,20 @@ const struct io_issue_def io_issue_defs[] = {
 		.ioprio			= 1,
 		.iopoll			= 1,
 		.async_size		= sizeof(struct io_async_rw),
+		.blockable		= 1,
 		.prep			= io_prep_write,
 		.issue			= io_write,
 	},
 	[IORING_OP_FADVISE] = {
 		.needs_file		= 1,
 		.audit_skip		= 1,
+		.blockable		= 1,
 		.prep			= io_fadvise_prep,
 		.issue			= io_fadvise,
 	},
 	[IORING_OP_MADVISE] = {
 		.audit_skip		= 1,
+		.blockable		= 1,
 		.prep			= io_madvise_prep,
 		.issue			= io_madvise,
 	},
@@ -308,6 +322,7 @@ const struct io_issue_def io_issue_defs[] = {
 	},
 	[IORING_OP_OPENAT2] = {
 		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, open),
+		.blockable		= 1,
 		.prep			= io_openat2_prep,
 		.issue			= io_openat2,
 		.filter_populate	= io_openat_bpf_populate,
@@ -327,6 +342,7 @@ const struct io_issue_def io_issue_defs[] = {
 		.hash_reg_file		= 1,
 		.unbound_nonreg_file	= 1,
 		.audit_skip		= 1,
+		.blockable		= 1,
 		.prep			= io_splice_prep,
 		.issue			= io_splice,
 	},
@@ -347,6 +363,7 @@ const struct io_issue_def io_issue_defs[] = {
 		.hash_reg_file		= 1,
 		.unbound_nonreg_file	= 1,
 		.audit_skip		= 1,
+		.blockable		= 1,
 		.prep			= io_tee_prep,
 		.issue			= io_tee,
 	},
@@ -360,22 +377,27 @@ const struct io_issue_def io_issue_defs[] = {
 #endif
 	},
 	[IORING_OP_RENAMEAT] = {
+		.blockable		= 1,
 		.prep			= io_renameat_prep,
 		.issue			= io_renameat,
 	},
 	[IORING_OP_UNLINKAT] = {
+		.blockable		= 1,
 		.prep			= io_unlinkat_prep,
 		.issue			= io_unlinkat,
 	},
 	[IORING_OP_MKDIRAT] = {
+		.blockable		= 1,
 		.prep			= io_mkdirat_prep,
 		.issue			= io_mkdirat,
 	},
 	[IORING_OP_SYMLINKAT] = {
+		.blockable		= 1,
 		.prep			= io_symlinkat_prep,
 		.issue			= io_symlinkat,
 	},
 	[IORING_OP_LINKAT] = {
+		.blockable		= 1,
 		.prep			= io_linkat_prep,
 		.issue			= io_linkat,
 	},
@@ -387,19 +409,23 @@ const struct io_issue_def io_issue_defs[] = {
 	},
 	[IORING_OP_FSETXATTR] = {
 		.needs_file = 1,
+		.blockable		= 1,
 		.prep			= io_fsetxattr_prep,
 		.issue			= io_fsetxattr,
 	},
 	[IORING_OP_SETXATTR] = {
+		.blockable		= 1,
 		.prep			= io_setxattr_prep,
 		.issue			= io_setxattr,
 	},
 	[IORING_OP_FGETXATTR] = {
 		.needs_file = 1,
+		.blockable		= 1,
 		.prep			= io_fgetxattr_prep,
 		.issue			= io_fgetxattr,
 	},
 	[IORING_OP_GETXATTR] = {
+		.blockable		= 1,
 		.prep			= io_getxattr_prep,
 		.issue			= io_getxattr,
 	},
@@ -497,6 +523,7 @@ const struct io_issue_def io_issue_defs[] = {
 	[IORING_OP_FTRUNCATE] = {
 		.needs_file		= 1,
 		.hash_reg_file		= 1,
+		.blockable		= 1,
 		.prep			= io_ftruncate_prep,
 		.issue			= io_ftruncate,
 	},
@@ -553,6 +580,7 @@ const struct io_issue_def io_issue_defs[] = {
 		.iopoll			= 1,
 		.vectored		= 1,
 		.async_size		= sizeof(struct io_async_rw),
+		.blockable		= 1,
 		.prep			= io_prep_readv_fixed,
 		.issue			= io_read,
 	},
@@ -567,6 +595,7 @@ const struct io_issue_def io_issue_defs[] = {
 		.iopoll			= 1,
 		.vectored		= 1,
 		.async_size		= sizeof(struct io_async_rw),
+		.blockable		= 1,
 		.prep			= io_prep_writev_fixed,
 		.issue			= io_write,
 	},
diff --git a/io_uring/opdef.h b/io_uring/opdef.h
index 667f981e6..c42ab222f 100644
--- a/io_uring/opdef.h
+++ b/io_uring/opdef.h
@@ -29,6 +29,8 @@ struct io_issue_def {
 	unsigned		vectored : 1;
 	/* set to 1 if this opcode uses 128b sqes in a mixed sq */
 	unsigned		is_128 : 1;
+	/* issue path is safe to run inline in blocking mode */
+	unsigned blockable : 1;
 
 	/* size of async data needed, if any */
 	unsigned short		async_size;
diff --git a/io_uring/rw.c b/io_uring/rw.c
index 95106dd1d..8788b5a0f 100644
--- a/io_uring/rw.c
+++ b/io_uring/rw.c
@@ -11,6 +11,7 @@
 #include <linux/nospec.h>
 #include <linux/io_uring/cmd.h>
 #include <linux/indirect_call_wrapper.h>
+#include <linux/io_vthread.h>
 
 #include <uapi/linux/io_uring.h>
 
@@ -34,6 +35,13 @@ struct io_rw {
 	rwf_t				flags;
 };
 
+bool io_rw_is_nowait(struct io_kiocb *req)
+{
+	struct io_rw *rw = io_kiocb_to_cmd(req, struct io_rw);
+
+	return rw->flags & RWF_NOWAIT;
+}
+
 static bool io_file_supports_nowait(struct io_kiocb *req, __poll_t mask)
 {
 	/* If FMODE_NOWAIT is set for a file, we're golden */
@@ -489,8 +497,9 @@ static bool io_rw_should_reissue(struct io_kiocb *req)
 
 	if (!S_ISBLK(mode) && !S_ISREG(mode))
 		return false;
-	if ((req->flags & REQ_F_NOWAIT) || (io_wq_current_is_worker() &&
-	    !(req->flags & REQ_F_IOPOLL)))
+	if ((req->flags & REQ_F_NOWAIT) ||
+	    ((io_wq_current_is_worker() || io_vthread_current_is_issuer()) &&
+	     !(req->flags & REQ_F_IOPOLL)))
 		return false;
 	/*
 	 * If ref is dying, we might be running poll reap from the exit work.
diff --git a/io_uring/rw.h b/io_uring/rw.h
index 1179506f9..056c87a75 100644
--- a/io_uring/rw.h
+++ b/io_uring/rw.h
@@ -51,3 +51,5 @@ void io_req_rw_complete(struct io_tw_req tw_req, io_tw_token_t tw);
 int io_read_mshot_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_read_mshot(struct io_kiocb *req, unsigned int issue_flags);
 void io_rw_cache_free(const void *entry);
+
+bool io_rw_is_nowait(struct io_kiocb *req);
diff --git a/io_uring/tctx.c b/io_uring/tctx.c
index 466b7300e..3c91a8218 100644
--- a/io_uring/tctx.c
+++ b/io_uring/tctx.c
@@ -11,6 +11,7 @@
 
 #include "io_uring.h"
 #include "tctx.h"
+#include <linux/io_vthread.h>
 #include "bpf_filter.h"
 
 static struct io_wq *io_init_wq_offload(struct io_ring_ctx *ctx,
@@ -250,6 +251,7 @@ __cold void io_uring_clean_tctx(struct io_uring_task *tctx)
 		io_uring_del_tctx_node(index);
 		cond_resched();
 	}
+	io_vthread_pool_exit(current);
 	if (wq) {
 		/*
 		 * Must be after io_uring_del_tctx_node() (removes nodes under
diff --git a/io_uring/vthread.c b/io_uring/vthread.c
new file mode 100644
index 000000000..23040ae9c
--- /dev/null
+++ b/io_uring/vthread.c
@@ -0,0 +1,880 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Kernel virtual thread with a stable task and stack. */
+#include <linux/io_vthread.h>
+#include <linux/blkdev.h>
+#include <linux/cred.h>
+#include <linux/freezer.h>
+#include <linux/cgroup.h>
+#include <linux/delay.h>
+#include <linux/sched/task_stack.h>
+#include <linux/sched/mm.h>
+#include <linux/init.h>
+#include <linux/io_uring_types.h>
+#include <linux/io_uring.h>
+#include <linux/sched/task.h>
+#include <linux/sched/signal.h>
+#include <linux/slab.h>
+#include <linux/rwsem.h>
+#include <linux/sysctl.h>
+#include <linux/task_work.h>
+#include <linux/sched/wake_q.h>
+#include <linux/wait_bit.h>
+#include <linux/hashtable.h>
+#include <asm/io_vthread.h>
+#include "io_uring.h"
+#include "io-wq.h"
+#include "opdef.h"
+#include "refs.h"
+#include "rw.h"
+#include "tctx.h"
+#include "tw.h"
+
+/*
+ * All pool-list access is in process context: its single owner gets
+ * entries; workers return completed entries. IRQ/NMI
+ * wake paths touch task pi_lock and V state, never this pool lock.
+ */
+struct io_vthread_pool {
+	spinlock_t lock;
+	struct list_head all, available;
+	struct task_struct *owner;
+	struct rcu_head rcu;
+	unsigned int nr;
+};
+static DECLARE_WAIT_QUEUE_HEAD(control_wait);
+
+void io_vthread_control_wake(void)
+{
+	wake_up_all(&control_wait);
+}
+
+static int pool_limit = 32;
+static int max_limit = 4096;
+
+enum io_vthread_exec_flag {
+	IO_VTHREAD_QUEUED,
+	IO_VTHREAD_RESCUING,
+	IO_VTHREAD_FULL_WORK,
+};
+
+static void reader_notify(struct io_vthread *v, struct wake_q_head *wake_q)
+{
+}
+
+/*
+ * The owner's pi_lock protects both registration and eligibility changes.
+ * An observer retains the task while its list node can be linked here.
+ */
+static void rescue_notify_waiters(struct io_vthread *v, void *lock,
+				  struct wake_q_head *wake_q)
+{
+}
+
+/*
+ * Native dequeue and rescue claim can happen in either order. Once dequeued,
+ * only that caller may resume the request after the rescuer releases it.
+ */
+void io_vthread_work_queued(struct io_kiocb *req, struct wake_q_head *wake_q)
+{
+	struct io_vthread *v = req->io_vthread;
+	unsigned long flags;
+
+	BUG_ON(!v || READ_ONCE(v->exec_flags));
+	raw_spin_lock_irqsave(&v->task->pi_lock, flags);
+	/* Publish the initialized continuation before a rescuer claims it. */
+	smp_store_release(&v->exec_flags, BIT(IO_VTHREAD_QUEUED));
+	rescue_notify_waiters(v, NULL, wake_q);
+	raw_spin_unlock_irqrestore(&v->task->pi_lock, flags);
+	reader_notify(v, wake_q);
+}
+
+void io_vthread_work_dequeued(struct io_kiocb *req)
+{
+	struct io_vthread *v = req->io_vthread;
+
+	BUG_ON(!v || !test_and_clear_bit(IO_VTHREAD_QUEUED, &v->exec_flags));
+}
+
+static void retire_rescue_watchers(struct io_vthread *v)
+{
+	struct io_vthread *waiter, *next;
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&v->task->pi_lock, flags);
+	list_for_each_entry_safe(waiter, next, &v->rescue_waiters, rescue_watch)
+		list_del_init(&waiter->rescue_watch);
+	WRITE_ONCE(v->task->io_vthread, NULL);
+	raw_spin_unlock_irqrestore(&v->task->pi_lock, flags);
+}
+
+int io_vthread_wake(struct task_struct *p, unsigned int state)
+{
+	struct io_vthread *v;
+	struct task_struct *host = NULL;
+	unsigned long flags;
+	int success = 0;
+
+	rcu_read_lock();
+	raw_spin_lock_irqsave(&p->pi_lock, flags);
+	v = READ_ONCE(p->io_vthread);
+	if (!v)
+		success = -1; /* The virtual thread retired; use native ttwu. */
+	if (v && !(READ_ONCE(p->__state) & state) &&
+	    (READ_ONCE(p->saved_state) & state)) {
+		/* Retain the event without executing before __thaw_task(). */
+		p->saved_state = TASK_RUNNING;
+		success = 1;
+	}
+	if (v && (READ_ONCE(p->__state) & state)) {
+		WRITE_ONCE(p->__state, TASK_RUNNING);
+		/* Pair with the carrier sleep-state publication and recheck. */
+		smp_mb();
+		success = 1;
+
+		rcu_read_lock();
+		host = READ_ONCE(v->carrier);
+		if (host && !refcount_inc_not_zero(&host->usage))
+			host = NULL;
+		rcu_read_unlock();
+	}
+	raw_spin_unlock_irqrestore(&p->pi_lock, flags);
+	if (host) {
+		/*
+		 * The carrier's on_cpu is zero while V executes. Do not enqueue it
+		 * on another CPU until V has physically switched away.
+		 */
+		atomic_set(&v->wake_pending, 1);
+		/* Publish the wake before testing switch completion. */
+		smp_mb();
+		/* Acquire the completed context switch before waking the carrier. */
+		if (!smp_load_acquire(&p->on_cpu) &&
+		    atomic_xchg(&v->wake_pending, 0))
+			wake_up_process(host);
+		put_task_struct(host);
+	}
+	rcu_read_unlock();
+	return success;
+}
+/* Called with the carrier pi_lock held, after native state matching. */
+bool io_vthread_defer_carrier_wake(struct task_struct *host)
+{
+	struct task_struct *task;
+	struct io_vthread *v;
+	bool deferred = false;
+
+	rcu_read_lock();
+	task = READ_ONCE(host->io_vthread_target);
+	v = task ? READ_ONCE(task->io_vthread) : NULL;
+	if (v) {
+		/* Includes carrier-directed signals/task_work, not only V-directed wakes. */
+		atomic_set(&v->wake_pending, 1);
+		/* Pair with the post-switch wake_pending exchange. */
+		smp_mb();
+		/* A running V must finish switching before its carrier is queued. */
+		if (smp_load_acquire(&task->on_cpu))
+			deferred = true;
+		else
+			atomic_xchg(&v->wake_pending, 0);
+	}
+	rcu_read_unlock();
+	return deferred;
+}
+
+void io_vthread_after_switch(struct task_struct *p)
+{
+	struct io_vthread *v;
+	struct task_struct *host;
+
+	if (!READ_ONCE(p->io_vthread))
+		return;
+	rcu_read_lock();
+	v = READ_ONCE(p->io_vthread);
+	/* Pair with wake_pending publication before the on_cpu recheck. */
+	smp_mb();
+	if (v && atomic_xchg(&v->wake_pending, 0)) {
+		host = READ_ONCE(v->carrier);
+		if (host && refcount_inc_not_zero(&host->usage)) {
+			wake_up_process(host);
+			put_task_struct(host);
+		}
+	}
+	rcu_read_unlock();
+}
+
+void io_vthread_worker_sleep(struct task_struct *t)
+{
+	struct io_vthread *v = t->io_vthread;
+
+	if (v && v->worker && !READ_ONCE(v->done) &&
+	    !READ_ONCE(v->rescue_next) &&
+	    !(READ_ONCE(v->rescue_released) &&
+	      !v->worker_only && !READ_ONCE(t->migration_disabled))) {
+		io_wq_worker_sleeping(READ_ONCE(v->carrier));
+	}
+}
+void io_vthread_worker_run(struct task_struct *t)
+{
+	struct io_vthread *v = t->io_vthread;
+
+	if (v && v->worker && READ_ONCE(v->carrier))
+		io_wq_worker_running(READ_ONCE(v->carrier));
+}
+
+void io_vthread_prepare_exit(void)
+{
+	if (!current->io_vthread_pool)
+		return;
+	if (current->io_uring)
+		io_uring_task_cancel();
+	else
+		io_vthread_pool_exit(current);
+}
+
+/* Drain before de_thread() or the core barrier waits for sibling tasks. */
+void io_vthread_prepare_exec(void)
+{
+	io_vthread_prepare_exit();
+}
+
+bool io_vthread_current_is_worker(void)
+{
+	struct io_vthread *v;
+	struct task_struct *host;
+
+	if (!in_task())
+		return false;
+	v = current->io_vthread;
+	if (!v || !v->worker)
+		return false;
+	host = READ_ONCE(v->carrier);
+	return host && (host->flags & PF_IO_WORKER) && host->worker_private;
+}
+
+/* Keep cancellation on the request's identity even during cross-pool rescue. */
+bool io_vthread_cancel_work(struct io_kiocb *req)
+{
+	struct io_vthread *v;
+	struct task_struct *task = NULL;
+	unsigned long flags;
+	bool notify = false;
+
+	rcu_read_lock();
+	v = READ_ONCE(req->io_vthread);
+	if (v && refcount_inc_not_zero(&v->task->usage)) {
+		task = v->task;
+		raw_spin_lock_irqsave(&task->pi_lock, flags);
+		/* Match the request incarnation while vset_req() excludes reuse. */
+		if (v->req == req && READ_ONCE(req->io_vthread) == v) {
+			set_tsk_thread_flag(task, TIF_NOTIFY_SIGNAL);
+			notify = true;
+		}
+		raw_spin_unlock_irqrestore(&task->pi_lock, flags);
+	}
+	rcu_read_unlock();
+	if (task) {
+		if (notify && !wake_up_state(task, TASK_INTERRUPTIBLE))
+			kick_process(task);
+		put_task_struct(task);
+	}
+	return task != NULL;
+}
+
+/* The native completion reference stays with the deferred reissue. */
+bool io_vthread_defer_reissue(struct io_kiocb *req)
+{
+	struct io_vthread *v;
+	struct task_struct *task = NULL;
+	unsigned long flags;
+	bool deferred = false;
+
+	rcu_read_lock();
+	v = READ_ONCE(req->io_vthread);
+	if (v && refcount_inc_not_zero(&v->task->usage)) {
+		task = v->task;
+		raw_spin_lock_irqsave(&task->pi_lock, flags);
+		if (v->req == req && READ_ONCE(req->io_vthread) == v) {
+			v->reissue_pending = true;
+			deferred = true;
+		}
+		raw_spin_unlock_irqrestore(&task->pi_lock, flags);
+	}
+	rcu_read_unlock();
+	if (task)
+		put_task_struct(task);
+	return deferred;
+}
+
+/* Serialize detachment with task_work arriving before the issue stack returns. */
+static bool vfinish_req(struct io_vthread *v, struct io_kiocb *req)
+{
+	unsigned long flags;
+	bool reissue;
+
+	raw_spin_lock_irqsave(&v->task->pi_lock, flags);
+	BUG_ON(v->req != req || READ_ONCE(req->io_vthread) != v);
+	WRITE_ONCE(req->io_vthread, NULL);
+	WRITE_ONCE(v->req, NULL);
+	reissue = v->reissue_pending;
+	v->reissue_pending = false;
+	raw_spin_unlock_irqrestore(&v->task->pi_lock, flags);
+	return reissue;
+}
+
+static void vreissue(struct io_kiocb *req)
+{
+	/* Re-enter native completion handling on the request's submitting task. */
+	req->io_task_work.func = io_req_task_complete;
+	io_req_task_work_add(req);
+}
+
+static void vset_req(struct io_vthread *v, struct io_kiocb *req)
+{
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&v->task->pi_lock, flags);
+	if (req)
+		clear_tsk_thread_flag(v->task, TIF_NOTIFY_SIGNAL);
+	WRITE_ONCE(v->req, req);
+	raw_spin_unlock_irqrestore(&v->task->pi_lock, flags);
+}
+
+static int vthread_main(void *arg)
+{
+	struct io_vthread *v = arg;
+	char comm[TASK_COMM_LEN] = "iou-vthread";
+
+	set_task_comm(current, comm);
+	for (;;) {
+		struct io_kiocb *req;
+		unsigned long flags;
+
+		if (READ_ONCE(v->stopping))
+			do_exit(0);
+
+		BUG_ON(!v->carrier || v->done);
+		if (!v->req) {
+			BUG_ON(v->worker || list_empty(&v->pending));
+			req = list_first_entry(&v->pending, struct io_kiocb,
+					       vthread_node);
+			list_del_init(&req->vthread_node);
+			io_req_set_refcount(req);
+			req_ref_get(req);
+			WRITE_ONCE(req->io_vthread, v);
+			/* This S-side request has not been published to io-wq. */
+			clear_tsk_thread_flag(current, TIF_NOTIFY_SIGNAL);
+			WRITE_ONCE(v->req, req);
+		}
+		req = v->req;
+		v->defer_cqe = false;
+		if (signal_pending(current)) {
+			struct ksignal ksig;
+
+			if (get_signal(&ksig)) {
+				io_req_task_queue_fail(req, -ECANCELED);
+				goto issue_done;
+			}
+		}
+		if (test_bit(IO_VTHREAD_FULL_WORK, &v->exec_flags))
+			io_wq_issue_work(req);
+		else
+			io_vthread_run_req(req);
+issue_done:
+		if (task_work_pending(current)) {
+			/*
+			 * Task work may sleep after the opcode has completed. Publish this
+			 * request before it can become the active continuation on a worker.
+			 */
+			if (v->defer_cqe) {
+				v->defer_cqe = false;
+				io_vthread_post_cqe(req);
+			}
+			task_work_run();
+		}
+		clear_tsk_thread_flag(current, TIF_NOTIFY_SIGNAL);
+		WARN_ON_ONCE(current->journal_info || current->plug);
+
+		if (!READ_ONCE(v->worker)) {
+			/*
+			 * Keep the execution pin until S drains this list. Releasing the last
+			 * reference here could sleep between requests without a resumable req.
+			 */
+			if (vfinish_req(v, req)) {
+				vreissue(req);
+				if (req_ref_put_and_test_atomic(req))
+					io_free_req(req);
+			} else if (v->defer_cqe)
+				list_add_tail(&req->vthread_node,
+					      &v->cq_completed);
+			else
+				list_add_tail(&req->vthread_node,
+					      &v->completed);
+			if (!list_empty(&v->pending))
+				continue;
+		} else {
+			/* S reclaims the remainder before it publishes this continuation. */
+			BUG_ON(!list_empty(&v->pending) ||
+			       !list_empty(&v->completed) ||
+			       !list_empty(&v->cq_completed) || v->defer_cqe);
+		}
+		v->worker_only = false;
+		WARN_ON_ONCE(!list_empty(&v->readers) || !list_empty(&v->write_reserves));
+		WRITE_ONCE(v->done, true);
+		/* Pair with the owner's task_call_func() freezer inspection. */
+		raw_spin_lock_irqsave(&v->pool->owner->pi_lock, flags);
+		WRITE_ONCE(v->freezer_idle, true);
+		raw_spin_unlock_irqrestore(&v->pool->owner->pi_lock, flags);
+		/* Creation retries and other publisher task_work must drain first. */
+		if (freezing(v->pool->owner))
+			freeze_task(v->pool->owner);
+		set_current_state(TASK_UNINTERRUPTIBLE | TASK_FREEZABLE);
+		schedule();
+	}
+}
+
+static struct io_vthread *vget(void)
+{
+	struct io_vthread_pool *p = current->io_vthread_pool;
+	struct io_vthread *v;
+
+	if (!p) {
+		p = kzalloc_obj(*p);
+		if (!p)
+			return NULL;
+		spin_lock_init(&p->lock);
+		INIT_LIST_HEAD(&p->all);
+		INIT_LIST_HEAD(&p->available);
+		p->owner = current;
+		smp_store_release(&current->io_vthread_pool, p);
+	}
+	spin_lock(&p->lock);
+	list_for_each_entry(v, &p->available, idle_node) {
+		if (!v->busy && v->task->mm == current->mm &&
+		    v->task->files == current->files &&
+		    v->task->fs == current->fs &&
+		    v->task->nsproxy == current->nsproxy) {
+			list_del_init(&v->idle_node);
+			v->busy = true;
+			spin_unlock(&p->lock);
+			return v;
+		}
+	}
+	if (p->nr >= READ_ONCE(pool_limit)) {
+		spin_unlock(&p->lock);
+		return NULL;
+	}
+	spin_unlock(&p->lock);
+	v = kzalloc_obj(*v);
+	if (!v)
+		return NULL;
+	INIT_LIST_HEAD(&v->idle_node);
+	INIT_LIST_HEAD(&v->pending);
+	INIT_LIST_HEAD(&v->completed);
+	INIT_LIST_HEAD(&v->cq_completed);
+	INIT_LIST_HEAD(&v->rescue_waiters);
+	INIT_LIST_HEAD(&v->rescue_watch);
+	INIT_LIST_HEAD(&v->readers);
+	INIT_LIST_HEAD(&v->write_reserves);
+	INIT_HLIST_NODE(&v->reader_wait_node);
+	v->pool = p;
+	v->busy = true;
+	v->done = true;
+	v->freezer_idle = true;
+	v->task = create_io_vthread(vthread_main, v, NUMA_NO_NODE);
+	if (IS_ERR(v->task)) {
+		kfree(v);
+		return NULL;
+	}
+	/* A fresh virtual thread has no task_work from its submitter. */
+	clear_tsk_thread_flag(v->task, TIF_NOTIFY_SIGNAL);
+	get_task_struct(v->task);
+	v->task->io_vthread = v;
+	io_vthread_control_park(v->task);
+	/* No wake_up_new_task: V never owns an independently runnable entity. */
+	spin_lock(&p->lock);
+	p->nr++;
+	list_add_tail_rcu(&v->node, &p->all);
+	spin_unlock(&p->lock);
+
+	return v;
+}
+
+static void vput(struct io_vthread *v)
+{
+	BUG_ON(v->carrier || READ_ONCE(v->task->on_cpu));
+	BUG_ON(v->reissue_pending || !list_empty(&v->readers) ||
+	       !list_empty(&v->write_reserves));
+	BUG_ON(READ_ONCE(v->exec_flags) || v->rescue_next || v->rescue_parent ||
+	       v->rescue_lock || v->rescue_released || v->rescue_watched);
+	BUG_ON(!list_empty(&v->pending) || !list_empty(&v->completed) ||
+	       !list_empty(&v->cq_completed));
+	vset_req(v, NULL);
+	spin_lock(&v->pool->lock);
+	BUG_ON(!list_empty(&v->idle_node));
+	v->busy = false;
+	list_add(&v->idle_node, &v->pool->available);
+	spin_unlock(&v->pool->lock);
+}
+
+static bool vbind(struct io_vthread *v, bool worker)
+{
+	struct task_struct *host = current;
+
+	BUG_ON(host->io_vthread_target || host->io_vthread || v->carrier);
+	BUG_ON(READ_ONCE(v->task->on_cpu));
+	for (;;) {
+		struct ksignal ksig;
+		DEFINE_WAIT(wait);
+
+		/* The carrier acknowledges its own stop before re-entering V. */
+		if (worker && (host->flags & PF_IO_WORKER) &&
+		    signal_pending(host) && !fatal_signal_pending(host))
+			get_signal(&ksig);
+		prepare_to_wait(&control_wait, &wait, TASK_INTERRUPTIBLE);
+		if (io_vthread_control_resume(v->task)) {
+			finish_wait(&control_wait, &wait);
+			break;
+		}
+		if (!worker || (v->rescue_parent && fatal_signal_pending(host))) {
+			finish_wait(&control_wait, &wait);
+			return false;
+		}
+		schedule_timeout(HZ / 10);
+		finish_wait(&control_wait, &wait);
+	}
+	/*
+	 * Once published, a normal scheduler entry can select V for this
+	 * carrier. Reach the explicit switch before allowing preemption.
+	 */
+	lockdep_assert_irqs_enabled();
+	preempt_disable();
+	raw_spin_lock_irq(&v->task->pi_lock);
+	v->worker = worker;
+	if (!worker)
+		io_vthread_init_user_access(v->task);
+#ifdef CONFIG_PSI
+	v->carrier_memstall = host->in_memstall;
+#endif
+	v->carrier_iowait = host->in_iowait;
+	WRITE_ONCE(v->account_task, host);
+	WRITE_ONCE(v->carrier, host);
+	WRITE_ONCE(host->io_vthread_target, v->task);
+	/* A worker binding an event-blocked V sleeps without running its stack. */
+	if (worker && (v->worker_only || smp_load_acquire(&v->waiting_lock)) &&
+	    READ_ONCE(v->task->__state) != TASK_RUNNING) {
+		/*
+		 * Lock wait loops tolerate a spurious wake; their next check can now
+		 * run the existing bounded rescue protocol with worker == true.
+		 */
+		WRITE_ONCE(v->task->__state, TASK_RUNNING);
+	}
+	if (READ_ONCE(v->task->__state) != TASK_RUNNING) {
+		unsigned int state = READ_ONCE(v->task->__state);
+
+		WRITE_ONCE(host->__state, state);
+		/* Pair with io_vthread_wake before committing the carrier sleep. */
+		smp_mb();
+		if (READ_ONCE(v->task->__state) == TASK_RUNNING ||
+		    (worker && !v->rescue_parent &&
+		     signal_pending_state(state, host))) {
+			if (worker && !v->rescue_parent &&
+			    test_tsk_thread_flag(host, TIF_NOTIFY_SIGNAL))
+				set_tsk_thread_flag(v->task, TIF_NOTIFY_SIGNAL);
+			WRITE_ONCE(v->task->__state, TASK_RUNNING);
+			WRITE_ONCE(host->__state, TASK_RUNNING);
+		}
+	}
+	/*
+	 * The immediate scheduler entry disables IRQs again. Keep them off
+	 * across this boundary; finish_task_switch restores them on the
+	 * selected stack. Worker accounting here is non-sleeping, as in the
+	 * scheduler's ordinary worker-sleep hook.
+	 */
+	raw_spin_unlock(&v->task->pi_lock);
+	if (worker && READ_ONCE(host->__state) != TASK_RUNNING)
+		io_wq_worker_sleeping(host);
+
+	sched_io_vthread_enter();
+	lockdep_assert_irqs_enabled();
+	BUG_ON(current != host || host->io_vthread_target || v->carrier);
+	WRITE_ONCE(v->account_task, NULL);
+	preempt_enable();
+	if (!(READ_ONCE(v->task->flags) & PF_EXITING))
+		io_vthread_control_park(v->task);
+	return true;
+}
+
+/*
+ * W keeps its one native work item. A temporarily borrowed V stays on
+ * that V's native queue (or is reserved by its normal dequeuer).
+ */
+static void run_worker_stack(struct io_vthread *v)
+{
+	WRITE_ONCE(current->io_vthread_drain, v);
+	while (!READ_ONCE(v->done)) {
+		vbind(v, true);
+		WRITE_ONCE(v->control_yield, false);
+	}
+	WRITE_ONCE(current->io_vthread_drain, NULL);
+}
+
+static bool __io_vthread_stage(struct io_kiocb *req, unsigned int flags,
+			       bool retry)
+{
+	struct io_ring_ctx *ctx = req->ctx;
+	const struct io_issue_def *def = &io_issue_defs[req->opcode];
+
+	if (!current->io_vthread_batch || !(flags & IO_URING_F_INLINE) ||
+	    !def->blockable || current->io_vthread)
+		return false;
+	if (ctx->flags & (IORING_SETUP_SQPOLL | IORING_SETUP_IOPOLL |
+			  IORING_SETUP_SQ_REWIND | IORING_SETUP_DEFER_TASKRUN))
+		return false;
+	if (req->flags &
+	    (REQ_F_NOWAIT | REQ_F_FAIL | REQ_F_LINK | REQ_F_HARDLINK |
+	     REQ_F_LINK_TIMEOUT | REQ_F_ARM_LTIMEOUT | REQ_F_IO_DRAIN))
+		return false;
+	if (ctx->int_flags & IO_RING_F_DRAIN_ACTIVE)
+		return false;
+	if (req->opcode != IORING_OP_SPLICE && io_file_can_poll(req))
+		return false;
+	/* Before a forced-async issue, REQ_F_NOWAIT may not be initialized. */
+	if ((def->pollin || def->pollout) && io_rw_is_nowait(req))
+		return false;
+	if ((def->pollin || def->pollout) && req->file &&
+	    req->file->f_mode & FMODE_NOWAIT) {
+		/*
+		 * Preserve the native NOWAIT fast path. Only an existing io-wq
+		 * fallback or a forced-async regular-file request may enter V.
+		 */
+		if (!def->pollout || (req->file->f_flags & O_DIRECT) ||
+		    !S_ISREG(file_inode(req->file)->i_mode) ||
+		    (!retry && !(req->flags & REQ_F_FORCE_ASYNC)))
+			return false;
+	}
+	if (!current->mm || current->journal_info || current->reclaim_state ||
+	    current->bio_list || current->nameidata ||
+	    (current->flags &
+	     (PF_MEMALLOC | PF_MEMALLOC_NOFS | PF_MEMALLOC_NOIO)))
+		return false;
+	if (io_req_sqe_copy(req, IO_URING_F_INLINE))
+		return false;
+	if (!(req->flags & REQ_F_CREDS)) {
+		req->creds = get_current_cred();
+		req->flags |= REQ_F_CREDS;
+	}
+	list_add_tail(&req->vthread_node, current->io_vthread_batch);
+	return true;
+}
+
+bool io_vthread_stage(struct io_kiocb *req, unsigned int flags)
+{
+	return __io_vthread_stage(req, flags, false);
+}
+
+bool io_vthread_stage_retry(struct io_kiocb *req, unsigned int flags)
+{
+	const struct io_issue_def *def = &io_issue_defs[req->opcode];
+
+	if (!req->file || !S_ISREG(file_inode(req->file)->i_mode) ||
+	    !def->pollout || (req->file->f_flags & O_DIRECT))
+		return false;
+	return __io_vthread_stage(req, flags, true);
+}
+
+/* Called only after V has physically returned to S. */
+static void vdrain_completed(struct list_head *completed)
+{
+	while (!list_empty(completed)) {
+		struct io_kiocb *req = list_first_entry(
+			completed, struct io_kiocb, vthread_node);
+		list_del_init(&req->vthread_node);
+
+		if (req_ref_put_and_test_atomic(req))
+			io_free_req(req);
+	}
+}
+
+void io_vthread_batch(struct list_head *batch, struct list_head *cq_completed,
+		      bool batch_cqe)
+{
+	while (!list_empty(batch)) {
+		LIST_HEAD(completed);
+		struct io_vthread *v = vget();
+
+		if (!v) {
+			struct io_kiocb *req = list_first_entry(
+				batch, struct io_kiocb, vthread_node);
+			list_del_init(&req->vthread_node);
+
+			io_queue_iowq(req);
+			continue;
+		}
+		BUG_ON(v->req || !list_empty(&v->pending) ||
+		       !list_empty(&v->completed) ||
+		       !list_empty(&v->cq_completed));
+		/* No pointer to S's stack/list head may survive into a worker. */
+		list_splice_init(batch, &v->pending);
+		WRITE_ONCE(v->waiting_lock, NULL);
+		v->done = false;
+		v->sleeping = false;
+		atomic_set(&v->wake_pending, 0);
+
+		v->batch_cqe = batch_cqe;
+		if (!vbind(v, false)) {
+			struct io_kiocb *req, *next;
+
+			list_splice_init(&v->pending, batch);
+			v->done = true;
+			vput(v);
+			list_for_each_entry_safe(req, next, batch, vthread_node) {
+				list_del_init(&req->vthread_node);
+				io_queue_iowq(req);
+			}
+			break;
+		}
+
+		/*
+		 * Only the active request goes to io-wq. S keeps all unstarted work.
+		 * This must precede enqueue: a W may bind immediately after enqueue.
+		 */
+		list_splice_init(&v->pending, batch);
+		list_splice_init(&v->completed, &completed);
+		list_splice_tail_init(&v->cq_completed, cq_completed);
+		if (READ_ONCE(v->done)) {
+			BUG_ON(v->req);
+			vput(v);
+		} else {
+			struct io_kiocb *req = v->req;
+
+			BUG_ON(!req || req->io_vthread != v);
+
+			io_queue_iowq(req);
+		}
+		/*
+		 * Last-reference cleanup may sleep. Publish the active continuation
+		 * first, and never access V after enqueue: W may already have freed it.
+		 */
+		vdrain_completed(&completed);
+	}
+}
+
+bool io_vthread_worker(struct io_kiocb *req)
+{
+	struct io_vthread *v = req->io_vthread;
+	bool full = false, reissue;
+
+	if (!v) {
+		/*
+		 * Each ordinary W has its own one-at-a-time V reserve, separate from
+		 * S's bounded pool. Use precisely the native issue body, including poll and cancellation.
+		 */
+		if (current->io_vthread || !(current->flags & PF_IO_WORKER) ||
+		    !current->worker_private ||
+		    !io_issue_defs[req->opcode].blockable ||
+		    req->ctx->flags &
+			    (IORING_SETUP_SQPOLL | IORING_SETUP_IOPOLL |
+			     IORING_SETUP_DEFER_TASKRUN))
+			return false;
+		v = vget();
+		if (!v) {
+			io_req_task_queue_fail(req, -ENOMEM);
+			return true;
+		}
+		BUG_ON(v->req || v->exec_flags);
+		req_ref_get(
+			req); /* execution pin, in addition to native work/CQE refs */
+		WRITE_ONCE(req->io_vthread, v);
+		vset_req(v, req);
+		io_vthread_init_user_access(v->task);
+		v->done = false;
+		v->sleeping = false;
+		v->batch_cqe = false;
+		WRITE_ONCE(v->waiting_lock, NULL);
+		atomic_set(&v->wake_pending, 0);
+		set_bit(IO_VTHREAD_FULL_WORK, &v->exec_flags);
+
+		full = true;
+	}
+	BUG_ON(v->req != req);
+	if (test_bit_acquire(IO_VTHREAD_RESCUING, &v->exec_flags)) {
+		wait_on_bit(&v->exec_flags, IO_VTHREAD_RESCUING,
+			    TASK_UNINTERRUPTIBLE);
+	}
+	BUG_ON(test_bit(IO_VTHREAD_QUEUED, &v->exec_flags));
+	/*
+	 * Fatal worker-allocation failure: finish on the cancellation caller's
+	 * share. Correctness takes priority over an early S return in this case.
+	 */
+	run_worker_stack(v);
+	BUG_ON(!READ_ONCE(v->done));
+	if (full)
+		clear_bit(IO_VTHREAD_FULL_WORK, &v->exec_flags);
+	reissue = vfinish_req(v, req);
+	vput(v);
+	if (reissue)
+		vreissue(req);
+	/* Drop the execution pin; native free_work drops its own work reference. */
+	if (req_ref_put_and_test_atomic(req))
+		io_free_req(req);
+	return true;
+}
+
+static void vfree_rcu(struct rcu_head *rcu)
+{
+	struct io_vthread *v = container_of(rcu, struct io_vthread, rcu);
+
+	put_task_struct(v->task);
+	kfree(v);
+}
+
+void io_vthread_pool_exit(struct task_struct *owner)
+{
+	struct io_vthread_pool *p = owner->io_vthread_pool;
+	struct io_vthread *v, *tmp;
+
+	if (!p)
+		return;
+	BUG_ON(owner != current);
+	list_for_each_entry_safe(v, tmp, &p->all, node) {
+		/* io_uring's cancellation/drain must have completed active requests. */
+		while (READ_ONCE(v->busy)) {
+			if (task_work_pending(current))
+				task_work_run();
+			schedule_timeout_uninterruptible(1);
+		}
+		v->stopping = true;
+		v->done = true;
+
+		vbind(v, false);
+
+		BUG_ON(READ_ONCE(v->task->__state) != TASK_DEAD);
+		spin_lock(&p->lock);
+		list_del_rcu(&v->node);
+		if (!list_empty(&v->idle_node))
+			list_del_init(&v->idle_node);
+		spin_unlock(&p->lock);
+		retire_rescue_watchers(v);
+		call_rcu(&v->rcu, vfree_rcu);
+	}
+	WRITE_ONCE(owner->io_vthread_pool, NULL);
+	kfree_rcu(p, rcu);
+}
+
+static const struct ctl_table vthread_sysctls[] = {
+	{
+		.procname = "io_uring_vthread_pool_limit",
+		.data = &pool_limit,
+		.maxlen = sizeof(int),
+		.mode = 0644,
+		.proc_handler = proc_dointvec_minmax,
+		.extra1 = SYSCTL_ONE,
+		.extra2 = &max_limit,
+	},
+};
+
+static int __init io_vthread_init(void)
+{
+	register_sysctl("kernel", vthread_sysctls);
+	return 0;
+}
+subsys_initcall(io_vthread_init);
diff --git a/kernel/exit.c b/kernel/exit.c
index 97686af89..6848ddee1 100644
--- a/kernel/exit.c
+++ b/kernel/exit.c
@@ -63,6 +63,7 @@
 #include <linux/rcuwait.h>
 #include <linux/compat.h>
 #include <linux/io_uring.h>
+#include <linux/io_vthread.h>
 #include <linux/kprobes.h>
 #include <linux/rethook.h>
 #include <linux/sysfs.h>
@@ -921,6 +922,11 @@ static void synchronize_group_exit(struct task_struct *tsk, long code)
 	core_state = signal->core_state;
 	spin_unlock_irq(&sighand->siglock);
 
+#ifdef CONFIG_IO_URING_VTHREAD
+	/* Virtual threads are drained by their pool owner and are not core waiters. */
+	if (READ_ONCE(tsk->io_vthread))
+		core_state = NULL;
+#endif
 	if (unlikely(core_state))
 		coredump_task_exit(tsk, core_state);
 }
@@ -941,6 +947,7 @@ void __noreturn do_exit(long code)
 	kcov_task_exit(tsk);
 	kmsan_task_exit(tsk);
 
+	io_vthread_prepare_exit();
 	synchronize_group_exit(tsk, code);
 	ptrace_event(PTRACE_EVENT_EXIT, code);
 	user_events_exit(tsk);
-- 
2.43.0


