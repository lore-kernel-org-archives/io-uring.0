Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055088;
	b=JONLYlWx3bjQuZESJdq1MdPjlr99Is/aFV+oYrtDAk4tHs+itOmKzO7wWGYwvtPOf5zQ
	 7qUzw2rUM0zFVKs9+EUWDzBdBE2KyTOIPr1DVKNkmZASV3VUonpvvfKTr1RKLSJrdrye4
	 VYt9Aq4oDaObz7tZoNbxoyzQBUxYrtoRrbOyNoksLfvWezs7YJd5CbMieZDSfgOSsUkW8
	 96XgLq1S0yxWC1CwV8irn7W1VMGFXf0y3Cysb4vP20rliYhmPAqg7FisWl5dgoqyZaq2D
	 GNzF7bNvqV3RE3yQQ4HvujhM+vLPZEdI2c/ps5DiwZqTvt24D0ONw7RfC5cQqoZuUJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jLLya1OmLm5BpHUwMqrDjqiki6j1BpoG7wq1v2OQtDI=;
	b=ototq2UlCESWdYqpxhvVaz6tDbeihL3zMYtwh1lApDDNG/GMARivI6I6rdtsHjntyw/I
	 XnIMeDgbiLMPyhLygzJlzvTv2pAc67KWrlM45ivbt9TO8O6Xe7PTvoJk8p/3SO8GyqWIf
	 GZwWdthSvO393gbJB5UPaFRiAxdIFKQn/JAZF+WZDrBmzcAHdP/dVjnqQicoPHpHT8upB
	 1xyQrxwDQSG9S33KrSq7NtXKevjNRNZq8Hsbp09Q8pL7Xzi3G03efIxDyMt0Cv8ZWMrl3
	 fiCkJf6MN0JIq/COdfy0p0VG7/yiZ4lXXnAVKa6hx8/Qdm5T/9Dmbjx3ts6Zj6jcvMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=cxQjKiWY;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E31E6606A333
	for <io-uring@vger.kernel.org>; Mon, 30 Nov 2026 16:11:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E31E6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=cxQjKiWY
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a9be758734so6791378f8f.1
        for <io-uring@vger.kernel.org>; Mon, 30 Nov 2026 08:11:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796055086; x=1796659886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLLya1OmLm5BpHUwMqrDjqiki6j1BpoG7wq1v2OQtDI=;
        b=cxQjKiWYWxKr/BjLJhNEeb+2l6ceSLBqozBaDGG7pcbfG1jbrQ2U+c7SWmS4OSHHWo
         VUrYW4PQk6TLjnFN+19SPJZgcAPnLeHyVCebBb7+lJVhmaICTL0iRSg0MzjGvndcrEwS
         w+FfI7ZY16PxIZted+zJbBxOXAZLDZyXhI93CD8HgUu+Z4JRNv0Z629n2bHWtVjiR++H
         dX7frU/E1XgyyUbqXTZkJPrgRvAN88aFX0gnp6kbzaxyO6FPANBSup5g/ktvRz/Qu35x
         sufBtKMGF5q6D1eEX0kCb6eP3sEu2lJ5xCtcQLka2K+PjKeJBHkxXDmE+pmjxpOUs5Uj
         ZQjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055086; x=1796659886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLLya1OmLm5BpHUwMqrDjqiki6j1BpoG7wq1v2OQtDI=;
        b=R5DvsTBcwKirrKQwAeqXk+Np9sVRioFNqYP54p8Y2n8SI4EN+hCeI4LAqHG47N+JAa
         zCS89cy6dvQpuPKxTN48vRqus5mkrn9Wrv0+a5k4EuU7lwizvZZIf2Sjjyck8soNL/c3
         75SmLHGq6A7ZxGTdq1hlsadFz/3C+/3USliJX43akJpw9D2Q39TLHw19t0VQ2Fr2vQ9T
         OgoRle+7VFZoy68UMPB7naWRce+/p0frFGU1DVM70Bqjr59dmDWsjoXXEizi6s5dP9n1
         usyVGya2mOaFpWiQgF34PFMYd5xS73HirDrByuLT/B9UuXKdypwtXekImnl7eJ4Cdzec
         n6Pw==
X-Forwarded-Encrypted: i=1; AL+hErHGK2BuNixlgunaFVaFSqs20LDnjuFihxqHZjh0QF2hnsAtZueqxKJQ6Hn7HISMRsjhWXqGkHyZSQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Yxko69xDjbIFUvWwVWXZbQ6GcVUcjtFg0gLYPgmppQdAaEVhi
	2nc0T5tZIrTTRvYvcfu9j4Gp2J6MncQs9Zn2u9gxrWF/y4ChDGVoIHhF4g0/z4Jan4IfABb3427
	G55Hg
