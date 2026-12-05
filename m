Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512412;
	b=f35mAa+2wMVjrkwnpK3SzNQyqOLBagScBp0MqxHZrEXb1HaeHsSkfWOc/6/upIYB97Xr
	 UbDeAnkI7L/rZhxyDkg46lFr+2pjIbV2PmPFaBpY9vX6741NHrctc2qLgCM56F4sdLXpn
	 ItpWNlhiasFJYtUFF9H9e5IvaRgZJ3BdEv/TbAOFUcXTA6i5/pjG+rRXLcvcq8f23yu81
	 gzikJEU1nwapMgEEpLi76LT4f8kK2EjvlMUTFh3z3K8gykM+zYNF9BFYLRJUO3Lj7EGR/
	 DpYpdTGr7TVXojwcDLlCmpdCtSnmNFAbmkI3vMz++GzN042k1h5kfB2UfNdmGx9wUKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tD65O7GpQeR0vtZrIz5dqDULpbeE8sgFOtcrpuHu0nA=;
	b=WHn7dk8CWnYra7zcjS/2JuChJJ1DcVkxQPIKk9QerLx6gUPfXkTxt6DWqIJr6Nw/hpPy
	 NgyURF7AmZ8CWa5JIzUtNL7+BUIaUEc+NSTDzAqdwgUuuN3BrYExWHabQGyAefFeo0qlx
	 oi7yEDDlyS7vCTctLJ6yne1RdpxJFIDVZA0JXjGczTbUvzEA82DkLtLTazBIRWUr6bi/7
	 xOafqp/EjHqFvXxFNqahE62CjNBAO6op0TZlqG0N/FOU37rzJIwOSCTkyqyYpxxMkpxVh
	 Lfv8TttA0PyqY8/HhBWUlpIst3froQ0/KDhlVMRW1gPb66n2kS7J70mPWWpRrNNi+TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G1Q6woaX;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68F5606A322
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D68F5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=G1Q6woaX
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-86408192288so532728a34.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512411; x=1797117211; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tD65O7GpQeR0vtZrIz5dqDULpbeE8sgFOtcrpuHu0nA=;
        b=G1Q6woaXVP2ZyLitosJDXtzYmrDYGXICDTJjnPBGpEXTuUw4N3ai16xk30g+2CIf2n
         X+N9ugHGQE4cDWarvZS9JKz8ZQbxDrSTjIWNPduj2Od0EROnSrhmaB60xrCf/qNsnxhL
         hYzkjFHNjloEa5OqXlqG9moL4wv3GWPorsYsadXq1hX7DWkAll7pfyQHTUIfSQ9ceeAG
         /1lZNajG86bDcecIa3Oei5GTZapxxqYzLf3AgtQwDM3lVfHzYOCY09zLi1BoJIBzeiH2
         hwGhMithOjbDSNcEeMun88acms8cjSpPRHosTgGYmkjJLvITQdOR2NV/I/hxVMD/NVRh
         YwZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512411; x=1797117211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tD65O7GpQeR0vtZrIz5dqDULpbeE8sgFOtcrpuHu0nA=;
        b=nprX8Bn+Hwp6QlFiUm4zx+S9xUnHIf1n94oFtecRf6aUrs5//h3MpI80lMHXkItYgC
         SSLAra1oJpwbNyhZv0XF097ZCOuhaSSJjvccjexaURV2EdDOWk1Di445m81zUwKIvrB7
         2T1CDqM5zVW9Oz1MkVWtZjgCQY516xLxYiTJTYIivtHa2F9gtt/0KXc0a+yEXbvNDWzj
         jiEeEcSfJUoSiMFsdiDvZ72lr+l1DqZA1OupO+BjaXsVnijNF84t0QHCwhs0hwh0tj+j
         KhzKy2NfcCIkasRtEyPcBJtmmePNx69D5Zg6uAW8BY8syjXokmrEw0cMNDGw1J2mAru6
         ljeg==
X-Gm-Message-State: APuU4Z/QkR7xASnGCYXl+9lD5lxZZchnH9jkrHxQS/Y8v0H9W8mfKvlA
	zTcQXwvwGgBplpPcw1LKaQG11fzonoAZhqLzk5YWoJoFsAUDkyrFelQeZJZFX4RYAAc=
