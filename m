Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199426;
	b=N8/xyrnAOQlmSt4fCAFM+m98l3EzLuhUbzI/C6NHvMnDmhxMa9Kw+W+0P1RIpzbR0YHT
	 cpI5VuO0/9AeGBdwdT1zO/LHRFw9JY0eKAW9xN4eKMb/EITn7Ybmqo8r4vAgm9Z5O2tY3
	 I1iArd6l5stSZIna4TWplsWxGrkX7YMaUM07sb2ao3tb0eU5sc8cFuesFiOROvQwDv9FM
	 RYyn3tLSXXmfBK2e7WYRbng6K0MDrf/kTPFPdf5rOqoM7lELLprXzsLBOgzSioiQ+kbD5
	 ZSGvaK6XqFwpXbbCnOl41sGSzXfUXcu4stBAatdlOB0orYtK8uGeWh4hr5/cmJFvk4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H5++n1izm+FzU6Dgu09xmRrq0TiP6nsyMFy9rgWcLnk=;
	b=GKSNplveT9RLu/kP2hZAN3/7ZKIMQKgdMFRQ8cWoCQpUjmTvsS6Ruy0SIGGfYLQWPBdE
	 4if8bz93W4hlURk97bGlY3InWl4R/fDHOUX9+45+k/mrhwB8srCCUgdwl09pUt/jAy7tB
	 xqtA8VnBdvz1nVY3xjp78BdBH0D9sfwQijlSFgqi6f4TAbxZSUBsVEAjH8PCYeogQJJ8z
	 tW+wpCBihBAU+/oqudLgEIT/Z/kk7stWCD47yMJ5EcTdSs0g1vUJYdD0XgsmQF5OAls8g
	 s4bQ6hA6wA8fglniSMgIyMPUw6BpG3xo8Flp8pkAZuNjoMgpPkIFdqZ+PXjubKIRK8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dHqLKFtl;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D928606A329
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D928606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dHqLKFtl
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-57ed36fe509so1382114b6e.3
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199424; x=1797804224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H5++n1izm+FzU6Dgu09xmRrq0TiP6nsyMFy9rgWcLnk=;
        b=dHqLKFtlUk630DNDG937rlKJt+teZfnEUPLZT3K7dzUbW4jP9AUrzoBLVdFVHEt2Qi
         m90ULkG2KTeHQ7Upn/xZQ+HCmemFpVDGccd0FsRt/ahbNEnNBQIny6wQ1KSn4a3w0PGH
         CYFy9o0bOi7BZ+5I8wLeNy92SIrJQnAgiDbQzUZDBi+n/ct2hfy8uRX4FDsRh887CMtP
         ms37y41UWPMG0RLZvy0b/PFPWgtdsvYkSRLHPLT2UX+gVgPuYXYDIvET39rm8WRtUSEY
         sbtxBPHflCprWCW25yWx1nTDsL7TtTNL54LIk9Vy7VzXFDP4KurRJVl2ieFUkjp0rYbQ
         RPqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199424; x=1797804224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H5++n1izm+FzU6Dgu09xmRrq0TiP6nsyMFy9rgWcLnk=;
        b=Xw4RuvIrQeDdhDOv5by3qkAK0LXVbzLgoYosTB9j/AQ5pnrss3gbWKIdTrbUQwvalj
         ceglTu3zV4ceir/QFeml9ybMTIu6tqzTUNZlcDM78BqxEwULDMmczCimTxNJcw4kr+3/
         cMMJd2NEAH+1MUXs/RqSwGMygvBWWGtCfK9+jBzWgyDRc3gCB46iwcdj5ZJkBBfwrr6e
         sa6HpeOUbCDUe8c9zTIcwzPdTrE3+7matgv/BgU+lKoJBYumgSNJLvALjQBAtN8euWrJ
         Rt42648ugWSfP4yaYP3ePm8kWfq7mN+e72jcvg1LCG063qB7pGbvupiu+nABQxzKzc4g
         CKSA==
X-Gm-Message-State: APuU4Z8lt0rqqjAvofRDfYl9gUwUnvymmofeQQhuVCdfQxwoB45B1pCk
	+jYZStckLCAl48UzI5BxDu1guT+TJPIOe5OOCxzh76W4tbRDiH1tVuUzcesbgYVYR14=
