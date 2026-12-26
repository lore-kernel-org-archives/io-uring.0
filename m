Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254984;
	b=e/ON37y+LWtG3ZsSiaxrQ7fW/q3gXNYY5NJj2flBHNk2t3TDs4iXCxcbtHdh30wwYawM
	 RLrTlSpizbg62sOpEzGo9jEMNmk3pCw9DlRvYBpcwMc6ad9ea7QS3VI35eaUu6t86BRof
	 HCOnaUHgujpuJ6PhIYFQTihedIASE0JDfHvfwJC4qwx5OTF1Gb5Z3VhI8pD2eG0pLKJjj
	 uY6UjtBdK1qMK2dzx2GOvNXr/vn9oUGHaZIGQb49YhrBUU+xl/GQOkOjDeVfbYg+Rqt+d
	 PUkgPCSZ16hvgUzdivUC/NKbr7+elNG4ObQZFoVJ+5cK1cRgVcaFB9wTx4B3kFwNA2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JzujoonbnhPq3rxhAFU032ryXn9SMvouVXbpjsn+kzU=;
	b=eCwjPSf/o8AZj0C2cT+FGTuCGvlbR6dXfxvdvPJ81r4ODJIlUEODJipxhFEANlvKkG67
	 6RJ1taDXA/JFYB4aIKw2f4kUjJ5zDdec4D70E1kKGy/mHeRiU/wv9UAFXOdPsAao99GQ+
	 6QQoPVlYELaYdmymouoR4XtPjz1e7nKdr3W1lfgOTeHGNfi0O/6xvND0tCg9/gAnVChbB
	 i/k5cURtuSFagcjcVNpzZUAg77Io7MPIPh1eVhC2F7XP3AtmNCjpi8TssZsWoQqHVtA7b
	 BAluZ04nM8d5J9+xZFE/iiKlNVG6CjqW2vhPEfp0xlQ6L26RhQaxgC6t5jtohf0/rWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rfGfoHIt;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C20606A321
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05C20606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rfGfoHIt
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866d2f23036so512120a34.1
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254983; x=1798859783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JzujoonbnhPq3rxhAFU032ryXn9SMvouVXbpjsn+kzU=;
        b=rfGfoHIt2CiEYI8ZhkhwkZ40Dn7nlGoH0Q90K5nlyykn6L3PaBqRblMeHhrFaFQEeX
         S9xH4eLB2knEhiKyYvhHaRAZvmimTCjHyHeKQCFkzoX6Cn5EelSZGqO5V6wQsJ/eOTYX
         CLYwUbBDIKOD3/qIXiK8SSMbgAHCZvXvQYB3+Rwt5i+yz/lH0B0Hk/f+F0vp0rZecUjG
         +sZ61KUpM+Wq5zt/TWdtg6/CZ0Jp1w+UQ1MNwp7IIqCXWfy0yI2ttpWq+VuPSmrf1lrQ
         ZYmJ93iR+UxNs9pm2DMdhD1fcJ2V4RR9a0QgYP0jFCCm+R7PG27h/UqodXPxz1jqQuM1
         p8mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254983; x=1798859783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JzujoonbnhPq3rxhAFU032ryXn9SMvouVXbpjsn+kzU=;
        b=EmV9US+17bHVwSOS2Q8N6Cjsbg21ejnTEf0ZoIU/8itU5ZWl5DYUuZbeekenRubtkH
         /cTsFCHPzDYDgUzsPwDKmdv0GGhy1HR07/npk8CTA4m1gJ8a8WeUlhSnyca2AQdoZe5Q
         yjc+/IkMMKXgBxtkIv5nHJzzSQryGDOmEYK1wFpVecOd0PuujTOt1JCJFIFXqchNTC3E
         y0IuvFVpprutNz3qS8CmhnVATiC9A/qU0/Iadt81PQFdxARVAPpTwevN4NmcDH9esSv1
         P08qZMVVmLVxTWpGR4zpEpuduT8k4qZ28Bx+5bEJtP/qsPtnyr/1XYWI7fi63Awp13KP
         s+Cg==
X-Gm-Message-State: AB4q+uH6gpI+BOaLSH0za+IQ/SKWbrutw5HPrTUoCsP+AkSfduTHDu5b
	FYZYyb0+tV44n8QqVqj8Xu3WpZQ/5h8XI7bECvxmrc/qbA4BncY6BHk6XHDOtZ59jIjTPH2QjUQ
	fhMJPJLk=
