Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797227893;
	b=ofJVNLqbr759VwWY85okym2D8rCOe1MfZXQOD9oRBrFTN1B3HRly+23SQUzCZWDhTsZE
	 S7dOC+ro0Jnr+3O4EdN7qbAN7XzWcbh5Nd3WyuhtXtOOKTKyzr0a3kWtdZNjgUnoBwCP9
	 eJSaOUt0wkD32VEYvb55SYZoLrvP0TwkqiRdFhArfUK0erP7W3d5plzB2u9VQI4LtHDmT
	 ZRNjpVA1ETQiRg4tJ0TQkC7l0Bk/e+mMwQ/cVIlsuFX7AAnJxle/LOGviHJ53zqcnwxPa
	 uRhFDiJAf4Mry3y8JB9rGHZWYJKqGWpbSlB9OYJv6lr+Be47oQXjyF9KrDZGOxqr3tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797227893;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=3EtsgPbSYMYpxGvGKdZVM3jWjCLtFxSpHqgBvudlnGA=;
	b=rn3845qZkWV4IAgB6hpbnfi/yzp2hPccdLn6S06A9U0mtSt9FhiuVft3gl/4RbHA31Wv
	 3LnDlPUnGgOmX57hD1+hQxtyH7O9qK2zlsNJkdk0sQQFWSID5UMpJxk0CBdZjX8NxGt1b
	 MZIcE0rig55yRQPdUvS2URtZPG/jxIzcEq1UJ9Z2PLeJFtmcu2PQVMZz7PE9o+MpT5Rd1
	 xfToBD8otR9p+FxGFaIwmY0CmjgQQzo4PBRzLr9SDCJ9Rrf9rDH6um1JN34q/7dSfK9nX
	 /CeQfYWlH7bJmu7ZkzQCpcCR3KZcX9YGHCLRU8hRCVTQP4Y1jdXTvkzcLsshmNOguQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MQb2NeFF;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C51C606A32D
	for <io-uring@vger.kernel.org>; Mon, 14 Dec 2026 05:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C51C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MQb2NeFF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=3E
	tsgPbSYMYpxGvGKdZVM3jWjCLtFxSpHqgBvudlnGA=; b=MQb2NeFF4NsmiUK1sS
	eEl53LMfUdSLd2pcrg2qFO1IjYV0EEjGJmlQ8y4kY8IO8AQFPLh2GDGuzgdhMj9x
	Lhv0lKb2Cx5mJ8SgjyqeraB2/N+lCmpY2Z68mhlveeVDNgjcSQfZBZRt/b8r8vWQ
	nfICjvDCNG1/BTsJKLL5JQutw=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBnbZZjhR9rwMrbNg--.12718S2;
	Mon, 14 Dec 2026 13:57:56 +0800 (CST)
From: shaos <shawnq1@163.com>
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org
Subject: [PATCH v2] io_uring: apply worker limits to existing task contexts
Date: Mon, 14 Dec 2026 05:57:55 +0000
Message-Id: <20261214055755.835153-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wBnbZZjhR9rwMrbNg--.12718S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CF43Cw4xWFW5Zr47Jw1xGrg_yoW8Zr15pr
	y3KrWFvrWrXasrWa4Utr47urW5ua1kCF40kryfJF1jyayUuF1akrWxtFy7KFy7KrykX3W5
	JrsYgasxCr4DAFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UpWl9UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8gQdK2sfhWRnNgAA3E

From: Shawn Shao <shawnq1@163.com>

When a task attaches to a ring with registered io-wq limits,
__io_uring_add_tctx_node() applies those limits only when it allocates a
new io_uring_task. If the task already has a context from another ring,
the destination ring's limits are ignored and its io-wq can exceed the
configured maximum.

Read the destination ring's limit state under uring_lock and apply its
limits whenever attaching a task context.

Fixes: e139a1ec92f8 ("io_uring: apply max_workers limit to all future users")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v2:
- Shorten the commit message and remove greetings, links, and unrelated environment detail.

Tested: unprivileged QEMU reproducer on Linux 7.4-rc6; baseline workers
were 1 control/8 positive, patched workers were 1 in both cases. The fixed
positive assertion exits with status 40 after observing one worker.

 io_uring/tctx.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/io_uring/tctx.c b/io_uring/tctx.c
index 508a72fdfc1b5..110bef21e1d68 100644
--- a/io_uring/tctx.c
+++ b/io_uring/tctx.c
@@ -153,15 +153,19 @@ int __io_uring_add_tctx_node(struct io_ring_ctx *ctx)
 		if (IS_ERR(tctx))
 			return PTR_ERR(tctx);
 		new_tctx = true;
+	}
 
-		if (data_race(ctx->int_flags) & IO_RING_F_IOWQ_LIMITS_SET) {
-			unsigned int limits[2];
+	if (tctx->io_wq) {
+		unsigned int limits[2];
+		bool limits_set;
 
-			mutex_lock(&ctx->uring_lock);
-			limits[0] = ctx->iowq_limits[0];
-			limits[1] = ctx->iowq_limits[1];
-			mutex_unlock(&ctx->uring_lock);
+		mutex_lock(&ctx->uring_lock);
+		limits_set = ctx->int_flags & IO_RING_F_IOWQ_LIMITS_SET;
+		limits[0] = ctx->iowq_limits[0];
+		limits[1] = ctx->iowq_limits[1];
+		mutex_unlock(&ctx->uring_lock);
 
+		if (limits_set) {
 			ret = io_wq_max_workers(tctx->io_wq, limits);
 			if (ret)
 				goto err_free;
-- 
2.34.1

