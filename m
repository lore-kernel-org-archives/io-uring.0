Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388477;
	b=nXAviQJO2MCLRLpg/CU/0JXWvSYY9QnsQqa23XFmCYIJYloeHvbtfEpSSUL94YlaGAmd
	 HRKc2f1mrZSWwKFxicRp7BT2Kw4+DiQRTlyfbmO4rkCMsYRn07a6MtXLDz0+6dtqcHL5x
	 KGWng9BLcI5XEmWt9MdVfRjxA1+jPjCNhKx+ubkHF4AkxIsGb86EzqU0iZue2ZvzbWhID
	 X3VQkZRGUEVLjFkjPdNNyvwv+VyN33XsdwtoAkBKdTPOZ5f08lYkZBTmTfFZbRshkrkWR
	 ZvhAGi1wCqRx1X4h9U/qFZGspsJxZUDsdYZUDKAqJj14M6kz4dKh7VZ8NTgH/7uS5Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=7EUTEy7lCFeNiFV7mzuzO+vmUJtxxCunOcKtIHc7CGQ=;
	b=iQD8wdDMgKvNlyBz2kVZh9vVoLsh1IMjBY0kI98AX3wR2skTydRqXG6Vt7Ggob6Cp+Cv
	 laI71uMifafqkMj2u+p9wpjSkDHLGAOorRhdxsioyuMRJyGYY26UtKlK4xBvORppmWRKz
	 Fqvcs0iN6EDCA2X5jUuFskxqHUTm6Udx6wYKAZ3cFOZrDmbj2jVTBu+qR3MlpprHXClI2
	 RFQpBEVioaLIMeG59GZsxIFKp+7jEMueIVjOed8FdzPCZg6SMh0wX9bZnQPBVOwc5nUtQ
	 gasupzMLs4Tgx5JiIBs0lBlxU3FlsZivZ5FQI+//+sD6KcSUAH5q47RCPIGM3IylOZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeXdbqOc;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45443606A69A
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 02:34:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45443606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CeXdbqOc
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2082966c88.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 18:34:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388469; x=1797993269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7EUTEy7lCFeNiFV7mzuzO+vmUJtxxCunOcKtIHc7CGQ=;
        b=CeXdbqOcdXMJp+hnIGEQb459/Aw2iBsE6wOGpgWzMOBWUbCJpf+dD5dwdgQtmRFRWm
         F6RvN1w71OGyMBlLOqpaa5myYgm/ABRuvORrmzzItziHaPol5xAolEO96ICbHr0tAE7r
         7YOJKk7jlRcSBxsgDfGW95tYM3DWCLW/CiHzBYpFGk2q5s7Sq/PmVNCZNT1XqKBjETy0
         bRgpzTEjs8nI2Tvqrl1UqpG21oGPmIyn6MZaRPuVUfxo2qsIyq/mxhPT90bTHngklt2H
         3oYRnk7+wkUHqeMWlZ49LDbb0j/ohhEbuHKMUziToojKB1xRJAEc3aeON0Gls6uuj0ra
         oO5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388469; x=1797993269;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7EUTEy7lCFeNiFV7mzuzO+vmUJtxxCunOcKtIHc7CGQ=;
        b=jy6F/BQl+l0JbT45aeAQBP+zdd5a6BSHaSdLTFHZhuiN6nrnn4claXPvU31YTwy65Y
         sJHqeSyd7oWAEAmnIR68V0ay6CGG2pdhX7dyH03MsWdewf/DCv8w/wu2RSnPafZv0Kzs
         IiTdltgcldUl13UCxltVIFE3jEwboEfUDBwrs3vZq8akiGPYpdppySQGcALyciV8DOPi
         70QN6pj2dYrB8tROno7TJrp5PuF8B8T9LqgTUH9n21DW70tMPDuSIBJ2H6u7UVvW4Vez
         4LfwIvlH1zfiYQC7rBK9AnHidvngkbbDughp5G/034gZJ3HXLbotR8qWrAtK3vWyt9Wi
         mS9w==
