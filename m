Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930935;
	b=oZ6KL4Fgnsb5qY5CDKBbaUgI16MVgpAcugZHV4kxequ9XS6neAxYZZCN+dopoJwzE5oD
	 NoOFZHyJ0h4SWPwOZWRsbqGQXCOBNRtIjBgNLofudN/XRsQhiab5vlhypGqXiCZn+MCIe
	 JpF3J2p0a2Hvovdfg6MjAAH3oauyyW/plDFMfX5r29eIZOuFtm7BGpGUvvZZleMZizZa7
	 boZ5210GhRWQvgCprYbRYNHKuGGBjUhS8dtRTM5wUoVSVPwh4dJxwZ3hqW3TFhjKLs+ey
	 gnxo99x+SjNC3iyzTYsL17iYgCCIuSrBdXKgyQKKFnhsYW10STjYNTtbqglSB/XCWPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=MYte5NuGhNev6eQw1/58t8YpcruOty0r4dz0a2NZSVY=;
	b=FPytyZmEiEFFyOhshf5yg5gQAd9c42G+mJdkbdnElH1bZqfOoBWoZEBbWoGbtxUvnoIM
	 z1vQIesDtzxZSDQnFOx+6ThokgX7ua9/XZM5oJBuDkDZUmy0rB3aBpQl5ddOEp/m1QiM0
	 Ep+IpPL7+9o7+4Euf8dzGTKXT1+PIoeuwNgzDRVvr9hCnhiz9VLwxxYY4CZvYf50KOZLY
	 irLopkceBY5Q8LBbDQeMy+/4YiHZa5IjXJ7KGCg3bSvCeApuK1c/zh4nRuwayW30hdA2p
	 kq2ZWtNvvPl2+fqQ2fOk41CBCg/8dFNZRff81fpJ8rCoIhlB2YGrA2LWS0ORAIt+/fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEhzCAFS;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5985060A3824
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 19:28:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5985060A3824
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEhzCAFS
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-46556b9e02cso9901fac.1
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 11:28:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796930934; x=1797535734; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYte5NuGhNev6eQw1/58t8YpcruOty0r4dz0a2NZSVY=;
        b=nEhzCAFSg4tv11OSMU1sK7hDj5qAryjlJIf338bonVA6O1PUMX17hVEBErpxoFtSDQ
         u99tsucHOFaV8ciedUSlYAjwji/Ln6Ke5k0xkfhdIQVzAWrfxAocpbjVqTR43VHfEZQf
         zw1dbc0xnNi2Bcsh1NoqQK8OueEoIpZQOjakjQJJV99rPVI6k9YFrdN+PTbZQ0LuGzSJ
         Vd3IwcNByhLSRvyXhm6a1P6qxxyHOq8z557RvBrfbKRcjsQxucp2dpgXXHBnjvwKnezx
         YoWRHoslmr2FZidnV3YH44BR8WDjsoMVKaEPbohhc6a9Lda/vFTY0eXvavYQEEwo4NdM
         J73w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930934; x=1797535734;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MYte5NuGhNev6eQw1/58t8YpcruOty0r4dz0a2NZSVY=;
        b=GrTukGrLi0oAVXHObHHlKbSZPgNgQK3q6JwDpq4hkbZzwsjmbw1QmsUVIhcCFePOOv
         AeF+WJq+NFso7qORtQssKXl6pj5OwD4Cd1P07K/l+sRtBwluER2UPLIeidksd7sm11lZ
         s4LYT4dOpdSNpe0KidsBaW8xzf8xZGMnX1cnPE5md10FYXnkMP9Ym9KiyPnDKgawYgWF
         ABs0Bm29uOpkED8oSnG6Lnu6bU5WTkdVGEgJ40T8+PBv/Rfjq9J/+Ts3KFY7mgSEKkuQ
         nNF+VWu/a9NeFpffm4qv1gt9A1+pFUnrn2lz2U0X5vs7FcpsMaQFucnpPsLHmjK3L8NS
         o7Cg==
