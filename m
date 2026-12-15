Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378422;
	b=HUUebeU/W0iO6FiyWfJuWNuxknBdzHyEanISChnwGBpSiqjIduGnM5uTFRIeBqvMlL4B
	 XGt3tnnvwBZikr9bUikQDfziTYpg50zRcIcI3b4lkjVz24wN9DwrBiXDek1HLeHKqbEz7
	 gEtEQuRC7QSvBPSy9Gwmo2pPGVsFmcvXkhcS1dHc9DyWSuIX59Q+6RMqCmj7BF0wX67nw
	 +uDEM/wb1LHeUjSMfRUDyBlNOO82I2mef6UeXsrhvsM+JyL0ZSJPppx96eyFRuGVz7mkk
	 9Y6GQRdjCFM6J3EukugAdwisv5f4rEP2a4ncxqsfdv5WQ9JWPG57QGX+SGYztvQ7xbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=7o0uiK0Yp27G8pbQlOvrEciODg6GcN/tvd3rJ1rPclw=;
	b=qjhwCv8D0k39D7FM0/Es2G9rijxpmDF95pqjsiWCRZhJjF7vTsZY54/Aa8MMiHTyVt4Z
	 sD50i5WhDatlBmyKEEvVTzBzGCVix57N+LSrRyxGWeXfERv9+KtT9hM7OmbLNQn8ED3y8
	 niLwioZTHgQr7qkYkrAMMj6lY/v2Mu1QUsMJd+NA/O8Jus/PKyWATDSanqOcUc5BQzyci
	 /BkE1gA0O0OxzQIOU9k7uZcNoKQKfwMijS7c825pPUOPvG/tCF0vTdaW7xvMXwIsD/696
	 ZlPYqqWIRn0DUkshIwJTNdncYrstbOBo5YF4Ct0KR9VmPjLvIMQ55/DZ3edKWkSn3Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ep9/Klj0";
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702E4606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 23:47:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 702E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ep9/Klj0
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso2085429eec.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 15:47:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378422; x=1797983222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7o0uiK0Yp27G8pbQlOvrEciODg6GcN/tvd3rJ1rPclw=;
        b=Ep9/Klj01mIrtoAJ87iLe39R0x4uFJ4gxvik862rHiaZ4jQHu+kLGp+TvIrLD30Gq+
         lhd6FbVsa2DCZ5YIv0B4jJBnCkftGxlVtxWPYuUuMuM6kgwQwYgmvpLJIz1Xtayi+3I9
         Zn5DHgbrgafT4NbhYujwndG2/ixNmwyqv7MVP2lmyHdSIolWAsDUq87O+rjF07CShRHF
         YtvjLje6dn/BI3aTuiTF+Q9U+hcMskGcOERqww0rzClfsC+74LEMxnR2E87dwAKvIYlE
         +MazCqy8TR9k8Jw3f4EE7wlZFtrX9sgWzbtdS1MWaURVkN+Vl17o0kyBTv7wp2J9l2U6
         lykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378422; x=1797983222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7o0uiK0Yp27G8pbQlOvrEciODg6GcN/tvd3rJ1rPclw=;
        b=Xg97zaQ+ortNSxfqBX+vPa1K1HyN20PSBX6NU6X7RuYLPXROw0cHYqZbuLjVlizbDn
         qwx4/hqenLZAiaqtAXbkk/3i5/XXnSuy/KtOtcWxYRs/abnbovdQrv88M7EwBWTuYNQC
         m0oYXXUaq3vG46ac9kULeqSErWoSsvhOnQBV3XmfshTWRakR5O9+z4eUY/OS06D6njIC
         xJvAlpTMxEaOtPd+JZsR509cDSmWt91TgAwNr9Rxg+vWV50ZPtBNek8zbIZNVKQfphRA
         ri71Rv7969fGMwIJGxax+sDaGcpBQamqKtKgIflejaXwOXFNhGt8SyZFHIAWWEl4OiYS
         a9hA==
X-Gm-Message-State: AB4q+uHoSQUmkkbmdV3UzKkWotFNQiDOdv8NE9tB3E0NfbrhMg0iPZmR
	YacHwsvyuUZ8r6xoxJR0/1sxULfS5Rxqm/9Jpdem43rYTBU/cvytZEgB