X-Gm-Gg: AZFdTZdkZ8xKggOxyzeik38BGph2IYfAd393MekO9I+KuWACJSA5+8FddJ9SrhBOKgk
	PZJt626Yoi5rP1/j9LWlwlrcFdKWNnDY9ocJf2tBSu+l1hZySHp66VIfaZf1aM8tZGXIMyLIQ5h
	k3gT1X5/p07KKqzMDGYlQZ/PbJbIPmEKXlUR5xNoK9W1axymlkCIljPQO6fbZA2cGHAfLpd4B7d
	SMhOe1OSAkcLkZBUHqE4OjALQLUzyoC/N4kOhSq7DtNJkq6XlUZ87TBU6vT1AHTOI5MtFhOJ8IY
	QHAo4Z2h/WKuOQCGvj3f1hEM4fdN8y4CVIG5BgRifX/LEIouBH5Q+eCHMIGzb0b7Y95ddh7iVOZ
	EJwJojaKTo3XdIsFfHS+E4LRSH6ZbTRC8WUPn+uwfNSMatLfisO5smFDUeAkSGPOoLfDvlNBN60
	QPvatWaaefPqrY+kkNLYswANXRf/CdXTVE0BDJPbKi0CFbHRpYNjjX9+N7bG5rBpKR2ZGgJ2DzA
	mJoZFwLNtwBlkQFZ/SldJRv9jGj9YWtWukygpPlx2/5s9QAG7Zbz293IhxMLojYfzWaZnBmJvh3
	jK83RdGtpGhfDhO1hWSqoZ7eIrNRZh1Lv3RI7aH5AMAHVA53KG0l8QK/25DJhM/CqI3nxyxqzqJ
	EzkOU0VsAs0c1KeU/gSLTNoPqE2TfuYRlaaXe6SbtHr0AvH1/8WWQrjWIww==
X-Received: by 2002:a05:6830:4411:b0:7f9:555:1df0 with SMTP id 46e09a7af769-863f89c3c0emr4848160a34.12.1796512410888;
        Sat, 05 Dec 2026 15:13:30 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 12/15] io_uring: close poll activation race when enabling rings
Date: Sat,  5 Dec 2026 23:13:02 +0000
Message-ID: <20261205231305.4158103-13-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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

From: Andrea Parri <parri.andrea@gmail.com>

Commit e20a070b2a2ba35411251850c8969c1ac1838433 upstream.

An epoll waiter can hang with completions pending when polling a
disabled SINGLE_ISSUER ring races with IORING_REGISTER_ENABLE_RINGS:

        CPU0                            CPU1
        ----                            ----
        io_activate_pollwq()
          submitter_task == NULL
                                        submitter_task = current
                                        wq_has_sleeper() == false
        poll_wait()

Neither side retries the activation.  The activation flag remains
clear, so completion and deferred task work paths skip poll_wq wakeups.

Cure this by registering the poll waiter before trying to activate
poll_wq.  The full barrier in poll_wait() pairs with the barrier in
wq_has_sleeper(), which ensures that either the poller observes
submitter_task or the ring enable path observes the waiter.

Tested in a 2-vCPU x86-64 KVM guest with a reproducer that races
EPOLL_CTL_ADD on a disabled ring against IORING_REGISTER_ENABLE_RINGS.
v7.4-rc5 missed the wakeup in each of three runs, at iterations 177,
505 and 26826.  With this patch, three runs of 100000 iterations passed.

The bug was found with the help of an LLM, which was also used to write
the fix, the changelog and the tests.

Fixes: bca39f390585 ("io_uring: add lazy poll_wq activation")
Cc: stable@vger.kernel.org
Signed-off-by: Andrea Parri <parri.andrea@gmail.com>
Link: https://patch.msgid.link/20261204174710.131485-1-parri.andrea@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index f10035424a78..e0a145071261 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2370,13 +2370,14 @@ static __poll_t io_uring_poll(struct file *file, poll_table *wait)
 	struct io_ring_ctx *ctx = file->private_data;
 	__poll_t mask = 0;
 
-	if (unlikely(!(data_race(ctx->int_flags) & IO_RING_F_POLL_ACTIVATED)))
-		io_activate_pollwq(ctx);
 	/*
-	 * provides mb() which pairs with barrier from wq_has_sleeper
-	 * call in io_commit_cqring
+	 * The poll_wait() barrier pairs with wq_has_sleeper() on the CQ
+	 * wakeup and ring enable paths.
 	 */
 	poll_wait(file, &ctx->poll_wq, wait);
+	/* A stale flag only causes a redundant activation attempt. */
+	if (unlikely(!(data_race(ctx->int_flags) & IO_RING_F_POLL_ACTIVATED)))
+		io_activate_pollwq(ctx);
 
 	rcu_read_lock();
 
-- 
2.55.0