X-Gm-Message-State: AB4q+uF8CrugBabvUIZL1w7aZT8jYf+bE9desp6XkbQOxueAupqpmRI1
	hqfbi7JXL+I0lpFo5FvjiK0eLOQL+FSFqjKwfxIWn0/oKOp0g9nE2TeB
X-Gm-Gg: AZFdTZex+z9ZBEYp5G/djmeUszpMFXI2TRfumxUC2e3YOYZ5ir4grnCQWzL3/ULqKFg
	O1eyBCkA1UtmIIL9qNH3TNmhFlJF8ZDlcW4E+2bi4bR3O4SF2okMuvxXRXBVnDLkHsoz1OIpbUM
	CphRO8h6JJ5M6G1PHqkCCesXj4Kpq/2ROwS7zeMgatmxV10MWvJylZwQt3xHUit/TcE7d6zHXea
	71632Gs8WTGJxSZWCawbbgva/INHaTbyUlS9bO0H/JExlpvoE+wniWh64mWD+eFXOTBQK+UEbMO
	yTeCyDKhuLL4jrXnrZ2NHJmfzl6IsJKOL3/qQYU+rDBTVuVdn/H1x4KiZRTEL0I4Id4VdfENKek
	M8azdhSTXqwZ03alik5JA2xwOQBbFsVwaXEg9nHxGy4WNxuqToJaALvfbrTNwgNV+SLsDJgYIzO
	5JgCBYh4D12tvAKF73qJYlgyJblf1UmrDjixoh93PLagiteVbfXEUNjpstAYoUl4HI06BNGpFNj
	MkrZ1cYUMMBsicLgxrokRU+PbSigf3XOjnaLk/pX1dMgIZLddfVe5kmjKJ5XDGY/ZPT+oSGCcRh
	6LDFetPx0Ywd+tj9Vh3ESp/vlyNKVVdReHYx2wxZV/TuRadSM8sMyHrGVrFPebvDiTIp4UqcEWm
	8+gWqVUsW7IleGuIOMhFfQLEITUl/aau1t069SCyb7Oi8ZnhoVlGxRSKfLMQZWchErDveIcg0kX
	VMP9W8KfZy+YZaya+B3ivMYMPP7GmpG1bDFBZLBOeBPPKcq+u9lXyMLoTcV3omXNC5BB4bgBngu
	0k4ha+cirq/hTHWoCHIGQxQdCJhepGsyRKM4JCiV38qBZDdt6rNKJSita3QLOZ48do6dgPJqcGM
	+BkcrfRHf+UikuJO5H+yIUPo8fGmkmR9nMbsl9omAbRIpytbjI2+4hC/5ySfBptf7P0OT27D
X-Received: by 2002:a05:701a:cbdc:20b0:1b7:8652:9ea7 with SMTP id a92af1059eb24-1b8ebb0d703mr718459c88.5.1797388469263;
        Tue, 15 Dec 2026 18:34:29 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm8044614c88.1.2026.12.15.18.34.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:34:28 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>
Subject: [RFC PATCH v3 1/2] io_uring: snapshot clockid per wait and drop clock_offset
Date: Tue, 15 Dec 2026 18:34:26 -0800
Message-ID: <20261216023424.50214-5-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216023424.50214-4-miolini@gmail.com>
References: <20261216023424.50214-4-miolini@gmail.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6221; i=miolini@gmail.com; h=from:subject; bh=Ak8zhq3OGtM3A941UyJ4Xyx6PVb+wDigRNWr5BDVHhw=; b=owJ4nJvAy8zAJebzwOiZnvnNTMbTakkM2Yo/NlZlHJzE8JrvxKt5x39v7Wifm/WpTFZYtY/B+ KH8U27BT6kdE1kYxLgYLMUUWRpb56/Vv//ZO6bEzRZmDisTyBBpkQYGIGBh4MtNzCs10jHSM9U2 1DM00jHQMWbg4hSAqda/ysjwOFh6l8w/s5fqGdqbVbfZXVbeI3+w24Ljde+F7kWcNYHiDP89uEO W9nhH39AJ0cha28C5LOjT46il92+KRO6q7jb9JccOAGJZTio=
X-Developer-Key: i=miolini@gmail.com; a=openpgp; fpr=81859FAD2FDFF34B5C74463D4CE032E62E37D969
Content-Transfer-Encoding: 8bit

