Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388472;
	b=V0HBhXC8LEq1kkjVWNNQGWxHTvI0VWvbMeaEd0sgxTrvfGNW65Ae00rBaO2twRg95Sxv
	 B5oh3XE+XskGNwWBPZD4ilkMvuechLmVyyaWF0TGr/7DN+6LWU4xU7gxTupQt93WhjjSw
	 eJB6w/NDdo0vDvXQKkRObWa7G363sSTFXMRDnS9/s2ixxfz52z86dUszLNZXVgXFNwdKO
	 qjj/7k2ALCP7n0q7cate3e5pul+veXmgZSXuqKrsktfBnIZEc8lA1XaO9lPzDpYhTFpZU
	 6nBTAz/40ZOa5Rdecdnhgnb79xAnA58oSCMfcjO2/w2ZuwgokIVfw9Eyc8rXnjF34sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=aUyz+xLdLbr4e4vpdZYhQ7heg3NbMKsTFR1Rf+cq1m0=;
	b=1furZiu7QrAaE+aN50KjieO06H31kOYESl+klgBNp5pxJWR+/CS0RkpkQsmq2iLa/hXh
	 0StZZuLJShOTNXbtcXoTqbmQvQE96MEcTkexk31AysnN6einUeEwIrGqBDIAb+Lwwsygg
	 HbOxROhjyUSG0Ihw2OfJrRHi1vXxbVfayxyndormMTxyuu8HnoY9Qtj9I2TNBFQLzBk61
	 5E3Zr9BCmrMhfhDfNeWuzWHdAofEFuUlZ/f3ldlN/p0q/c+fdgrbdwLjgxk6uLY4XqL+j
	 JjG+33GFfj/+OESsz3Fsq7FlaFBOB4REZhl2zdCirSnDhJblIf9OismSZwKA7mpG7rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqdsysQ1;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552FD606A680
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 02:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552FD606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZqdsysQ1
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5cd9b3131so611756c88.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 18:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388470; x=1797993270; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aUyz+xLdLbr4e4vpdZYhQ7heg3NbMKsTFR1Rf+cq1m0=;
        b=ZqdsysQ1hyWp0lYurKNQNmZq5FFgWyHsyEdPtb4njmTGmwIct5CWSMztXjR2nmSSsa
         nlEJ1xfQabWYzyS+wdGiPTzIqx9nWxFQU34pu2yqKpv5CyJR9u4qS/tm9VY1uLFbfdp0
         youdCBrQL+X0aWG6hicr84o572dumtWbobkNc25y8mWVW55Yh1O4oV0sl/SFEqFv14z7
         RR1fQyogV449cuM8Ln+dCW7mwFgQrNsadxcX3S3fYKVFpT5YWQAdbUb0nGEaYoq56F41
         fzkqV49//fY+h8iHb0jAm9QtkydJny/hLPnbv0X6NIdhut+CWznyKsIiPiZc1ofAPIZa
         l4Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388470; x=1797993270;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aUyz+xLdLbr4e4vpdZYhQ7heg3NbMKsTFR1Rf+cq1m0=;
        b=ZHeTkx6t8E6aqg94ZgwQurcco5ZQzTj7olxOzK9bUufE7pNT6yxn+30KJetJ7JQlJ9
         sPq7f3oHWhEbQxxRe5qEnv7qHxP1YNMxixbGv20/1P420ZqRe/6v/Wlq6aGWWyOFsGLU
         EGe7Io0f+KraC6GkWt8S70PvCPDEc3Lz3tVIVVHPbZcvIyzDA1M2AGUMcxneXhByAQeZ
         v5U7Ck7evbGfVIcvJaQmZIOnkiYnKjvxQ6jJcbNyuExJ6rNHnbHSLqr4pRrSJHh1JxL6
         8IFAQrOUyk4QYKR98RGCorFAfquEB04alum086yUVzGKdpAGl0Z9aG+/u5ZTH5OttxYe
         Wqmw==
