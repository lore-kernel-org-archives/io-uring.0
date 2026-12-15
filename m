Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797305242;
	b=KiASFbRWR2wfPrT5woR3ath5BkKTVtjU/7LYRLQ0VscbKzjqeCpd1tSod8PZQKOpr5qm
	 pDQmyX1NnUAj0qt0zyxH2z/RTl9DVq+VP/SOtlVLnAGZoatCWPCTCQ5r1+3QyhmVWuyv/
	 tRjdymRJjC5ePiDUTm3oi0QBsnxe/Ic++bKVW9E5Svh61oF7yIIrWDNcDhW70bEfhg921
	 nrdqKUjwHsPYkLkX+uUYa1aTxpvBXf7NOPEJnlyVYngB/shvY225nMlRXm0qLihCJNUCZ
	 z7pLfkkkL6iH6s7wcdYtloSmHgTORbKcyEkLSFJdpNPoKlmb8a0wmoKDf0nUmGXPpBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797305242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NC4hmMDRxrb7ZKVhQCqRBGWUFKnLEfG719Au5j1xtr8=;
	b=uWhLM5WIHivp5BSiAdFqF41AqspsSXJKONZaIBXysomN7eYdlHePgUyhqs30Fh1oE8KV
	 zi0mU28+L00/4tL1WVTmuWq8yW9oTCte6f9jrv4eMwPWaj6qnMql1vBA3Vi4QQnFqGv1c
	 w31KC3RWoXboa/BGKnUMYvgpj+5Edn2k8sK3JZmaa+lG9Zy6cg8dHCQzaww/yKchjYIrX
	 hcqakgUg7xWkMF5bb1lUBQiGalOFrK6bR2jbFfYswInPwQU+vGpf5RDm1XuUCHJmaVJF7
	 MV4clXjf8W88DMz6sI93iYQO0DzPgiO1VmAtK3FJkF6d7gS7u9XSNPzJu1oN3Lh1UnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=K4yVLOLv;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9862D606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 03:27:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9862D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=K4yVLOLv
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f4f5bf835dso2243605ad.1
        for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 19:27:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797305241; x=1797910041; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NC4hmMDRxrb7ZKVhQCqRBGWUFKnLEfG719Au5j1xtr8=;
        b=K4yVLOLvIAK2tlma/82gP/6Tkr4oKjAG31RrpLp0izTiREHp7C+j31qNJZtqQ5xdFz
         oLbwbdjYV+96X/SO9JLRLv2A4rUJiSAxhE7s8QqF0FT4lMga5dKdsmm84mTawMWPaeSO
         RXTS/s1v9p1tdAE5lu7VwoYO3ppEmebzWECQRi375kigewtmYnQMZqcyaWuPhfQwmLAO
         NlZ+b77pIqgLwWw+Jn9cfLpm71rx/MMLhwzssnu6QpO5mkctaKYZCF46C8PgxgXaOupT
         dOjoZLiVg987BMjsyE9+jXEIXUExIbypaGXKCyWLLxWR3V//l1b5yZFgkyWmYKwEdjTE
         9W5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797305241; x=1797910041;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NC4hmMDRxrb7ZKVhQCqRBGWUFKnLEfG719Au5j1xtr8=;
        b=ZN5Ur0uesRtl/pfhdulBTDk4alUYwoKpI65Higj2CBGpKw07hmbAuRVMPs8zzsJbNA
         BPtU98lZo4a0Xt/iAXyG1KaQomxVof5X9/Yg1g+pfZz9P3Z0fLIDb5dMYVzJtu4wMgNh
         7klPbmsOWEOGzJX8ADaZ4WW1ELhcCXitZUIK5T0pNVQBCeCY3FSdCxTl2z1ycL1IAQ7b
         OQvzi+KXwjeOsVFhugeUBhGfuqAqGhIfAffP92uOXrID2In8CXqNXjQwGLjggBV3mi9p
         LVNfg0/wRuz6Hg99+kn28s6MDm1pXY0JFWjCuezAIEXb3mfnXj9JUsgSWNPOjiG1M8qy
         YlvA==
X-Gm-Message-State: AB4q+uEG3uuBcEuZbiel98VJVz5yvc6M7M1NL+vHBhfvWJoiBHu4Bn3m
	n63pbCbEb5eSNA2Mfl7HP9Ge3nb3uMIfPIzn4eXusSRBMbo4CskhWkxP8kn7hajxj4pHOz5EEqU
	nxCxXPNY=
