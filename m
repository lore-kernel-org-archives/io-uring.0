Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048142;
	b=wSNlZpwODAufWT0FmzZYYn33e7yhHVOC+jKiOjYC/gxK2ZENkOf4Mrb3GNxCqS9NQJl7
	 W1UjzUTQaxKNcw1YEf1gArnFvv1dAexuSjG3DSbrhlDHlffgmzBzSdnMLjspcKfPc4PH4
	 Z4uHyQ/s3j3Z0SjJkhEyu/pJQD8vPWuP0SeDXHBoyaDYCrLA+9qArxyWUmSSU0RO3kHPa
	 9e8Zr2gz/hqiuTQWKan0Nb3RBgL0AnqTZk21iEgixtreBJabNQSu5o4Wco86pg7hnaYL1
	 RBIDAf8VdKiXY4xmNH9pPqQLDnJdOMfIvnP61lgvvUwI3kaQUD2fbWRyTFjAdKTgZ7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048142;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=s6TdtxN4aFM9whTYMeXKLJnBEMShxjWgqqDS5Fs+5hI=;
	b=L4ZvIyxMymhpr8dV1MzrQrYN9MA89mnxksYh4FZjYG6pGqaxN/N0iswKIxk0XawI8L8o
	 vXqLAE++hlE8sDiINp3zKjzbohWYzAcWK1Nu8kkkMz2ETSvIIutSyFwRxyNWRg2s/z4QQ
	 hsYCzSLuKOoS+mWXWYvAMFH18BVm25y28TWWSaQ5KEjNcGV7fyBepMMs7r2uQG+fW9Yq5
	 OM/cxsZCZCj4yT28E1eMTvVfmUielQXHtN3QoZfh5HDlw4QIgbBFYuFgRJms1Eh4j4PHp
	 gxXtByntpK0tqgf29fW0SKEUgICvvfrOiw6QlK2foI1ki97MnM5eunxVdL3TCQtByYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iscas.ac.cn;
	spf=pass smtp.mailfrom=iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.21
