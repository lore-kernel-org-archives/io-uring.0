Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681692;
	b=l/pUV/FWXGwBmQN9BF5oRD0tlaVHxD5fxCpwSseoa+O0KtxKGyBwyQn1c3rV47zuVkLQ
	 DbOwRT5mBqm6qDXgCfzIASWdxh7/t5XngFW/A1NlcLXutB4FgOTsEeTe/jKqqrWJuVXOG
	 +O9CmLBtfLTQX3EPJS7nDzC5ALu1pfNjVzRAy41xWuv6v6T3n1nlkKpQNN2UKXXIe3LeV
	 Ps/HRqQ/sWl3UEtPs2PgMHTP6XD3j/A663L7DRWwFXjCDbDa3h+2GyomfiR1F+ECMlZvO
	 Dpjis6qEkGFkq4s+3W30eazUlA+qj4XAkl8+MoY4RsiYh/RE5XvWVxGBNUIuYQUGfrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+UGLwwGREw5CAxasKjo+5KK9CpSJUgpTvkwC28pLwno=;
	b=2Pl2xzMBIlDF2+wW4le1Hagyp8QhgxM6baN2+cl/P6O2aM6Jjw40kgIXkHy+d4fUqT5i
	 L/m+Lvbp9FQyVKICPhtsw94Wo0CKE3mgJga/7Ln4ym5+jOeH7vxrOrjtcPRSjTcx7yebv
	 kwL52vRH06Ui3gb64+DXEIDMW6QBFxvRMoCrWjMYt04TO4nqmfXyLgY2xHyN42EOSOtrT
	 en7lfbDSyl58qBNmqMHjVze4xRSpwqqYBHU3HPsq2YOdxX0tkRdnV4Hb9fpX1jJU3khez
	 SHDBg71HluOL30lRRURtzu8gP9T9fRWKVVUFoJR8WL5DKPav+PoIjIXLaFuVaU0HEeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tVEDwiZu;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04DD9606A32F
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 22:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04DD9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tVEDwiZu
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8503699eec.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 14:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796681691; x=1797286491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+UGLwwGREw5CAxasKjo+5KK9CpSJUgpTvkwC28pLwno=;
        b=tVEDwiZub+So1vCgxhjYeaxcjhZixmkR1sWapGnut7G912yWBvf9wX0fOD23AtGTJL
         OWb+ifhtKLI4y92Euy59AGX12Of1ypTGL/F0gPP5FiVF4fDPkrJxBNJgWIArssUd0XEv
         7xW+d2LUPPtvOIiCZK977wvBUTtcn8gyVD5dnIkDKfovXlal4Ib1L2v6lI67WQFVRNYZ
         8ynvH2DDzLe1oLECFkzaOBHRAlAqc/KVq17jQOe5f0jI3xd35VwIrK93XoWLP+QOkgII
         7aErtUXan3+sRGrj4FAgA4/nAe2maSc4LfbaYORANDBUWd0NLFW7696FM2aOrBoKazEO
         sEJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681691; x=1797286491;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+UGLwwGREw5CAxasKjo+5KK9CpSJUgpTvkwC28pLwno=;
        b=vXLYK2IOtNfq15t8SuWaG6D8bcA79yNUCkBzoEc5FhYjavFTdJGXqP+SOduRiUcm6G
         yz/Yw9Ac5LxBvpesBG6R+cudoT1IDqZ1i1Xb1iH6nZO54IL9J9x/kZFEt4HJcWnrM0mQ
         Sr/sx8F9JkRXS/Tzw4TBIbgdZ2BKoOBRrB0Ucgv77K+HXaRhBTz+hd/WHVTw04kffGRn
         srGLi9zLXezAF2FrDuOPw74UHp+yLxMSxx78qIoP0l2svSgvAGCB79QiYDjrH91a3tps
         oJ85K4hp/3az30NeA641JXT2zfEPZj+SnxhdUBpCjGCZUPYeOjHyyYdJOOJbD4cbtN8L
         3hBg==
X-Gm-Message-State: AB4q+uHYsrliR1r3f2w+VRP5myCHVIQl861DKRsJ1oqkvKXR50JIEhFp
	W52geqb7XDxq70ABeGFKV2kwMMW+fV5guRvvsduP7aQlobpYJ6sqyJIpixaz2KL0Zg9w/Wxk4U5
	DqeHudPo=