X-Gm-Gg: AZFdTZdMELay7LBemXufrAedJffv5ELxe8j3uqKvH74UNXjyntkiTF55IDwsq2FqVjD
	n0UPhn1cHnKRVGn3orktAPvj4qlvL21mf69hFoZJ83dD2Bh8dA7lxW16Gb/wuIU9TnI2CKowfX/
	KD17XPoLfmy8BIfUIQh5P9aRqSGEIUHd0/qzzyJ5n4s2Lr3HA8MrjA/w40QMf6T24IXGWv+0gYk
	rN+IIxRWu2Eu0WsvaxRFuvpQeae5hKPYHyUEfAv8nFMqA+nPWNVRao5Gis4dcDH3FBJqWMjLnis
	0B15zzTBxaG+HcopNhkjm1OGSx19H13pmRU3ghaH5RfZ3Qktn7R1cgdBhh7uQmzXiW8lFbve+ED
	DfLE1sa1Q78vBPZa5d9A3RGbtbcwGjUkmysCY0+Ud+IeEnag7NqQkW6pw7rMAvDI12zs2NjhF1X
	BIqlCTyHlfwGgBhWWrpTfybRuhiCjz3faetyZzYdhBEq9gctqpthq7swLKMS+9a5a1nhACutgVZ
	LV/uKJ02NPoxirjETilDHo0Ej1CC+F5wrRgiEUgHQ0UOyUUaKSKHQl9yhQp/B5Qdb1hIIwtH3w1
	0bymV4MLuoSKLrVFsr5i6H/pJuDTItGuB2pcQrvy7+SH3UHwSR+a+FnNCau15Us46oHt64vRzt4
	fopLF+/0tBNcy928zNA86WJzeXvIbCsGCkDM=
X-Received: by 2002:a17:902:f607:b0:2ef:e36f:c51b with SMTP id d9443c01a7336-2f5046b5b25mr7382685ad.48.1797305240742;
        Mon, 14 Dec 2026 19:27:20 -0800 (PST)
Received: from m5pro ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9cad1sm3497675ad.48.2026.12.14.19.27.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 19:27:19 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 3/3] io_uring/waitid: add multishot support
Date: Mon, 14 Dec 2026 20:25:58 -0700
Message-ID: <20261215032705.1249856-4-axboe@kernel.dk>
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

A waitid request completes when a child changes state, and must be
submitted again to hear about the next one. Add IORING_WAITID_MULTISHOT
which keeps the request armed and posts a CQE for each child, with
IORING_CQE_F_MORE set while it remains armed. The request terminates on
error, including -ECHILD when there are no children left.

Multishot has no single place to store a siginfo, so the child state is
passed back in one of two ways:

- IORING_WAITID_CQE32 puts it in the second half of a 32b CQE, as a
  struct io_uring_waitid_info. This works for single shot as well.

- With IOSQE_BUFFER_SELECT, a siginfo_t is stored in a provided buffer.

Finding a child that changed state means looking at all children until
one is found, which is slow for a task that has many. A multishot
request notes which child it was woken for and reaps that one by pid.
All children are only looked at when the request is first armed, or if
more children changed state between two task_work runs than there was
room to note.

The multishot state is allocated separately, a request that isn't
multishot doesn't grow.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 include/uapi/linux/io_uring.h |  29 ++
 io_uring/opdef.c              |   2 +
 io_uring/waitid.c             | 519 ++++++++++++++++++++++++++++++++--
 io_uring/waitid.h             |   1 +
 4 files changed, 534 insertions(+), 17 deletions(-)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index cf1afd11bb87..3c3a81244b48 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -342,6 +342,35 @@ enum io_uring_op {
  */
 #define IORING_FSYNC_DATASYNC	(1U << 0)
 
+/*
+ * sqe->waitid_flags
+ *
+ * IORING_WAITID_MULTISHOT	Stay armed and post a CQE for every child that
+ *				changes state, with IORING_CQE_F_MORE set while
+ *				armed. cqe->res is the size of the child state
+ *				passed back, which goes either in the CQE with
+ *				IORING_WAITID_CQE32, or as a siginfo_t in a
+ *				provided buffer with IOSQE_BUFFER_SELECT.
+ *				sqe->addr2 must not be set. Terminates on
+ *				error, including -ECHILD when there are no
+ *				children left and -ENOBUFS when out of buffers.
+ *				WNOWAIT is not supported.
+ * IORING_WAITID_CQE32		Pass back the child state in cqe->big_cqe as a
+ *				struct io_uring_waitid_info. Needs a ring with
+ *				IORING_SETUP_CQE32 or IORING_SETUP_CQE_MIXED,
+ *				and sqe->addr2 must not be set. For single
+ *				shot, ->pid is 0 if WNOHANG found no child.
+ */
+#define IORING_WAITID_MULTISHOT		(1U << 0)
+#define IORING_WAITID_CQE32		(1U << 1)
+
+struct io_uring_waitid_info {
+	__u32	pid;
+	__u32	uid;
+	__s32	status;
+	__s32	code;
+};
+
 /*
  * sqe->timeout_flags
  *
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index cf3aa2242cd7..533ba187d80f 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -461,6 +461,7 @@ const struct io_issue_def io_issue_defs[] = {
 		.issue			= io_read_mshot,
 	},
 	[IORING_OP_WAITID] = {
+		.buffer_select		= 1,
 		.async_size		= sizeof(struct io_waitid_async),
 		.prep			= io_waitid_prep,
 		.issue			= io_waitid,
@@ -800,6 +801,7 @@ const struct io_cold_def io_cold_defs[] = {
 	},
 	[IORING_OP_WAITID] = {
 		.name			= "WAITID",
+		.cleanup		= io_waitid_cleanup,
 	},
 	[IORING_OP_FUTEX_WAIT] = {
 		.name			= "FUTEX_WAIT",
diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 883384e64df3..e01511c8268e 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -9,12 +9,15 @@
 #include <linux/compat.h>
 #include <linux/hash.h>
 #include <linux/io_uring.h>
+#include <linux/sched/signal.h>
+#include <linux/sched/task.h>
 
 #include <uapi/linux/io_uring.h>
 #include <uapi/linux/wait.h>
 
 #include "io_uring.h"
 #include "cancel.h"
+#include "kbuf.h"
 #include "waitid.h"
 #include "../kernel/exit.h"
 
@@ -30,11 +33,40 @@ struct io_waitid {
 	int options;
 	atomic_t refs;
 	struct wait_queue_head *head;
-	struct siginfo __user *infop;
+	union {
+		struct siginfo __user *infop;
+		/* multishot has no infop */
+		struct io_waitid_mshot *ms;
+	};
 	struct waitid_info info;
