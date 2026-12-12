Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797110189;
	b=wIj0Xnf6KTUOVxTTdGFx0jjF5tga354aaTK90kF9lcMGsUDA8uXKLvotWHVMTmRgtvK2
	 zXIOquGLUsSL8gEGJnc/mGRTOwGW36DvrxX8bScCqSQ2XvRU0loc1YCXiwkEYLaIx+qhU
	 S7wa2a6u6zwrGVpchp14iBDt87631bkKN+YGLzQtvm8vyVYIHmuYEUKBSF5KEuFNBbUYb
	 bAWMLmEg9d1NbnBP0YjcWENRRjZ+0dztaJequuc3iU1XAg6gvxzFr8bf3912CPGna7iwx
	 A7kB47yyqs/z9OB/VNgPtYtcQ29MsCXVq673eTyTT/HQUOyE1QO3c9ROdtUhcWHKKTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797110189;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Ta723WMg3acZY6zoj5i0gLyHIMRTIuBz38BA3DSy1ak=;
	b=1n2UL4J+dPMg4L4yWepg6FmbRt+cnZB4re9bPmKdxHXsYybF/33lnBkgBsAXTkddgExm
	 h71uu9y0Xxk2ulfT6DQnfM8EHkWlo55ByAMMAkLc1aExTG0aA/aBLAjeYY+/Cyf8z5kG6
	 kX1efnchIg2cMFVvq7tGAeWeA1wfD7ql6awiWs+iXBMpizk+zprEYS15M+qYkR+8vxQOs
	 /Ddwd22Q5tqPuoCtdMB+/rcG6lKj3t7UlFHrgU8PORZCWc7KCkQWGPpPlhwJ5KM8kUVRp
	 d5ZSD/sQ9Y5FKwtVq7kCQ/ojp71soUZPtiC3fg8vKSNCVwuXQP49alUdBfdlJCSpZPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gfADSAtw;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3F9A606A325
	for <io-uring@vger.kernel.org>; Sat, 12 Dec 2026 21:16:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3F9A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gfADSAtw
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so2853821c88.0
        for <io-uring@vger.kernel.org>; Sat, 12 Dec 2026 13:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797110187; x=1797714987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ta723WMg3acZY6zoj5i0gLyHIMRTIuBz38BA3DSy1ak=;
        b=gfADSAtwkXxOKvthtqQFmBRBYROxE1lLUa5AutgKGawf8p6GInHOOGj3RAgnrooGHc
         QRJ2XYhlNz0yWoGeI7d0Lh+dJW+WHmqpLA3uwRyIfDHCikteSTWK1q6ao9c44j3X7jiP
         y5utrdt5Uj260T+2AC0Yp956F+AveAjCgAjJWYoBH+Lr6gL0MQiXCM0VskCHZsWXQIAm
         xp2ME+9zuGgkUQlsQ2K3zfRjEfRCi7EE/xC3aB+XYQByXSlPrMI51BbIEyanL2GcTkTc
         iHca5y6Bw4bQvuJNnqZULoS+UtzX0CwzQx9sV1u4rBrwwwvYnCfYbuXKK+WoIarOkrgg
         sU/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797110187; x=1797714987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ta723WMg3acZY6zoj5i0gLyHIMRTIuBz38BA3DSy1ak=;
        b=mpeNIM3Tdhc/p5AjNtYvRy9Z6NZ/HPFk3EjQfXSIQZ+EsPIzsQP91PtbttKaq/DWIX
         fG4rpc23rJ96tMA4OC3060AwvnVDMcrJzM2urDr0cvx2i7Raa7uKsiaYdBzYUFM+iB8K
         abEQwM4OoNfBiD8hYPPc6dgc9JRvbSD6YrxLUBpCj9CFf4Zz/LJAq6WWkCyifeAb6/Do
         kU18JW2K3IPP9SMe6x4ltFDCt209rDHRI6hgzkREf0hX2shk/h1JwIDFNKF1Br1emXP/
         bWmEnIIVh6T21AzpO641Gr+LTtsUznVJODZzSk8CpNYYDkAkiEzJ6BxKTFbURLKAU9W6
         v3LA==
X-Gm-Message-State: AB4q+uEGRP0tZZOrukuhtn1+KMzaS/1ISsLcefoxTDwJ42fAHhF9TrCh
	ZDvXmTCiNEcwfazL9OItz67HZ64wMyI34uPnGJB0BzKhBEr0vpfhesgz902494Ourbs=
X-Gm-Gg: AZFdTZccvJSGlaWmk34xg7xqMDkvuNACJEQi/5N5m/ooxn//eN3iq6H3EXMq60Cf5/Z
	kjbPVM0s6Hylyx0fqqdaugEnWl7Nh3tkkn26y/rTRBtJRlgVzVjt8ZiceMo3BcAaVcd/VpFWoJG
	ibjEVPCt1EEP17UI6Bq9UafPLlBPgG50yrqZGpVa/Amqil7K8UzNkp+v/b3OsOQZUjBhTFihnmS
	5oIymG8NzXIFEF3QugXjdELNi99ti73fLG8LiGkloMlzzIDsHAHDUf378NWb7olUSfafMeuPqHZ
	9kEpb1CQreGWzX+2uVeO4bYt/2xQuo4xdq7kggzMg0U+uU/vBI9B0B23rE1acX7a578Q461xozq
	QMHiMWMNk1sIc2zQb36qSvU/HkUmCHH4P3C2vgRK0mH55yG1SSiF3ycpknaQfDjwcfCCDaq5FVK
	IjQWpLaJcmTaZ6Ft+YSrIcIVkdXI+xRLUdVmKyoxfq/xClRt8uzI0DtI9NwkJj+JAsKcZleK0ZH
	qEmwpZT96k2OOwkkBIcuzy1LeJzGjgFdF7uI/KbGyhZ3OJsLwXw02IgoxV3H/UWMZKxD1ep8VYK
	J4Zkn5JpQaAcLVDrpNXtnepu9KxqrPiaMsCQtJLReUMd1O4mcd8wtO3/m1fafrzVAsKeN41L/tj
	54fXlULDEWKKmJguw/UGml/moEZO8Ll8cOU3eubhIVDOwmDal