X-Gm-Gg: AZFdTZecgbhhn0hpeiYHWYfw9Y+K5i9xwec/B1E7yN3ZqcUG/0gOehCdbjDqdydxYVg
	TN+QDZnrdoZr6H1WNh5c+LF0EAO663x2iZNAHjUL7b0Y74bKWSsIW8Sec6haWnNNxmtB/e3ecJV
	5ReOsoHpMCWXoHiCf8ESbzc262SQAU3yqtD3SL1Sw6M2fM4bDzwoMZiWyejKm9RS55RyadrCz1A
	zSZjAOstTEpKljaFZe8T7/1BkyT5MZiA8Koi51Ha65IbLA7q3FMx+LG1N8gfPVpsjW5UZzhB9wB
	JkF9Z1NTQA7k7+VomGea4vEwI+KNjfzEbWldwntiDgk/iq3mIwx2VmTomTsEzBcUmIuVk6qCBd/
	/V/isfQmhRoSlQMI7RZzSIX6T4vTvWdIluh8r/W25umuva/4D7c4cwaw0T19+gyvrEBEIVS9/46
	4GSqMrWOarUlLET+hZCtoFPdDLFgvr0XRHSIbHGTiGlDKwc4QOYptTKSthNzsWHkZAAd34PMJ18
	A7YWJoZWS8vpSqKxg8HkIE8MvqhHN65G469iFQi40hrxbi3pVmW9R2Ol2GsuKG/i5rXKAvIY+po
	YR/Js+j5H/nrNcWI+URAoesra/MBPEhHr3Fx4IBAzh7drgCCCkeSVIEMEg==
X-Received: by 2002:a5d:64c6:0:b0:4a5:1789:90fe with SMTP id ffacd0b85a97d-4abb19c1749mr68713765f8f.32.1796055086246;
        Mon, 30 Nov 2026 08:11:26 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4abbd84e661sm61188151f8f.18.2026.11.30.08.11.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:11:25 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>
Subject: [PATCH v1 2/5] nfs: run the direct write completion tail from task_work
Date: Mon, 30 Nov 2026 18:09:43 +0200
Message-ID: <20261130161103.1972677-3-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130161103.1972677-1-avi@lists.scylladb.com>
References: <20261130161103.1972677-1-avi@lists.scylladb.com>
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

From: Avi Kivity <avi@scylladb.com>

When a direct write does need the sleepable tail - an unstable reply
requiring a COMMIT, or writes to resend - it still goes through nfsiod.
For an asynchronous request the submitting task is a better place to run
it: nfs_direct_write_finish() only submits further RPC calls, it never
waits for them, so it is safe from task_work, and the submitter is about
to return to userspace anyway.  That removes the workqueue wakeup.

Record the submitting task on the dreq and prefer task_work_add() over
queue_work(), falling back to nfsiod if the task is on its way out.

aio is deliberately left on nfsiod.  task_work_add() must use TWA_SIGNAL
to break the TASK_INTERRUPTIBLE sleep in read_events(), and
io_getevents() turns a pending TIF_NOTIFY_SIGNAL into -EINTR, so aio
would see a spurious error on every completion.  io_uring drains
task_work in its own wait loop and has no such problem.  Kernel threads
and io-wq workers are excluded as well, since they need not reach the
exit-to-user work loop.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 fs/nfs/direct.c   | 51 ++++++++++++++++++++++++++++++++++++++++++++++-
 fs/nfs/internal.h |  2 ++
 2 files changed, 52 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/direct.c b/fs/nfs/direct.c
index 9531bb1a00b8b..736af5cf2f6eb 100644
--- a/fs/nfs/direct.c
+++ b/fs/nfs/direct.c
@@ -45,10 +45,11 @@
 #include <linux/file.h>
 #include <linux/pagemap.h>
 #include <linux/kref.h>
 #include <linux/slab.h>
 #include <linux/task_io_accounting_ops.h>
+#include <linux/task_work.h>
 #include <linux/module.h>
 
 #include <linux/nfs_fs.h>
 #include <linux/nfs_page.h>
 #include <linux/sunrpc/clnt.h>