+	unsigned int flags;
+	u16 buf_group;
 	bool hashed;
 };
 
+/* how many woken children multishot keeps track of, grown on demand */
+#define IO_WAITID_MIN_WOKEN	256U
+#define IO_WAITID_MAX_WOKEN	65536U
+
+/*
+ * Multishot notes which children it was woken for, so that they can be reaped
+ * by pid rather than by looking at all children. Wakeups add to ->woken,
+ * task_work swaps that with ->reap and reaps those. ->scan is set if all
+ * children must be looked at, ->dropped is how many didn't fit in ->woken.
+ * Protected by the waitqueue lock, except for ->reap.
+ */
+struct io_waitid_mshot {
+	struct pid **woken;
+	struct pid **reap;
+	struct pid **mem;
+	unsigned int nr_woken;
+	unsigned int max_woken;
+	unsigned int dropped;
+	bool scan;
+};
+
+#define IO_WAITID_FLAGS		(IORING_WAITID_MULTISHOT | IORING_WAITID_CQE32)
+
 /*
  * Requests that wait for a specific pid share a single entry on the
  * ->wait_chldexit waitqueue and are hashed on that pid, so that a child
@@ -59,6 +91,14 @@ struct io_waitid_pids {
 #define IO_WAITID_HASH_MAX_BITS	16
 
 static void io_waitid_wake(struct io_kiocb *req);
+static void io_waitid_mshot_wake(struct io_kiocb *req, struct task_struct *p);
+
+static bool io_waitid_is_mshot(struct io_kiocb *req)
+{
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+
+	return iw->flags & IORING_WAITID_MULTISHOT;
+}
 
 static struct list_head *io_waitid_pids_bucket(struct io_waitid_pids *wp,
 						struct pid *pid)
@@ -88,6 +128,11 @@ static int io_waitid_pids_wake(struct wait_queue_entry *wait,
 			continue;
 		if (!pid_child_should_wake(wo, p))
 			continue;
+		/* multishot stays hashed until it terminates */
+		if (io_waitid_is_mshot(iwa->req)) {
+			io_waitid_mshot_wake(iwa->req, p);
+			continue;
+		}
 		list_del_init(&wqe->entry);
 		io_waitid_wake(iwa->req);
 	}
@@ -192,6 +237,23 @@ static void io_waitid_pids_put(struct io_kiocb *req)
 	kfree(wp);
 }
 
+/* set up at prep time, must be freed for a request that is never issued too */
+void io_waitid_cleanup(struct io_kiocb *req)
+{
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+
+	if ((iw->flags & IORING_WAITID_MULTISHOT) && iw->ms) {
+		struct io_waitid_mshot *ms = iw->ms;
+		unsigned int i;
+
+		for (i = 0; i < ms->nr_woken; i++)
+			put_pid(ms->woken[i]);
+		kvfree(ms->mem);
+		kfree(ms);
+		iw->ms = NULL;
+	}
+}
+
 static void io_waitid_free(struct io_kiocb *req)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
@@ -199,6 +261,8 @@ static void io_waitid_free(struct io_kiocb *req)
 
 	if (iw->hashed)
 		io_waitid_pids_put(req);