X-Gm-Gg: AZFdTZe9jZZv8vovT6QoiJMW3BEBWVPHi5Zqf1V21XmoG8e7vPvEgaX7iI88r7SMpRo
	1BRDnIBzxNQIpDSiI4M0JS94rVUfz6ojrMU5thXqbwyD16tM2pPNBBpo+uzQjZClyfCdXu2ZtLe
	e6o1FCuzXCKPXW9mirV5SBIcXfT7YosQwH2muXRFWoj+4/Sr/An4NJxwDuXhD8YwtNMP56zMLBz
	7Izu4tsQP6KD16Ktdg4dHwt/qbFD7vcCReugL+Z1VhBC0JoZUhYBxryN4nPhCYhKFK2n7vc66sT
	6tEmo3Cxb58KD2zdv17t2d7R2wrush3fxDivgf+G1TIRnYSmfq8R1Ig2BsTiFOmVJv/dNu4pMre
	wFpgCZCDauYbR8ARDhSkd1T/ewrVLqjBOkSVh9zlsx0+bijuXjOsCLjNvJNsUA/gT8zj6h8qoHO
	jvwZKSO5y+b/AbdZAfeSU56xuaYhxqV0E6fRgXQp6+g6egzVi830tBLZLMY5zQ5B6QiTldjsfw0
	41wS4AdwC4VrprDCDDlXHTY+YWkKr0nrz1rV1x2b210hJ1bobYh2GEkQHOVt8LF9scCTVZle0r2
	XcH9mTbgC/X7loXx6wnFKx80eOZHHwsjXqVhBROY5WaboVQrd8ciAmfxxCj76Y+5W6TFQC88qk4
	/coxztGJmAEUydLFRwAWJTJOdjmK00zhC1eTZMOkh0qzpt3Ru16OjPPiyWGmIpNcoC6cR2fa5A/
	Er3lMrm/4kr6QGOi3k27w+XrIYE8s0zshRB7GNuqrS97STTjiOrDYwfxDJk9QDnZLY/jVY3Se/A
	UeakSeQhpkDga6dyO0Pjqehq/yVU2d2OEDlVQ7srd9SsgmutTT+vVwwc7U+C5OZexfz8iCxB26U
	ex8jmYdbbPrimukTAeYX5W/JLvjdFugEgrk=
X-Received: by 2002:a05:7300:3081:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-38a57602280mr343899eec.7.1797378421451;
        Tue, 15 Dec 2026 15:47:01 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm8568579eec.13.2026.12.15.15.47.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 15:47:00 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>,
	Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>
Subject: [RFC PATCH v2] io_uring/loop: add timeout support for BPF event loops
Date: Tue, 15 Dec 2026 15:46:59 -0800
Message-ID: <20261215234658.46299-2-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4645; i=miolini@gmail.com; h=from:subject; bh=kqTFNOl1tCLolqe71PGowpycEL1dUr7ZZ3XlTzouhgM=; b=owJ4nJvAy8zAJebzwOiZnvnNTMbTakkM2YoXi6+2nE626Nlz78KUuQ9f8Dfukb1/ITSwz8N75 wb/u3vqpq7tmMjCIMbFYCmmyNLYOn+t/v3P3jElbrYwc1iZQIZIizQwAAELA19uYl6pkY6Rnqm2 oZ6hkY6BjjEDF6cATLXEKYb/FQ2Cm+8J/dvElZXuen6LhOjbZdMv7jjfFsujqRF10q+Ei+F/bLJ S8mT5kuvHdc/rFUo/tskyKcy+52ebekIueL2WiBQXAOU1Txs=
X-Developer-Key: i=miolini@gmail.com; a=openpgp; fpr=81859FAD2FDFF34B5C74463D4CE032E62E37D969
Content-Transfer-Encoding: 8bit

Currently io_loop_wait() sleeps unconditionally until lp->cq_wait_idx is
reached, local work arrives, or a signal is pending. This makes it awkward
for BPF loop_step programs to implement adaptive min_wait, batching
deadlines, or periodic ticks without allocating and canceling
IORING_OP_TIMEOUT requests (which also pollute the CQ ring on expiry).

Extend struct iou_loop_params with:
- @flags: reserved wait control flags (must be 0; non-zero fails with
  -EINVAL).
- @timeout_ns: optional absolute wait deadline in nanoseconds on the
  ring's clock (host time, matching bpf_ktime_get_*(); 0 disables the
  timeout).
- @wait_res: read-only output status populated by the kernel (0 on event
  wakeup or no sleep, -ETIME when the wait expired due to @timeout_ns).

Wait expiration uses schedule_hrtimeout_range_clock() with
HRTIMER_MODE_ABS against a snapshot of ctx->clockid taken under
uring_lock, only after checking for pending local work and ready CQEs so
the non-sleeping fast path does no extra clock reads.