X-Gm-Gg: AZFdTZfg767hnrQTzucafFCnGmDoNV609MjQMax1tVstOJkY9hLnEmWClHrAZGaqFvR
	BEsFsk9ysPyvK+BkixE9dfmRriErU9LetweoXMEUAtHj9whfs8FsPNVUv/IFjQuaRoclruKvGvw
	TtmTp77pQvOx/U4SejuTDxDrpudKh5O6hqGdku9C52mAmCRQ3tEjuWp2SYC6VJ5922SalUB8Pv/
	GHLvJ2qyxzTe0Y4EOM/ft7zggI47OZSpCM+OhHQ77NDYkz5WhOpvhylQLG7sttSR4QlKHPCYdBw
	DyODQG4x9f8Un+S2QIHDLXsrMui2Sr8DwumiF8yRfTM5EJNU7SuPma7Rotv+Ge05DGfc3gBwXQD
	Plt7qY4KXIwmJeo7XFoqiwJvCCsSb+DFEk8B5YsG3ZghH8cxb4coO+oO0uchTaWg61qLqg04wNO
	s+kqqv0zRZaVDCWDNcUjg6ThfPYuXKmetrpHADC3BxHWIw4IQTCRUa065Py9wfAagrTtlXi3mQp
	pPksnznndshpsZedXslRWxiT7K8tHYsjgyJ84eHxh1u8VbZTr8bWgk9PkApPLIebL6lxMOFg7hi
	W0mtVJZFfsDvtACFq+7fjrJLCEGnpY+/FmCDqrM/yUl6c1CPpY5BsjqMrIRo5K1MBqO7jATFZ0f
	t5BHgZ6TLxMrl1cTW7VK61xIBksDxdo200/4=
X-Received: by 2002:a05:7301:907:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-38751fc90e6mr12797992eec.2.1796681690945;
        Mon, 07 Dec 2026 14:14:50 -0800 (PST)
Received: from m5pro ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm50235987eec.19.2026.12.07.14.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 3/5] io_uring: set up the wait argument in the wait slow path
Date: Mon,  7 Dec 2026 15:13:09 -0700
Message-ID: <20261207221437.311540-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261207221437.311540-1-axboe@kernel.dk>
References: <20261207221437.311540-1-axboe@kernel.dk>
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

io_uring_enter() zeroes and fills an ext_arg on its stack for every
GETEVENTS call, including the common submit-and-wait where the
completions are already there and io_cqring_wait() returns right away.

Pass argp and argsz to io_cqring_wait() instead and have the slow path
set up the ext_arg. With IORING_ENTER_EXT_ARG set, the argument is
validated whether we end up waiting or not, as before, by taking the
slow path unconditionally. That now happens after the task_work and
overflow checks rather than before, which only changes which error is
returned for a bad argument from a task that isn't allowed to wait.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 12 ++++--------
 io_uring/wait.c     | 34 +++++++++++++++++++++++-----------
 io_uring/wait.h     |  4 +++-
 3 files changed, 30 insertions(+), 20 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index ebbdbff38109..458c35327e47 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2788,8 +2788,8 @@ static int io_validate_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 	return 0;
 }
 