@@ -228,10 +229,12 @@ static inline struct nfs_direct_req *nfs_direct_req_alloc(void)
 static void nfs_direct_req_free(struct kref *kref)
 {
 	struct nfs_direct_req *dreq = container_of(kref, struct nfs_direct_req, kref);
 
 	pnfs_release_ds_info(&dreq->ds_cinfo, dreq->inode);
+	if (dreq->task != NULL)
+		put_task_struct(dreq->task);
 	if (dreq->l_ctx != NULL)
 		nfs_put_lock_context(dreq->l_ctx);
 	if (dreq->ctx != NULL)
 		put_nfs_open_context(dreq->ctx);
 	kmem_cache_free(nfs_direct_cachep, dreq);
@@ -240,10 +243,38 @@ static void nfs_direct_req_free(struct kref *kref)
 static void nfs_direct_req_release(struct nfs_direct_req *dreq)
 {
 	kref_put(&dreq->kref, nfs_direct_req_free);
 }
 
+/*
+ * Remember the submitting task so that the tail of the write completion can be
+ * run from task_work instead of being handed to nfsiod.  That keeps the
+ * COMMIT/resend machinery on the CPU that issued the I/O and saves a workqueue
+ * wakeup per request.
+ *
+ * task_work is only usable when the submitter will actually run it soon:
+ *
+ *  - aio is excluded because task_work_add() has to raise TIF_NOTIFY_SIGNAL to
+ *    break the io_getevents() sleep, which userspace would see as a spurious
+ *    -EINTR.  aio does not need it anyway: aio_complete_rw() can post the
+ *    event from any context.
+ *  - kernel threads and io-wq workers are excluded since they may never reach
+ *    the exit-to-user work loop.
+ *
+ * Anything else - io_uring task context in particular - drains task_work
+ * before it waits, so the completion is picked up immediately.
+ */
+static void nfs_direct_req_set_task(struct nfs_direct_req *dreq,
+				    struct kiocb *iocb)
+{
+	if (is_sync_kiocb(iocb) || (iocb->ki_flags & IOCB_AIO_RW))
+		return;
+	if (current->flags & (PF_KTHREAD | PF_IO_WORKER | PF_EXITING))
+		return;
+	dreq->task = get_task_struct(current);
+}
+
 ssize_t nfs_dreq_bytes_left(struct nfs_direct_req *dreq, loff_t offset)
 {
 	loff_t start = offset - dreq->io_start;
 	return dreq->max_count - start;
 }
@@ -766,10 +797,18 @@ static void nfs_direct_write_schedule_work(struct work_struct *work)
 	struct nfs_direct_req *dreq = container_of(work, struct nfs_direct_req, work);
 
 	nfs_direct_write_finish(dreq);
 }
 
+static void nfs_direct_write_task_work(struct callback_head *cb)
+{
+	struct nfs_direct_req *dreq = container_of(cb, struct nfs_direct_req,
+						   task_work);
+
+	nfs_direct_write_finish(dreq);
+}
+
 /*
  * Is anything still sitting on this request's commit lists?  Only called once
  * the final reference has been dropped, so the counters cannot change under us
  * and no locking is needed.
  */
@@ -801,10 +840,18 @@ static void nfs_direct_write_complete(struct nfs_direct_req *dreq)
 		nfs_zap_mapping(dreq->inode, dreq->inode->i_mapping);
 		nfs_direct_complete(dreq);
 		return;
 	}
 
+	/* Otherwise prefer the submitting task over nfsiod. */
+	if (dreq->task) {
+		init_task_work(&dreq->task_work, nfs_direct_write_task_work);
+		if (!task_work_add(dreq->task, &dreq->task_work, TWA_SIGNAL))
+			return;
+		/* The task is exiting; fall back to the workqueue. */
+	}
+
 	queue_work(nfsiod_workqueue, &dreq->work); /* Calls nfs_direct_write_schedule_work */
 }
 
 static void nfs_direct_write_completion(struct nfs_pgio_header *hdr)
 {
@@ -1061,12 +1108,14 @@ ssize_t nfs_file_direct_write(struct kiocb *iocb, struct iov_iter *iter,
 		result = PTR_ERR(l_ctx);
 		nfs_direct_req_release(dreq);
 		goto out_release;
 	}
 	dreq->l_ctx = l_ctx;
-	if (!is_sync_kiocb(iocb))
+	if (!is_sync_kiocb(iocb)) {
 		dreq->iocb = iocb;
+		nfs_direct_req_set_task(dreq, iocb);
+	}
 	pnfs_init_ds_commit_info_ops(&dreq->ds_cinfo, inode);
 
 	if (swap) {
 		requested = nfs_direct_write_schedule_iovec(dreq, iter, pos,
 							    FLUSH_STABLE);
diff --git a/fs/nfs/internal.h b/fs/nfs/internal.h
index 5af6a032f1454..a7142982d5cd6 100644
--- a/fs/nfs/internal.h
+++ b/fs/nfs/internal.h
@@ -1034,10 +1034,12 @@ struct nfs_direct_req {
 
 	/* commit state */
 	struct nfs_mds_commit_info mds_cinfo;	/* Storage for cinfo */
 	struct pnfs_ds_commit_info ds_cinfo;	/* Storage for cinfo */
 	struct work_struct	work;
+	struct callback_head	task_work;	/* completion via task_work */
+	struct task_struct	*task;		/* submitter, if task_work usable */
 	int			flags;
 	/* for write */
 #define NFS_ODIRECT_DO_COMMIT		(1)	/* an unstable reply was received */
 #define NFS_ODIRECT_RESCHED_WRITES	(2)	/* write verification failed */
 	/* for read */
-- 
2.56.1

