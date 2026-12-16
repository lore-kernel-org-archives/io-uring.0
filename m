Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379279;
	b=WjVsEmT0j4zF9yp22KUPeTJGc79bX0ChSjBmADl1WV0UdYQ/mWppJ8rOw8lM/5vUE9Ws
	 mO9A8RinZmNf2HUB/n7Uoz+/6klGQ5uzEvEQv0yJOj1Y9q6XlacPL+lMZIvUb8GOS7mqF
	 WJu98S/N41/Gq2JHTxLOWK1JrzHNr9L25GGSy3P8+wT+JGb5JZIdlDoIqtnwOtgkIIQsn
	 464wuhixjbrsizbbfqe/xsEVv5IoGxXHsnlF8dq6ZC5DVaFXQttePGHXJKlDkMT62DgQc
	 IhRqCq4IdI/2fHx+Raasq0K9NdIhSqY4FvQFTjhjLW+s5Ghs7dxuP2EcC872+wbp2Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=/OvycvX6KB5YnCyPSYNALvh6Ggv6+40D2GWsuhrPBfQ=;
	b=ldISaypWKEC53iI+V5rMJZnMALpFfCJNgNoAxssg8IBwU1CXGKQ2D3iWJakW5Z+QfosX
	 WVyexkI6CiWb0IBjmOImcrvZEAtsV9AFParAr/M2/K1nX99fWQ70IL0HQCFR0CXLiJ8sY
	 cW6HDcKoO/pjD6UvIic3BK4o2HUyFS+Lr9OyyEfHwCn+g8hlN6VfL0T8Is+2ZRuBsuBSf
	 3dVwGJP/ypA0BcIADQTqJRVUE3OxBn0uZE3AlJ64XXgNvjywdEElicRg30NK0v/5jzCoO
	 j3s71Y5Zx8JBhQta9jfBg8Rv+b7o3IWhwblPtTCeYJ1ANoAk5MDbpOGY7Sqfunea3iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKn0gQTL;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F7A606A321
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 00:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2F7A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKn0gQTL
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so1685763c88.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 16:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379278; x=1797984078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/OvycvX6KB5YnCyPSYNALvh6Ggv6+40D2GWsuhrPBfQ=;
        b=QKn0gQTLonBdw1pDmhGvkBxIUqGXicoAtEAA/xPO6SXLjvr2OcUcpOzdLOYMqy7EYV
         BeP34LtSXH636BzXrn9sm9yKBXu4t83XPjwdqCBIe32m+UF6JX9NlXFvXlUYm3c3x2Z7
         TxVJTR27v7Cs/OKvJhiabscsKV3mKagsczbpMO0hP34CiPJRZn3RetOCJIgZX9DJy84A
         UqIDo+au0VSUVMxCrGwkkBGnlxYhF4pZ66tbammywFWRnb4u+U7UUZbecQ2VJSjkrOyj
         +X2jK7Q65jAEfYfZhEB/HfRNzWPrYV9brUVK45sL6i6gX5w6yehJIZkMkoXCHoOLvbdf
         0QmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379278; x=1797984078;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/OvycvX6KB5YnCyPSYNALvh6Ggv6+40D2GWsuhrPBfQ=;
        b=dym1yFlMVpwkfpryUUYpus4gJDF7aUo6fP/4q7sR44jo1kQhvyCUgjTZXsY9EDgEA+
         uxcjt42FAGjNfmzidr6sG5NPKVeDY5J04Zt305A+nvTHk0lhyRUdXrlKwMNXKpt6fJmY
         PN/I8U3EePqGpc95K2N7KMNajvMjn/ul8Hk4LR2LV2H3txEnRCmbu8MrerzMQH1TjBpo
         w3LlERwanJBxmDmJCxlTT5MynN7/pxobb8ix3/yfLOXOJNJ/vXcj/tHqmQoRI9u74Ugb
         MbMw3mlSy6nPPAPtuUIj3q9e4W8TSz9cEx+FOwzg9XL7bcYygYsQBoggqcTeaf7Z26PP
         c+Ag==
X-Gm-Message-State: AB4q+uF2xmYF7IAYt9fMe81lhBx/PDLV5tp1FFvAYV3Uc9T65LR285id
	oj5o8cXnpljcwr43BUmlHPwgOpobKWb0k2JnZqkHlL+xb6ZwsqGtaRGo