-static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
-			  const void __user *argp, struct ext_arg *ext_arg)
+int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
+		   const void __user *argp, struct ext_arg *ext_arg)
 {
 	const struct io_uring_getevents_arg __user *uarg = argp;
 	struct io_uring_getevents_arg arg;
@@ -2982,12 +2982,8 @@ SYSCALL_DEFINE6(io_uring_enter, unsigned int, fd, u32, to_submit,
 				ret2 = io_iopoll_check(ctx, min_complete);
 			mutex_unlock(&ctx->uring_lock);
 		} else {
-			struct ext_arg ext_arg = { .argsz = argsz };
-
-			ret2 = io_get_ext_arg(ctx, flags, argp, &ext_arg);
-			if (likely(!ret2))
-				ret2 = io_cqring_wait(ctx, min_complete, flags,
-						      &ext_arg);
+			ret2 = io_cqring_wait(ctx, min_complete, flags, argp,
+					      argsz);
 		}
 
 		if (!ret) {
diff --git a/io_uring/wait.c b/io_uring/wait.c
index 8214c0c3d21c..48ff754fb87e 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -209,13 +209,21 @@ static inline int io_cqring_wait_schedule(struct io_ring_ctx *ctx,
 }
 
 static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
-				     u32 flags, struct ext_arg *ext_arg)
+				     u32 flags, const void __user *argp,
+				     size_t argsz)
 {
+	struct ext_arg ext_arg = { .argsz = argsz };
 	struct io_rings *rings = ctx->rings;
 	struct io_wait_queue iowq;
 	ktime_t start_time;
 	int ret, nr_wait;
 
+	ret = io_get_ext_arg(ctx, flags, argp, &ext_arg);
+	if (unlikely(ret))
+		return ret;
+	if (READ_ONCE(rings->cq.tail) - READ_ONCE(rings->cq.head) >= min_events)
+		return 0;
+
 	init_waitqueue_func_entry(&iowq.wq, io_wake_function);
 	iowq.wq.private = current;
 	INIT_LIST_HEAD(&iowq.wq.entry);
@@ -225,12 +233,12 @@ static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
 	nr_wait = (int) iowq.cq_tail - READ_ONCE(rings->cq.tail);
 	iowq.nr_timeouts = atomic_read(&ctx->cq_timeouts);
 	iowq.hit_timeout = 0;
-	iowq.min_timeout = ext_arg->min_time;
+	iowq.min_timeout = ext_arg.min_time;
 	iowq.timeout = KTIME_MAX;
 	start_time = io_get_time(ctx);
 
-	if (ext_arg->ts_set) {
-		iowq.timeout = timespec64_to_ktime(ext_arg->ts);
+	if (ext_arg.ts_set) {
+		iowq.timeout = timespec64_to_ktime(ext_arg.ts);
 		if (flags & IORING_ENTER_ABS_TIMER)
 			iowq.timeout = timens_ktime_to_host(ctx->clockid,
 							    iowq.timeout);
@@ -238,14 +246,14 @@ static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
 			iowq.timeout = ktime_add(iowq.timeout, start_time);
 	}
 
-	if (ext_arg->sig) {
+	if (ext_arg.sig) {
 #ifdef CONFIG_COMPAT
 		if (in_compat_syscall())
-			ret = set_compat_user_sigmask((const compat_sigset_t __user *)ext_arg->sig,
-						      ext_arg->argsz);
+			ret = set_compat_user_sigmask((const compat_sigset_t __user *)ext_arg.sig,
+						      ext_arg.argsz);
 		else
 #endif
-			ret = set_user_sigmask(ext_arg->sig, ext_arg->argsz);
+			ret = set_user_sigmask(ext_arg.sig, ext_arg.argsz);
 
 		if (ret)
 			return ret;
@@ -264,7 +272,7 @@ static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
 							TASK_INTERRUPTIBLE);
 		}
 
-		ret = io_cqring_wait_schedule(ctx, &iowq, ext_arg, start_time);
+		ret = io_cqring_wait_schedule(ctx, &iowq, &ext_arg, start_time);
 		__set_current_state(TASK_RUNNING);
 		atomic_set(&ctx->cq_wait_nr, IO_CQ_WAKE_INIT);
 
@@ -338,7 +346,7 @@ static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
  * submitter task, which io_allowed_run_tw() ensures is the waiting task.
  */
 int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
-		   struct ext_arg *ext_arg)
+		   const void __user *argp, size_t argsz)
 {
 	struct io_rings *rings;
 
@@ -354,10 +362,14 @@ int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
 	if (unlikely(test_bit(IO_CHECK_CQ_OVERFLOW_BIT, &ctx->check_cq)))
 		io_cqring_do_overflow_flush(ctx);
 
+	/* An extended argument is validated whether we wait or not */
+	if (unlikely(flags & IORING_ENTER_EXT_ARG))
+		return __io_cqring_wait(ctx, min_events, flags, argp, argsz);
+
 	/* Common for submit-and-wait: don't set up wait state if we're done */
 	rings = ctx->rings;
 	if (READ_ONCE(rings->cq.tail) - READ_ONCE(rings->cq.head) >= min_events)
 		return 0;
 
-	return __io_cqring_wait(ctx, min_events, flags, ext_arg);
+	return __io_cqring_wait(ctx, min_events, flags, argp, argsz);
 }
diff --git a/io_uring/wait.h b/io_uring/wait.h
index eb5ae8a6fc94..3c24164fb46a 100644
--- a/io_uring/wait.h
+++ b/io_uring/wait.h
@@ -38,8 +38,10 @@ struct ext_arg {
 	bool iowait;
 };
 
+int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
+		   const void __user *argp, struct ext_arg *ext_arg);
 int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
-		   struct ext_arg *ext_arg);
+		   const void __user *argp, size_t argsz);
 int io_run_task_work_sig(struct io_ring_ctx *ctx);
 void io_cqring_do_overflow_flush(struct io_ring_ctx *ctx);
 void io_cqring_overflow_flush_locked(struct io_ring_ctx *ctx);
-- 
2.55.0