X-Forwarded-Encrypted: i=1; AL+hErGMAL+PQebvYCl63yUb46mB3nEZGqXme1Qj9+L8yFRKmC1wxUxsK6NrFv8qbZZV1HxgmgPNwUZpXw==@vger.kernel.org
X-Gm-Message-State: AB4q+uH2AHMZb2Rs2ygpcr1vgiqtTBwDdeVx8Qmo6i6T9cQLDyzfnIOs
	7diOjtHoTvredihYKpiiMx2+uIZbzilWsi7xXQghU+nkCjed5Z74Owuw
X-Gm-Gg: AZFdTZcl/UI1RLqvJfsvF60hqCpv3oW/NVKc3KXzFlqIsCP0ukhSJ2j7ZRCIbQrDehw
	AUtnJsYW93awH1w4CjE8SRQ29/LQtNYgUCUF1mKz3fMiqVxlar9mZm7JKq6h+80ywHeHdaBTZAm
	JR+m4QL5oONBpa6DAIqlENyupJNbIDL9KXe3ZqZ1w/SPg+r6DbxHxQ3cYfB6f8OalnK4rwhnGQ7
	K5sk/jvc7mlioeS+TbTCoKcwgbSginzaKSYEBgKkM+2+yf3on2nB8DZgS+D9VAz6sIHIcF9v8Vw
	5CSQGd4fALqhlHuAje9nzA3p2/chkb224WCKrzEJXFZb9l9tIwpVOkwEmP7wFXkVh5Q86Au54WG
	LLn3l+fuiTq01fhspfBVJuMKxmD2EQaCRxCJkRBD5kMlShXOv3licjyQjl7HJYjRlt9j5bOxJGK
	MPKvsJLgvxVVn7ZWh3/pliBLnFhE3vE/SdRteBdA7xa2RSCyAV3n0KBwfXZwDUtd6vFz6tgWNoA
	eCV6WRdYlgl+wPgXWS2tizv8ah8Ij7hJ7NUPoum+bD/2AUxSU/NB1nYQpFMhEq2aWoluhZXGldE
	oOU7+uHIrVGKohhg9AKlyFaF4Uty4m587igqO0KkLnOBE1BcI2PJz/K5SYmGtCfjb4cn/QlvrWW
	TBBT+TIKP/n0hCRVJQhY58Tss7ximJ9Xv1kDuZgRp1k625TCDaiZJGFGeelc6oWWSHkA105qtDW
	2ehtUzObW6jpj6rkaw9ubUchr6Svb6SL+N/L8cQwGr0jjIIs/DL/Kvu3cdZFQHWlsoE4QsgCnGr
	68D
X-Received: by 2002:a05:6870:6b06:b0:48f:e0f6:bd51 with SMTP id 586e51a60fabf-4f7af5dc1d3mr2655503fac.38.1796930934222;
        Thu, 10 Dec 2026 11:28:54 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fad331c452sm845fac.0.2026.12.10.11.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:53 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 10 Dec 2026 12:28:37 -0700
Subject: [PATCH v2 7/8] io_uring: allow device commands to use unbound
 workers
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-submit-serial-framed-tx-v1-v2-7-60c1edb6974d@gmail.com>
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
 John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
 Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
 Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: Jens Axboe <axboe@kernel.dk>, linux-kernel@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-serial@vger.kernel.org, 
 linux-api@vger.kernel.org, io-uring@vger.kernel.org, 
 linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-sh@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

A command that waits for a physical device can occupy a bounded worker
while unrelated file I/O waits for a worker. Let file operations opt
their blocking uring commands into the unbound pool. Keep the existing
classification for regular files, block devices and other commands.

For a linked command, the preceding request can install the fd or
populate a registered file slot. Look up the file when the command
becomes runnable and use the same file for worker selection and issue.
If the lookup fails, complete the command with -EBADF. Cancellation can
walk a link without looking up files it will never use.

Run an unhashed successor directly on the current worker only if it
belongs to the same pool. Otherwise enqueue it on its own pool.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 include/linux/fs.h  |  2 ++
 io_uring/io-wq.c    | 15 +++++++++++---
 io_uring/io_uring.c | 58 +++++++++++++++++++++++++++++++++++++----------------
 io_uring/io_uring.h |  3 ++-
 4 files changed, 57 insertions(+), 21 deletions(-)

