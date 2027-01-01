Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833892;
	b=nEQylTBGDt4pK1EwRQBR8z+WVLYvtclXFpJmDskS/3ZGClj97z1/53YlK43OgI7GzHsC
	 CLfFnsb5xY5YDHMzax0o+dsWP6htwE94dSZtug6wD0BFa4BGELCTWhZIsmy/Hx7YR6F/4
	 5BPTwbRsJaUnGtTU3GyVdOKpvNXNu1HtKxyGhbKuHVBL7QC/KPwik18GFw+C4WHnuR08A
	 Rp+K28IA6obU94xwbdMM+ACRlBwQXkndLtLI1FfYbXzrh3rezF0vfH4qWdyoAHA1oyDID
	 gB4qp5I1RyT1y+T2ss6i1eDK/BU4mnp+EhWmrFV52+fUrer20o8a5bzsMYm497g3qOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833892;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
	b=iBa0amxZADnaG9XZWOBrtYA/kbQxF5puvBazKIlH878qsBaPx9RjlMxGQ8fdwPsrJdPW
	 SPqPyKM7SFRs/FCFTjkEo8Hv5c0B6RDHlartZlEnTe1PkEK+2w/crrIgGcDTF+aBrByNK
	 STO5HFM9JeyyOqZ8JjlhKkzwlB6RoeobsJjFj6l1I14UT62WjRDjfu2tCCxIq/xvKM9h+
	 fD53LH+BkLLucktguNqsk3RFDpEAagRL3iJaI3XLqx1BK2h6ga3nemMZPtMPOXcuU0eV9
	 FpmFAX0KkzjLSIAWevoUEdkaoUCq93vTcEaI7GQwRYV/GA50dWXOzVKhnoav6w/SC3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gK1FWGW8;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5023D606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5023D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gK1FWGW8
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86672d0adb5so5932411a34.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833890; x=1799438690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
        b=gK1FWGW8l++C6O8uEtaEfp5XwK5DRb86S5oGQJHZNTEEJ+8DE5Tv0wxWCCRjfyVm0H
         ZLbQSuYAvRpBFhEhOnBFrNJWlzmJKS1lrDEGIv56VPuAgffKwh+jAWnCDiQ4OtgbLo3q
         iWYlLdT0K73NFChU6xFUu7m49B1Eyk/Wz/iPNqWgUAwxxdKe5Zu6dKtQX3wi3JpaKAvz
         Lx7fJb2y7k9+fipx0IDuw+8PkN05tJ0D4tTp2+zD9YDHnp7Wh70chltFrB/sjsaLGgF8
         cpJdrgLJ5oZwZs1nLvSaMT8XRF0Wt4Z+GzWDs7suU+viPOu0Th6uZLYCybtkF4qG4QXD
         2o0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833890; x=1799438690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
        b=MCuBZRKYwoAJ1YiENHV6DwGYji3ktcCqTkNU0FT5XJbp6TNbwDY7FXJrl7TLOR3NL6
         D1e5Sm4m+pwgh/SQr3YO9nc2emLyxqSsW6pkGmYiUg30EHESMxAqrJAd5RJLXqe7Wr9j
         +cpRwHBFqFV2+HiXLW5zd0X+w2cCfIuAQ850pXUBPTnl37PnKOPe3nT19+/8nxZFiUWw
         IA5Ut9lLK2/SilXZuBVOQKz1QDRe4dKzBMJXirtGKjFar/y5d6HVonzW7gGrmxXikU1a
         SyHC/r7ubb92tfH4S5TGDTihtqK/KhQe2+vSDV45LQ9/SzPH97sPLGlzRYzku+Zr0R9U
         X+qg==
X-Gm-Message-State: AB4q+uHQ0/IQrtnzBAMhKgVG+PVN6+s4yXHCDL5mIY25iXqFHm6qPBgG
	t6ictdKVCt91/ss/rKqiW75wQJDd5rkDOnn7LoM/Kr+oa7jgDZRmOFyqNdLcTL7Ly5sMjmxwe2F
	pnr0cqy4=
