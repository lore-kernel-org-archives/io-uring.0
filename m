Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.250
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632280;
	b=WpFNWhYYlg5DZnVtQj5qIXcKckJrIkcdDlB3hsWBq6TOxIInX2hjSPJ0qd/poxtsLGAt
	 qS9oQiWAF51ptdby93f3DGfaQpjh+EnPPp/b6eZvclfTq8xLCRmh9aapHZ1eHXu8v/qXY
	 7sQm3W+uBeUaPkTVIF8ApmC1FxoMVKRGRRqW0xl8LtONKtYm3p7IoLxnxzwMbNuDRGILs
	 VaD93iHXVH4q+VNcLgbG6ZCIHXoMEYlqP6c+VK9sLVM7UY2ChJ8KuwRagTaCPjZQBEYCZ
	 lQOC4T2ldwP7UFK+82WHziq4g7ePNOZw3wXbsXoa5JDaaS1dA6B7U9vC/sGQ9+j6A2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632280;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=njmYXY7/zC4AfAnbD5QYPXiWKZOtFVhKnrlFm1Dmv6s=;
	b=ZIU6t09o0bL/QE4lvMdAlrjQ7SIAEqbnNQhlxv9b2NOg0Mhap79C1NcmGf8BGtOG7Wi8
	 SWxupuJ8Vhbs72EPydM4H7ZVn/WtBIjRfB3UJOCWfo2+bij10tsycjnr7B5rEneh9rN6o
	 I/KIefzJtNY7ZGf1N1GcQJX46qrQ2V0Va0yWfzg47pwHhfsbuR3j+lwPJtta12ULcTxn8
	 Yg738oCyGTYEZ65a69l2noBiU7HwwkJFg1Tjn5Ya7vrDbMqDyekIPqaoGuV9S9D99rJDR
	 SeKJ+PnSEAFFeAKc7HpcEzrIEJqBwrxkXPk2FjRgBqa9eVRadtJGkkh98LOah9z05QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lxF3yB5A;
	arc=none smtp.remote-ip=95.215.58.250
Received: from mta1.migadu.com (out-250.mta1.migadu.com [95.215.58.250])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E15C606A31D
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 08:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E15C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=lxF3yB5A
X-Envelope-To: io-uring@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zZZyqoum3W9LvHxxfTuAMdWdlxBZXgCCCMIWvv0btBQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796632277; v=1; x=1797237077;
 b=lxF3yB5A9SRLBBS+SCWbU7Z9yIBcTGQ+zTQCv2q8zxePQSwsXu+OKR3Ov6HD99IF4CIyLIkS
 k9hc+Us+WFr17Rcc0QtTM0qWdseauiv4TsVkxHv0o9VQjGGNfDgTTcMtxanOse2x/wuJJylmmEA
 rorxMIwwCWlqSqCE09D1qMR0=
X-Envelope-To: io-uring@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id fed38e547b10a4ce;
	Mon, 07 Dec 2026 08:31:17 +0000
X-Mizu-Trace-ID: fed38e547b10a4ce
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
Subject: [PATCH v2 1/2] io_uring: account the per-ring and task contexts to memcg
Date: Mon,  7 Dec 2026 16:30:59 +0800
Message-ID: <20261207083100.467469-2-cui.tao@linux.dev>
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

Charge the remaining plain GFP_KERNEL allocations that scale with
user configured state: the io_ring_ctx, the SQPOLL io_sq_data, the
io-wq hash map, and the io_uring_task allocated when a task first
touches a ring.

The larger surfaces around them are already charged:
io_mapped_ubuf and io_rsrc_node since commit 075d5837bafc
("io_uring/rsrc: charge buffer arrays and nodes to memcg"), and the
tctx node and its XArrays since commit 0b34e7b20a48
("io_uring: charge tctx nodes and personalities").  A few per-object
allocations stay uncharged for now: the tctx percpu counter,
the ring percpu_ref, and the io-wq cpumask.

Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---
 io_uring/io_uring.c | 2 +-
 io_uring/sqpoll.c   | 2 +-
 io_uring/tctx.c     | 4 ++--
 3 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 671ea991d582..bd4c4bd7ef73 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -229,7 +229,7 @@ static __cold struct io_ring_ctx *io_ring_ctx_alloc(struct io_uring_params *p)
 	int hash_bits;
 	bool ret;
 
-	ctx = kzalloc_obj(*ctx);
+	ctx = kzalloc_obj(*ctx, GFP_KERNEL_ACCOUNT);
 	if (!ctx)
 		return NULL;
 
diff --git a/io_uring/sqpoll.c b/io_uring/sqpoll.c
index d387488db2de..b82d3a285337 100644
--- a/io_uring/sqpoll.c
+++ b/io_uring/sqpoll.c
@@ -172,7 +172,7 @@ static struct io_sq_data *io_get_sq_data(struct io_uring_params *p,
 			return sqd;
 	}
 
-	sqd = kzalloc_obj(*sqd);
+	sqd = kzalloc_obj(*sqd, GFP_KERNEL_ACCOUNT);
 	if (!sqd)
 		return ERR_PTR(-ENOMEM);
 
diff --git a/io_uring/tctx.c b/io_uring/tctx.c
index 508a72fdfc1b..a5fe30993a37 100644
--- a/io_uring/tctx.c
+++ b/io_uring/tctx.c
@@ -23,7 +23,7 @@ static struct io_wq *io_init_wq_offload(struct io_ring_ctx *ctx,
 	mutex_lock(&ctx->uring_lock);
 	hash = ctx->hash_map;
 	if (!hash) {
-		hash = kzalloc_obj(*hash);
+		hash = kzalloc_obj(*hash, GFP_KERNEL_ACCOUNT);
 		if (!hash) {
 			mutex_unlock(&ctx->uring_lock);
 			return ERR_PTR(-ENOMEM);
@@ -85,7 +85,7 @@ __cold struct io_uring_task *io_uring_alloc_task_context(struct task_struct *tas
 	struct io_uring_task *tctx;
 	int ret;
 
-	tctx = kzalloc_obj(*tctx);
+	tctx = kzalloc_obj(*tctx, GFP_KERNEL_ACCOUNT);
 	if (unlikely(!tctx))
 		return ERR_PTR(-ENOMEM);
 
-- 
2.53.0

