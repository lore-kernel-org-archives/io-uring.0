Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681693;
	b=e6HKLEXCNOCpq0f8Jin9R71zEikfylkWq0XrfUBVyclCqlbctlpOQQ4ZHqHLJNjckcqz
	 WmoEizpFmfzSjrjxMYBkeDgN7BjUNamul27QbuU/j9lIx3Tq5SpNqp8k+06fbVvZtopzD
	 Sg69WMTEyyhfS4LUXK46LQ/it/DWDg72ymeNkqrKQFQpR0PfqzVhtXEhmFb8KApDfJfUb
	 +3aWPbTwO809Kj4pKISUo8Fwf3LYiAr9+nypHAFbq1LEIS6oBKMePNEkjkBGN3N9U4XmZ
	 5dEZr1sxZymJtcu5o2EtFTUzReWShaK5IW7c0cWO1yX10DqVRfU/AOPRQ48NUMLRfww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HSstYRCjjDp9JUaRxGZ0y80a+ddmGpMj2vhdzw6v4t0=;
	b=ZkaMffPTbcWbP4KqZ2z+ON++oMGCR6GGTdiaUF/eIanvf9uFpQ2/IYdZhQRcHzPiTY1Z
	 lCshnXbqAreGrNKuMSlpUKwCtD0sCRjvpH5AkLMGJ7Z0eXuAr9bJRVHuqbPJqUnS1t5hy
	 vDtE263eUA0aG1BEUHKQU2nOZ59biAdcP3vOY+Vq2fGGeR5Gkpf409qOcP05QE5DddvNA
	 8787gTtYcw7gHhZPDJ89rnOrKdEMZyAD0v35PEoI0UkGtwV0J2cBTZoPcBd02vaBhOinW
	 VR72bnwnMRlbeO3IxPxxsERN0Ib+bGLZ79QQ/Cz44VX4RLGF7ziWknbt1cxUwdo1G1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="ntkjYqq/";
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C10AC606A33C
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 22:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C10AC606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ntkjYqq/
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso8503725eec.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 14:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796681692; x=1797286492; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HSstYRCjjDp9JUaRxGZ0y80a+ddmGpMj2vhdzw6v4t0=;
        b=ntkjYqq/mOBEGhEIYOK5XYYBDQi+l8aoSnYmxZuOFwAoJWqdS8XFDlz3jf12UUv0S2
         bhZ1tRPbNQvMHhxH3hJE0c4Ws4gXQXL/0x+f74ErVaZMEd1q/LpqnE/bJ15QmAgWrDoS
         1OxBzALnOmYKp+htJrzSSBoN7CJgB6NHAQJQBSF056sA27tgslXFtupivgfwx5NJOQEz
         efW8jpMIq9seJRRv4CkWwhPScBO6AFgizXvK2tYojvEiRmuFecbtkSGTlFpq8AsCdEEx
         XIzpxgc/gC7okyNDAVdtkxfKWp1ZsvOQ8WBwd+yXLQPPvA7nbMbE805mhERr559ymC+O
         lxOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681692; x=1797286492;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HSstYRCjjDp9JUaRxGZ0y80a+ddmGpMj2vhdzw6v4t0=;
        b=2X5+wt9KnToxtqbNNq/dU+m0ieiblrkhvqHf7xkQFqxMshKgiwLn5Eft0sLDoKig2R
         0512dwJRX82G60eaGllYGlV4ChH6YkHe8HOdFgWOM472SxMJm6PpFzeEvFjWB5pjQz84
         eL6OCw5JriFtMCwRiJHa2BTFPcr3EQk7EQIlGg2jsm3ypxTcHtQqXrcE9Mpgv6jDwUop
         lg9h6MXmQTvdINWOtYOHIHaAZ+0An6iEfhneA2eFt/X0EIBpIhhRfagoH4+evgUAHGJy
         8pHLkKqEQUO4BZgrquim2GNYEdQe1Dz2nCSB4xbD2bQgs0zS2srzqMlV+HlTLrl53AIw
         x6OA==
X-Gm-Message-State: AB4q+uFmmuC8x+RBqIBjpRYtDCOWrANMe98v3qqntG/PER48NxrFR9vH
	ebdGqmtbGqDfU0goRSZHPt2sDXSTQBjd6EPLeP7nhj0VNX23dvSamEmAg7vLEHxABA0M+tlmbaK
	IvthL0zM=
X-Gm-Gg: AZFdTZfrluYW/4O852VPzdAJ749owrjY5L3lxFdh9C01s1SUBdEIbW5LjgV6wVU4PIq
	pvRbg5Heak58dmueXQzTY5B3v4c3wCLPm6mYcP5tQTR9b+brjJQ8929HlmRYhAx9fZo8js3z/VV
	xHBmo0SBOKBTd+jyCNKKGZGUGUMukJhCpUl0yIZ+lQUpMkgOcCyilHZ8iIxKP3ENNHRkdrPQrhN
	8MhRhiEH3jKzjN4HaWSNVjPvXLQN4TX85J6ek87CcndgRBnf5Sdj3h+oL35Yg5bgRibyS94V3d5
	w8Zr8BsyK/wc3OLpdrsf7YDv4EvDzVFIfDmUBIyqvq496REqwA+6n/zVGzxmuAavqMR0johTuL4
	oCXFfANzgXhU1fRYbuofmbJXKb4cqXbiPkGwBs+AholB0dQ67g75BtwW9dGJ4QuHq3oeJdVDx9E
	8hKpFOCnQpfEBkX+H1mWBP+GV1GDeAOmhnRANQnw4QX8lotW+kHXmlvyu/PhmE+ScwgLS/cckU4
	ATzqTE70k4cmC+l8NoNtwWrV2pgO6LdN7zJfEHZGR9X9dSGtxHtERbQdQub4YbMvauII40lBDzY
	hZYCVupRseBiktt8fc7cvzh8FQDfBaLVkkbF6Zy5B2Oyw9d0uiVZT0b/Mhnxyf6ynDR0lJiMy1I
	VeXnMwx0MBoqAnvrlev+7gleYSfAtSzlogN0=
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-387520d057dmr17919628eec.13.1796681691743;
        Mon, 07 Dec 2026 14:14:51 -0800 (PST)