X-Gm-Gg: AZFdTZf7odIhOdQOwcgP4fDRm2gvYmmdrvOuH3usdVl3U5gpxYK79ChfwLIb7yrZauA
	yYRZTyt8fijaI02Wl2FLjwgtMByplnT7NOgGz9iaUSwqTz4n4e3dSLJIx+TBnxHVn6SfkQBFSUH
	cjJAAudZd6ndo5JLBOjh+vq6b4uRgZ+A0Nf8LmrztY6szZeLDYFU1O9y5TqSNyBHoO17hr2aJXg
	cSPNtJui7Lr5nRXsZHYY6+V8hWIbHeE3AfEQYbIsDPbMbIqCkfhy4hgue5C7VdgycD1mJr6/bRj
	XiLJMY11JheZst9LOW5z6U5DzcLcPBzmPhS/0jA13o6flPzND1eh4H8C2vYscb0A011o5YM//cI
	bRPaIIrQ/XpxErz9QqZwcIgpP4pSW+dckD8mAXxEPuyctDMbGsjnA8kHs/H9nUPHZDamjaLS6mH
	EdAhNt6cNp1nbO0yIV7q/+tBjR16MT4oqbMoPTsGaEN31Ic6Ks/cL5CoFXNZLEm7kR5qyxTfvsi
	o8AtL7KgqdB4A2hSdZvgA25o1iJyw4yRRzIOJwFC2d2pkc/gfmUn7kGt+smpDXwJSYCgitoZ8qa
	fK3gCg/oZnF2n4zx0wP0SocDlKECBWc0uQqBHRel3v3i+78rFzciqaoyQPxNcdhAYlwpF56qM/B
	4kRXxfSZnkc04KY4uw3e73cYxKDzgJpBKG6zlfAMZFekjm5YTpz6qUhI2cg==
X-Received: by 2002:a05:6808:1201:b0:596:f041:7fc4 with SMTP id 5614622812f47-596f041936dmr9412531b6e.5.1798833890319;
        Fri, 01 Jan 2027 12:04:50 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58942ed8d15sm24216699b6e.10.2027.01.01.12.04.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 01/21] io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
Date: Fri,  1 Jan 2027 20:04:26 +0000
Message-ID: <20270101200446.2885154-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200446.2885154-1-axboe@kernel.dk>
References: <20270101200446.2885154-1-axboe@kernel.dk>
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

From: Pavee Zheng <pavee.zheng@gmail.com>

Commit 3ef2b935f9cb583f7d01718962dcb6e136f76335 upstream.

On !PREEMPT_RT, bpf_io_unreg() can race with io_ring_ctx_free() and hit
a use-after-free on ctx->uring_lock during mutex_unlock().

A mutex must remain allocated until mutex_unlock() returns.
bpf_io_unreg() holds no reference on the ring and relies on
io_unregister_bpf_ops() to serialize against teardown, unlocking
ctx->uring_lock while still holding io_bpf_ctrl_mutex. However,
io_unregister_bpf_ops() first takes ctx->uring_lock without
io_bpf_ctrl_mutex and returns early when ctx->bpf_ops is NULL. If
io_unregister_bpf_ops() contends on ctx->uring_lock while bpf_io_unreg()
holds it, it can acquire the lock as soon as __mutex_unlock_slowpath()
clears lock->owner, observe the cleared ctx->bpf_ops, skip
io_bpf_ctrl_mutex, and free ctx before __mutex_unlock_slowpath()
acquires lock->wait_lock:

    bpf_io_unreg()                    io_ring_ctx_free()
    ==============                    ==================
    mutex_lock(io_bpf_ctrl_mutex)
    mutex_lock(ctx->uring_lock)
    io_eject_bpf(ctx)
                                      io_unregister_bpf_ops(ctx)
                                        mutex_lock(ctx->uring_lock)
                                          lock wait_lock
                                          set MUTEX_FLAG_WAITERS
    mutex_unlock(ctx->uring_lock)
      clear owner
                                          __mutex_trylock() succeeds
                                          unlock wait_lock
                                        ctx->bpf_ops is NULL -> return
                                      ...
                                      kfree(ctx)
      lock wait_lock  <-- UAF

Since commit a905ff43362e ("io_uring: free the ring from an RCU work"),
the RCU grace period runs before io_ring_ctx_free() and the final free
is a plain kfree(ctx), matching the original layout when
io_unregister_bpf_ops() was introduced.

