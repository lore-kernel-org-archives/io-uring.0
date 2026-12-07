Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.88
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632288;
	b=Ha0O8Veg8P87bN4wq5bGcayzZOFrhDrnGNnhBSJPvFSk0zceGI35MSaSyOCVL3Z9PA4o
	 CAR5EVYA1+mB+eM2cDqM3JXiJpfsLy9dfPebl+mQFvdkTMfrfBTeWhctpKc/gplqwYth4
	 MY4ONv/hmaK2gjmo6Q+vnceA99zRH+6ox7M7uKTzJC9QuNyYHO98reBcAZnOlN3om1QBj
	 wpAiJpNTXPiUVUJA+uccZ2tkOqmJjdKQ4s9X6eFNkMiTrUeEsC8aPEB1t9AzdMbrDg7dl
	 TXM+hCT8ZkNIrAL9Y8Ga02Cq0N2MI02GcBH9jjMjZVvv3satA8QNxnuR0tK6VXXtOZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632288;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tMg9g2RQ7bbSd4s8DFlA1cRng/DxA8MmqK0rTJ0rXxA=;
	b=ST35bcvNv1fizOcl6HvlC9qiPkpj59tsG7BqN2M1wvdgdxfw4jQePxWDBkACL7jB6gxA
	 9Lf1d+voDO8D4evCZok0GGwQP4JV2mfk4u07yo86offmcCvijK2L9Cxg6QhJvRImpNjo8
	 VaQ/jRwjD13QOPffoilJadaqbkbcZ9YPJp6TDt+RllXJtUkbjFtqymd/r6g/LfQWueo2V
	 Up7IsFmaTWKbfkYJjyb+IkRx0Kw1qJCCo512L/7VsbF9ZLR4k7rmacl+/AAf/WF+kuihp
	 u02MA8IKMyZvjCgMYYWTCirBZFnxDog9UQFAonjV8W6b5/oYpG6fFjjfRdTGXV9HUuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mB2yJ6OT;
	arc=none smtp.remote-ip=91.218.175.88
Received: from mta0.migadu.com (out-88.mta0.migadu.com [91.218.175.88])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB826606A33F
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 08:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB826606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=mB2yJ6OT
X-Envelope-To: io-uring@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=gdMGA5l1BYpfo33TtTTl82xkOHEcqA9FmtI68lS6XXg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796632285; v=1; x=1797237085;
 b=mB2yJ6OTmZnOAxtZLiYY893b6cuTizLlmft7AVi+v7vKpvp32R2iaTLgbDh0rvVqQNq8KVlu
 /6sEuLO39vIe+IPzyqb97bbPcXnZBrIfsECOenDFi3ySK/xql78uxJRmgDBiVbx4ra3LbkOhzNG
 x1az1a14EXA251haYZDsonN0=
X-Envelope-To: io-uring@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id ca117917c6f7bfe4;
	Mon, 07 Dec 2026 08:31:25 +0000
X-Mizu-Trace-ID: ca117917c6f7bfe4
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: Jens Axboe <axboe@kernel.dk>
Cc: io-uring@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	Caleb Sander Mateos <csander@purestorage.com>,
	Josef Bacik <josef@toxicpanda.com>,
	Hang Zhengyang <hang.zhengyang1010@gmail.com>,
	cuitao@kylinos.cn,
	cui.tao@linux.dev
Subject: [PATCH v2 2/2] io_uring: account the remaining per-object allocations to memcg
Date: Mon,  7 Dec 2026 16:31:00 +0800
Message-ID: <20261207083100.467469-3-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207083100.467469-1-cui.tao@linux.dev>
References: <20261207083100.467469-1-cui.tao@linux.dev>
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

From: Tao Cui <cuitao@kylinos.cn>

A handful of io_uring allocations still scale with user controlled
counts on plain GFP_KERNEL: the per-ring io-wq and its workers, the
alloc cache entry arrays, the provided buffer peek iovec arrays, the
registered eventfd contexts, and the head-page array that registered
buffer coalescing keeps.  The imu and node arrays of the same
registration path are already charged by commit 075d5837bafc
("io_uring/rsrc: charge buffer arrays and nodes to memcg").