io_register_clock() updates ctx->clock_offset and ctx->clockid under
ctx->uring_lock, while io_cqring_wait() and __io_napi_busy_loop() read
them without holding uring_lock. A concurrent IORING_REGISTER_CLOCK call
can cause a waiter to observe mismatched clockid and clock_offset values
or switch clocks mid-wait.

Since the timekeeper offset is a direct 1:1 function of ctx->clockid,
drop ctx->clock_offset from struct io_ring_ctx, pass clockid directly to
io_get_time(), update ctx->clockid with WRITE_ONCE(), and snapshot
iowq.clockid = READ_ONCE(ctx->clockid) once per io_cqring_wait() cycle so
start_time, timens conversion, NAPI busy polling, and hrtimer setup all
use a consistent clock. Also update io_loop_wait() to pass its
already-snapshotted clockid to io_get_time().

Fixes: 2b8e976b9842 ("io_uring: user registered clockid for wait timeouts")
Signed-off-by: Artem Andreenko <miolini@gmail.com>
---
 include/linux/io_uring_types.h |  1 -
 io_uring/io_uring.c            |  1 -
 io_uring/io_uring.h            | 11 +++++++----
 io_uring/loop.c                |  2 +-
 io_uring/napi.c                |  3 ++-
 io_uring/register.c            |  5 +----
 io_uring/wait.c                |  9 +++++----
 7 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 1f8d41c29..2900c0e17 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -347,7 +347,6 @@ struct io_ring_ctx {
 		struct percpu_ref	refs;
 
 		clockid_t		clockid;
-		enum tk_offsets		clock_offset;
 
 		enum task_work_notify_mode	notify_method;
 		unsigned			sq_thread_idle;
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 414bb188b..eaafd0282 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3292,7 +3292,6 @@ static __cold int io_uring_create(struct io_ctx_config *config)
 		return -ENOMEM;
 
 	ctx->clockid = CLOCK_MONOTONIC;
-	ctx->clock_offset = 0;
 
 	if (!(ctx->flags & IORING_SETUP_NO_SQARRAY))
 		static_branch_deferred_inc(&io_key_has_sqarray);
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index d5a9534a4..e4ee5d64c 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -134,6 +134,7 @@ struct io_wait_queue {
 	unsigned cq_min_tail;
 	unsigned nr_timeouts;
 	int hit_timeout;
+	clockid_t clockid;
 	ktime_t min_timeout;
 	ktime_t timeout;
 	struct hrtimer t;
@@ -584,12 +585,14 @@ static inline bool io_is_uring_cmd(const struct io_kiocb *req)
 	       req->opcode == IORING_OP_URING_CMD128;
 }
 
-static inline ktime_t io_get_time(struct io_ring_ctx *ctx)
+static inline ktime_t io_get_time(clockid_t clockid)
 {
-	if (ctx->clockid == CLOCK_MONOTONIC)
+	switch (clockid) {
+	case CLOCK_BOOTTIME:
+		return ktime_get_boottime();
+	default:
 		return ktime_get();
-
-	return ktime_get_with_offset(ctx->clock_offset);
+	}
 }
 
 enum {
diff --git a/io_uring/loop.c b/io_uring/loop.c
index 3420c63c4..da7a72fd6 100644
--- a/io_uring/loop.c
+++ b/io_uring/loop.c
@@ -36,7 +36,7 @@ static void io_loop_wait(struct io_ring_ctx *ctx, struct iou_loop_params *lp,
 
 	if (lp->timeout_ns) {
 		expires = ns_to_ktime(min_t(u64, lp->timeout_ns, KTIME_MAX));
-		if (ktime_compare(io_get_time(ctx), expires) >= 0) {
+		if (ktime_compare(io_get_time(clockid), expires) >= 0) {
 			io_loop_wait_finish(ctx);
 			lp->wait_res = -ETIME;
 			return;
diff --git a/io_uring/napi.c b/io_uring/napi.c
index 0d6877a4d..7aa3cc455 100644
--- a/io_uring/napi.c
+++ b/io_uring/napi.c
@@ -360,7 +360,8 @@ void __io_napi_busy_loop(struct io_ring_ctx *ctx, struct io_wait_queue *iowq)
 
 	iowq->napi_busy_poll_dt = READ_ONCE(ctx->napi_busy_poll_dt);
 	if (iowq->timeout != KTIME_MAX) {
-		ktime_t dt = ktime_sub(iowq->timeout, io_get_time(ctx));
+		ktime_t dt = ktime_sub(iowq->timeout,
+				       io_get_time(iowq->clockid));
 
 		/* an absolute timeout may have passed already */
 		dt = max_t(ktime_t, dt, 0);
diff --git a/io_uring/register.c b/io_uring/register.c
index 62f492e64..802cfd6a9 100644
--- a/io_uring/register.c
+++ b/io_uring/register.c
@@ -452,16 +452,13 @@ static int io_register_clock(struct io_ring_ctx *ctx,
 
 	switch (reg.clockid) {
 	case CLOCK_MONOTONIC:
-		ctx->clock_offset = 0;
-		break;
 	case CLOCK_BOOTTIME:
-		ctx->clock_offset = TK_OFFS_BOOT;
 		break;
 	default:
 		return -EINVAL;
 	}
 
-	ctx->clockid = reg.clockid;
+	WRITE_ONCE(ctx->clockid, reg.clockid);
 	return 0;
 }
 
diff --git a/io_uring/wait.c b/io_uring/wait.c
index b4ed1ddfe..4b15bbf6a 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -170,7 +170,7 @@ static int __io_cqring_wait_schedule(struct io_ring_ctx *ctx,
 	 * only fire to return -ETIME. NAPI busy polling gets here like that.
 	 */
 	if (iowq->timeout != KTIME_MAX &&
-	    ktime_compare(io_get_time(ctx), iowq->timeout) >= 0)
+	    ktime_compare(io_get_time(iowq->clockid), iowq->timeout) >= 0)
 		return -ETIME;
 
 	/*
@@ -181,7 +181,7 @@ static int __io_cqring_wait_schedule(struct io_ring_ctx *ctx,
 	if (ext_arg->iowait && current_pending_io())
 		current->in_iowait = 1;
 	if (iowq->timeout != KTIME_MAX || iowq->min_timeout)
-		ret = io_cqring_schedule_timeout(iowq, ctx->clockid, start_time);
+		ret = io_cqring_schedule_timeout(iowq, iowq->clockid, start_time);
 	else
 		schedule();
 	current->in_iowait = 0;
@@ -233,14 +233,15 @@ static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
 	nr_wait = (int) iowq.cq_tail - READ_ONCE(rings->cq.tail);
 	iowq.nr_timeouts = atomic_read(&ctx->cq_timeouts);
 	iowq.hit_timeout = 0;
+	iowq.clockid = READ_ONCE(ctx->clockid);
 	iowq.min_timeout = ext_arg.min_time;
 	iowq.timeout = KTIME_MAX;
-	start_time = io_get_time(ctx);
+	start_time = io_get_time(iowq.clockid);
 
 	if (ext_arg.ts_set) {
 		iowq.timeout = timespec64_to_ktime(ext_arg.ts);
 		if (flags & IORING_ENTER_ABS_TIMER)
-			iowq.timeout = timens_ktime_to_host(ctx->clockid,
+			iowq.timeout = timens_ktime_to_host(iowq.clockid,
 							    iowq.timeout);
 		else
 			iowq.timeout = ktime_add(iowq.timeout, start_time);
-- 
2.54.0 (Apple Git-157)