X-Gm-Message-State: AB4q+uE7miJRwKgYJdAhx+3uXPeCDJpCW5IuT4kIQkbFjsXJtHbdzKag
	ZIVremqRmPoaNrExPM0C+R6/Ed1yFPst9qbRycPqoAlLGuGwIxbrxSQB
X-Gm-Gg: AZFdTZduqxSwGngAS6c7OCyisEGW1Y1p75NNQTcvLLtp0F098RjxVXKP4Brg3lm5Kxu
	fqhP/DNVBSO+W1zYwfp1krGsjlQiG5wpQFbMjxXEmwIsXQd0Z02/Dau92Mc55/tMBRrNrBahEK0
	/NbZkOPEWdYKKLAlTvNhWy2tr0j8k0MpP16gOfChMq8tZXjlVDiDJYNGkVtR0iMlgD0rWXNeKHY
	4x/yoxSEE1zqNddIfstGONT71m/zs4iGtSXEJItn7+UZ2VMyuVINktF6h6vDYBfbUyEfTLc4mn6
	GK2je9sSfjMiJdTxVco0bAuE6PNsJDPqv+A0INzdjywjokCLX4tyT1R1ibRRvIRKSOWCDbu4DeV
	3OMqn+hMMc2ZFrojbAank7qMmH4CLAYsYIeKJ3I9fzDE9G6TX9WIkes7BUev4AiPwdAIsMlCz+f
	X7aVNXlIv/kLHhxqlA+PIFx2gZi4mZid43lpsvzFDclQPqooZTetsyrkVLgvdYhERwX+dl9+WCm
	vM786eo9ST2+Fl4U4DhnnSiFRO1U1j7tvdIYbHIFLPR5qUVfppDhwWX5SUhESrNPVVtGcCkrSHZ
	DCt+nPcEc6QYUCGmHNSLwz4z4o2cSF0r+gndzwhq1p3E8NCq9FX74UK8h+xFg1YAz4i+bffpcPw
	ClStc3WBNoTO5zNYGhCXKyCsv25nRsMv+oy+CMQCBGw2gTuijKXmz6F477WYB4CAC1hNqMOoKUr
	TM2OU+NVivgndO65GeQhTMdDNcGnw0SnL5GwPuyVUN8i2xg3yZOhNza0sZviDShz4YOmeildkO3
	3lk7jwhUkHs0CzFcTqWh82eyBEevlYzJEzduyRZeibgb83oWChgBq9eIMTLiOBhAKK8sMEgLs3X
	Uq4LCbfFkrhPVJRdUyFL9dfGFdLo1D3Bm1iIPXwHpK8get3QFxo=
X-Received: by 2002:a05:701a:6960:20b0:182:d0a8:d1a9 with SMTP id a92af1059eb24-1b8e11bc637mr819835c88.0.1797388470392;
        Tue, 15 Dec 2026 18:34:30 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm8044614c88.1.2026.12.15.18.34.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:34:29 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>,
	linux-api@vger.kernel.org
