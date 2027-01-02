Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798885950;
	b=DKQa3RVOuhdFRMhi1ZKNUPjKSgQyIONq5aDDa/qDRo5w+X2hq4gjyUFP2xCrrYZBpuYC
	 38nuXjzBoHfAYcYHIG3e0ZdE5Ac34BkUoqDfq6E55mOvxn4kjbd21YiNjyDt7/9610iu3
	 +ULXrf86eneGRmLm70M+pnxjJjh1K+6HkuPEdq2PxM1a+UP6fiDS9VsEQcVrgXfdxpKrt
	 Pr/jiofTUd+kTD816YuqjjCz4fajQgvLs33UT7FY0sMKEPY8xvh4nbpRRNQpv0AaQ2gS+
	 Gg87jRIdN7l6csegmI4vX4XBFiDDz6rYMMsO3xvoZBjKFjLWs0YdFdEtNDsd6xUPfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798885950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6z1Nj359SDFNNfM4zoUu8TETzpucnWB7GyearWzqJDs=;
	b=f1+BB8/oMFH5MWAnFEfnxRuM0o2QUvabIn3mKxeoBXbw0mFPKGdRwPSRQDWDwvracuuq
	 LsEFOp+bsy+7BmHPndPCKIwwAzHsTiNQj08qmb/p7VGYtLhc85Wq5ri2wPIfNy9FhYvSO
	 KEogJ7sUV5DoRoNjyu2oZbxAfT6HpIZxkBbMgfZ/8uIm10/QkV9BR3/FFog08UrQ6fDSP
	 mMyDRnwEbD3gRQq31CoXwCT4RkwVBrbCxzA1X/u50/DOH1RTEzVlXDFhcRlhuFpAjwaE1
	 b1GHy/3ugdGrDizXv/P3xjDbM26gnCsFz0kaSek6LLqzdn8oZIpAp71qWy3Unj8b8ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5gsH9l7;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D51606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 10:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D51606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i5gsH9l7
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f151f8c807so5903369f8f.3
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 02:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798885948; x=1799490748; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6z1Nj359SDFNNfM4zoUu8TETzpucnWB7GyearWzqJDs=;
        b=i5gsH9l71TBxFVN88Eqz9TyPOZ6vuXItZTiF8feB8CZhCYhfg7l99SFs0SJ9Wum5f4
         bYdLE4e9vntJC7WDYjZx7+O5P7Dc/0qzLUcKKuzS+HDEqo2ekgypskz+UJMs1yBX3hy/
         CZVibopU9t0SNXqxweFGZc68oZ7v9mqkZ/CftqOIn0176EFKCZe/yRJWPdMHcBfcOH8n
         1CUzsoYZO1IXHRwQ2dQhXtXHbxHdoT34Rq/IHTqzhQQ32bQH40001zi73vCkdtTFpdqN
         uQxa59evMCK/JEM9T4ILzOGUGxhfg/PjC1o7f6NB+He3pwDISCPSgoM2dzprVeptfSgm
         DoJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798885948; x=1799490748;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6z1Nj359SDFNNfM4zoUu8TETzpucnWB7GyearWzqJDs=;
        b=E9sBjeEF981ZOgrqizctGOwW/I6Zh1i0w8cBMrBFOZSKc9qWJLYDu332834t3lX/nr
         3o1vNMx85//UuNPhqAUQIETIsnhf837WmX2mLM8MtaIORrK+jl3Hf1I52uVN2UFi4xm9
         dYhLx5z6pzeuoiuURtJYfAgi1HkDcHcj7nzBVLl8lODGLRY0P58j9/4NWbFPKANHWZiW
         sbW2qSx8Trxy8TxNzRiiNjx2DWkrs/UtKM+VE4QEO5A8zP+8LDfouEcvCGEaLeGpzIBH
         hm9VDSlTG4krVrIQRHPG1JZe+EZqwYGvrfZtk/kngTjviBH+1klKr7Drn+3fTiIf/7KF
         Gbfw==
X-Gm-Message-State: AB4q+uEKVB8Ry+lpIl+aVPLdGQSMuTXDxwMoU6FBaZmDok9Utn+i79FE
	9eHyuE1B3wEvd/wdeeWu7+A7AFIiDoT9/npEjtqU4i0K8U3Y8mE++OL1
X-Gm-Gg: AZFdTZcP+JEXVXChvPU3aUCt5OnmKw8iOuMAn/i3w5woiyhlLGdbZC5PPMls3pzsIsB
	FZfFhoAjPSOswNCwMBgv4iZ3x1YxVuqM0KgsCNRH9hUv0QcxLM3pE6yZrVJFyvw8CjFJ+3H07GA
	6fTrUOISewqtwbB/dohGC51zgeZ2f+qxkaRHMHArBqaRHiB9qSHduau0bI7Q1wgutEw5cmMT3we
	m5rIOfJh8EUlOfS22bEvDy46N6PQL8hE0NX41g0sf9ntBOqALZ0EiAamDKcfgp2oYBAwS4D1R36
	JFuh0a/kfFUGQ4JU8q6JuYnZF1RXSGOaSH8q+ZWRepzEnoArHqtBCgMyDTNyPzxjLbGHHdpN6da
	01ILZpnNybxdqmWRz+CHTXcrfIKfd+x5w8BaWwkqeNnsiuW6FeAcCo54hHr2oxkv3q0P5N8ZAno
	u67uobaHtVMfV2x0fz5SgIQjMpCOoQgblrZ2UtSCIltfMF96ZjzDcMo/HpaGB7dYOcWRIm8/uxB
	F6UXgdJ4sBBlgRCP2DdLcynBs+MWqhu6kPQ4msKJjionV1aefgIFHpP5+UncnD9k70mqoc5JR18
	d2CmNqujQ4qQl6g5tTCLUzz3chZLH3nafdwSeCPs7NxUEsfynq7NWPqX92SRBXN0G+a87uBJMQ9
	0BqrXlRNL1g2zwUCuKIBB4GtZybb37rXClf1NYa479zVTspiyAXJBiKvEJiMDOtOFGBxfDM/dJZ
	4rHQa3MQ==