+	io_waitid_cleanup(req);
+	io_req_clear_flags(req, REQ_F_NEED_CLEANUP);
 	put_pid(iwa->wo.wo_pid);
 	io_req_async_data_free(req);
 }
@@ -276,7 +340,22 @@ Efault:
 	goto done;
 }
 
-static int io_waitid_finish(struct io_kiocb *req, int ret)
+/* returns the flags that the CQE must be posted with */
+static u32 io_waitid_fill_cqe32(struct io_kiocb *req,
+				struct io_uring_waitid_info *wi)
+{
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+
+	wi->pid = iw->info.pid;
+	wi->uid = iw->info.uid;
+	wi->status = iw->info.status;
+	wi->code = iw->info.cause;
+	if (req->ctx->flags & IORING_SETUP_CQE_MIXED)
+		return IORING_CQE_F_32;
+	return 0;
+}
+
+static int io_waitid_finish(struct io_kiocb *req, int ret, u32 *cflags)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 	int signo = 0;
@@ -286,8 +365,15 @@ static int io_waitid_finish(struct io_kiocb *req, int ret)
 		ret = 0;
 	}
 
-	if (!io_waitid_copy_si(req, iw->infop, signo))
+	if (!ret && (iw->flags & IORING_WAITID_CQE32)) {
+		struct io_uring_waitid_info wi;
+
+		/* ->pid is 0 if WNOHANG didn't find anything */
+		*cflags = io_waitid_fill_cqe32(req, &wi);
+		memcpy(&req->big_cqe, &wi, sizeof(wi));
+	} else if (!io_waitid_copy_si(req, iw->infop, signo)) {
 		ret = -EFAULT;
+	}
 	io_waitid_free(req);
 	return ret;
 }
@@ -308,7 +394,7 @@ static void io_waitid_remove_wq(struct io_kiocb *req)
 	}
 }
 
-static void io_waitid_complete(struct io_kiocb *req, int ret)
+static void io_waitid_complete(struct io_kiocb *req, int ret, u32 cflags)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 
@@ -320,13 +406,14 @@ static void io_waitid_complete(struct io_kiocb *req, int ret)
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
 
-	if (ret != -ECANCELED)
-		ret = io_waitid_finish(req, ret);
+	/* multishot has already copied out whatever it's completing with */
+	if (ret != -ECANCELED && !(iw->flags & IORING_WAITID_MULTISHOT))
+		ret = io_waitid_finish(req, ret, &cflags);
 	else
 		io_waitid_free(req);
 	if (ret < 0)
 		req_set_fail(req);
-	io_req_set_res(req, ret, 0);
+	io_req_set_res(req, ret, cflags);
 }
 
 static bool __io_waitid_cancel(struct io_kiocb *req)
@@ -348,7 +435,7 @@ static bool __io_waitid_cancel(struct io_kiocb *req)
 	if (atomic_fetch_inc(&iw->refs) & IO_WAITID_REF_MASK)
 		return false;
 
-	io_waitid_complete(req, -ECANCELED);
+	io_waitid_complete(req, -ECANCELED, 0);
 	io_req_queue_tw_complete(req, -ECANCELED);
 	return true;
 }
@@ -384,20 +471,318 @@ static inline bool io_waitid_drop_issue_ref(struct io_kiocb *req)
 	return true;
 }
 