Received: from cstnet.cn (smtp21.cstnet.cn [159.226.251.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C52606A329
	for <io-uring@vger.kernel.org>; Sat, 12 Dec 2026 04:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C52606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iscas.ac.cn
Received: from summer05 (unknown [111.199.69.137])
	by APP-01 (Coremail) with SMTP id qwCowACHrvg5xxxrIBvEAg--.2683S4;
	Sat, 12 Dec 2026 12:02:12 +0800 (CST)
From: Weichen Zhang <zhangweichen2026@iscas.ac.cn>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org
Subject: [RFC PATCH 2/3] sched: run io_uring virtual threads on carrier scheduling entities
Date: Sat, 12 Dec 2026 12:01:59 +0800
Message-ID: <aba0a9e4e125f0d8f365aee401c365bb67cc6592.1797005462.git.zhangweichen2026@iscas.ac.cn>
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
X-CM-TRANSID:qwCowACHrvg5xxxrIBvEAg--.2683S4
X-Coremail-Antispam: 1UD129KBjvAXoWDZrW5Wr47GF18Xw18Aw45Awb_yoW7urWkKo
	WSgFsxtF1kJF1DJ393Jrn7tF1jvw4qkr9xAr4Ygrsxu3Wxuwn5Ww1jka13ZF10q3Wa9ay7
	uFyxKa1kAa18trn7n29KB7ZKAUJUUUU8529EdanIXcx71UUUUU7v73VFW2AGmfu7bjvjm3
	AaLaJ3UjIYCTnIWjp_UUUYu7k0a2IF6w4kM7kC6x804xWl14x267AKxVW8JVW5JwAFc2x0
	x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGwA2048vs2IY020E87
	I2jVAFwI0_Jryl82xGYIkIc2x26xkF7I0E14v26r1Y6r1xM28lY4IEw2IIxxk0rwA2F7IY
	1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20x
	vEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF1lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04
	k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18
	MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jrv_JF1lIxkGc2Ij64vIr4
	1lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1l
	IxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4
	A2jsIEc7CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU5DwIPUUUUU==
X-CM-SenderInfo: x2kd0wpzhluxdhqsij2w6l2u1dvotugofq/

Keep the submitter or worker as the runnable scheduling entity while
current and the kernel stack identify its bound virtual thread. Retain an
early wake while the virtual thread is between carriers. A worker stays
bound when its virtual thread sleeps and wakes when the wait completes.

Account CPU time, CPU timers and PSI to the carrier. Retain its fair entity
and open runtime interval across direct switches. Ticks and ordinary
scheduling account for the borrowed time and enforce rescheduling.

The x86-64 switch path retains the carrier's user FPU and TLS state and
saves it when ordinary scheduling changes the owner. Coordinate detached
virtual threads with process exit, group stop and freezing.

Signed-off-by: Weichen Zhang <zhangweichen2026@iscas.ac.cn>
---
 arch/x86/include/asm/io_vthread.h |  32 +++
 arch/x86/kernel/fpu/core.c        |  15 +-
 arch/x86/kernel/process_64.c      |  64 ++++-
 include/linux/cgroup.h            |  11 +
 include/linux/freezer.h           |   4 +-
 include/linux/posix-timers.h      |   2 +-
 include/linux/sched.h             |  19 ++
 include/linux/sched/task.h        |   5 +-
 kernel/cgroup/freezer.c           |  52 ++++-
 kernel/cgroup/legacy_freezer.c    |   7 +
 kernel/fork.c                     |  23 +-
 kernel/freezer.c                  |  27 ++-
 kernel/sched/core.c               | 373 ++++++++++++++++++++++++++++--
 kernel/sched/cputime.c            |  26 ++-
 kernel/sched/fair.c               |  66 +++++-
 kernel/sched/psi.c                |  52 ++++-
 kernel/sched/sched.h              |  10 +
 kernel/sched/stats.h              |   7 +
 kernel/signal.c                   | 130 ++++++++++-
 kernel/time/posix-cpu-timers.c    |   4 +-
 kernel/time/timer.c               |   7 +-
 21 files changed, 873 insertions(+), 63 deletions(-)
 create mode 100644 arch/x86/include/asm/io_vthread.h

diff --git a/arch/x86/include/asm/io_vthread.h b/arch/x86/include/asm/io_vthread.h
new file mode 100644
index 000000000..b661ebdb9
--- /dev/null
+++ b/arch/x86/include/asm/io_vthread.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _ASM_X86_IO_VTHREAD_H
+#define _ASM_X86_IO_VTHREAD_H
+#include <linux/percpu.h>
+#include <asm/current.h>
+#include <asm/pkru.h>
+struct task_struct;
+#ifdef CONFIG_IO_URING_VTHREAD
+/*
+ * Non-NULL only while this CPU executes a virtual kernel-only task.
+ * Its carrier cannot return/exit until the binding ends. The CPU borrow
+ * ends before another task is installed, including ordinary preemption.
+ */
+DECLARE_PER_CPU(struct task_struct *, io_vthread_user_task);
+static inline void io_vthread_init_user_access(struct task_struct *task)
+{
+	task->thread.pkru = read_pkru();
+}
+
+static __always_inline struct task_struct *io_vthread_user_owner(void)
+{
+	struct task_struct *owner = this_cpu_read(io_vthread_user_task);
+
+	return owner ?: current;
+}
+#else
+static __always_inline struct task_struct *io_vthread_user_owner(void)
+{
+	return current;
+}
+#endif
+#endif
diff --git a/arch/x86/kernel/fpu/core.c b/arch/x86/kernel/fpu/core.c
index d1aeecd57..68b20aaab 100644
--- a/arch/x86/kernel/fpu/core.c
+++ b/arch/x86/kernel/fpu/core.c
@@ -7,6 +7,7 @@
  *	Gareth Hughes <gareth@valinux.com>, May 2000
  */
 #include <asm/fpu/api.h>
+#include <asm/io_vthread.h>
 #include <asm/fpu/regset.h>
 #include <asm/fpu/sched.h>
 #include <asm/fpu/signal.h>
@@ -471,6 +472,7 @@ EXPORT_SYMBOL_FOR_KVM(fpu_copy_uabi_to_guest_fpstate);
 
 void kernel_fpu_begin_mask(unsigned int kfpu_mask)
 {
+	struct task_struct *owner;
 	if (!irqs_disabled())
 		fpregs_lock();
 
@@ -480,10 +482,15 @@ void kernel_fpu_begin_mask(unsigned int kfpu_mask)
 	WARN_ON_FPU(!this_cpu_read(kernel_fpu_allowed));
 	this_cpu_write(kernel_fpu_allowed, false);
 
-	if (!(current->flags & (PF_KTHREAD | PF_USER_WORKER)) &&
-	    !test_thread_flag(TIF_NEED_FPU_LOAD)) {
-		set_thread_flag(TIF_NEED_FPU_LOAD);
-		save_fpregs_to_fpstate(x86_task_fpu(current));
+	/*
+	 * A virtual thread has no user FPU image. Preserve the carrier's
+	 * unsaved live state before kernel SIMD clobbers it.
+	 */
+	owner = io_vthread_user_owner();
+	if (!(owner->flags & (PF_KTHREAD | PF_USER_WORKER)) &&
+	    !test_tsk_thread_flag(owner, TIF_NEED_FPU_LOAD)) {
+		set_tsk_thread_flag(owner, TIF_NEED_FPU_LOAD);
+		save_fpregs_to_fpstate(x86_task_fpu(owner));
 	}
 	__cpu_invalidate_fpregs_state();
 
diff --git a/arch/x86/kernel/process_64.c b/arch/x86/kernel/process_64.c
index 2bce7b3f9..dbb2cde41 100644
--- a/arch/x86/kernel/process_64.c
+++ b/arch/x86/kernel/process_64.c
@@ -18,6 +18,12 @@
 #include <linux/cpu.h>
 #include <linux/errno.h>
 #include <linux/sched.h>
+#include <linux/io_vthread.h>
+#include <asm/io_vthread.h>
+
+#ifdef CONFIG_IO_URING_VTHREAD
+DEFINE_PER_CPU(struct task_struct *, io_vthread_user_task);
+#endif
 #include <linux/sched/task.h>
 #include <linux/sched/task_stack.h>
 #include <linux/fs.h>
@@ -301,7 +307,7 @@ void current_save_fsgs(void)
 
 	/* Interrupts need to be off for FSGSBASE */
 	local_irq_save(flags);
-	save_fsgs(current);
+	save_fsgs(io_vthread_user_owner());
 	local_irq_restore(flags);
 }
 EXPORT_SYMBOL_FOR_KVM(current_save_fsgs);
@@ -612,24 +618,46 @@ __switch_to(struct task_struct *prev_p, struct task_struct *next_p)
 	struct thread_struct *prev = &prev_p->thread;
 	struct thread_struct *next = &next_p->thread;
 	int cpu = smp_processor_id();
+	struct task_struct *prev_user = prev_p, *next_user = next_p;
+	struct thread_struct *prev_tls, *next_tls;
+	bool keep_fp = false, keep_tls = false;
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (unlikely(prev_p->io_vthread)) {
+		prev_user = this_cpu_read(io_vthread_user_task);
+		BUG_ON(!prev_user);
+	}
+	if (unlikely(next_p->io_vthread)) {
+		next_user = READ_ONCE(next_p->io_vthread->carrier);
+		BUG_ON(!next_user);
+	}
+	if (unlikely(prev_user != prev_p || next_user != next_p)) {
+		keep_fp = prev_user == next_user;
+		keep_tls = keep_fp;
+	}
+#endif
+	prev_tls = &prev_user->thread;
+	next_tls = &next_user->thread;
 
 	WARN_ON_ONCE(IS_ENABLED(CONFIG_DEBUG_ENTRY) &&
 		     this_cpu_read(hardirq_stack_inuse));
 
-	switch_fpu(prev_p, cpu);
+	if (!keep_fp)
+		switch_fpu(prev_user, cpu);
 
 	/* We must save %fs and %gs before load_TLS() because
 	 * %fs and %gs may be cleared by load_TLS().
 	 *
 	 * (e.g. xen_load_tls())
 	 */
-	save_fsgs(prev_p);
+	if (!keep_tls)
+		save_fsgs(prev_user);
 
 	/*
 	 * Load TLS before restoring any segments so that segment loads
 	 * reference the correct GDT entries.
 	 */
-	load_TLS(next, cpu);
+	if (!keep_tls)
+		load_TLS(next_tls, cpu);
 
 	/*
 	 * Leave lazy mode, flushing any hypercalls made here.  This
@@ -652,21 +680,35 @@ __switch_to(struct task_struct *prev_p, struct task_struct *next_p)
 	 * Note that we don't need to do anything for CS and SS, as
 	 * those are saved and restored as part of pt_regs.
 	 */
-	savesegment(es, prev->es);
-	if (unlikely(next->es | prev->es))
-		loadsegment(es, next->es);
+	if (!keep_tls) {
+		savesegment(es, prev_tls->es);
+		if (unlikely(next_tls->es | prev_tls->es))
+			loadsegment(es, next_tls->es);
 
-	savesegment(ds, prev->ds);
-	if (unlikely(next->ds | prev->ds))
-		loadsegment(ds, next->ds);
+		savesegment(ds, prev_tls->ds);
+		if (unlikely(next_tls->ds | prev_tls->ds))
+			loadsegment(ds, next_tls->ds);
 
-	x86_fsgsbase_load(prev, next);
+		x86_fsgsbase_load(prev_tls, next_tls);
+	}
 
+	/*
+	 * PKRU controls kernel uaccess too. Keep the virtual thread's request snapshot
+	 * across worker binding and rescue, independently of lazy user FPU/TLS.
+	 */
 	x86_pkru_load(prev, next);
 
 	/*
 	 * Switch the PDA and FPU contexts.
 	 */
+#ifdef CONFIG_IO_URING_VTHREAD
+	/*
+	 * Current changes below, atomically with the CPU-local borrow record
+	 * with respect to maskable interrupts and ordinary scheduling.
+	 */
+	this_cpu_write(io_vthread_user_task,
+		       next_user != next_p ? next_user : NULL);
+#endif
 	raw_cpu_write(current_task, next_p);
 	raw_cpu_write(cpu_current_top_of_stack, task_top_of_stack(next_p));
 
diff --git a/include/linux/cgroup.h b/include/linux/cgroup.h
index 5dfa915a6..d7df0eed7 100644
--- a/include/linux/cgroup.h
+++ b/include/linux/cgroup.h
@@ -925,6 +925,10 @@ static inline void cgroup_sk_free(struct sock_cgroup_data *skcd) {}
 
 #ifdef CONFIG_CGROUPS
 
+#ifdef CONFIG_IO_URING_VTHREAD
+bool io_vthread_cgroup_freezing(struct task_struct *task);
+void io_vthread_cgroup_set_frozen(struct task_struct *task, bool frozen);
+#endif
 void cgroup_enter_frozen(void);
 void cgroup_leave_frozen(bool always_leave);
 void cgroup_update_frozen(struct cgroup *cgrp);
@@ -939,6 +943,13 @@ static inline bool cgroup_task_frozen(struct task_struct *task)
 
 #else /* !CONFIG_CGROUPS */
 
+#ifdef CONFIG_IO_URING_VTHREAD
+static inline bool io_vthread_cgroup_freezing(struct task_struct *task)
+{
+	return false;
+}
+static inline void io_vthread_cgroup_set_frozen(struct task_struct *task, bool f) { }
+#endif
 static inline void cgroup_enter_frozen(void) { }
 static inline void cgroup_leave_frozen(bool always_leave) { }
 static inline bool cgroup_task_frozen(struct task_struct *task)
diff --git a/include/linux/freezer.h b/include/linux/freezer.h
index 0a8c6c4d1..c8d340a55 100644
--- a/include/linux/freezer.h
+++ b/include/linux/freezer.h
@@ -9,6 +9,7 @@
 #include <linux/wait.h>
 #include <linux/atomic.h>
 #include <linux/jump_label.h>
+#include <linux/io_vthread.h>
 
 #ifdef CONFIG_FREEZER
 DECLARE_STATIC_KEY_FALSE(freezer_active);
@@ -56,7 +57,7 @@ extern void thaw_process(struct task_struct *p);
 static inline bool try_to_freeze(void)
 {
 	might_sleep();
-	if (likely(!freezing(current)))
+	if (likely(!freezing(current)) || io_vthread_freezer_defer(current))
 		return false;
 	if (!(current->flags & PF_NOFREEZE))
 		debug_check_no_locks_held();
@@ -88,6 +89,7 @@ static inline void thaw_kernel_threads(void) {}
 static inline void thaw_process(struct task_struct *p) {}
 
 static inline bool try_to_freeze(void) { return false; }
+static inline bool freeze_task(struct task_struct *p) { return false; }
 
 static inline void set_freezable(void) {}
 
diff --git a/include/linux/posix-timers.h b/include/linux/posix-timers.h
index 9a1a0c613..ed043ac01 100644
--- a/include/linux/posix-timers.h
+++ b/include/linux/posix-timers.h
@@ -223,7 +223,7 @@ struct k_itimer {
 	struct rcu_head		rcu;
 } ____cacheline_aligned_in_smp;
 
-void run_posix_cpu_timers(void);
+void run_posix_cpu_timers(struct task_struct *tsk);
 void posix_cpu_timers_exit(struct task_struct *task);
 void posix_cpu_timers_exit_group(struct task_struct *task);
 void set_process_cpu_timer(struct task_struct *task, unsigned int clock_idx,
diff --git a/include/linux/sched.h b/include/linux/sched.h
index 8b3d47a32..b82e29357 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -852,6 +852,13 @@ struct task_struct {
 	randomized_struct_fields_start
 
 	void				*stack;
+#ifdef CONFIG_IO_URING_VTHREAD
+	struct io_vthread *io_vthread;
+	struct task_struct *io_vthread_target;
+	struct io_vthread_pool *io_vthread_pool;
+	struct io_vthread *io_vthread_drain;
+	struct list_head *io_vthread_batch;
+#endif
 	refcount_t			usage;
 	/* Per task flags (PF_*), defined further below: */
 	unsigned int			flags;
@@ -2425,6 +2432,10 @@ struct sched_cache_stat { };
 #ifndef COMPILE_OFFSETS
 
 extern void ___migrate_enable(void);
+#ifdef CONFIG_IO_URING_VTHREAD
+void sched_io_vthread_migrate_disable(struct task_struct *f);
+void sched_io_vthread_migrate_enable(struct task_struct *f);
+#endif
 
 struct rq;
 DECLARE_PER_CPU_SHARED_ALIGNED(struct rq, runqueues);
@@ -2477,6 +2488,10 @@ static inline void __migrate_enable(void)
 	barrier();
 	p->migration_disabled = 0;
 	this_rq_pinned()--;
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (unlikely(p->io_vthread))
+		sched_io_vthread_migrate_enable(p);
+#endif
 }
 
 static inline void __migrate_disable(void)
@@ -2497,6 +2512,10 @@ static inline void __migrate_disable(void)
 	guard(preempt)();
 	this_rq_pinned()++;
 	p->migration_disabled = 1;
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (unlikely(p->io_vthread))
+		sched_io_vthread_migrate_disable(p);
+#endif
 }
 #else /* !COMPILE_OFFSETS */
 static inline void __migrate_disable(void) { }
diff --git a/include/linux/sched/task.h b/include/linux/sched/task.h
index e0c1ca8c6..ecef1e18c 100644
--- a/include/linux/sched/task.h
+++ b/include/linux/sched/task.h
@@ -29,6 +29,7 @@ struct kernel_clone_args {
 	int exit_signal;
 	u32 kthread:1;
 	u32 io_thread:1;
+	u32 no_mm_cid : 1; /* internal, kernel-only execution; never return to user */
 	u32 user_worker:1;
 	u32 no_files:1;
 	u32 umh:1;
@@ -67,7 +68,7 @@ extern void init_idle(struct task_struct *idle, int cpu);
 extern int sched_fork(u64 clone_flags, struct task_struct *p);
 extern int sched_cgroup_fork(struct task_struct *p, struct kernel_clone_args *kargs);
 extern void sched_cancel_fork(struct task_struct *p);
-extern void sched_post_fork(struct task_struct *p);
+extern void sched_post_fork(struct task_struct *p, bool no_mm_cid);
 extern void sched_dead(struct task_struct *p);
 
 void __noreturn do_task_dead(void);
@@ -100,6 +101,8 @@ extern pid_t kernel_clone(struct kernel_clone_args *kargs);
 struct task_struct *copy_process(struct pid *pid, int trace, int node,
 				 struct kernel_clone_args *args);
 struct task_struct *create_io_thread(int (*fn)(void *), void *arg, int node);
+/* The entry function must never return to userspace or register rseq. */
+struct task_struct *create_io_vthread(int (*fn)(void *), void *arg, int node);
 struct task_struct *fork_idle(int);
 extern pid_t kernel_thread(int (*fn)(void *), void *arg, const char *name,
 			    unsigned long flags);
diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
index 6c18854bf..7432fefd7 100644
--- a/kernel/cgroup/freezer.c
+++ b/kernel/cgroup/freezer.c
@@ -1,5 +1,6 @@
 // SPDX-License-Identifier: GPL-2.0
 #include <linux/cgroup.h>
+#include <linux/io_vthread.h>
 #include <linux/sched.h>
 #include <linux/sched/task.h>
 #include <linux/sched/signal.h>
@@ -97,6 +98,30 @@ static void cgroup_dec_frozen_cnt(struct cgroup *cgrp)
 	WARN_ON_ONCE(cgrp->freezer.nr_frozen_tasks < 0);
 }
 
+#ifdef CONFIG_IO_URING_VTHREAD
+bool io_vthread_cgroup_freezing(struct task_struct *task)
+{
+	lockdep_assert_held(&css_set_lock);
+	return test_bit(CGRP_FREEZE, &task_dfl_cgroup(task)->flags);
+}
+
+void io_vthread_cgroup_set_frozen(struct task_struct *task, bool frozen)
+{
+	struct cgroup *cgrp;
+
+	lockdep_assert_held(&css_set_lock);
+	if (task->frozen == frozen)
+		return;
+	cgrp = task_dfl_cgroup(task);
+	task->frozen = frozen;
+	if (frozen)
+		cgroup_inc_frozen_cnt(cgrp);
+	else
+		cgroup_dec_frozen_cnt(cgrp);
+	cgroup_update_frozen(cgrp);
+}
+#endif
+
 /*
  * Enter frozen/stopped state, if not yet there. Update cgroup's counters,
  * and revisit the state of the cgroup, if necessary.
@@ -149,13 +174,19 @@ void cgroup_leave_frozen(bool always_leave)
  * Freeze or unfreeze the task by setting or clearing the JOBCTL_TRAP_FREEZE
  * jobctl bit.
  */
-static void cgroup_freeze_task(struct task_struct *task, bool freeze)
+static void cgroup_freeze_task(struct task_struct *task, bool freeze, bool css_locked)
 {
-	unsigned long flags;
+	unsigned long flags, css_flags __maybe_unused = 0;
+
+
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (!css_locked)
+		spin_lock_irqsave(&css_set_lock, css_flags);
+#endif
 
 	/* If the task is about to die, don't bother with freezing it. */
 	if (!lock_task_sighand(task, &flags))
-		return;
+		goto out;
 
 	if (freeze) {
 		task->jobctl |= JOBCTL_TRAP_FREEZE;
@@ -165,7 +196,18 @@ static void cgroup_freeze_task(struct task_struct *task, bool freeze)
 		wake_up_process(task);
 	}
 
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (task->io_vthread && task->io_vthread->control_parked)
+		io_vthread_cgroup_set_frozen(task, freeze);
+#endif
 	unlock_task_sighand(task, &flags);
+out:
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (!css_locked)
+		spin_unlock_irqrestore(&css_set_lock, css_flags);
+	if (!freeze)
+		io_vthread_control_wake();
+#endif
 }
 
 /*
@@ -204,7 +246,7 @@ static void cgroup_do_freeze(struct cgroup *cgrp, bool freeze, u64 ts_nsec)
 		 */
 		if (task->flags & PF_KTHREAD)
 			continue;
-		cgroup_freeze_task(task, freeze);
+		cgroup_freeze_task(task, freeze, false);
 	}
 	css_task_iter_end(&it);
 
@@ -257,7 +299,7 @@ void cgroup_freezer_migrate_task(struct task_struct *task,
 	/*
 	 * Force the task to the desired state.
 	 */
-	cgroup_freeze_task(task, test_bit(CGRP_FREEZE, &dst->flags));
+	cgroup_freeze_task(task, test_bit(CGRP_FREEZE, &dst->flags), true);
 }
 
 void cgroup_freeze(struct cgroup *cgrp, bool freeze)
diff --git a/kernel/cgroup/legacy_freezer.c b/kernel/cgroup/legacy_freezer.c
index 8545e0d1b..630ecccb4 100644
--- a/kernel/cgroup/legacy_freezer.c
+++ b/kernel/cgroup/legacy_freezer.c
@@ -268,6 +268,13 @@ static void update_if_frozen(struct cgroup_subsys_state *css)
 	css_task_iter_start(css, 0, &it);
 
 	while ((task = css_task_iter_next(&it))) {
+#ifdef CONFIG_IO_URING_VTHREAD
+		/* Virtual-thread quiescence can follow the initial freeze request. */
+		if (freezing(task) && !frozen(task) &&
+		    (READ_ONCE(task->io_vthread) ||
+		     READ_ONCE(task->io_vthread_pool) || (task->flags & PF_IO_WORKER)))
+			freeze_task(task);
+#endif
 		if (freezing(task) && !frozen(task))
 			goto out_iter_end;
 	}
diff --git a/kernel/fork.c b/kernel/fork.c
index 416758c8a..5b6aaaa8c 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -933,6 +933,13 @@ static struct task_struct *dup_task_struct(struct task_struct *orig, int node)
 
 #ifdef CONFIG_THREAD_INFO_IN_TASK
 	refcount_set(&tsk->stack_refcount, 1);
+#ifdef CONFIG_IO_URING_VTHREAD
+	tsk->io_vthread = NULL;
+	tsk->io_vthread_target = NULL;
+	tsk->io_vthread_pool = NULL;
+	tsk->io_vthread_drain = NULL;
+	tsk->io_vthread_batch = NULL;
+#endif
 #endif
 	account_kernel_stack(tsk, 1);
 
@@ -2566,7 +2573,7 @@ __latent_entropy struct task_struct *copy_process(
 	 * hook. cgroup_post_fork() should come before sched_post_fork().
 	 */
 	cgroup_post_fork(p, args);
-	sched_post_fork(p);
+	sched_post_fork(p, args->no_mm_cid && args->io_thread && args->fn);
 	perf_event_fork(p);
 
 	trace_task_newtask(p, clone_flags);
@@ -2688,7 +2695,8 @@ struct task_struct * __init fork_idle(int cpu)
  * The returned task is inactive, and the caller must fire it up through
  * wake_up_new_task(p). All signals are blocked in the created task.
  */
-struct task_struct *create_io_thread(int (*fn)(void *), void *arg, int node)
+static struct task_struct *__create_io_thread(int (*fn)(void *), void *arg,
+					      int node, bool no_cid)
 {
 	unsigned long flags = CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|
 			      CLONE_IO|CLONE_VM|CLONE_UNTRACED;
@@ -2697,12 +2705,23 @@ struct task_struct *create_io_thread(int (*fn)(void *), void *arg, int node)
 		.fn		= fn,
 		.fn_arg		= arg,
 		.io_thread	= 1,
+		.no_mm_cid	= no_cid,
 		.user_worker	= 1,
 	};
 
 	return copy_process(NULL, 0, node, &args);
 }
 
+struct task_struct *create_io_thread(int (*fn)(void *), void *arg, int node)
+{
+	return __create_io_thread(fn, arg, node, false);
+}
+
+struct task_struct *create_io_vthread(int (*fn)(void *), void *arg, int node)
+{
+	return __create_io_thread(fn, arg, node, true);
+}
+
 /*
  *  Ok, this is the main fork-routine.
  *
diff --git a/kernel/freezer.c b/kernel/freezer.c
index a76bf957f..79fd40ba0 100644
--- a/kernel/freezer.c
+++ b/kernel/freezer.c
@@ -109,7 +109,15 @@ static void fake_signal_wake_up(struct task_struct *p)
 static int __set_task_frozen(struct task_struct *p, void *arg)
 {
 	unsigned int state = READ_ONCE(p->__state);
+	bool controlled = io_vthread_freezer_controlled(p);
 
+	/* Active IO drains first; an existing control stop is already quiescent. */
+	if (io_vthread_freezer_defer(p))
+		return 0;
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (p->io_vthread && READ_ONCE(p->io_vthread->carrier))
+		return 0;
+#endif
 	/*
 	 * Allow freezing the sched_delayed tasks; they will not execute until
 	 * ttwu() fixes them up, so it is safe to swap their state now, instead
@@ -121,7 +129,8 @@ static int __set_task_frozen(struct task_struct *p, void *arg)
 	if (p != current && task_curr(p))
 		return 0;
 
-	if (!(state & (TASK_FREEZABLE | __TASK_STOPPED | __TASK_TRACED)))
+	if (!(state & (TASK_FREEZABLE | __TASK_STOPPED | __TASK_TRACED)) &&
+	    !controlled)
 		return 0;
 
 	/*
@@ -135,7 +144,7 @@ static int __set_task_frozen(struct task_struct *p, void *arg)
 	/*
 	 * It's dangerous to freeze with locks held; there be dragons there.
 	 */
-	if (!(state & __TASK_FREEZABLE_UNSAFE))
+	if (!(state & __TASK_FREEZABLE_UNSAFE) && !controlled)
 		WARN_ON_ONCE(debug_locks && p->lockdep_depth);
 #endif
 
@@ -171,6 +180,11 @@ bool freeze_task(struct task_struct *p)
 		return false;
 	}
 
+	/* Do not interrupt an IO wait just to request a deferred freeze. */
+	if (io_vthread_freezer_defer(p)) {
+		spin_unlock_irqrestore(&freezer_lock, flags);
+		return true;
+	}
 	if (!(p->flags & PF_KTHREAD))
 		fake_signal_wake_up(p);
 	else
@@ -203,8 +217,17 @@ static int __restore_freezer_state(struct task_struct *p, void *arg)
 void __thaw_task(struct task_struct *p)
 {
 	guard(spinlock_irqsave)(&freezer_lock);
+#ifdef CONFIG_IO_URING_VTHREAD
+	/* PM and a legacy cgroup may freeze the same parked V independently. */
+	if (p->io_vthread && freezing(p))
+		return;
+#endif
 	if (frozen(p) && !task_call_func(p, __restore_freezer_state, NULL))
 		wake_up_state(p, TASK_FROZEN);
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (p->io_vthread)
+		io_vthread_control_wake();
+#endif
 }
 
 /*
diff --git a/kernel/sched/core.c b/kernel/sched/core.c
index b998ef6b8..e7fb1ef48 100644
--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -96,7 +96,9 @@
 
 #include "../workqueue_internal.h"
 #include "../../io_uring/io-wq.h"
+#include <linux/io_uring.h>
 #include "../smpboot.h"
+#include <linux/io_vthread.h>
 #include "../locking/mutex.h"
 
 EXPORT_TRACEPOINT_SYMBOL_GPL(ipi_send_cpu);
@@ -2475,9 +2477,8 @@ static void migrate_disable_switch(struct rq *rq, struct task_struct *p)
 		do_set_cpus_allowed(p, &ac);
 }
 
-void ___migrate_enable(void)
+static void migrate_enable_task(struct task_struct *p)
 {
-	struct task_struct *p = current;
 	struct affinity_context ac = {
 		.new_mask  = &p->cpus_mask,
 		.flags     = SCA_MIGRATE_ENABLE,
@@ -2485,8 +2486,42 @@ void ___migrate_enable(void)
 
 	__set_cpus_allowed_ptr(p, &ac);
 }
+
+void ___migrate_enable(void)
+{
+	migrate_enable_task(current);
+}
 EXPORT_SYMBOL_GPL(___migrate_enable);
 
+#ifdef CONFIG_IO_URING_VTHREAD
+/*
+ * Only V's outermost migrate-disable takes a pin on the scheduling entity.
+ * Both this callback and its counterpart run with preemption disabled.
+ */
+void sched_io_vthread_migrate_disable(struct task_struct *f)
+{
+	struct task_struct *host = READ_ONCE(f->io_vthread->carrier);
+
+	if (!host->migration_disabled++)
+		this_rq_pinned()++;
+}
+
+void sched_io_vthread_migrate_enable(struct task_struct *f)
+{
+	struct task_struct *host = READ_ONCE(f->io_vthread->carrier);
+
+	if (host->migration_disabled > 1) {
+		host->migration_disabled--;
+		return;
+	}
+	if (host->cpus_ptr != &host->cpus_mask)
+		migrate_enable_task(host);
+	barrier();
+	host->migration_disabled = 0;
+	this_rq_pinned()--;
+}
+#endif
+
 void migrate_disable(void)
 {
 	__migrate_disable();
@@ -2980,8 +3015,20 @@ static int affine_move_task(struct rq *rq, struct task_struct *p, struct rq_flag
 	 * holding proxy, (and potentially has been migrated outside its
 	 * current or previous affinity mask)
 	 */
+	bool proxy_donor = task_current_donor(rq, p) && !task_current(rq, p);
+	bool carrier_running = false;
+
+#ifdef CONFIG_IO_URING_VTHREAD
+	/*
+	 * A running carrier accounts for V's execution, even though its
+	 * own on_cpu is clear. The stopper must switch V out before moving
+	 * that entity, just as for a regular running task.
+	 */
+	carrier_running = proxy_donor &&
+			  READ_ONCE(p->io_vthread_target) == rq->curr;
+#endif
 	if (cpumask_test_cpu(task_cpu(p), &p->cpus_mask) ||
-	    (task_current_donor(rq, p) && !task_current(rq, p))) {
+	    (proxy_donor && !carrier_running)) {
 		struct task_struct *push_task = NULL;
 
 		if ((flags & SCA_MIGRATE_ENABLE) &&
@@ -3059,7 +3106,8 @@ static int affine_move_task(struct rq *rq, struct task_struct *p, struct rq_flag
 		return -EINVAL;
 	}
 
-	if (task_on_cpu(rq, p) || READ_ONCE(p->__state) == TASK_WAKING) {
+	if (task_on_cpu(rq, p) || carrier_running ||
+	    READ_ONCE(p->__state) == TASK_WAKING) {
 		/*
 		 * MIGRATE_ENABLE gets here because 'p == current', but for
 		 * anything else we cannot do is_migration_disabled(), punt
@@ -3356,7 +3404,16 @@ void set_task_cpu(struct task_struct *p, unsigned int new_cpu)
 	 * We should never call set_task_cpu() on a blocked task,
 	 * ttwu() will sort out the placement.
 	 */
-	WARN_ON_ONCE(state != TASK_RUNNING && state != TASK_WAKING && !p->on_rq);
+#ifdef CONFIG_IO_URING_VTHREAD
+	/*
+	 * A borrowed virtual thread can be preempted after prepare_to_wait() but
+	 * before committing its sleep. It is off-rq by construction. Its
+	 * carrier owns placement; do not rewrite the wait state here.
+	 */
+	if (!READ_ONCE(p->io_vthread))
+#endif
+		WARN_ON_ONCE(state != TASK_RUNNING && state != TASK_WAKING &&
+			     !p->on_rq);
 
 	/*
 	 * Migrating fair class task must have p->on_rq = TASK_ON_RQ_MIGRATING,
@@ -4266,6 +4323,14 @@ bool ttwu_state_match(struct task_struct *p, unsigned int state, int *success)
  */
 int try_to_wake_up(struct task_struct *p, unsigned int state, int wake_flags)
 {
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (unlikely(READ_ONCE(p->io_vthread))) {
+		int ret = io_vthread_wake(p, state);
+
+		if (ret >= 0)
+			return ret;
+	}
+#endif
 	guard(preempt)();
 	int cpu, success = 0;
 
@@ -4310,6 +4375,11 @@ int try_to_wake_up(struct task_struct *p, unsigned int state, int wake_flags)
 
 		if (!ttwu_state_match(p, state, &success))
 			break;
+#ifdef CONFIG_IO_URING_VTHREAD
+		if (unlikely(READ_ONCE(p->io_vthread_target)) &&
+		    io_vthread_defer_carrier_wake(p))
+			break;
+#endif
 
 		trace_sched_waking(p);
 
@@ -4924,9 +4994,10 @@ void sched_cancel_fork(struct task_struct *p)
 
 static void sched_mm_cid_fork(struct task_struct *t);
 
-void sched_post_fork(struct task_struct *p)
+void sched_post_fork(struct task_struct *p, bool no_mm_cid)
 {
-	sched_mm_cid_fork(p);
+	if (!no_mm_cid)
+		sched_mm_cid_fork(p);
 	uclamp_post_fork(p);
 	scx_post_fork(p);
 }
@@ -5304,7 +5375,6 @@ prepare_task_switch(struct rq *rq, struct task_struct *prev,
 	__must_hold(__rq_lockp(rq))
 {
 	kcov_prepare_switch(prev);
-	sched_info_switch(rq, prev, next);
 	perf_event_task_sched_out(prev, next);
 	fire_sched_out_preempt_notifiers(prev, next);
 	kmap_local_sched_out();
@@ -5373,6 +5443,7 @@ static struct rq *finish_task_switch(struct task_struct *prev)
 	finish_task(prev);
 	tick_nohz_task_switch();
 	finish_lock_switch(rq);
+	io_vthread_after_switch(prev);
 	finish_arch_post_lock_switch();
 	kcov_finish_switch(current);
 	/*
@@ -5702,7 +5773,13 @@ unsigned long long task_sched_runtime(struct task_struct *p)
 	 * If we see ->on_cpu without ->on_rq, the task is leaving, and has
 	 * been accounted, so we're correct here as well.
 	 */
-	if (!p->on_cpu || !task_on_rq_queued(p))
+	/* A virtual thread can leave an off-CPU carrier's runtime open. */
+	if ((!READ_ONCE(p->on_cpu)
+#ifdef CONFIG_IO_URING_VTHREAD
+	     && !READ_ONCE(p->io_vthread_target)
+#endif
+		     ) ||
+	    !task_on_rq_queued(p))
 		return p->se.sum_exec_runtime;
 #endif
 
@@ -6728,6 +6805,7 @@ pick_next_task(struct rq *rq, struct rq_flags *rf)
 #define SM_NONE			0
 #define SM_PREEMPT		1
 #define SM_RTLOCK_WAIT		2
+#define SM_IO_VTHREAD_ENTER 3
 
 /*
  * Helper function for __schedule()
@@ -7100,15 +7178,67 @@ find_proxy_task(struct rq *rq, struct task_struct *donor, struct rq_flags *rf)
  *
  * WARNING: must be called with preemption disabled!
  */
+#ifdef CONFIG_IO_URING_VTHREAD
+
+static bool io_vthread_resched_pending(struct task_struct *p)
+{
+	return test_tsk_thread_flag(p, TIF_NEED_RESCHED) ||
+	       test_tsk_thread_flag(p, TIF_NEED_RESCHED_LAZY);
+}
+
+static bool io_vthread_can_defer_account(struct rq *rq,
+					 struct task_struct *host,
+					 struct task_struct *executor)
+{
+	/*
+	 * Fair time stays open on host. A periodic tick or an already armed
+	 * hrtick still advances EEVDF and can preempt the actual virtual thread.
+	 * Use the full path for configurations with other budget deadlines.
+	 */
+	if (IS_ENABLED(CONFIG_CFS_BANDWIDTH) ||
+	    tick_nohz_full_cpu(cpu_of(rq)) || sched_core_enabled(rq) ||
+	    scx_enabled() || rq->balance_callback)
+		return false;
+
+	return rq->donor == host && task_on_rq_queued(host) && host->se.on_rq &&
+	       !host->se.sched_delayed && !host->is_blocked &&
+	       host->sched_class == &fair_sched_class &&
+	       host->policy == SCHED_NORMAL &&
+	       executor->sched_class == &fair_sched_class &&
+	       executor->policy == SCHED_NORMAL && rq->cfs.curr == &host->se &&
+	       !rq->dl_server && !host->dl_server &&
+	       !io_vthread_resched_pending(host) &&
+	       !io_vthread_resched_pending(executor);
+}
+
+static void io_vthread_schedule_detach(struct io_vthread *f,
+				       struct task_struct *host,
+				       unsigned long state)
+{
+	if (state && state != TASK_DEAD)
+		WRITE_ONCE(f->sleeping, true);
+	io_vthread_psi_unbind(f->task);
+	host->in_iowait = f->carrier_iowait;
+	WRITE_ONCE(host->io_vthread_target, NULL);
+	WRITE_ONCE(f->carrier, NULL);
+}
+#endif
+
 static void __sched notrace __schedule(int sched_mode)
 {
-	struct task_struct *prev, *next;
+	struct task_struct *prev, *next, *stats_prev, *stats_next;
+#ifdef CONFIG_IO_URING_VTHREAD
+	struct task_struct *io_vthread_direct = NULL;
+	struct io_vthread *f;
+	struct task_struct *host = NULL;
+#endif
 	/*
 	 * On PREEMPT_RT kernel, SM_RTLOCK_WAIT is noted
 	 * as a preemption by schedule_debug() and RCU.
 	 */
 	bool preempt = sched_mode > SM_NONE;
 	bool is_switch = false;
+	bool io_vthread_same_donor_return = false;
 	unsigned long *switch_count;
 	unsigned long prev_state;
 	struct rq_flags rf;
@@ -7128,7 +7258,12 @@ static void __sched notrace __schedule(int sched_mode)
 
 	local_irq_disable();
 	rcu_note_context_switch(preempt);
-	migrate_disable_switch(rq, prev);
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (unlikely(prev->io_vthread))
+		migrate_disable_switch(rq, rq->donor);
+	else
+#endif
+		migrate_disable_switch(rq, prev);
 
 	/*
 	 * Make sure that signal_pending_state()->signal_pending() below
@@ -7152,11 +7287,7 @@ static void __sched notrace __schedule(int sched_mode)
 
 	hrtick_schedule_enter(rq);
 
-	/* Promote REQ to ACT */
-	rq->clock_update_flags <<= 1;
-	update_rq_clock(rq);
-	rq->clock_update_flags = RQCF_UPDATED;
-
+	stats_prev = prev;
 	switch_count = &prev->nivcsw;
 
 	/* Task state changes only considers SM_PREEMPT as preemption */
@@ -7167,6 +7298,96 @@ static void __sched notrace __schedule(int sched_mode)
 	 * that we form a control dependency vs deactivate_task() below.
 	 */
 	prev_state = READ_ONCE(prev->__state);
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (sched_mode == SM_IO_VTHREAD_ENTER && prev->io_vthread_target) {
+		io_vthread_psi_bind(prev->io_vthread_target);
+		prev->in_iowait |= prev->io_vthread_target->in_iowait;
+	}
+	f = prev->io_vthread;
+	if (f) {
+		host = READ_ONCE(f->carrier);
+		BUG_ON(!host || rq->donor != host ||
+		       host->io_vthread_target != prev);
+		stats_prev = host;
+		if (!preempt && prev_state &&
+		    signal_pending_state(prev_state, prev)) {
+			WRITE_ONCE(prev->__state, TASK_RUNNING);
+			prev_state = TASK_RUNNING;
+		}
+		if (!preempt &&
+		    (prev_state ||
+		     (f->worker && (READ_ONCE(f->rescue_next) ||
+				    (READ_ONCE(f->rescue_released) && !f->worker_only))))) {
+			if (prev_state)
+				switch_count = &prev->nvcsw;
+			/* Control stops must return to W to acknowledge its own state. */
+			if (f->worker && !is_migration_disabled(prev) &&
+			    ((prev_state & (__TASK_STOPPED | __TASK_TRACED | TASK_FROZEN)) ||
+			     ((prev_state & TASK_FREEZABLE) && cgroup_task_frozen(prev)))) {
+				WRITE_ONCE(f->control_yield, true);
+				io_vthread_direct = host;
+			}
+			if (prev_state == TASK_DEAD ||
+			    (!READ_ONCE(f->stopping) &&
+			     ((!f->worker && !is_migration_disabled(prev)) ||
+			      READ_ONCE(f->done) ||
+			      (f->worker && !is_migration_disabled(prev) &&
+			       (READ_ONCE(f->rescue_next) ||
+				(READ_ONCE(f->rescue_released) && !f->worker_only))))))
+				io_vthread_direct = host;
+			if (io_vthread_direct && prev_state != TASK_DEAD &&
+			    io_vthread_can_defer_account(rq, host, prev)) {
+				io_vthread_schedule_detach(f, host, prev_state);
+
+				next = host;
+				rq->next_class = host->sched_class;
+				goto io_vthread_executor;
+			}
+		}
+	} else if (sched_mode == SM_IO_VTHREAD_ENTER && !prev_state &&
+		   prev->io_vthread_target &&
+		   io_vthread_can_defer_account(rq, prev,
+						prev->io_vthread_target)) {
+		next = prev;
+		rq->next_class = prev->sched_class;
+		goto io_vthread_executor;
+	}
+#endif
+
+	/* Promote REQ to ACT */
+	rq->clock_update_flags <<= 1;
+	update_rq_clock(rq);
+	rq->clock_update_flags = RQCF_UPDATED;
+
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (f) {
+		if (io_vthread_direct) {
+			io_vthread_schedule_detach(f, host, prev_state);
+		} else if (!preempt && prev_state) {
+			WRITE_ONCE(f->sleeping, true);
+			host->in_iowait = f->carrier_iowait || prev->in_iowait;
+			/* Publish host sleep before rechecking V, pairing with wake's MB. */
+			WRITE_ONCE(host->__state, prev_state);
+			/* Pair with io_vthread_wake before committing this sleep. */
+			smp_mb();
+			if (READ_ONCE(prev->__state) == TASK_RUNNING ||
+			    (f->worker && !f->rescue_parent &&
+			     signal_pending_state(prev_state, host))) {
+				if (f->worker && !f->rescue_parent &&
+				    test_tsk_thread_flag(host,
+							 TIF_NOTIFY_SIGNAL))
+					set_tsk_thread_flag(prev,
+							    TIF_NOTIFY_SIGNAL);
+				WRITE_ONCE(prev->__state, TASK_RUNNING);
+				WRITE_ONCE(host->__state, TASK_RUNNING);
+			} else {
+				/* EEVDF may delay dequeue. Wakeup must see this as blocked. */
+				host->is_blocked = 1;
+				block_task(rq, host, prev_state);
+			}
+		}
+	} else
+#endif
 	if (sched_mode == SM_IDLE) {
 		/* SCX must consult the BPF scheduler to tell if rq is empty */
 		if (!rq->nr_running && !scx_enabled()) {
@@ -7188,7 +7409,56 @@ static void __sched notrace __schedule(int sched_mode)
 
 pick_again:
 	assert_balance_callbacks_empty(rq);
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (io_vthread_direct || (sched_mode == SM_IO_VTHREAD_ENTER &&
+				  prev->io_vthread_target && !prev_state)) {
+		enum io_vthread_fair_retain_result retain =
+			IO_VTHREAD_FAIR_UNSUPPORTED;
+
+		next = io_vthread_direct ?: prev;
+		if (!io_vthread_direct && rq->donor == prev &&
+		    prev->sched_class == &fair_sched_class &&
+		    prev->policy == SCHED_NORMAL && !prev->is_blocked &&
+		    !rq->dl_server && !prev->dl_server) {
+			/*
+			 * The running fair entity and its slice stay in place. Its existing
+			 * tick still accounts for the time spent in the virtual thread.
+			 */
+			if (test_tsk_thread_flag(prev, TIF_NEED_RESCHED) ||
+			    test_tsk_thread_flag(prev, TIF_NEED_RESCHED_LAZY))
+				goto io_vthread_pick;
+			rq->next_class = prev->sched_class;
+			goto io_vthread_executor;
+		}
+		if (io_vthread_direct && prev_state != TASK_DEAD &&
+		    !READ_ONCE(prev->io_vthread->stopping)) {
+			retain = sched_io_vthread_retain_fair(rq, next);
+			if (retain == IO_VTHREAD_FAIR_RETAINED) {
+				rq->next_class = next->sched_class;
+				goto io_vthread_executor;
+			}
+		}
+		io_vthread_direct = NULL;
+		if (retain == IO_VTHREAD_FAIR_RESELECT)
+			goto io_vthread_pick;
+		put_prev_set_next_task(rq, rq->donor, next);
+	} else {
+io_vthread_pick:
+		next = pick_next_task(rq, &rf);
+		/*
+		 * A budget/reschedule check can pick the same carrier again. The fair
+		 * picker has already kept or installed its entity in that case.
+		 */
+		io_vthread_same_donor_return =
+			prev->io_vthread && next == rq->donor &&
+			!READ_ONCE(next->io_vthread_target) &&
+			next->sched_class == &fair_sched_class &&
+			next->policy == SCHED_NORMAL && !next->is_blocked &&
+			!rq->dl_server && !next->dl_server;
+	}
+#else
 	next = pick_next_task(rq, &rf);
+#endif
 	rq->next_class = next->sched_class;
 	if (sched_proxy_exec()) {
 		struct task_struct *prev_donor = rq->donor;
@@ -7206,7 +7476,8 @@ static void __sched notrace __schedule(int sched_mode)
 				goto keep_resched;
 			}
 		}
-		if (rq->donor == prev_donor && prev != next) {
+		if (rq->donor == prev_donor && prev != next &&
+		    !io_vthread_same_donor_return) {
 			struct task_struct *donor = rq->donor;
 			/*
 			 * When transitioning like:
@@ -7227,6 +7498,31 @@ static void __sched notrace __schedule(int sched_mode)
 		rq_set_donor(rq, next);
 	}
 
+#ifdef CONFIG_IO_URING_VTHREAD
+io_vthread_executor:
+	if (READ_ONCE(next->io_vthread_target)) {
+		struct task_struct *f = READ_ONCE(next->io_vthread_target);
+
+		BUG_ON(!f->io_vthread || f->io_vthread->carrier != next);
+		if (f->io_vthread->worker && !f->io_vthread->rescue_parent &&
+		    test_tsk_thread_flag(next, TIF_NOTIFY_SIGNAL))
+			set_tsk_thread_flag(f, TIF_NOTIFY_SIGNAL);
+		/* A task may be preempted after setting sleep state but before schedule(). */
+		BUG_ON(f != prev && READ_ONCE(f->on_cpu));
+		if (READ_ONCE(f->io_vthread->sleeping)) {
+			/*
+			 * A carrier notification can legitimately cause a spurious wake.
+			 * Match ordinary scheduler semantics when returning from schedule().
+			 * Preserve a preempted, not-yet-committed prepare_to_wait state.
+			 */
+			WRITE_ONCE(f->__state, TASK_RUNNING);
+			WRITE_ONCE(f->io_vthread->sleeping, false);
+		}
+		BUG_ON(is_migration_disabled(f) && task_cpu(f) != cpu);
+		__set_task_cpu(f, cpu);
+		next = f;
+	}
+#endif
 picked:
 	clear_tsk_need_resched(prev);
 	clear_preempt_need_resched();
@@ -7266,9 +7562,24 @@ static void __sched notrace __schedule(int sched_mode)
 		 */
 		++*switch_count;
 
-		psi_account_irqtime(rq, prev, next);
-		psi_sched_switch(prev, next, !task_on_rq_queued(prev) ||
-					     prev->se.sched_delayed);
+		/*
+		 * Runqueue wait/arrival statistics follow the real queued
+		 * entity on virtual-virtual thread transitions. A retained donor
+		 * never departs, and this path may have skipped the rq clock.
+		 */
+		stats_next = next;
+#ifdef CONFIG_IO_URING_VTHREAD
+		if (next->io_vthread)
+			stats_next = rq->donor;
+#endif
+		if (stats_prev != stats_next)
+			sched_info_switch(rq, stats_prev, stats_next);
+
+		psi_account_irqtime(rq, stats_prev, stats_next);
+		if (stats_prev != stats_next)
+			psi_sched_switch(stats_prev, stats_next,
+					 !task_on_rq_queued(stats_prev) ||
+					 stats_prev->se.sched_delayed);
 
 		trace_sched_switch(preempt, prev, next, prev_state);
 
@@ -7299,6 +7610,15 @@ void __noreturn do_task_dead(void)
 		cpu_relax();
 }
 
+#ifdef CONFIG_IO_URING_VTHREAD
+void sched_io_vthread_enter(void)
+{
+	lockdep_assert_preemption_disabled();
+	__schedule(SM_IO_VTHREAD_ENTER);
+}
+
+#endif
+
 static inline void sched_submit_work(struct task_struct *tsk)
 {
 	static DEFINE_WAIT_OVERRIDE_MAP(sched_map, LD_WAIT_CONFIG);
@@ -7310,6 +7630,7 @@ static inline void sched_submit_work(struct task_struct *tsk)
 	 */
 	lock_map_acquire_try(&sched_map);
 
+	io_vthread_worker_sleep(tsk);
 	task_flags = tsk->flags;
 	/*
 	 * If a worker goes to sleep, notify and ask workqueue whether it
@@ -7338,6 +7659,7 @@ static inline void sched_submit_work(struct task_struct *tsk)
 
 static void sched_update_worker(struct task_struct *tsk)
 {
+	io_vthread_worker_run(tsk);
 	if (tsk->flags & (PF_WQ_WORKER | PF_IO_WORKER)) {
 		if (tsk->flags & PF_WQ_WORKER)
 			wq_worker_running(tsk);
@@ -7365,6 +7687,12 @@ asmlinkage __visible void __sched schedule(void)
 
 	if (!task_is_running(tsk))
 		sched_submit_work(tsk);
+#ifdef CONFIG_IO_URING_VTHREAD
+	else if (unlikely(tsk->io_vthread &&
+			  READ_ONCE(tsk->io_vthread->rescue_released) &&
+			  !is_migration_disabled(tsk)))
+		blk_flush_plug(tsk->plug, true);
+#endif
 	__schedule_loop(SM_NONE);
 	sched_update_worker(tsk);
 }
@@ -8513,6 +8841,11 @@ static void balance_push(struct rq *rq)
 	if (!cpu_dying(rq->cpu) || rq != this_rq())
 		return;
 
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (push_task->io_vthread)
+		push_task = rq->donor;
+#endif
+
 	/*
 	 * Both the cpu-hotplug and stop task are in this case and are
 	 * required to complete the hotplug process.
diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
index 06bddaa73..33992e7e2 100644
--- a/kernel/sched/cputime.c
+++ b/kernel/sched/cputime.c
@@ -6,6 +6,7 @@
 #include <linux/sched/cputime.h>
 #include <linux/tsacct_kern.h>
 #include "sched.h"
+#include <linux/io_vthread.h>
 
 #ifdef CONFIG_VIRT_CPU_ACCOUNTING_NATIVE
  #include <asm/cputime.h>
@@ -892,7 +893,10 @@ static void __vtime_account_kernel(struct task_struct *tsk,
 
 void vtime_account_kernel(struct task_struct *tsk)
 {
-	struct vtime *vtime = &tsk->vtime;
+	struct vtime *vtime;
+
+	tsk = io_vthread_account_task(tsk);
+	vtime = &tsk->vtime;
 
 	if (!vtime_delta(vtime))
 		return;
@@ -963,7 +967,13 @@ static void __vtime_account_idle(struct vtime *vtime)
 
 void vtime_task_switch_generic(struct task_struct *prev)
 {
-	struct vtime *vtime = &prev->vtime;
+	struct task_struct *next = io_vthread_account_task(current);
+	struct vtime *vtime;
+
+	prev = io_vthread_account_task(prev);
+	if (prev == next)
+		return;
+	vtime = &prev->vtime;
 
 	write_seqcount_begin(&vtime->seqcount);
 	if (vtime->state == VTIME_IDLE)
@@ -974,12 +984,12 @@ void vtime_task_switch_generic(struct task_struct *prev)
 	vtime->cpu = -1;
 	write_seqcount_end(&vtime->seqcount);
 
-	vtime = &current->vtime;
+	vtime = &next->vtime;
 
 	write_seqcount_begin(&vtime->seqcount);
-	if (is_idle_task(current))
+	if (is_idle_task(next))
 		vtime->state = VTIME_IDLE;
-	else if (current->flags & PF_VCPU)
+	else if (next->flags & PF_VCPU)
 		vtime->state = VTIME_GUEST;
 	else
 		vtime->state = VTIME_SYS;
@@ -1189,7 +1199,8 @@ u64 kcpustat_field(enum cpu_usage_stat usage, int cpu)
 			return cpustat[usage];
 		}
 
-		err = kcpustat_field_vtime(cpustat, curr, usage, cpu, &val);
+		err = kcpustat_field_vtime(cpustat, io_vthread_account_task(curr),
+				    usage, cpu, &val);
 		rcu_read_unlock();
 
 		if (!err)
@@ -1288,7 +1299,8 @@ void kcpustat_cpu_fetch(struct kernel_cpustat *dst, int cpu)
 			return;
 		}
 
-		err = kcpustat_cpu_fetch_vtime(dst, src, curr, cpu);
+		err = kcpustat_cpu_fetch_vtime(dst, src,
+					   io_vthread_account_task(curr), cpu);
 		rcu_read_unlock();
 
 		if (!err)
diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index ade1eceb3..4d1b0c649 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -1407,9 +1407,14 @@ static s64 update_se(struct rq *rq, struct sched_entity *se)
 		struct task_struct *donor = task_of(se);
 		struct task_struct *running = rq->curr;
 		/*
-		 * If se is a task, we account the time against the running
-		 * task, as w/ proxy-exec they may not be the same.
+		 * Ordinary proxy execution charges the actual runner. A
+		 * virtual thread runs on behalf of its carrier, which owns
+		 * the entire accounting interval across virtual thread switches.
 		 */
+#ifdef CONFIG_IO_URING_VTHREAD
+		if (running->io_vthread)
+			running = rq->donor;
+#endif
 		running->se.exec_start = now;
 		running->se.sum_exec_runtime += delta_exec;
 
@@ -15303,6 +15308,63 @@ static void set_next_task_fair(struct rq *rq, struct task_struct *p, bool first)
 	sched_fair_update_stop_tick(rq, p);
 }
 
+#ifdef CONFIG_IO_URING_VTHREAD
+/*
+ * Only the virtual thread changes: the fair donor remains continuously current.
+ * Do not synthesize a wait interval, put it into the tree, or renew its slice.
+ * This is deliberately separate from the RT/DL proxy balancing callbacks.
+ */
+enum io_vthread_fair_retain_result
+sched_io_vthread_retain_fair(struct rq *rq, struct task_struct *p)
+{
+	struct sched_entity *se = &p->se;
+	bool throttled = false;
+
+	lockdep_assert_rq_held(rq);
+	if (rq->donor != p || p->sched_class != &fair_sched_class ||
+	    p->policy != SCHED_NORMAL || p->is_blocked ||
+	    rq->curr->sched_class != &fair_sched_class ||
+	    rq->curr->policy != SCHED_NORMAL || !task_on_rq_queued(p) ||
+	    p->dl_server || rq->dl_server || rq->cfs.curr != &p->se)
+		return IO_VTHREAD_FAIR_UNSUPPORTED;
+
+	for_each_sched_entity(se) {
+		struct cfs_rq *cfs_rq = cfs_rq_of(se);
+
+		if (cfs_rq->h_curr != se || !se->on_rq ||
+		    cfs_rq_throttled(cfs_rq))
+			return IO_VTHREAD_FAIR_UNSUPPORTED;
+	}
+
+	/*
+	 * rq clock was updated by __schedule(). This also charges the
+	 * cgroup and fair-server budgets and advances EEVDF deadlines.
+	 */
+	update_curr_fair(rq);
+	se = &p->se;
+	for_each_sched_entity(se) {
+		struct cfs_rq *cfs_rq = cfs_rq_of(se);
+
+		update_load_avg(cfs_rq, se, UPDATE_TG);
+		throttled |= account_cfs_rq_runtime(cfs_rq, 0);
+	}
+	if (throttled)
+		task_throttle_setup_work(p);
+
+	/*
+	 * Accounting may have requested preemption. Never consume that request
+	 * by forcing the same donor through the direct-return branch.
+	 */
+	if (throttled || test_tsk_thread_flag(rq->curr, TIF_NEED_RESCHED) ||
+	    test_tsk_thread_flag(rq->curr, TIF_NEED_RESCHED_LAZY))
+		return IO_VTHREAD_FAIR_RESELECT;
+
+	update_misfit_status(p, rq);
+	sched_fair_update_stop_tick(rq, p);
+	return IO_VTHREAD_FAIR_RETAINED;
+}
+#endif
+
 void init_cfs_rq(struct cfs_rq *cfs_rq)
 {
 	cfs_rq->tasks_timeline = RB_ROOT_CACHED;
diff --git a/kernel/sched/psi.c b/kernel/sched/psi.c
index 4e1524106..019685451 100644
--- a/kernel/sched/psi.c
+++ b/kernel/sched/psi.c
@@ -140,6 +140,7 @@
 #include <linux/workqueue.h>
 #include <linux/psi.h>
 #include "sched.h"
+#include <linux/io_vthread.h>
 
 static int psi_bug __read_mostly;
 
@@ -923,6 +924,43 @@ void psi_task_change(struct task_struct *task, int clear, int set)
 	psi_write_end(cpu);
 }
 
+#ifdef CONFIG_IO_URING_VTHREAD
+static void psi_vthread_memstall(struct task_struct *host, bool stalled)
+{
+	int clear = 0, set = 0;
+
+	host->in_memstall = stalled;
+	if (stalled) {
+		set = TSK_MEMSTALL;
+		if (host->psi_flags & TSK_RUNNING)
+			set |= TSK_MEMSTALL_RUNNING;
+		set &= ~host->psi_flags;
+	} else {
+		clear = host->psi_flags & (TSK_MEMSTALL | TSK_MEMSTALL_RUNNING);
+	}
+	if (!static_branch_likely(&psi_disabled) && (clear || set))
+		psi_task_change(host, clear, set);
+}
+
+void io_vthread_psi_bind(struct task_struct *task)
+{
+	struct io_vthread *v = task->io_vthread;
+	struct task_struct *host = v->account_task;
+
+	psi_vthread_memstall(host, v->carrier_memstall || task->in_memstall);
+	host->in_iowait = v->carrier_iowait || task->in_iowait;
+}
+
+void io_vthread_psi_unbind(struct task_struct *task)
+{
+	struct io_vthread *v = task->io_vthread;
+	struct task_struct *host = v->account_task;
+
+	psi_vthread_memstall(host, v->carrier_memstall);
+	host->in_iowait = v->carrier_iowait;
+}
+#endif
+
 void psi_task_switch(struct task_struct *prev, struct task_struct *next,
 		     bool sleep)
 {
@@ -1072,7 +1110,12 @@ void psi_memstall_enter(unsigned long *flags)
 	rq = this_rq_lock_irq(&rf);
 
 	current->in_memstall = 1;
-	psi_task_change(current, 0, TSK_MEMSTALL | TSK_MEMSTALL_RUNNING);
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (current->io_vthread)
+		io_vthread_psi_bind(current);
+	else
+#endif
+		psi_task_change(current, 0, TSK_MEMSTALL | TSK_MEMSTALL_RUNNING);
 
 	rq_unlock_irq(rq, &rf);
 }
@@ -1102,7 +1145,12 @@ void psi_memstall_leave(unsigned long *flags)
 	rq = this_rq_lock_irq(&rf);
 
 	current->in_memstall = 0;
-	psi_task_change(current, TSK_MEMSTALL | TSK_MEMSTALL_RUNNING, 0);
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (current->io_vthread)
+		io_vthread_psi_bind(current);
+	else
+#endif
+		psi_task_change(current, TSK_MEMSTALL | TSK_MEMSTALL_RUNNING, 0);
 
 	rq_unlock_irq(rq, &rf);
 }
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index e656c7059..1a5d886e9 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2773,6 +2773,16 @@ struct sched_class {
 #endif
 };
 
+#ifdef CONFIG_IO_URING_VTHREAD
+enum io_vthread_fair_retain_result {
+	IO_VTHREAD_FAIR_UNSUPPORTED,
+	IO_VTHREAD_FAIR_RETAINED,
+	IO_VTHREAD_FAIR_RESELECT,
+};
+enum io_vthread_fair_retain_result
+sched_io_vthread_retain_fair(struct rq *rq, struct task_struct *p);
+#endif
+
 static inline void put_prev_task(struct rq *rq, struct task_struct *prev)
 {
 	WARN_ON_ONCE(rq->donor != prev);
diff --git a/kernel/sched/stats.h b/kernel/sched/stats.h
index ebe0a7765..a3d2cde4d 100644
--- a/kernel/sched/stats.h
+++ b/kernel/sched/stats.h
@@ -2,6 +2,8 @@
 #ifndef _KERNEL_STATS_H
 #define _KERNEL_STATS_H
 
+#include <linux/io_vthread.h>
+
 #ifdef CONFIG_SCHEDSTATS
 
 extern struct static_key_false sched_schedstats;
@@ -134,6 +136,11 @@ static inline void psi_enqueue(struct task_struct *p, int flags)
 	/* psi_sched_switch() will handle the flags */
 	if (task_on_cpu(task_rq(p), p))
 		return;
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (task_rq(p)->curr->io_vthread &&
+	    io_vthread_account_task(task_rq(p)->curr) == p)
+		return;
+#endif
 
 	if (p->se.sched_delayed) {
 		/* CPU migration of "sleeping" task */
diff --git a/kernel/signal.c b/kernel/signal.c
index a5e15bf09..79619d251 100644
--- a/kernel/signal.c
+++ b/kernel/signal.c
@@ -45,6 +45,7 @@
 #include <linux/compiler.h>
 #include <linux/posix-timers.h>
 #include <linux/cgroup.h>
+#include <linux/io_vthread.h>
 #include <linux/audit.h>
 #include <linux/sysctl.h>
 #include <uapi/linux/pidfd.h>
@@ -158,7 +159,8 @@ static bool recalc_sigpending_tsk(struct task_struct *t)
 
 void recalc_sigpending(void)
 {
-	if (!recalc_sigpending_tsk(current) && !freezing(current)) {
+	if (!recalc_sigpending_tsk(current) &&
+	    (!freezing(current) || io_vthread_freezer_defer(current))) {
 		if (unlikely(test_thread_flag(TIF_SIGPENDING)))
 			clear_thread_flag(TIF_SIGPENDING);
 	}
@@ -912,6 +914,7 @@ static bool prepare_signal(int sig, struct task_struct *p, bool force)
 			signal->group_stop_count = 0;
 			signal->group_exit_code = 0;
 		}
+		io_vthread_control_wake();
 	}
 
 	return !sig_ignored(p, sig, force);
@@ -927,6 +930,10 @@ static bool prepare_signal(int sig, struct task_struct *p, bool force)
  */
 static inline bool wants_signal(int sig, struct task_struct *p)
 {
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (sig == SIGSTOP && p->io_vthread && p->io_vthread->control_parked)
+		return false;
+#endif
 	if (sigismember(&p->blocked, sig))
 		return false;
 
@@ -1167,6 +1174,12 @@ int send_signal_locked(int sig, struct kernel_siginfo *info,
 	/* Should SIGKILL or SIGSTOP be received by a pid namespace init? */
 	bool force = false;
 
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (sig == SIGSTOP && type == PIDTYPE_PID && t->io_vthread) {
+		t = t->group_leader;
+		type = PIDTYPE_TGID;
+	}
+#endif
 	if (info == SEND_SIG_NOINFO) {
 		/* Force if sent from an ancestor pid namespace */
 		force = !task_pid_nr_ns(current, task_active_pid_ns(t));
@@ -2529,6 +2542,114 @@ int ptrace_notify(int exit_code, unsigned long message)
 	return signr;
 }
 
+#ifdef CONFIG_IO_URING_VTHREAD
+static bool vthread_cgroup_pending(struct task_struct *task)
+{
+#ifdef CONFIG_CGROUPS
+	bool pending;
+
+	rcu_read_lock();
+	pending = test_bit(CGRP_FREEZE, &task_dfl_cgroup(task)->flags);
+	rcu_read_unlock();
+	return pending;
+#else
+	return false;
+#endif
+}
+
+void io_vthread_control_park(struct task_struct *task)
+{
+	struct io_vthread *v = task->io_vthread;
+	unsigned long flags;
+	bool notify = false;
+
+	if (lock_task_sighand(task, &flags)) {
+		WRITE_ONCE(v->control_parked, true);
+		if (task->jobctl & JOBCTL_STOP_PENDING) {
+			notify = task_participate_group_stop(task);
+			task->jobctl |= JOBCTL_STOPPED;
+		}
+		unlock_task_sighand(task, &flags);
+	}
+#ifdef CONFIG_CGROUPS
+	if (vthread_cgroup_pending(task) || cgroup_task_frozen(task)) {
+		unsigned long cgflags;
+
+		spin_lock_irqsave(&css_set_lock, cgflags);
+		if (lock_task_sighand(task, &flags)) {
+			io_vthread_cgroup_set_frozen(
+				task, v->control_parked &&
+					      io_vthread_cgroup_freezing(task));
+			unlock_task_sighand(task, &flags);
+		}
+		spin_unlock_irqrestore(&css_set_lock, cgflags);
+	}
+#endif
+	/* An idle V has no carrier that could execute try_to_freeze(). */
+	raw_spin_lock_irqsave(&task->pi_lock, flags);
+	if (READ_ONCE(v->freezer_idle) && !frozen(task))
+		WRITE_ONCE(task->__state, TASK_UNINTERRUPTIBLE | TASK_FREEZABLE);
+	raw_spin_unlock_irqrestore(&task->pi_lock, flags);
+	if (freezing(task))
+		freeze_task(task);
+	if (notify) {
+		read_lock(&tasklist_lock);
+		do_notify_parent_cldstop(task, false, CLD_STOPPED);
+		read_unlock(&tasklist_lock);
+	}
+}
+
+bool io_vthread_control_resume(struct task_struct *task)
+{
+	struct io_vthread *v = task->io_vthread;
+	unsigned long flags, cgflags __maybe_unused;
+	bool ready = false, cg_locked __maybe_unused;
+
+retry:
+	cg_locked = false;
+#ifdef CONFIG_CGROUPS
+	if (cgroup_task_frozen(task) ||
+	    (READ_ONCE(task->jobctl) & JOBCTL_TRAP_FREEZE)) {
+		spin_lock_irqsave(&css_set_lock, cgflags);
+		cg_locked = true;
+	}
+#endif
+	if (lock_task_sighand(task, &flags)) {
+		bool blocked;
+
+#ifdef CONFIG_CGROUPS
+		if (!cg_locked &&
+		    (task->frozen || (task->jobctl & JOBCTL_TRAP_FREEZE))) {
+			unlock_task_sighand(task, &flags);
+			goto retry;
+		}
+#endif
+		blocked = (task->jobctl &
+			   (JOBCTL_STOP_PENDING | JOBCTL_STOPPED)) ||
+			  task->signal->group_stop_count ||
+			  (task->signal->flags & SIGNAL_STOP_STOPPED);
+#ifdef CONFIG_CGROUPS
+		if (cg_locked && io_vthread_cgroup_freezing(task))
+			blocked = true;
+#endif
+		ready = (v->stopping || fatal_signal_pending(task) || !blocked) &&
+			io_vthread_freezer_claim(task);
+		if (ready) {
+#ifdef CONFIG_CGROUPS
+			if (cg_locked)
+				io_vthread_cgroup_set_frozen(task, false);
+#endif
+		}
+		unlock_task_sighand(task, &flags);
+	}
+#ifdef CONFIG_CGROUPS
+	if (cg_locked)
+		spin_unlock_irqrestore(&css_set_lock, cgflags);
+#endif
+	return ready;
+}
+#endif
+
 /**
  * do_signal_stop - handle group stop for SIGSTOP and other stop signals
  * @signr: signr causing group stop if initiating
@@ -2602,6 +2723,13 @@ static bool do_signal_stop(int signr)
 			if (!task_is_stopped(t) &&
 			    task_set_jobctl_pending(t, signr | gstop)) {
 				sig->group_stop_count++;
+#ifdef CONFIG_IO_URING_VTHREAD
+				if (t->io_vthread && t->io_vthread->control_parked) {
+					task_participate_group_stop(t);
+					t->jobctl |= JOBCTL_STOPPED;
+					continue;
+				}
+#endif
 				if (likely(!(t->ptrace & PT_SEIZED)))
 					signal_wake_up(t, 0);
 				else
diff --git a/kernel/time/posix-cpu-timers.c b/kernel/time/posix-cpu-timers.c
index d73d31c79..c706a070b 100644
--- a/kernel/time/posix-cpu-timers.c
+++ b/kernel/time/posix-cpu-timers.c
@@ -1461,10 +1461,8 @@ static void handle_posix_cpu_timers(struct task_struct *tsk)
  * already updated our counts.  We need to check if any timers fire now.
  * Interrupts are disabled.
  */
-void run_posix_cpu_timers(void)
+void run_posix_cpu_timers(struct task_struct *tsk)
 {
-	struct task_struct *tsk = current;
-
 	lockdep_assert_irqs_disabled();
 
 	/*
diff --git a/kernel/time/timer.c b/kernel/time/timer.c
index ae9abf146..c9208566c 100644
--- a/kernel/time/timer.c
+++ b/kernel/time/timer.c
@@ -31,6 +31,7 @@
 #include <linux/time.h>
 #include <linux/jiffies.h>
 #include <linux/posix-timers.h>
+#include <linux/io_vthread.h>
 #include <linux/cpu.h>
 #include <linux/syscalls.h>
 #include <linux/delay.h>
@@ -2469,6 +2470,10 @@ void update_process_times(int user_tick)
 {
 	struct task_struct *p = current;
 
+#ifdef CONFIG_IO_URING_VTHREAD
+	if (p->io_vthread)
+		p = READ_ONCE(p->io_vthread->carrier);
+#endif
 	/* Note: this timer irq context must be accounted for as well. */
 	account_process_tick(p, user_tick);
 	run_local_timers();
@@ -2479,7 +2484,7 @@ void update_process_times(int user_tick)
 #endif
 	sched_tick();
 	if (IS_ENABLED(CONFIG_POSIX_TIMERS))
-		run_posix_cpu_timers();
+		run_posix_cpu_timers(p);
 }
 
 #ifdef CONFIG_HOTPLUG_CPU
-- 
2.43.0