Subject: [RFC PATCH v3 2/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 18:34:27 -0800
Message-ID: <20261216023424.50214-6-miolini@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5409; i=miolini@gmail.com; h=from:subject; bh=3exU/JFVjFj9ObVg/vCHB6Hlq3pVRmR4EEpVO7HrK64=; b=owJ4nJvAy8zAJebzwOiZnvnNTMbTakkM2Yo/Nj47YL6ShcFWe8Gebfd2XGR+O+thSEU/U9LMJ V0T1U6/O7OoYyILgxgXg6WYIktj6/y1+vc/e8eUuNnCzGFlAhkiLdLAAAQsDHy5iXmlRjpGeqba hnqGRjoGOsYMXJwCMNWaIgz/CxW0uY8Gar4TtEi+XcFynPGUtdrmF0q/zhSXeQTOuSN3l+G/c91 h44f6aW/MLp3cr9qW1/LpeJ51hYGMps9F7lNTXy3nAAAiMFCl
X-Developer-Key: i=miolini@gmail.com; a=openpgp; fpr=81859FAD2FDFF34B5C74463D4CE032E62E37D969
Content-Transfer-Encoding: 8bit

Time-sensitive workloads such as 5G NR gNodeB DU/CU radio-slot loops,
O-RAN 7.2x fronthaul, and TSN applications schedule periodic activations
and packet launchtimes on PTP-synchronized CLOCK_TAI rather than
CLOCK_MONOTONIC (which drifts relative to GNSS/PTP grandmasters).

Allow CLOCK_TAI in IORING_REGISTER_CLOCK (via ktime_get_clocktai() and
HRTIMER_BASE_TAI) and add IORING_TIMEOUT_TAI (bit 8) to
IORING_TIMEOUT_CLOCK_MASK so IORING_OP_TIMEOUT and
IORING_OP_LINK_TIMEOUT can arm CLOCK_TAI deadlines directly.

Because CLOCK_TAI is settable (e.g., via clock_settime(CLOCK_REALTIME),
phc2sys, or ADJ_TAI), fall back to CLOCK_MONOTONIC for all relative
durations:
- relative io_cqring_wait() timeouts (without IORING_ENTER_ABS_TIMER),
- min_wait (min_timeout) on an absolute CLOCK_TAI wait,
- relative IORING_OP_TIMEOUT / IORING_OP_LINK_TIMEOUT requests with
  IORING_TIMEOUT_TAI (without IORING_TIMEOUT_ABS).

Signed-off-by: Artem Andreenko <miolini@gmail.com>
---
 include/uapi/linux/io_uring.h |  5 ++++-
 io_uring/io_uring.h           |  2 ++
 io_uring/register.c           |  1 +
 io_uring/timeout.c            |  8 +++++++-
 io_uring/wait.c               | 21 ++++++++++++++++++++-
 5 files changed, 34 insertions(+), 3 deletions(-)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index 401b33422..2fc7812c2 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -393,7 +393,10 @@ struct io_uring_waitid_info {
 #define IORING_TIMEOUT_ETIME_SUCCESS	(1U << 5)
 #define IORING_TIMEOUT_MULTISHOT	(1U << 6)
 #define IORING_TIMEOUT_IMMEDIATE_ARG	(1U << 7)
-#define IORING_TIMEOUT_CLOCK_MASK	(IORING_TIMEOUT_BOOTTIME | IORING_TIMEOUT_REALTIME)
+#define IORING_TIMEOUT_TAI		(1U << 8)
+#define IORING_TIMEOUT_CLOCK_MASK	(IORING_TIMEOUT_BOOTTIME | \
+					 IORING_TIMEOUT_REALTIME | \
+					 IORING_TIMEOUT_TAI)
 #define IORING_TIMEOUT_UPDATE_MASK	(IORING_TIMEOUT_UPDATE | IORING_LINK_TIMEOUT_UPDATE)
 /*
  * sqe->splice_flags
diff --git a/io_uring/io_uring.h b/io_uring/io_uring.h
index e4ee5d64c..b313faac5 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -590,6 +590,8 @@ static inline ktime_t io_get_time(clockid_t clockid)
 	switch (clockid) {
 	case CLOCK_BOOTTIME:
 		return ktime_get_boottime();
+	case CLOCK_TAI:
+		return ktime_get_clocktai();
 	default:
 		return ktime_get();
 	}
diff --git a/io_uring/register.c b/io_uring/register.c
index 802cfd6a9..38495369f 100644
--- a/io_uring/register.c
+++ b/io_uring/register.c
@@ -453,6 +453,7 @@ static int io_register_clock(struct io_ring_ctx *ctx,
 	switch (reg.clockid) {
 	case CLOCK_MONOTONIC:
 	case CLOCK_BOOTTIME:
+	case CLOCK_TAI:
 		break;
 	default:
 		return -EINVAL;
diff --git a/io_uring/timeout.c b/io_uring/timeout.c
index 9a98b996b..456f0a1d1 100644
--- a/io_uring/timeout.c
+++ b/io_uring/timeout.c
@@ -43,6 +43,8 @@ static clockid_t io_flags_to_clock(unsigned flags)
 		return CLOCK_BOOTTIME;
 	case IORING_TIMEOUT_REALTIME:
 		return CLOCK_REALTIME;
+	case IORING_TIMEOUT_TAI:
+		return CLOCK_TAI;
 	default:
 		/* can't happen, vetted at prep time */
 		WARN_ON_ONCE(1);
@@ -454,7 +456,11 @@ static enum hrtimer_restart io_link_timeout_fn(struct hrtimer *timer)
 
 static clockid_t io_timeout_get_clock(struct io_timeout_data *data)
 {
-	return io_flags_to_clock(data->flags);
+	clockid_t clock = io_flags_to_clock(data->flags);
+
+	if (clock == CLOCK_TAI && !(data->flags & IORING_TIMEOUT_ABS))
+		return CLOCK_MONOTONIC;
+	return clock;
 }
 
 static int io_linked_timeout_update(struct io_ring_ctx *ctx, __u64 user_data,
diff --git a/io_uring/wait.c b/io_uring/wait.c
index 4b15bbf6a..8b4ff1c3e 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -111,6 +111,18 @@ static enum hrtimer_restart io_cqring_min_timer_wakeup(struct hrtimer *timer)
 			goto out_wake;
 	}
 
+	/*
+	 * If min_timeout used CLOCK_MONOTONIC on a CLOCK_TAI wait, we cannot
+	 * switch this timer's base via hrtimer_set_expires(). Wake up so
+	 * io_cqring_wait() re-arms iowq->timeout on CLOCK_TAI.
+	 */
+	if (iowq->clockid == CLOCK_TAI) {
+		iowq->min_timeout = 0;
+		iowq->cq_tail = iowq->cq_min_tail + 1;
+		wake_up_process(iowq->wq.private);
+		return HRTIMER_NORESTART;
+	}
+
 	/* any generated CQE posted past this time should wake us up */
 	iowq->cq_tail = iowq->cq_min_tail + 1;
 
@@ -136,7 +148,12 @@ static int io_cqring_schedule_timeout(struct io_wait_queue *iowq,
 	ktime_t timeout;
 
 	if (iowq->min_timeout) {
-		timeout = ktime_add_ns(iowq->min_timeout, start_time);
+		if (clock_id == CLOCK_TAI) {
+			timeout = ktime_add_ns(iowq->min_timeout, ktime_get());
+			clock_id = CLOCK_MONOTONIC;
+		} else {
+			timeout = ktime_add_ns(iowq->min_timeout, start_time);
+		}
 		hrtimer_setup_on_stack(&iowq->t, io_cqring_min_timer_wakeup, clock_id,
 				       mode);
 	} else {
@@ -234,6 +251,8 @@ static noinline int __io_cqring_wait(struct io_ring_ctx *ctx, int min_events,
 	iowq.nr_timeouts = atomic_read(&ctx->cq_timeouts);
 	iowq.hit_timeout = 0;
 	iowq.clockid = READ_ONCE(ctx->clockid);
+	if (iowq.clockid == CLOCK_TAI && !(flags & IORING_ENTER_ABS_TIMER))
+		iowq.clockid = CLOCK_MONOTONIC;
 	iowq.min_timeout = ext_arg.min_time;
 	iowq.timeout = KTIME_MAX;
 	start_time = io_get_time(iowq.clockid);
-- 
2.54.0 (Apple Git-157)