X-Received: by 2002:a05:7300:231c:b0:385:3595:5e87 with SMTP id 5a478bee46e88-389fc944554mr1916264eec.16.1797110186929;
        Sat, 12 Dec 2026 13:16:26 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm10473241eec.12.2026.12.12.13.16.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:16:26 -0800 (PST)
Message-ID: <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
Date: Sat, 12 Dec 2026 14:16:25 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] io_uring/bpf-ops: serialize bpf_io_unreg() with ring
 teardown
To: pavee.zheng@gmail.com, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/12/26 8:04 AM, Pavee Zheng via B4 Relay wrote:
> From: Pavee Zheng <pavee.zheng@gmail.com>
> 
> On !PREEMPT_RT, bpf_io_unreg() can race with io_ring_ctx_free() and hit
> a use-after-free on ctx->uring_lock during mutex_unlock().
> 
> A mutex must stay allocated until mutex_unlock() has returned.
> bpf_io_unreg() holds no reference on the ring and relies on
> io_unregister_bpf_ops() to serialize against teardown, unlocking
> ctx->uring_lock while still holding io_bpf_ctrl_mutex.  However,
> io_unregister_bpf_ops() first takes ctx->uring_lock without
> io_bpf_ctrl_mutex and returns early when ctx->bpf_ops is NULL.  If
> io_unregister_bpf_ops() contends on ctx->uring_lock while bpf_io_unreg()
> holds it, it can acquire the lock as soon as __mutex_unlock_slowpath()
> clears lock->owner, observe the cleared ctx->bpf_ops, skip
> io_bpf_ctrl_mutex, and free ctx before __mutex_unlock_slowpath()
> acquires lock->wait_lock:
> 
>     bpf_io_unreg()                    io_ring_ctx_free()
>     ==============                    ==================
>     mutex_lock(io_bpf_ctrl_mutex)
>     mutex_lock(ctx->uring_lock)
>     io_eject_bpf(ctx)
>                                       io_unregister_bpf_ops(ctx)
>                                         mutex_lock(ctx->uring_lock)
>                                           lock wait_lock
>                                           set MUTEX_FLAG_WAITERS
>     mutex_unlock(ctx->uring_lock)
>       clear owner
>                                           __mutex_trylock() succeeds
>                                           unlock wait_lock
>                                         ctx->bpf_ops is NULL -> return
>                                       ...
>                                       kfree(ctx)
>       lock wait_lock  <-- UAF

I don't like this patch very much, how about something like the below
instead?


diff --git i/io_uring/bpf-ops.c w/io_uring/bpf-ops.c
index 419a515a3a0d..81be4fee3b6d 100644
--- i/io_uring/bpf-ops.c
+++ w/io_uring/bpf-ops.c
@@ -197,7 +197,7 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops,
 
 	ops->priv = ctx;
 	ops->link = link;
-	ctx->bpf_ops = ops;
+	WRITE_ONCE(ctx->bpf_ops, ops);
 	ctx->loop_step = ops->loop_step;
 	return 0;
 }
@@ -227,15 +227,19 @@ static void io_eject_bpf(struct io_ring_ctx *ctx)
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
+	WRITE_ONCE(ctx->bpf_ops, NULL);
 }
 
 static void bpf_io_unreg(void *kdata, struct bpf_link *link)
@@ -248,7 +252,6 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 		return;
 	ctx = ops->priv;
 	if (ctx) {
-		guard(mutex)(&ctx->uring_lock);
 		if (WARN_ON_ONCE(ctx->bpf_ops != ops))
 			return;
 
@@ -259,17 +262,14 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 void io_unregister_bpf_ops(struct io_ring_ctx *ctx)
 {
 	/*
-	 * ->bpf_ops is write protected by io_bpf_ctrl_mutex and uring_lock,
-	 * and read protected by either. Try to avoid taking the global lock
-	 * for rings that never had any bpf installed.
+	 * Avoid taking the global lock for rings that have no bpf installed.
+	 * If ->bpf_ops is clear, then it was either never set, or
+	 * bpf_io_unreg() is done with the ring, see io_eject_bpf().
 	 */
-	scoped_guard(mutex, &ctx->uring_lock) {
-		if (!ctx->bpf_ops)
-			return;
-	}
+	if (!READ_ONCE(ctx->bpf_ops))
+		return;
 
 	guard(mutex)(&io_bpf_ctrl_mutex);
-	guard(mutex)(&ctx->uring_lock);
 	if (ctx->bpf_ops)
 		io_eject_bpf(ctx);
 }

-- 
Jens Axboe