diff --git a/include/linux/fs.h b/include/linux/fs.h
index 5b3a100aba77..9cba4d013d30 100644
--- a/include/linux/fs.h
+++ b/include/linux/fs.h
@@ -1985,6 +1985,8 @@ struct file_operations {
 #define FOP_DONTCACHE		((__force fop_flags_t)(1 << 7))
 /* Never changes and is never removed, readdir of a directory takes no lock */
 #define FOP_IMMUTABLE		((__force fop_flags_t)(1 << 8))
+/* Blocking ->uring_cmd() may wait on an external device. */
+#define FOP_URING_CMD_UNBOUND	((__force fop_flags_t)(1 << 9))
 
 /* Wrap a directory iterator that needs exclusive inode access */
 int wrap_directory_iterator(struct file *, struct dir_context *,
diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 9609ae50dbd7..717a224ec056 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -193,6 +193,15 @@ static inline struct io_wq_acct *io_wq_get_acct(struct io_worker *worker)
 	return worker->acct;
 }
 
+static bool io_worker_can_run_link(struct io_worker *worker,
+				   struct io_wq_work *work)
+{
+	unsigned int flags = atomic_read(&work->flags);
+
+	return !__io_wq_is_hashed(flags) &&
+	       io_work_get_acct(worker->wq, flags) == worker->acct;
+}
+
 static void io_worker_ref_put(struct io_wq *wq)
 {
 	if (atomic_dec_and_test(&wq->worker_refs))
@@ -679,9 +688,9 @@ static void io_worker_handle_work(struct io_wq_acct *acct,
 			kcov_remote_stop();
 			io_assign_current_work(worker, NULL);
 
-			last = io_wq_put_work(work, &linked);
+			last = io_wq_put_work(work, &linked, false);
 			work = next_hashed;
-			if (!work && linked && !io_wq_is_hashed(linked)) {
+			if (!work && linked && io_worker_can_run_link(worker, linked)) {
 				work = linked;
 				linked = NULL;
 			}
@@ -1113,7 +1122,7 @@ static void io_run_cancel(struct io_wq_work *work, struct io_wq *wq)
 
 		atomic_or(IO_WQ_WORK_CANCEL, &work->flags);
 		io_wq_submit_work(work);
-		if (io_wq_put_work(work, &linked))
+		if (io_wq_put_work(work, &linked, true))
 			io_wq_free_work(work);
 		work = linked;
 	} while (work);
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d8491f86e480..9320d3d1d6b1 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -358,20 +358,10 @@ static struct io_kiocb *__io_prep_linked_timeout(struct io_kiocb *req)
 	return req->link;
 }
 
-static void io_prep_async_work(struct io_kiocb *req)
+static void io_prep_async_work_file(struct io_kiocb *req)
 {
 	const struct io_issue_def *def = &io_issue_defs[req->opcode];
 
-	if (!(req->flags & REQ_F_CREDS)) {
-		req->flags |= REQ_F_CREDS;
-		req->creds = get_current_cred();
-	}
-
-	req->work.list.next = NULL;
-	atomic_set(&req->work.flags, 0);
-	if (req->flags & REQ_F_FORCE_ASYNC)
-		atomic_or(IO_WQ_WORK_CONCURRENT, &req->work.flags);
-
 	if (req->file && !(req->flags & REQ_F_FIXED_FILE))
 		req->flags |= io_file_get_flags(req->file);
 
@@ -385,11 +375,27 @@ static void io_prep_async_work(struct io_kiocb *req)
 		if (should_hash || (req->flags & REQ_F_IOPOLL))
 			io_wq_hash_work(&req->work, file_inode(req->file));
 	} else if (!req->file || !S_ISBLK(file_inode(req->file)->i_mode)) {
-		if (def->unbound_nonreg_file)
+		if (def->unbound_nonreg_file ||
+		    (req->file && io_is_uring_cmd(req) &&
+		     (READ_ONCE(req->file->f_op)->fop_flags & FOP_URING_CMD_UNBOUND)))
 			atomic_or(IO_WQ_WORK_UNBOUND, &req->work.flags);
 	}
 }
 
+static void io_prep_async_work(struct io_kiocb *req)
+{
+	if (!(req->flags & REQ_F_CREDS)) {
+		req->flags |= REQ_F_CREDS;
+		req->creds = get_current_cred();
+	}
+
+	req->work.list.next = NULL;
+	atomic_set(&req->work.flags, 0);
+	if (req->flags & REQ_F_FORCE_ASYNC)
+		atomic_or(IO_WQ_WORK_CONCURRENT, &req->work.flags);
+	io_prep_async_work_file(req);
+}
+
 static void io_prep_async_link(struct io_kiocb *req)
 {
 	struct io_kiocb *cur;
@@ -423,6 +429,17 @@ static __always_inline bool io_assign_file(struct io_kiocb *req,
 	return !!req->file;
 }
 
+/* Device commands need the actual file before io-wq selects a worker. */
+static bool io_prep_iowq_file(struct io_kiocb *req)
+{
+	if (io_assign_file(req, &io_issue_defs[req->opcode], 0) ||
+	    !io_is_uring_cmd(req))
+		return true;
+
+	io_req_task_queue_fail(req, -EBADF);
+	return false;
+}
+
 static void io_req_queue_iowq_tw(struct io_tw_req tw_req, io_tw_token_t tw)
 {
 	struct io_kiocb *req = tw_req.req;
@@ -456,14 +473,13 @@ void io_queue_iowq(struct io_kiocb *req)
 	/*
 	 * The file is looked up as late as possible, as it may be the result
 	 * of an earlier request of the link. This one is up now, and what kind
-	 * of work it is depends on the file. If that fails, leave the error
-	 * handling to the worker.
+	 * of work it is depends on the file.
 	 *
 	 * Not for a splice: whatever it writes to, it may wait for its input
 	 * for ever. It has to remain unbound work that isn't hashed.
 	 */
-	if (req->opcode != IORING_OP_SPLICE)
-		io_assign_file(req, &io_issue_defs[req->opcode], 0);
+	if (req->opcode != IORING_OP_SPLICE && !io_prep_iowq_file(req))
+		return;
 
 	/* init ->work of the whole link before punting */
 	io_prep_async_link(req);
@@ -1585,7 +1601,8 @@ int io_poll_issue(struct io_kiocb *req, io_tw_token_t tw)
  * hands out the next request of the link then. The caller has to make sure
  * that cancellations can find the latter before it calls io_wq_free_work().
  */
-bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked)
+bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked,
+		    bool cancel)
 {
 	struct io_kiocb *req = container_of(work, struct io_kiocb, work);
 	struct io_kiocb *nxt = NULL;
@@ -1604,6 +1621,13 @@ bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked)
 
 		mutex_lock(&ctx->uring_lock);
 		nxt = io_req_find_next(req);
+		/* A predecessor can install the command's fd or fixed file. */
+		if (nxt && !cancel && !nxt->file && io_is_uring_cmd(nxt)) {
+			if (io_prep_iowq_file(nxt))
+				io_prep_async_work_file(nxt);
+			else
+				nxt = NULL;
+		}
 		mutex_unlock(&ctx->uring_lock);
 	}
 	if (nxt)
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index c8592f4ef510..1019e30717ea 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -206,7 +206,8 @@ int io_do_iopoll(struct io_ring_ctx *ctx, bool force_nonspin);
 __cold void io_iopoll_try_reap_events(struct io_ring_ctx *ctx);
 void __io_submit_flush_completions(struct io_ring_ctx *ctx);
 
-bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked);
+bool io_wq_put_work(struct io_wq_work *work, struct io_wq_work **linked,
+		    bool cancel);
 void io_wq_free_work(struct io_wq_work *work);
 void io_wq_submit_work(struct io_wq_work *work);
 

-- 
2.53.0

