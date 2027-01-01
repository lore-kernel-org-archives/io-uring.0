Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833856;
	b=adnN5RbKDbBxKMyjmXH/eMR/F4/w+SoRiZ9BcQgeZnd2l1skDRKT7bVlr5eQi1FsO8Nj
	 fgFLDdgv7caNeniCJw6ZW8NstoqTNMqJbZpvFBYMR52TLSyd5QYWbdr8frE0kf0+k/Qul
	 4cPhVVpBLiVi5GrcuvDItIRYc8f8y7ca0rUqhyrs1aWieoRugmyF8FaiwItQHnr1+89qs
	 TMIoJdY19vPZe2EmHP7EozOsPViqebBsyPStMf+ZA+9PalyZGEK/+LUJNegw/yzQVPMvN
	 agbNV3MhVXPdv7ihapGdE89mFF8gPoTNqeBq9S+//B+OQRN3jflpH5pvr+tSLcClplQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
	b=SAPJxmWPUqPLJUo9OJA26BFOtFrKSmh8UZ+vIPoiFwns5I5XBAxLZjDWcqbtO/xoJZRx
	 OcftiVVT+ufKB1P5bd9zc0fLH1+jsJY6MFYVhcalaHitbZFKIN1jKDBfDUO8k5/6tk31e
	 r/PuHgU9vabWzEJFZkpVD7oYzIVgpfYPPzAXl6yByNL0NdDOzi9fghG6Ul6BSJyZ4TP92
	 yrzXb0srC+7ijCaD+JWusRI1oUj1Ri0cm7mrdEwx1k9zK7lgqD8alDsoczi0BG3vfBrgy
	 fpSeqKNJ0jGIHVaaQg+Mv9ry/JsRr6fff+vGfQw0X68F1HOyIdxUZeLvy386wrKalhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="gQXj/jbo";
	arc=none smtp.remote-ip=209.85.161.47
Received: from mail-oo1-f47.google.com (mail-oo1-f47.google.com [209.85.161.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55519606A688
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55519606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gQXj/jbo
Received: by mail-oo1-f47.google.com with SMTP id 006d021491bc7-765a6b17886so300214eaf.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833854; x=1799438654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
        b=gQXj/jboMtiB+7iIWxQSCGYukT7/OyhaXYfDUa0//btEBXYw0yONiD6hkr0oqYtz9v
         dkyQx4J812TpZoOCsKuv8GrXHS28D53XQOxOLu3lP+jaTcoIgUwfLOjiE8JLDcymPZtb
         fdaAhIxM9/9dbOwWn9w8KPGT4VWYPKCMAc/Xu+VTuaLR/w8Yzc78ez3+Dpjta4qtd3X5
         /aTljfgpUX/cEmGCpThB4ROJcfpeDboTq6hofrgCcrfk2sAzJXBJYRkYmVFWTeK7u7NM
         tGgR0bg1oXNZVMW+H23PGPWPIslrh3Y5BZ9dV1fNyCh0iqzXjOoPV3haoR/aD/davemW
         Gfig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833854; x=1799438654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S8OHV68EMtLFxHkJP5wfDSqIwUO+2Cb/7ML8qjJOSIE=;
        b=UmUyxkrCHp1S4okbsorgnwDwZmQIaKQFSBywq4MJpPLlA2cbGTGmKKfbmxds32TNJ9
         WRgSgmLpVVaRUpE7SisMX6uhmA41Ms+5u5+UUkfAdA/6UyuSP0Dpqxo8b2C537LzVLj1
         7hk5nOgSOEWvULK1XOlyA8oH09GZNpUyjSk7lBMQUtJjWpxWvvyesbQwAyJk5CkSYgli
         lLnzcOCS9YX+npVbXN9dQfeuMBbWmANB3xgL91Tm3zU0JBFAAsRNouloD8Msp5YlsoiP
         K38dhaeRQvch7mgUC+UZfXcyH8irz3yuOuxUIji6qb5hkjW4olnrvHIgIDTr+9CeKPJT
         y5hQ==
X-Gm-Message-State: AB4q+uFMiUiAGhkoKI4ZTEmC5jWq5FYjFVILCBAgHBRE88vZJQ+hSjq9
	gNxqffrvsV0modJrCOw8NysNLMG3O8HyXKPq6+ssrdWQFr+swNdwqVelKVUehY9/tbotisuwEYc
	nry/dFqI=
X-Gm-Gg: AZFdTZemeyJprkLBp1PNBL4xjQPc772oKgOZLjkmnN9ESlAURahvMAlEGbSRrDLi0vC
	C6uk5oBthhZ1UNhnXxAa52V8OF/MaGPpe0iKthgXWrYmpwWyNqOWerMOG5grpDUCy2lQqhmC5Dp
	o7fsmX8FC9dso9BTeopPC5pCZddLcLHZYf1Z1pmJoCiIGDizrpg0AuATjfwytwJUvpLWNu7qqG7
	0l6oq3hZ7XH+gvmbtocG2QKbK/xO/qbb5YDz+sxWXvC09ouQVQwhxKZh4NHG6Nw4uVz4BITUjVE
	ltOEC/+A9zloWWz8hwuFuoZZDYydqhEmZrPDvvxcxO2iDLW7Mdx+mQ436yyzMRzjMh6ubyQqDQp
	QRb0oj1Qy5IaGcRVsNJSVAJXbPp6b00RzDVN/AVUPQ0Wb5Hhdf2/JTU9KWiu9EfqCr9ZREjkZNP
	AzYaOqwPmCblhxhlksPenU9hj5hUISdJC0Le03+gt4tcIjQajoaqpLi9GDv2n87KOo342tJxcW/
	SZ9HkPwG+g9LqdpWxZhTat/plFoMuWcw/4r9SdUMmVoYgnI1CMfZk9Rv904rqdyDwrSG6UmlI8b
	Ijc/9V8p2kGKaB3mIfjNbHa56rg+fk7Qta00Gu5WM4ycZbwNivWVdW0GjyKavDFWwggi12pZ/Do
	DBQ4peqrmAGHETmw1p/VDhxpgtsyATIHbKmCCe+KJEY2/2UMpwbnLrdUZdQ==
X-Received: by 2002:a05:6820:16a9:b0:71b:817f:8731 with SMTP id 006d021491bc7-73ac6b4c2b4mr23769932eaf.67.1798833854218;
        Fri, 01 Jan 2027 12:04:14 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 01/18] io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown
Date: Fri,  1 Jan 2027 20:03:53 +0000
Message-ID: <20270101200410.2880912-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