X-Received: by 2002:a5d:5f48:0:b0:4f1:6f40:9604 with SMTP id ffacd0b85a97d-4f16f4096edmr24162743f8f.8.1798885947949;
        Sat, 02 Jan 2027 02:32:27 -0800 (PST)
Received: from adethya-Blade-17-2022-RZ09-0423 (cpc88293-woki8-2-0-cust111.6-2.cable.virginm.net. [82.2.64.112])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f2c34e1697sm1361092f8f.9.2027.01.02.02.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 02:32:27 -0800 (PST)
From: Adethya Srinivasan <adet383@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	Cheng Yongkang <teel4res@gmail.com>
Subject: [PATCH] io_uring/timeout: don't end a CQ wait when a timeout is cancelled
Date: Sat,  2 Jan 2027 10:32:22 +0000
Message-ID: <20270102103135.0a8695abd087-1-adet383@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Commit 1c8b49851543 ("io_uring/timeout: count cancelled timeouts in
cq_timeouts") made io_timeout_cancel() advance ctx->cq_timeouts, so that
the -ECANCELED CQE of a cancelled timeout isn't counted as a completion
by off timeouts. The counter has a second user: io_cqring_wait() samples
it, and io_should_wake() ends the wait if it has changed since, taking
that to mean that a timeout occurred.

Cancelling or removing an IORING_OP_TIMEOUT while a task is waiting for
completions therefore makes io_uring_enter() return success with fewer
than min_complete CQEs, although no timeout expired. This is seen with
IORING_OP_TIMEOUT_REMOVE or IORING_OP_ASYNC_CANCEL submitted by another
thread or by SQPOLL, with IORING_REGISTER_SYNC_CANCEL, and with a cancel
that is linked behind another request and so issued during the wait.

Count cancelled timeouts in a separate field, and subtract both counts
where the sequence for off timeouts is computed. That keeps the sequence
accounting which the above commit fixed, while ->cq_timeouts again only
changes for the timeouts that it did before. Both places that compute the
sequence, and io_timeout_cancel(), hold ->timeout_lock, so a plain
unsigned int is enough.

Found by LLM-assisted static review and reproduced in QEMU. The commit
being fixed has been backported to stable trees, so they need this too.

Fixes: 1c8b49851543 ("io_uring/timeout: count cancelled timeouts in cq_timeouts")
Cc: stable@vger.kernel.org
Signed-off-by: Adethya Srinivasan <adet383@gmail.com>
---
 include/linux/io_uring_types.h | 5 +++++
 io_uring/timeout.c             | 9 +++++----
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 8111b8ea97d8..6bb9d153a9a8 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -464,6 +464,11 @@ struct io_ring_ctx {
 	struct {
 		raw_spinlock_t		timeout_lock;
 		unsigned int		cq_last_tm_flush;
+		/*
+		 * Cancelled timeouts. Like ->cq_timeouts, their CQEs don't
+		 * count for sequences, but they don't end a CQ wait either.
+		 */
+		unsigned int		cq_cancelled_timeouts;
 		/* sequence timeouts, sorted by target_seq */
 		struct list_head	timeout_list;
 		/* non-sequence and multishot timeouts */
diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 557429771fa5..018332dae31b 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -176,7 +176,8 @@ __cold void io_flush_timeouts(struct io_ring_ctx *ctx)
 	u32 seq;
 
 	raw_spin_lock_irq(&ctx->timeout_lock);
-	seq = READ_ONCE(ctx->cached_cq_tail) - atomic_read(&ctx->cq_timeouts);
+	seq = READ_ONCE(ctx->cached_cq_tail) - atomic_read(&ctx->cq_timeouts) -
+	      ctx->cq_cancelled_timeouts;
 
 	/*
 	 * A fired timeout bumps ->cq_timeouts before its CQE is posted, which
@@ -386,8 +387,7 @@ int io_timeout_cancel(struct io_ring_ctx *ctx, struct io_cancel_data *cd)
 	raw_spin_lock_irq(&ctx->timeout_lock);
 	req = io_timeout_extract(ctx, cd);
 	if (!IS_ERR(req))
-		atomic_set(&ctx->cq_timeouts,
-			   atomic_read(&ctx->cq_timeouts) + 1);
+		ctx->cq_cancelled_timeouts++;
 	raw_spin_unlock_irq(&ctx->timeout_lock);
 
 	if (IS_ERR(req))
@@ -723,7 +723,8 @@ int io_timeout(struct io_kiocb *req, unsigned int issue_flags)
 		goto add;
 	}
 
-	tail = data_race(ctx->cached_cq_tail) - atomic_read(&ctx->cq_timeouts);
+	tail = data_race(ctx->cached_cq_tail) - atomic_read(&ctx->cq_timeouts) -
+	       ctx->cq_cancelled_timeouts;
 
 	/*
 	 * Update the last seq here in case io_flush_timeouts() hasn't, it only

base-commit: 7608734c1361e30b96e21a0d55cb599f4c7abd6a
-- 
2.43.0