Received: from m5pro ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm50235987eec.19.2026.12.07.14.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>
Subject: [PATCH 4/5] io_uring: keep the io_run_task_work() check inline, move the work out
Date: Mon,  7 Dec 2026 15:13:10 -0700
Message-ID: <20261207221437.311540-5-axboe@kernel.dk>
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

io_run_task_work() is marked inline but is big enough that gcc leaves it
out of line, so every caller pays a call plus whatever it has to keep
live across it. In io_cqring_wait() that is five register saves on the
path that returns right away because the completions are already there.

Make the inline part just the check for a pending notification, pending
task_work or an io-wq worker, and move the body to tw.c as
__io_run_task_work(). The common nothing-to-do case stays a few loads
and tests in the caller, and io_cqring_wait() turns into a leaf that
tail-calls the wait slow path.

Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/tw.c | 38 ++++++++++++++++++++++++++++++++++++++
 io_uring/tw.h | 45 +++++++++++----------------------------------
 2 files changed, 49 insertions(+), 34 deletions(-)

diff --git a/io_uring/tw.c b/io_uring/tw.c
index b4a9e28ce779..61f4324db70e 100644
--- a/io_uring/tw.c
+++ b/io_uring/tw.c
@@ -179,6 +179,44 @@ static void io_local_work_wake_poll(struct io_ring_ctx *ctx, unsigned int flags)
 	call_rcu_hurry(&ctx->poll_wq_rcu, io_poll_wq_wake_rcu);
 }
 
+int __io_run_task_work(void)
+{
+	bool ret = false;
+
+	/*
+	 * Always check-and-clear the task_work notification signal. With how
+	 * signaling works for task_work, we can find it set with nothing to
+	 * run. We need to clear it for that case, like get_signal() does.
+	 */
+	if (test_thread_flag(TIF_NOTIFY_SIGNAL))
+		clear_notify_signal();
+	/*
+	 * PF_IO_WORKER never returns to userspace, so check here if we have
+	 * notify work that needs processing.
+	 */
+	if (current->flags & PF_IO_WORKER) {
+		if (test_thread_flag(TIF_NOTIFY_RESUME)) {
+			__set_current_state(TASK_RUNNING);
+			resume_user_mode_work(NULL);
+		}
+		if (current->io_uring) {
+			unsigned int count = 0;
+
+			__set_current_state(TASK_RUNNING);
+			tctx_task_work_run(current->io_uring, UINT_MAX, &count);
+			if (count)
+				ret = true;
+		}
+	}
+	if (task_work_pending(current)) {
+		__set_current_state(TASK_RUNNING);
+		task_work_run();
+		ret = true;
+	}
+
+	return ret;
+}
+
 void io_req_local_work_add(struct io_kiocb *req, unsigned flags)
 {
 	struct io_ring_ctx *ctx = req->ctx;
diff --git a/io_uring/tw.h b/io_uring/tw.h
index 6bc69a234f05..cee4416f64c7 100644
--- a/io_uring/tw.h
+++ b/io_uring/tw.h
@@ -50,42 +50,19 @@ static inline void io_req_task_work_add(struct io_kiocb *req)
 	__io_req_task_work_add(req, 0);
 }
 
+int __io_run_task_work(void);
+
+/*
+ * Out of line only when there's a notification to clear or work to run,
+ * which keeps the common nothing-to-do check inline in the callers.
+ */
 static inline int io_run_task_work(void)
 {
-	bool ret = false;
-
-	/*
-	 * Always check-and-clear the task_work notification signal. With how
-	 * signaling works for task_work, we can find it set with nothing to
-	 * run. We need to clear it for that case, like get_signal() does.
-	 */
-	if (test_thread_flag(TIF_NOTIFY_SIGNAL))
-		clear_notify_signal();
-	/*
-	 * PF_IO_WORKER never returns to userspace, so check here if we have
-	 * notify work that needs processing.
-	 */
-	if (current->flags & PF_IO_WORKER) {
-		if (test_thread_flag(TIF_NOTIFY_RESUME)) {
-			__set_current_state(TASK_RUNNING);
-			resume_user_mode_work(NULL);
-		}
-		if (current->io_uring) {
-			unsigned int count = 0;
-
-			__set_current_state(TASK_RUNNING);
-			tctx_task_work_run(current->io_uring, UINT_MAX, &count);
-			if (count)
-				ret = true;
-		}
-	}
-	if (task_work_pending(current)) {
-		__set_current_state(TASK_RUNNING);
-		task_work_run();
-		ret = true;
-	}
-
-	return ret;
+	if (likely(!test_thread_flag(TIF_NOTIFY_SIGNAL) &&
+		   !task_work_pending(current) &&
+		   !(current->flags & PF_IO_WORKER)))
+		return 0;
+	return __io_run_task_work();
 }
 
 /*
-- 
2.55.0

