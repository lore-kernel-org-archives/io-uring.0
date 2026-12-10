Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.114
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918770;
	b=sW5+gLKRpeTYrc+LXWwci5NlW/q+EG9aolC3vcqzCg1D8UDr9ZVVhnX/WJArCvt3TJQu
	 d8oJS83zskj/3mQ6h9wprDXoIye4bnkmjgUkHid2zq6dPmWLrEfAOwlfHor7gQFuvpOYg
	 PVQZHkU8iwrVKkSp4VjvfKKJQc+bBeki8g2mtojL8a8g/SRyx/lp2TiXS5G9/WeOggQBj
	 XICG1g3LhArfdrptHtg+oJ+uLJfqMRjsv132BY6UmpphHbRLFS8EGSc+HRh8ZxfKbY9SK
	 WBLFweF+8UAsnuB2CyfkmeywTJoKYHp4ECHL0GLRjBsYJw2rcuDKgsMvGoiw+FzWfwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918770;
	h=DMARC-Filter:DKIM-Signature:Cc:From:Content-Transfer-Encoding:
	 X-Lms-Return-Path:X-Mailer:Content-Type:To:Date:Mime-Version:Subject:
	 X-Original-From:In-Reply-To:Message-Id:References;
	bh=RNDRU7Ra8IW6pa6jzWH01R5SjyGs8t3thwYl2kfh/Xw=;
	b=a14lmRYHkWrdIK0Ux/C6dhUDwQ14W2Lz9leuj6QfXDxrRtbut8qSu2FHkqhmAOjGhZRf
	 KDWMc3/acC1/PGJOVbu1rhH3fwccujEOk5/hHAM1g/xrmjB5PjCtpP2wBecphOc5oMd1H
	 huJFCZ8JgmAz7Cf6KBi1xcnwAv6v3LG5Klm/+GOZDAPVJW11N7tASRewIsWdeXq4NpfHp
	 ij7ZMU0itvjIvpSzE1/V9SpLgt0BolS4J+UVOXCYhHC09yiyEwnNf//NzPBC4n96nDS82
	 0E3eS9rVTJwNBMil0PiCgXXLRi+wtU0xI/engfVa7RFpHyOKabiiUYMmPNx97N125MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=GqufGoEY;
	arc=none smtp.remote-ip=209.127.230.114
Received: from va-1-114.ptr.blmpb.com (va-1-114.ptr.blmpb.com [209.127.230.114])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A0A606A31D
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 16:06:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75A0A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=GqufGoEY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796918765; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=RNDRU7Ra8IW6pa6jzWH01R5SjyGs8t3thwYl2kfh/Xw=;
 b=GqufGoEY77szONmHKZ1MuxaZ1XoB2hwy9SPWjLj6eHEg/CVpDREmwPHRxjZaup2VuDmMOI
 NDXfKeA5xhDhqcfWkeFv+ZhHoio1UBLUmN39Ot99SkQqtoda2BJPNtlGWSXbfAYyP9eKyb
 8VlstcIrDKo8e4knmgScQWrwZhGQwkh4hdP/vD/BT0Uhi+935ccR45G9YP5Ar3N21OWYJK
 dFEBFUg8vMZkhnVyA9ztHu/65XoLo0Gwh9cxFBzI7Hb+cfvst9WzZCBo10nvM5QLlR1lAt
 mmcKlLJ2yE5YqknXjLMfNTD5JYau+ZP5FBe0m97VBp4Hssr533cxg44x93bN8A==
Cc: <io-uring@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	"Zhao Gongyi" <zhaogongyi@bytedance.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b1acdeb+0f6cf9+vger.kernel.org+zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
To: <axboe@kernel.dk>
Date: Fri, 11 Dec 2026 00:05:34 +0800
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH 1/2] io_uring/sqpoll: stop SQE submission during teardown
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
In-Reply-To: <20261210160535.54513-1-zhaogongyi@bytedance.com>
Message-Id: <20261210160535.54513-2-zhaogongyi@bytedance.com>
References: <20261210160535.54513-1-zhaogongyi@bytedance.com>

io_ring_ctx_wait_and_kill() kills the ring refs only after taking
->uring_lock. SQPOLL holds that lock while submitting an SQE batch. In
the reported hang, io_uring_release() waited for the lock while SQPOLL
ran io_queue_deferred() under io_submit_sqes().

Publish a stop flag before waiting for the lock and check it between
SQEs. Keep percpu_ref_kill() under the lock to serialize it with request
refills. Continue reaping IOPOLL completions after submission stops.

Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 include/linux/io_uring_types.h | 3 +++
 io_uring/io_uring.c            | 5 +++++
 io_uring/sqpoll.c              | 4 ++++
 3 files changed, 12 insertions(+)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 7a83511..dd2785c 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -340,6 +340,9 @@ struct io_ring_ctx {
 		/* internal state flags IO_RING_F_* flags , mostly read-only */
 		unsigned int		int_flags;
 
+		/* sqpoll stop-submitting flag, set on teardown */
+		bool			submission_stopped;
+
 		struct task_struct	*submitter_task;
 		struct io_rings		*rings;
 		/* cache of ->restrictions.bpf_filters->filters */
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e04c869..58f05c1 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2176,6 +2176,9 @@ int io_submit_sqes(struct io_ring_ctx *ctx, unsigned int nr)
 		const struct io_uring_sqe *sqe;
 		struct io_kiocb *req;
 
+		if (unlikely(READ_ONCE(ctx->submission_stopped)))
+			break;
+
 		if (unlikely(!io_alloc_req(ctx, &req)))
 			break;
 		if (unlikely(!io_get_sqe(ctx, &sqe))) {
@@ -2660,6 +2663,8 @@ static __cold void io_ring_ctx_wait_and_kill(struct io_ring_ctx *ctx)
 	unsigned long index;
 	struct cred *creds;
 
+	/* stop SQPOLL submission before blocking on ->uring_lock */
+	WRITE_ONCE(ctx->submission_stopped, true);
 	mutex_lock(&ctx->uring_lock);
 	percpu_ref_kill(&ctx->refs);
 	xa_for_each(&ctx->personalities, index, creds)
diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index 144688e..1a620cf 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -231,6 +231,10 @@ static int __io_sq_thread(struct io_ring_ctx *ctx, struct io_sq_data *sqd,
 	if (cap_entries && to_submit > IORING_SQPOLL_CAP_ENTRIES_VALUE)
 		to_submit = IORING_SQPOLL_CAP_ENTRIES_VALUE;
 
+	/* stop submitting, but keep draining ->iopoll_list below */
+	if (READ_ONCE(ctx->submission_stopped))
+		to_submit = 0;
+
 	if (to_submit || !list_empty(&ctx->iopoll_list)) {
 		const struct cred *creds = NULL;
 
-- 
2.39.5 (Apple Git-154)