X-Gm-Gg: AZFdTZft11NqFB7mmhTUCmbo8C+omXeP6hRgqGZ0S1UQxQpZtXwM6T5M+3pA8Hbjz+k
	CFoDNCI0ILUM3eGnXckeqZBwUbYLgVqSqq5GPk9pZYWcYcWM1p0XHWhx0n9tVUr3NM5YDtMmbjR
	q/mHNA0hNGK6FR/dME4Se1A8Ok4nLRFZCYeYbkSQR5paH+66FntOQ3r3k3+zTec+oZKjpt5vSkd
	WVJSsMT22BPjxUAA7peCbaCWGZSMULUhUtc0Zk9b/XDv5wr4azLv2uEDq9/5SHBaKHiurblXa83
	WEqt0c6mL3bmEjeE4mQDGbL66A5WERylxfxhZ6zGL4W7YsrsGGAMsmQQZR5TIWLXTwRUyCnHmOt
	MTyPMHPYhiE0ljs4yPzsfJuGnuBhgT3/TolHtqxVPGHjSnX0jwPOULGsuyVttpjNajdU9jUSDnn
	u3V/Ah9Y3AZRupFEdh/oN5EpX2449NXXRE0E1zNs45bnwpUexSnGCD5OhFaqRLPJ7dLmKlXr7Uw
	PUOKrCnOFYpOa3OLaDGWHwA0OiIzAXG5q7SCz11ep8GdqQ78J7vOPPQG91Blm5XgdAJj83/Xv1+
	wxPaQjmbV40F2TceCQKyC2l2pwaUEhGasn35ArJ28NORa5vvKO4r7OCIJZBMFPUAFy/uK8qHxcS
	t2DXtgvVp4HILJEuzu9oN7fxUWyFMwToHPUIcgZuFQ+3glq749WNoJCecnQ==
X-Received: by 2002:a05:6830:6e82:b0:866:5d15:3fe8 with SMTP id 46e09a7af769-8667b50c6eamr8790646a34.26.1798254983072;
        Fri, 25 Dec 2026 19:16:23 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:22 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 07/13] io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
Date: Sat, 26 Dec 2026 03:16:03 +0000
Message-ID: <20261226031609.3146085-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

From: Jingyi Sun <1045704958@qq.com>

Commit 2428ce5997072fa7161ca4176c4d87dee1dc7cdf upstream.

In io_uring/napi.c, net_to_ktime() converts the unsigned long value
returned by busy_loop_current_time() back into a ktime_t via:

    return ns_to_ktime(t << 10);

On 32-bit architectures, unsigned long is 32 bits wide, so `t << 10`
truncates the top 10 bits of `t` and wraps back to 0 every 2^32 ns
(~4.29 seconds). Meanwhile, io_napi_blocking_busy_loop() computes the
absolute 64-bit deadline:

    iowq->napi_busy_poll_end = ktime_add(now, iowq->napi_busy_poll_dt);

Because ktime_t is 64-bit, whenever `now + napi_busy_poll_dt` crosses
the 2^32 ns boundary, `napi_busy_poll_end` exceeds 0xfffffc00 while
net_to_ktime(busy_loop_current_time()) can never exceed 0xfffffc00.
As a result, io_napi_busy_loop_timeout() permanently returns false,
causing io_napi_blocking_busy_loop() to spin indefinitely inside its
RCU read-side critical section until a signal or work arrives.

Even with a 64-bit cast `(u64)t << 10`, busy_loop_current_time() itself
truncates to 32-bit unsigned long and would still wrap every ~73 minutes
on 32-bit kernels. Since net_to_ktime() is now only called on
busy_loop_current_time() (which derives from ktime_get_ns()), remove
net_to_ktime() and call ktime_get() directly.

Verified on QEMU ARM32 (multi_v7): across the 4.29s boundary
(t_before=0x3fff00 -> now=4294705152 ns, dt=200000 ns,
end=4294905152 ns), net_to_ktime(0x400100) wrapped to 262144 ns with
ktime_after() == 0; with ktime_get(), io_napi_busy_loop_timeout()
reliably expires past 4.29s and matches ARM64.

Fixes: 342b2e395d5f ("io_uring/napi: use ktime in busy polling")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Link: https://patch.msgid.link/tencent_7E0A0621177867B4CA1680D37BF741DDE607@qq.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/napi.c | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/io_uring/napi.c b/io_uring/napi.c
index ade35aff6375..79a5f55a096a 100644
--- a/io_uring/napi.c
+++ b/io_uring/napi.c
@@ -32,12 +32,6 @@ static struct io_napi_entry *io_napi_hash_find(struct hlist_head *hash_list,
 	return NULL;
 }
 
-static inline ktime_t net_to_ktime(unsigned long t)
-{
-	/* napi approximating usecs, reverse busy_loop_current_time */
-	return ns_to_ktime(t << 10);
-}
-
 int __io_napi_add_id(struct io_ring_ctx *ctx, unsigned int napi_id)
 {
 	struct hlist_head *hash_list;
@@ -111,8 +105,7 @@ static inline bool io_napi_busy_loop_timeout(struct io_wait_queue *iowq)
 {
 	if (!iowq->napi_busy_poll_dt)
 		return true;
-	return ktime_after(net_to_ktime(busy_loop_current_time()),
-			   iowq->napi_busy_poll_end);
+	return ktime_after(ktime_get(), iowq->napi_busy_poll_end);
 }
 
 /* Uses an absolute deadline, so the napi loop can be re-entered */
@@ -152,7 +145,7 @@ static bool __io_napi_do_busy_loop(struct io_ring_ctx *ctx,
 static void io_napi_blocking_busy_loop(struct io_ring_ctx *ctx,
 				       struct io_wait_queue *iowq)
 {
-	ktime_t now = net_to_ktime(busy_loop_current_time());
+	ktime_t now = ktime_get();
 	bool (*loop_end)(void *, unsigned long) = NULL;
 	void *loop_end_arg = NULL;
 	bool is_stale = false;
-- 
2.55.0