+static size_t io_waitid_si_len(struct io_kiocb *req)
+{
+	if (io_is_compat(req->ctx))
+		return sizeof(struct compat_siginfo);
+	return sizeof(struct siginfo);
+}
+
+enum {
+	/* nothing further to reap, request stays armed */
+	IO_WAITID_MSHOT_ARMED,
+	/* request is done, complete it with *res and *cflags */
+	IO_WAITID_MSHOT_DONE,
+};
+
+enum {
+	/* reaped a child and posted a CQE for it */
+	IO_WAITID_ONE_POSTED,
+	/* no child was ready, *res holds what __do_wait() returned */
+	IO_WAITID_ONE_NONE,
+	/* request must be terminated with *res and *cflags */
+	IO_WAITID_ONE_DONE,
+};
+
+/* reap one child, passing back its state in a 32b CQE */
+static int io_waitid_mshot_one_cqe32(struct io_kiocb *req, struct wait_opts *wo,
+				     int *res, u32 *cflags)
+{
+	struct io_uring_cqe cqe[2] = { };
+	struct io_uring_waitid_info wi;
+	int ret;
+
+	ret = __do_wait(wo);
+	if (ret <= 0) {
+		*res = ret;
+		return IO_WAITID_ONE_NONE;
+	}
+
+	*cflags = io_waitid_fill_cqe32(req, &wi);
+	*res = sizeof(wi);
+	cqe[0].res = *res;
+	cqe[0].flags = *cflags | IORING_CQE_F_MORE;
+	memcpy(&cqe[1], &wi, sizeof(wi));
+	if (io_req_post_cqe32(req, cqe))
+		return IO_WAITID_ONE_POSTED;
+
+	memcpy(&req->big_cqe, &wi, sizeof(wi));
+	return IO_WAITID_ONE_DONE;
+}
+
+/*
+ * Reap one child. With provided buffers, the buffer is peeked before reaping
+ * as a reaped child can't be put back.
+ */
+static int io_waitid_mshot_one(struct io_kiocb *req, struct wait_opts *wo,
+			       int *res, u32 *cflags)
+{
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+	size_t len = io_waitid_si_len(req);
+	struct io_br_sel sel = { };
+	struct buf_sel_arg arg = { };
+	struct iovec iov;
+	int ret;
+
+	*cflags = 0;
+	if (iw->flags & IORING_WAITID_CQE32)
+		return io_waitid_mshot_one_cqe32(req, wo, res, cflags);
+
+	arg.iovs = &iov;
+	arg.nr_iovs = 1;
+	arg.max_len = len;
+	arg.buf_group = iw->buf_group;
+	ret = io_buffers_peek(req, &arg, &sel);
+	if (ret != 1) {
+		*res = ret == -EFAULT ? ret : -ENOBUFS;
+		return IO_WAITID_ONE_DONE;
+	}
+	if (iov.iov_len < len) {
+		io_kbuf_recycle(req, sel.buf_list, 0);
+		*res = -ENOBUFS;
+		return IO_WAITID_ONE_DONE;
+	}
+
+	ret = __do_wait(wo);
+	if (ret <= 0) {
+		io_kbuf_recycle(req, sel.buf_list, 0);
+		*res = ret;
+		return IO_WAITID_ONE_NONE;
+	}
+
+	if (!io_waitid_copy_si(req, iov.iov_base, SIGCHLD)) {
+		io_kbuf_recycle(req, sel.buf_list, 0);
+		*res = -EFAULT;
+		return IO_WAITID_ONE_DONE;
+	}
+
+	*res = len;
+	*cflags = io_put_kbuf(req, len, sel.buf_list);
+	/* if the CQ ring is full, the final CQE reports this child */
+	if (io_req_post_cqe(req, *res, *cflags | IORING_CQE_F_MORE))
+		return IO_WAITID_ONE_POSTED;
+	return IO_WAITID_ONE_DONE;
+}
+
+/*
+ * Reap the child that a wakeup told us about. Must not modify the wait_opts
+ * of the request, io_waitid_wait() may be looking at those.
+ */
+static int io_waitid_mshot_pid(struct io_kiocb *req, struct pid *pid, int *res,
+			       u32 *cflags)
+{
+	struct io_waitid_async *iwa = req->async_data;
+	struct wait_opts wo = {
+		.wo_type	= PIDTYPE_PID,
+		.wo_pid		= pid,
+		.wo_flags	= iwa->wo.wo_flags,
+		.wo_info	= iwa->wo.wo_info,
+	};
+
+	return io_waitid_mshot_one(req, &wo, res, cflags);
+}
+
+/*
+ * Cheap check for nothing being left to wait for. Unlike __do_wait(), this
+ * doesn't notice if only children that the wait options exclude are left.
+ */
+static bool io_waitid_no_children(struct wait_opts *wo)
+{
+	struct task_struct *tsk = current;
+	bool ret = true;
+
+	if (wo->wo_type < PIDTYPE_MAX)
+		return !wo->wo_pid || !pid_has_task(wo->wo_pid, wo->wo_type);
+
+	read_lock(&tasklist_lock);
+	do {
+		if (!list_empty(&tsk->children) || !list_empty(&tsk->ptraced)) {
+			ret = false;
+			break;
+		}
+		if (wo->wo_flags & __WNOTHREAD)
+			break;
+	} while_each_thread(current, tsk);
+	read_unlock(&tasklist_lock);
+	return ret;
+}
+
+/* make room for a burst of the size that just overflowed ->woken */
+static void io_waitid_mshot_grow(struct io_kiocb *req, unsigned int dropped)
+{
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+	struct io_waitid_mshot *ms = iw->ms;
+	struct pid **mem, **old;
+	unsigned int max;
+
+	if (ms->max_woken >= IO_WAITID_MAX_WOKEN)
+		return;
+	dropped = min(dropped, IO_WAITID_MAX_WOKEN - ms->max_woken);
+	max = 2 * roundup_pow_of_two(ms->max_woken + dropped);
+	max = min(max, IO_WAITID_MAX_WOKEN);
+	mem = kvmalloc_array(2 * max, sizeof(struct pid *), GFP_KERNEL);
+	if (!mem)
+		return;
+
+	spin_lock_irq(&iw->head->lock);
+	memcpy(mem, ms->woken, ms->nr_woken * sizeof(struct pid *));
+	old = ms->mem;
+	ms->mem = ms->woken = mem;
+	ms->reap = mem + max;
+	ms->max_woken = max;
+	spin_unlock_irq(&iw->head->lock);
+	kvfree(old);
+}
+
+/* called with the request armed and owned, hence no wakeup can queue it */
+static int io_waitid_mshot(struct io_kiocb *req, int *res, u32 *cflags)
+{
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+	struct io_waitid_async *iwa = req->async_data;
+	struct io_waitid_mshot *ms = iw->ms;
+	int i, nr, ret, state = IO_WAITID_MSHOT_ARMED;
+	unsigned int dropped;
+	bool scan;
+
+	spin_lock_irq(&iw->head->lock);
+	swap(ms->woken, ms->reap);
+	nr = ms->nr_woken;
+	ms->nr_woken = 0;
+	scan = ms->scan;
+	ms->scan = false;
+	dropped = ms->dropped;
+	ms->dropped = 0;
+	spin_unlock_irq(&iw->head->lock);
+
+	/* nothing cheap tells if a process group has gone away, look */
+	if (iwa->wo.wo_type == PIDTYPE_PGID)
+		scan = true;
+
+	for (i = 0; i < nr; i++) {
+		struct pid *pid = ms->reap[i];
+
+		/* done by pid even if scanning, that leaves less to find */
+		if (state != IO_WAITID_MSHOT_DONE) {
+			ret = io_waitid_mshot_pid(req, pid, res, cflags);
+			if (ret == IO_WAITID_ONE_DONE)
+				state = IO_WAITID_MSHOT_DONE;
+		}
+		put_pid(pid);
+	}
+	if (state == IO_WAITID_MSHOT_DONE)
+		return state;
+	if (dropped)
+		io_waitid_mshot_grow(req, dropped);
+
+	if (!scan) {
+		if (!io_waitid_no_children(&iwa->wo))
+			return IO_WAITID_MSHOT_ARMED;
+		*res = -ECHILD;
+		*cflags = 0;
+		return IO_WAITID_MSHOT_DONE;
+	}
+
+	/* first run or overflow, look at all children */
+	do {
+		ret = io_waitid_mshot_one(req, &iwa->wo, res, cflags);
+		if (ret == IO_WAITID_ONE_DONE)
+			return IO_WAITID_MSHOT_DONE;
+		if (ret == IO_WAITID_ONE_NONE) {
+			if (*res == -ERESTARTSYS)
+				return IO_WAITID_MSHOT_ARMED;
+			/* a non-blocking pidfd implies WNOHANG, as in io_waitid() */
+			if (!*res && !(iw->options & WNOHANG))
+				*res = -EAGAIN;
+			return IO_WAITID_MSHOT_DONE;
+		}
+	} while (!need_resched());
+
+	/* not done, make sure that the scan continues on the next run */
+	spin_lock_irq(&iw->head->lock);
+	ms->scan = true;
+	spin_unlock_irq(&iw->head->lock);
+	return IO_WAITID_MSHOT_ARMED;
+}
+
+/*
+ * Drop ownership, unless more children changed state meanwhile. The waitqueue
+ * lock serializes this with io_waitid_mshot_wake().
+ */
+static bool io_waitid_mshot_release(struct io_kiocb *req)
+{
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+	struct io_waitid_mshot *ms = iw->ms;
+	bool released = false;
+
+	spin_lock_irq(&iw->head->lock);
+	if (!ms->nr_woken && !ms->scan) {
+		atomic_andnot(IO_WAITID_REF_MASK, &iw->refs);
+		released = true;
+	}
+	spin_unlock_irq(&iw->head->lock);
+	return released;
+}
+
+static void io_waitid_mshot_cb(struct io_tw_req tw_req, io_tw_token_t tw)
+{
+	struct io_kiocb *req = tw_req.req;
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+	int ret = -ECANCELED;
+	u32 cflags = 0;
+
+	if (atomic_read(&iw->refs) & IO_WAITID_CANCEL_FLAG)
+		goto done;
+
+	/* armed on the first run, and stays armed until it terminates */
+	if (!iw->head)
+		io_waitid_arm(req);
+
+	do {
+		if (io_waitid_mshot(req, &ret, &cflags) == IO_WAITID_MSHOT_DONE)
+			goto done;
+		if (io_waitid_mshot_release(req))
+			return;
+	} while (!need_resched());
+
+	/* still owned, hence no wakeup will queue this */
+	req->io_task_work.func = io_waitid_cb;
+	io_req_task_work_add(req);
+	return;
+done:
+	io_waitid_complete(req, ret, cflags);
+	io_req_task_complete(tw_req, tw);
+}
+
 static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 {
 	struct io_kiocb *req = tw_req.req;
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 	struct io_waitid_async *iwa = req->async_data;
 	struct io_ring_ctx *ctx = req->ctx;
 	int ret;
 
 	io_tw_lock(ctx, tw);
 	if (unlikely(tw.cancel)) {
-		io_waitid_complete(req, -ECANCELED);
+		io_waitid_complete(req, -ECANCELED, 0);
 		io_req_task_complete(tw_req, tw);
 		return;
 	}
 
+	if (iw->flags & IORING_WAITID_MULTISHOT) {
+		io_waitid_mshot_cb(tw_req, tw);
+		return;
+	}
+
 	ret = __do_wait(&iwa->wo);
 
 	/*
@@ -407,8 +792,6 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 	 * request.
 	 */
 	if (unlikely(ret == -ERESTARTSYS)) {
-		struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
-
 		/* Don't retry if cancel found it meanwhile */
 		ret = -ECANCELED;
 		if (!(atomic_read(&iw->refs) & IO_WAITID_CANCEL_FLAG)) {
@@ -423,10 +806,41 @@ static void io_waitid_cb(struct io_tw_req tw_req, io_tw_token_t tw)
 		}
 	}
 
-	io_waitid_complete(req, ret);
+	io_waitid_complete(req, ret, 0);
 	io_req_task_complete(tw_req, tw);
 }
 