Signed-off-by: Artem Andreenko <miolini@gmail.com>
---
v2:
- Drop relative timeout support and IOU_LOOP_F_TIMEOUT_ABS; @timeout_ns
  is now always an absolute host-time deadline (0 disables), matching
  bpf_ktime_get_*() without timens_ktime_to_host() (Jens Axboe).

 io_uring/bpf-ops.c |  2 +-
 io_uring/loop.c    | 28 +++++++++++++++++++++++++++-
 io_uring/loop.h    | 19 +++++++++++++++++++
 3 files changed, 47 insertions(+), 2 deletions(-)

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index 6c2a587fb..b7cfe7cd6 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -107,7 +107,7 @@ static int bpf_io_btf_struct_access(struct bpf_verifier_log *log,
 	const struct btf_type *t = btf_type_by_id(reg->btf, reg->btf_id);
 
 	if (t == loop_params_type) {
-		if (off + size <= offsetofend(struct iou_loop_params, cq_wait_idx))
+		if (off + size <= offsetofend(struct iou_loop_params, timeout_ns))
 			return SCALAR_VALUE;
 	}
 
diff --git a/io_uring/loop.c b/io_uring/loop.c
index 234045916..3420c63c4 100644
--- a/io_uring/loop.c
+++ b/io_uring/loop.c
@@ -1,4 +1,6 @@
 /* SPDX-License-Identifier: GPL-2.0 */
+#include <linux/hrtimer.h>
+
 #include "io_uring.h"
 #include "wait.h"
 #include "loop.h"
@@ -19,6 +21,10 @@ static inline void io_loop_wait_finish(struct io_ring_ctx *ctx)
 static void io_loop_wait(struct io_ring_ctx *ctx, struct iou_loop_params *lp,
 			 unsigned nr_wait)
 {
+	clockid_t clockid = ctx->clockid;
+	ktime_t expires;
+	int ret = -EINTR;
+
 	io_cq_wait_arm(ctx, nr_wait);
 
 	if (unlikely(io_local_work_pending(ctx) ||
@@ -28,10 +34,26 @@ static void io_loop_wait(struct io_ring_ctx *ctx, struct iou_loop_params *lp,
 		return;
 	}
 
+	if (lp->timeout_ns) {
+		expires = ns_to_ktime(min_t(u64, lp->timeout_ns, KTIME_MAX));
+		if (ktime_compare(io_get_time(ctx), expires) >= 0) {
+			io_loop_wait_finish(ctx);
+			lp->wait_res = -ETIME;
+			return;
+		}
+	}
+
 	mutex_unlock(&ctx->uring_lock);
-	schedule();
+	if (lp->timeout_ns)
+		ret = schedule_hrtimeout_range_clock(&expires, 0,
+						     HRTIMER_MODE_ABS, clockid);
+	else
+		schedule();
 	io_loop_wait_finish(ctx);
 	mutex_lock(&ctx->uring_lock);
+
+	if (!ret)
+		lp->wait_res = -ETIME;
 }
 
 static int __io_run_loop(struct io_ring_ctx *ctx)
@@ -50,6 +72,10 @@ static int __io_run_loop(struct io_ring_ctx *ctx)
 		if (step_res != IOU_LOOP_CONTINUE)
 			return -EINVAL;
 
+		if (unlikely(lp.flags & ~IOU_LOOP_F_MASK))
+			return -EINVAL;
+
+		lp.wait_res = 0;
 		nr_wait = io_loop_nr_cqes(ctx, &lp);
 		if (nr_wait > 0)
 			io_loop_wait(ctx, &lp, nr_wait);
diff --git a/io_uring/loop.h b/io_uring/loop.h
index 4dd4fb3ae..a9d7bd4fc 100644
--- a/io_uring/loop.h
+++ b/io_uring/loop.h
@@ -4,12 +4,31 @@
 
 #include <linux/io_uring_types.h>
 
+#define IOU_LOOP_F_MASK			0U
+
 struct iou_loop_params {
 	/*
 	 * The CQE index to wait for. Only serves as a hint and can still be
 	 * woken up earlier.
 	 */
 	__u32			cq_wait_idx;
+	/*
+	 * Wait control flags (must be 0).
+	 */
+	__u32			flags;
+	/*
+	 * Optional absolute wait deadline in nanoseconds on the ring's clock
+	 * (host time, matching bpf_ktime_get_*). Zero disables the timeout.
+	 * Persists across loop_step() iterations until modified by the BPF
+	 * program.
+	 */
+	__u64			timeout_ns;
+	/*
+	 * Output status from the previous wait (read-only for BPF):
+	 * 0 if woken by events/work or no wait occurred, -ETIME if the wait
+	 * expired due to @timeout_ns.
+	 */
+	__s32			wait_res;
 };
 
 enum {
-- 
2.54.0 (Apple Git-157)