Narrow the ctx->uring_lock critical section in io_eject_bpf() to only
clearing ctx->loop_step, remove the ctx->uring_lock guards from
bpf_io_unreg() and io_unregister_bpf_ops(), and clear ctx->bpf_ops last
with smp_store_release() after mutex_unlock(&ctx->uring_lock) has
returned. In io_unregister_bpf_ops(), check ctx->bpf_ops locklessly
with smp_load_acquire() before taking io_bpf_ctrl_mutex. Because
bpf_io_reg() holds a file reference across io_install_bpf() (which
publishes ctx->bpf_ops via WRITE_ONCE()), io_unregister_bpf_ops() cannot
race with registration. When the fast path observes NULL, the
release-acquire pair orders the completed mutex_unlock(&ctx->uring_lock)
in io_eject_bpf() before subsequent ring teardown and kfree(ctx), and
bpf_io_unreg() makes no further accesses to ctx; otherwise,
io_unregister_bpf_ops() serializes through io_bpf_ctrl_mutex.

Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")
Cc: stable@vger.kernel.org
Suggested-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
Link: https://patch.msgid.link/20261216-patch-fix-vfs2-iouring-bpf-ops-unreg-v2-1-13ef7153bbec@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/bpf-ops.c | 36 ++++++++++++++++++++++--------------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index 419a515a3a0d..dc20c7b45e66 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -197,7 +197,7 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops,
 
 	ops->priv = ctx;
 	ops->link = link;
-	ctx->bpf_ops = ops;
+	WRITE_ONCE(ctx->bpf_ops, ops);
 	ctx->loop_step = ops->loop_step;
 	return 0;
 }
@@ -227,15 +227,25 @@ static void io_eject_bpf(struct io_ring_ctx *ctx)
 {
 	struct io_uring_bpf_ops *ops = ctx->bpf_ops;
 
+	lockdep_assert_held(&io_bpf_ctrl_mutex);
+
 	if (WARN_ON_ONCE(!ops))
 		return;
 	if (WARN_ON_ONCE(ops->priv != ctx))
 		return;
 
+	scoped_guard(mutex, &ctx->uring_lock)
+		ctx->loop_step = NULL;
+
 	ops->priv = NULL;
 	ops->link = NULL;
-	ctx->bpf_ops = NULL;
-	ctx->loop_step = NULL;
+	/*
+	 * Pairs with smp_load_acquire() in io_unregister_bpf_ops() so that once
+	 * ring teardown observes NULL without taking io_bpf_ctrl_mutex, the
+	 * mutex_unlock(&ctx->uring_lock) above has completed and no further
+	 * accesses to ctx remain.
+	 */
+	smp_store_release(&ctx->bpf_ops, NULL);
 }
 
 static void bpf_io_unreg(void *kdata, struct bpf_link *link)
@@ -248,7 +258,6 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 		return;
 	ctx = ops->priv;
 	if (ctx) {
-		guard(mutex)(&ctx->uring_lock);
 		if (WARN_ON_ONCE(ctx->bpf_ops != ops))
 			return;
 
@@ -256,20 +265,19 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 	}
 }
 
+/*
+ * ->bpf_ops is write-protected by io_bpf_ctrl_mutex. Check it locklessly first
+ * to avoid taking the global mutex when no bpf ops are attached; observing NULL
+ * orders the completed mutex_unlock(&ctx->uring_lock) in io_eject_bpf() before
+ * subsequent ring teardown and kfree(ctx).
+ */
 void io_unregister_bpf_ops(struct io_ring_ctx *ctx)
 {
-	/*
-	 * ->bpf_ops is write protected by io_bpf_ctrl_mutex and uring_lock,
-	 * and read protected by either. Try to avoid taking the global lock
-	 * for rings that never had any bpf installed.
-	 */
-	scoped_guard(mutex, &ctx->uring_lock) {
-		if (!ctx->bpf_ops)
-			return;
-	}
+	/* Pairs with smp_store_release() in io_eject_bpf() */
+	if (!smp_load_acquire(&ctx->bpf_ops))
+		return;
 
 	guard(mutex)(&io_bpf_ctrl_mutex);
-	guard(mutex)(&ctx->uring_lock);
 	if (ctx->bpf_ops)
 		io_eject_bpf(ctx);
 }
-- 
2.55.0