+/* multishot stays on the waitqueue, and notes which child woke it */
+static void io_waitid_mshot_wake(struct io_kiocb *req, struct task_struct *p)
+{
+	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+	struct io_waitid_async *iwa = req->async_data;
+	struct io_waitid_mshot *ms = iw->ms;
+
+	/*
+	 * A child may change process group before task_work runs, so pgid
+	 * waiters must scan through iwa->wo rather than reap by pid. Single-pid
+	 * waiters also scan directly via do_wait_pid() in O(1), which avoids
+	 * pid refcount churn and lets __do_wait() report -ECHILD if the child
+	 * exits as a zombie while WEXITED is not set.
+	 */
+	if (iwa->wo.wo_type != PIDTYPE_MAX) {
+		ms->scan = true;
+	} else if (ms->nr_woken < ms->max_woken) {
+		ms->woken[ms->nr_woken++] = get_pid(task_pid(p));
+	} else {
+		ms->dropped++;
+		ms->scan = true;
+	}
+
+	/* if owned, io_waitid_mshot_release() will see the above */
+	if ((atomic_read(&iw->refs) & IO_WAITID_REF_MASK) ||
+	    (atomic_fetch_inc(&iw->refs) & IO_WAITID_REF_MASK))
+		return;
+	req->io_task_work.func = io_waitid_cb;
+	__io_req_task_work_add(req, IOU_F_TWQ_IN_WAKE);
+}
+
 /* called with the waitqueue lock held and the request off the waitqueue */
 static void io_waitid_wake(struct io_kiocb *req)
 {
@@ -457,6 +871,11 @@ static int io_waitid_wait(struct wait_queue_entry *wait, unsigned mode,
 	if (!pid_child_should_wake(wo, p))
 		return 0;
 
+	if (io_waitid_is_mshot(iwa->req)) {
+		io_waitid_mshot_wake(iwa->req, p);
+		return 1;
+	}
+
 	list_del_init(&wait->entry);
 	io_waitid_wake(iwa->req);
 	return 1;
@@ -465,9 +884,39 @@ static int io_waitid_wait(struct wait_queue_entry *wait, unsigned mode,
 int io_waitid_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 {
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
+	struct siginfo __user *infop;
 	struct io_waitid_async *iwa;
 
-	if (sqe->addr || sqe->buf_index || sqe->addr3 || sqe->waitid_flags)
+	BUILD_BUG_ON(sizeof(struct io_uring_waitid_info) !=
+		     sizeof(struct io_big_cqe));
+
+	if (sqe->addr || sqe->addr3)
+		return -EINVAL;
+	iw->flags = READ_ONCE(sqe->waitid_flags);
+	if (iw->flags & ~IO_WAITID_FLAGS)
+		return -EINVAL;
+	iw->options = READ_ONCE(sqe->file_index);
+	infop = u64_to_user_ptr(READ_ONCE(sqe->addr2));
+
+	if (iw->flags & IORING_WAITID_CQE32) {
+		if (!(req->ctx->flags & (IORING_SETUP_CQE32 | IORING_SETUP_CQE_MIXED)))
+			return -EINVAL;
+		if ((req->flags & REQ_F_BUFFER_SELECT) || infop)
+			return -EINVAL;
+	}
+	if (iw->flags & IORING_WAITID_MULTISHOT) {
+		/* WNOWAIT would report the same child over and over */
+		if (infop || (iw->options & WNOWAIT))
+			return -EINVAL;
+		if (!(iw->flags & IORING_WAITID_CQE32) &&
+		    !(req->flags & REQ_F_BUFFER_SELECT))
+			return -EINVAL;
+	} else if (req->flags & REQ_F_BUFFER_SELECT) {
+		return -EINVAL;
+	}
+	if (req->flags & REQ_F_BUFFER_SELECT)
+		iw->buf_group = req->buf_index;
+	else if (sqe->buf_index)
 		return -EINVAL;
 
 	iwa = io_uring_alloc_async_data(req);
@@ -475,13 +924,32 @@ int io_waitid_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 		return -ENOMEM;
 	iwa->req = req;
 	iw->hashed = false;
+	iw->infop = infop;
 
 	iw->which = READ_ONCE(sqe->len);
 	iw->upid = READ_ONCE(sqe->fd);
-	iw->options = READ_ONCE(sqe->file_index);
 	iw->head = NULL;
-	iw->infop = u64_to_user_ptr(READ_ONCE(sqe->addr2));
 	memset(&iw->info, 0, sizeof(iw->info));
+
+	/* io_waitid_cleanup() frees this if the request is never issued */
+	if (iw->flags & IORING_WAITID_MULTISHOT) {
+		struct io_waitid_mshot *ms;
+
+		iw->ms = ms = kzalloc_obj(*ms, GFP_KERNEL_ACCOUNT);
+		io_req_set_flags(req, REQ_F_NEED_CLEANUP);
+		if (!ms)
+			return -ENOMEM;
+		ms->max_woken = IO_WAITID_MIN_WOKEN;
+		ms->mem = kvmalloc_array(2 * ms->max_woken,
+					 sizeof(struct pid *),
+					 GFP_KERNEL_ACCOUNT);
+		if (!ms->mem)
+			return -ENOMEM;
+		ms->woken = ms->mem;
+		ms->reap = ms->mem + ms->max_woken;
+		/* first run must look at all children */
+		ms->scan = true;
+	}
 	return 0;
 }
 
@@ -490,6 +958,7 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_waitid *iw = io_kiocb_to_cmd(req, struct io_waitid);
 	struct io_waitid_async *iwa = req->async_data;
 	struct io_ring_ctx *ctx = req->ctx;
+	u32 cflags = 0;
 	int ret;
 
 	ret = kernel_waitid_prepare(&iwa->wo, iw->which, iw->upid, &iw->info,
@@ -504,6 +973,22 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 	 */
 	atomic_set(&iw->refs, 1);
 
+	/* multishot is driven from task_work, CQEs can't be posted from io-wq */
+	if (iw->flags & IORING_WAITID_MULTISHOT) {
+		io_ring_submit_lock(ctx, issue_flags);
+		hlist_add_head(&req->hash_node, &ctx->waitid_list);
+		init_waitqueue_func_entry(&iwa->wo.child_wait, io_waitid_wait);
+		iwa->wo.child_wait.private = req->tctx->task;
+		if (iwa->wo.wo_type == PIDTYPE_PID && iwa->wo.wo_pid)
+			iw->hashed = io_waitid_pids_get(req);
+		if (io_wq_cancel_seen(req, issue_flags))
+			atomic_or(IO_WAITID_CANCEL_FLAG, &iw->refs);
+		io_ring_submit_unlock(ctx, issue_flags);
+		req->io_task_work.func = io_waitid_cb;
+		io_req_task_work_add(req);
+		return IOU_ISSUE_SKIP_COMPLETE;
+	}
+
 	/*
 	 * Cancel must hold the ctx lock, so there's no risk of cancelation
 	 * finding us until a) we remain on the list, and b) the lock is
@@ -550,10 +1035,10 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 	/* a non-blocking pidfd implies WNOHANG, report it as waitid(2) does */
 	if (!ret && !(iw->options & WNOHANG) && (iwa->wo.wo_flags & WNOHANG))
 		ret = -EAGAIN;
-	ret = io_waitid_finish(req, ret);
+	ret = io_waitid_finish(req, ret, &cflags);
 
 	io_ring_submit_unlock(ctx, issue_flags);
 done:
-	io_req_set_res(req, ret, 0);
+	io_req_set_res(req, ret, cflags);
 	return IOU_COMPLETE;
 }
diff --git a/io_uring/waitid.h b/io_uring/waitid.h
index d5544aaf302a..172671f3086d 100644
--- a/io_uring/waitid.h
+++ b/io_uring/waitid.h
@@ -8,6 +8,7 @@ struct io_waitid_async {
 };
 
 int io_waitid_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
+void io_waitid_cleanup(struct io_kiocb *req);
 int io_waitid(struct io_kiocb *req, unsigned int issue_flags);
 int io_waitid_cancel(struct io_ring_ctx *ctx, struct io_cancel_data *cd,
 		     unsigned int issue_flags);
-- 
2.55.0