X-Gm-Gg: AZFdTZdH03sn3CvAg0yBPuXppcs9gEhpMQDJD3neBEQshjik2MZLFFaWhFBsjgdz5wW
	QsogQNeyEIP+Us6jBDpkxdrskHFQWy/44+BsLoAZ7alijmpJGvGsaYkPIcE0mr1KNV0qcbQUCYm
	viXGyFbIM0xFJpYV+ORz4yOX47FvOh37FnqDKXc7DmE1jj+UO+nAqQS8NZ1JHyMdP8K/oa0vSiu
	rFnuzYvaFHoMXUlHiw8b/oU62p6cfZIUBldKKF8AEc68BKS9palTWZnAGb2U+EMLdTcSzKBjvI5
	EbU7zSrjzYJcauPi61UJhaqwt5epQ04F+5Hj8qerRwcoCoy0XiGsDzacxgKQTkEMfvKsA0CF/U8
	71LvqFOZ0tQR5kws52FH36J1uN4wDdDpXPFYFdJC3WlYRg0EQ+2ZMi297B4DLnDudohRKZFFqEQ
	ydW+d8+Tbiqci+wEMfWAabxuAjhoAhiOjWwojkZYLJDaeXNXI2apztlMtrNrBaHdX89jHDed5E9
	Hymhy/aFFuB+HyLyKovfRvJxGiDl0YygukJMMimScUGxpVLGjE1gTVj72uleXSKBnRSj78xG9Ix
	2zhmuROj45ujs95e6BpmyhnVgOlyc4TO5jrqN0rt0LoWkmPmdyINwwB7Ff795nz/VvG7HOEaKbA
	ArtyMBvyudh5vLcuBX3dbxu+Wn86agBWLD1bjbIOLAiWfuKloVEeKhjqjdsLQVFNv+mmMpddQkl
	iAyChQHskqOJ00QLWUHOl143uZTgJCkkCzx1v3pcCS4iYu3jbpYaCDwM/FXGX6Wz+RSySYDnpgA
	ApI+eLm3ho1d/y+fXQStMm9biaN3MNbu3abOYkzxKLLxYjdlPFiqjVfpeI6HKtZJsJRB9SKVzMv
	ICBW6wYKLXkkSdyRykJu5AwfBQvRKw==
X-Received: by 2002:a05:7022:7f0f:b0:1b2:490b:6fdd with SMTP id a92af1059eb24-1b8edb0b2ccmr380314c88.24.1797379277663;
        Tue, 15 Dec 2026 16:01:17 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78418aec6sm7103692c88.4.2026.12.15.16.01.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 16:01:17 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>,
	linux-api@vger.kernel.org
Subject: [RFC PATCH v2 2/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 16:01:15 -0800
Message-ID: <20261216000112.77497-6-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216000112.77497-4-miolini@gmail.com>
References: <20261216000112.77497-4-miolini@gmail.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3900; i=miolini@gmail.com; h=from:subject; bh=Y8c2Em5FMKe09PxiHnmWMVwWs7j1jgbqaKkgONl5jrc=; b=owJ4nJvAy8zAJebzwOiZnvnNTMbTakkM2YpXTn6tTtix008mZHMa2/3HX7q7bqZ96F76f+bGS 4GZLos1les7JrIwiHExWIopsjS2zl+rf/+zd0yJmy3MHFYmkCHSIg0MQMDCwJebmFdqpGOkZ6pt qGdopGOgY8zAxSkAU70/gJHhZcmOw9nr/wRYdGnqCMQeO3k677Ro/rWZqmYR1376PlWpZGSY0XL nieL7P5JXb8U2fRJJuesunhSxzcys8aP+zYR2/6+MABJcUzA=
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
phc2sys, or ADJ_TAI), fall back to CLOCK_MONOTONIC for relative
io_cqring_wait() timeouts when IORING_ENTER_ABS_TIMER is not set,
matching how POSIX hrtimers handle relative CLOCK_REALTIME timers.

Tested on arm64 QEMU with PROVE_LOCKING and DEBUG_ATOMIC_SLEEP after
setting a 37-second ADJ_TAI offset, verifying IORING_REGISTER_CLOCK,
future and already-expired absolute io_uring_enter waits,
IORING_OP_TIMEOUT with IORING_TIMEOUT_TAI, and conflicting clock-flag
rejection.

Signed-off-by: Artem Andreenko <miolini@gmail.com>
---
 include/uapi/linux/io_uring.h | 5 ++++-
 io_uring/io_uring.h           | 2 ++
 io_uring/register.c           | 1 +
 io_uring/timeout.c            | 2 ++
 io_uring/wait.c               | 2 ++
 5 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index cf1afd11b..af86553b3 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -357,7 +357,10 @@ enum io_uring_op {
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
index b2808222e..b8c2bee11 100644
--- a/io_uring/io_uring.h
+++ b/io_uring/io_uring.h
@@ -584,6 +584,8 @@ static inline ktime_t io_get_time(clockid_t clockid)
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
index db78059cf..43a6afd6d 100644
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
diff --git a/io_uring/wait.c b/io_uring/wait.c
index 584f98b1a..6645f5487 100644
--- a/io_uring/wait.c
+++ b/io_uring/wait.c
@@ -251,6 +251,8 @@ int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
 	iowq.nr_timeouts = atomic_read(&ctx->cq_timeouts);
 	iowq.hit_timeout = 0;
 	iowq.clockid = READ_ONCE(ctx->clockid);
+	if (iowq.clockid == CLOCK_TAI && !(flags & IORING_ENTER_ABS_TIMER))
+		iowq.clockid = CLOCK_MONOTONIC;
 	iowq.min_timeout = ext_arg->min_time;
 	iowq.timeout = KTIME_MAX;
 	start_time = io_get_time(iowq.clockid);
-- 
2.54.0 (Apple Git-157)