Charge what is left.

Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
 io_uring/alloc_cache.c | 3 ++-
 io_uring/eventfd.c     | 2 +-
 io_uring/io-wq.c       | 4 ++--
 io_uring/kbuf.c        | 2 +-
 io_uring/rsrc.c        | 3 ++-
 5 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/io_uring/alloc_cache.c b/io_uring/alloc_cache.c
index 75cd0b07b97e..dd778f7f3d36 100644
--- a/io_uring/alloc_cache.c
+++ b/io_uring/alloc_cache.c
@@ -22,7 +22,8 @@ bool io_alloc_cache_init(struct io_alloc_cache *cache,
 			 unsigned max_nr, unsigned int size,
 			 unsigned int init_bytes)
 {
-	cache->entries = kvmalloc_array(max_nr, sizeof(void *), GFP_KERNEL);
+	cache->entries = kvmalloc_array(max_nr, sizeof(void *),
+				      GFP_KERNEL_ACCOUNT);
 	if (!cache->entries)
 		return true;
 
diff --git a/io_uring/eventfd.c b/io_uring/eventfd.c
index 63fe6e5d79ba..52f5d5b85f30 100644
--- a/io_uring/eventfd.c
+++ b/io_uring/eventfd.c
@@ -132,7 +132,7 @@ int io_eventfd_register(struct io_ring_ctx *ctx, void __user *arg,
 	if (copy_from_user(&fd, fds, sizeof(*fds)))
 		return -EFAULT;
 
-	ev_fd = kmalloc_obj(*ev_fd);
+	ev_fd = kmalloc_obj(*ev_fd, GFP_KERNEL_ACCOUNT);
 	if (!ev_fd)
 		return -ENOMEM;
 
diff --git a/io_uring/io-wq.c b/io_uring/io-wq.c
index 9609ae50dbd7..1fe513fac0ff 100644
--- a/io_uring/io-wq.c
+++ b/io_uring/io-wq.c
@@ -1016,7 +1016,7 @@ static bool create_io_worker(struct io_wq *wq, struct io_wq_acct *acct)
 
 	__set_current_state(TASK_RUNNING);
 
-	worker = kzalloc_obj(*worker);
+	worker = kzalloc_obj(*worker, GFP_KERNEL_ACCOUNT);
 	if (!worker) {
 fail:
 		atomic_dec(&acct->nr_running);
@@ -1393,7 +1393,7 @@ struct io_wq *io_wq_create(unsigned bounded, struct io_wq_data *data)
 	if (WARN_ON_ONCE(!bounded))
 		return ERR_PTR(-EINVAL);
 
-	wq = kzalloc_obj(struct io_wq);
+	wq = kzalloc_obj(struct io_wq, GFP_KERNEL_ACCOUNT);
 	if (!wq)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index ee2bd37d2db9..d1db43bf073f 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -290,7 +290,7 @@ static int io_ring_buffers_peek(struct io_kiocb *req, struct buf_sel_arg *arg,
 	 * a speculative peek operation.
 	 */
 	if (arg->mode & KBUF_MODE_EXPAND && nr_avail > nr_iovs && arg->max_len) {
-		iov = kmalloc_objs(struct iovec, nr_avail);
+		iov = kmalloc_objs(struct iovec, nr_avail, GFP_KERNEL_ACCOUNT);
 		if (unlikely(!iov))
 			return -ENOMEM;
 		arg->iovs = iov;
diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
index b51cdf8178fc..9b812549d3fd 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -839,7 +839,8 @@ static bool io_coalesce_buffer(struct page ***pages, int *nr_pages,
 	unsigned i, j;
 
 	/* Store head pages only*/
-	new_array = kvmalloc_objs(struct page *, nr_folios);
+	new_array = kvmalloc_objs(struct page *, nr_folios,
+				  GFP_KERNEL_ACCOUNT);
 	if (!new_array)
 		return false;
 
-- 
2.53.0