X-Gm-Gg: AZFdTZdxjDe/QeZCtS/OSttu+vfQ8ErX9qN3bWK7axfz62j9d/buYboqXtwD8CtJR9I
	A/UwtTiSU9VLsJgZHPVKppvoQkpBKm3MxytO9q/Je/rr50AqQVl0nfMr3EU9m95+GuLKnwmCmsU
	9XIDGKEX8NCCIq/TvXR06bwlGNOFOce3DQHnGyZcYKOSGHZHrebaUkAavuMcyGcQ6rO4G9/k/LZ
	UgXObPO+0lgIM2FksAEzMeOya/48dKtBvDhv8jgHD8LtWzCZG6DOELXfo3Dp9XbWZQvHhVzi+GQ
	RDIdudaTnrLELL6CRuwbSl0PP6jtlezptQ324kjm1BPXEehPPLo0hu5fvv2MKTWAs1Ks8/npN7b
	ytepEwRVg0ZxlHWP84qrHIMFi/kGB2gTDpzCEnIxzR0BUDhlLhNqL4UpYb+bU1LJvjB4OLZ4xBH
	ckYEHu0LjYt1fMtm3OhUmpLnUPBKKNzxWjPSo+BmcF3YEe0y//WknKY9i6Y/Ef4p1a/yAa4wsda
	AUNjuUzKKqw7COIFARxYTHfdnqSfIoDlHh44aAVsWrR9qIIusqfr4fjLciAp3VKrF9NhsXfUyV/
	JSaOrrX3Mv22gqhFOSj6xGiCDW0nE1VeHaNPDlE9LRuzuLdCvJu6MaayoObdV+A4CTYwhUwmfL3
	874Y/0SPJgDqD+a/+yZ/chbTbhykxlRCwXrq8
X-Received: by 2002:a05:6808:c2cb:b0:57e:e5eb:21f with SMTP id 5614622812f47-57fedc51c99mr5915713b6e.48.1797199424626;
        Sun, 13 Dec 2026 14:03:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fe7137f67sm4774028b6e.9.2026.12.13.14.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 1/3] io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL loop
Date: Sun, 13 Dec 2026 22:03:39 +0000
Message-ID: <20261213220341.2620734-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220341.2620734-1-axboe@kernel.dk>
References: <20261213220341.2620734-1-axboe@kernel.dk>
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

Commit 9ba31d002f5ff411bc6cb167c319bebd63f6c1fd upstream.

RCU Tasks only takes a voluntary context switch, the idle loop, or
running in userspace as a quiescent state. An SQPOLL thread that always
finds work does none of them. It never sleeps and never returns to
userspace, being preempted doesn't count, and neither does the
cond_resched() it calls when need_resched() is set. As long as it stays
busy it's an RCU Tasks holdout, and anything that waits for an RCU Tasks
grace period, like attaching a BPF trampoline or unregistering dynamic
ftrace ops, is stuck until the thread goes idle:

rcu_tasks_wait_gp: rcu_tasks grace period number 25 (since boot) is 10095 jiffies old.
INFO: rcu_tasks detected stalls on tasks:
000000009bb34416: .. nvcsw: 0/0 holdout: 1 idle_cpu: -1/31
task:iou-sqp-2487    state:R  running task     stack:0     pid:2488
Call Trace:
 <TASK>
 ? tctx_task_work_run+0x118/0x270
 ? io_sq_tw+0x3b/0x80
 ? io_sq_thread+0x2d5/0x800
 ? ret_from_fork+0x197/0x2a0
 ? ret_from_fork_asm+0x1a/0x30
 </TASK>

Report a quiescent state at the top of each loop iteration. No request
is being submitted or completed there, and all it costs is a check of
->rcu_tasks_holdout in the task. This is the same issue that commit
1a86a1f7d889 ("net: Fix rcu_tasks stall in threaded busypoll") fixed
for threaded NAPI busy polling.

Cc: stable@vger.kernel.org
Fixes: 6c271ce2f1d5 ("io_uring: add submission polling")
Reported-by: Sil What <silwhat96@gmail.com>
Link: https://lore.kernel.org/io-uring/20261208141559.4153-1-silwhat96@gmail.com/
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/sqpoll.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 66405f4630e7..79a107c702d0 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -352,6 +352,12 @@ static int io_sq_thread(void *data)
 		bool cap_entries, sqt_spin = false;
 		struct io_sq_time ist = { };
 
+		/*
+		 * Ensure that even a busy thread will schedule voluntarily
+		 * when needed, so that RCU quiescent states are handled.
+		 */
+		rcu_tasks_qs(current, false);
+
 		if (io_sqd_events_pending(sqd) || signal_pending(current)) {
 			if (io_sqd_handle_event(sqd))
 				break;
-- 
2.55.0

