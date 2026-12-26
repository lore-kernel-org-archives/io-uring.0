Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256573;
	b=TvQCPtjW+ZRd7iRkrJtT0wfrqK9bWSPWghHWrdCZ9Ece8JN3nB5AEdqiMJjKjt6Uu+04
	 Dd5ZQJK6pjKmeOrLzYCymjXwUANKZ9aEjb+FVi6fjJSndJ0Tu/iyLZVIp+N7N1w5y6JnQ
	 HKNNN04UjukaCkZIcd4jdC3mvRT7SnfXhp4mjb4lDnQx0rIcKl/OopD148YtouhaJBQHN
	 wB2SvK7kfbySTrio8XuSNdrwg+gdXSRiGS4PaeUv9iXTw47GGuynQofd4k8ah41IitQCh
	 Wp9ziCi48PjGYyt+9EZmwv1wVo+x8nH2s34DF3AtMPLzkXgsDeUUFlYs0FyIrAM8C3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256573;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bc3uylX7AX0vEUgaCC4t/ypmuiB6pw0fLi5zGdtLJlE=;
	b=vmEIz9HEu1qwuTxY2dJQ2dBxWuNmZ1942OwnrmZXN385sZWnu56UxG1mA4b41XaxiGWk
	 2ufVJ9ilsgFjP5ww7pC5ViCWMEPvHx5R3MhJTERuZdA9MCN1c3hiVEruZXGxOM9EhvqnE
	 GI+1WzxpkfoMYmenC9LlHIrS4mTExFGqjqE8dKzPkwWm6ZlJkrk6UKULt0VLbAXKNyUhb
	 /HPC3phiZwBeRQ1NoYWsHZhAhw4c20ZKS07FtNNR3LyNp2OgCBOVcRILt7qkOjqM2Fhpm
	 2L6PwaoHhVroHIJAmFHPQz/frzPM0WlQcAf2k62AF71CEqoonpmiESOP8pM/qGH9uUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vyENa8AH;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BE6606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vyENa8AH
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-866a9a463b2so1364795a34.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256571; x=1798861371; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bc3uylX7AX0vEUgaCC4t/ypmuiB6pw0fLi5zGdtLJlE=;
        b=vyENa8AHPpC3GcuBvSZV+z8du+qjQBkOxqUxKTlOYkh98Gm50tLT0uM+MqnmS3H/H8
         7MbuvROf6GFx63zpmFSmfRFzzGERlUBAecBatMPrKrbttqtwN5royCYkyOoswlP3Roaz
         cg0d/2SlxPCRJfa3bvRFIS9lBzG9vJNsaanbRQy/Fh6x8Z4NYGJAMtJAcrApMMZGWBz3
         NJQb1mJ8qb4VXnbIqBO1flkqEzi9M6rqjOt0Vt/6CfKGmmlQg1ugpSpZ10Fl/ADowJSd
         KT4CQ+0otgMI+yOQ406y2T6Uk6zS31JzYYi7ApvPqKkXcbaU1zdzKT2imc9M6NViVP/6
         Ce8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256571; x=1798861371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bc3uylX7AX0vEUgaCC4t/ypmuiB6pw0fLi5zGdtLJlE=;
        b=H7wtBF0OZcntbqo0Oh/6BgOE9QrDlG7pGst+43EDTDDm1HEsBBagYCBtpa0gVz51cB
         bTpqJ6OuBgGir/Ddu6PzPIMG5XrOE0JxGwJfbt3yUaFHDWIfL4MNYC7lLxIelt+3zHgP
         2dGnG84byOuvDiLF+hvwCfoJOiNqaxqTvuEc4evuWdvN8+gvpczPjEtEH8OvprGaq1WS
         IsurL9EaqDxU/rkb977eN5eVbRveatn9Eds4Cty1/zy9z0Y1xc2ZEvXYtHJu5sf49H1p
         WOSYW/agXuZzCeh8iiwwv60O+EZX2Pcn6itVtC4madxiNvQQiucYYOYAorkPmlUI+UaA
         qnDw==
X-Gm-Message-State: AB4q+uFjqcLNf2XqdpLNAfPnUalrzmBjNVRwmF3WLyUTKzJHZRqfZyVN
	h3Edpyl6riNQ2YUNnfgQKwHkw0B0/CPF9kb2QYvvH2+2GqdPOAGl1T223UKkjVOoOkU=
X-Gm-Gg: AZFdTZeeqFc+A4kpE2e1RHcGPVw6G7wj8YlG6KV+xm4+2Egqu/vpXKnnABzqcVOicmW
	WT5QqaSBEKNawVCt9UFWel//UhBi6yGJSqVAMCkDCXbz3F/ehDaNF2lPTX+yh0d9GAluo8xGkMY
	R8NyK8ncDb9M87RwGk4CTiFgFfVjNofmvLu4/zG4P5x9oFHpH/eJoheyplBdproaay3190NmI44
	zTcw9tMxrXA8Q2OzU316FFEtqeB6+uz88y27DpMpxbAcgcGGj0LRrpaHgFm4WjOizRyAshrbZ4S
	5fIS4z/RJKlatlE2nrCghaPzc6iJOSlIEI1q8E8ZTn79PQACSBWTORUQx9Wt/Ccfhgk+XBxIxqw
	raiLTQFoBSfeT9jTKS8HQ1VXf4WfT8jmvnMPJR+CNE6bg1Onjpie2jGDjpqIPUvDXgXeU47GXjr
	Ud9NKpZkaaV0SoGf1Jz1HnyeQ92Elly4kRDf8NmUJl7iKjXWyJJj/1KUQ/YnDJimVO4fVW+oPJp
	kcHuy5e9aXRbfT7HUyedD5tzuDoOE8rDYIF80i1+66B9set6OO6i5dkDq0APdK6vvfUYnBpTpUq
	HKP1ABBKbWi7IjAiAcbnum0oaCkIlOagj5o8mL8cPEKPdBMoGpFVz311PdPHGDckGm9t5zK5pKG
	StxKA+OCJUW+YpmXk878E6scKtYc39heVUemHC/EYYt1pInLUIf/xswxMyg==
X-Received: by 2002:a05:6830:410c:b0:829:2af1:a07d with SMTP id 46e09a7af769-86683fedc12mr12779585a34.5.1798256571607;
        Fri, 25 Dec 2026 19:42:51 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:50 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 09/24] io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy polling
Date: Sat, 26 Dec 2026 03:42:16 +0000
Message-ID: <20261226034232.3326424-10-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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
index 0724c608777d..0d6877a4d924 100644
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
 int __io_napi_add_id(struct io_ring_ctx *ctx, unsigned int napi_id,
 		     unsigned int mode)
 {
@@ -132,8 +126,7 @@ static inline bool io_napi_busy_loop_timeout(struct io_wait_queue *iowq)
 {
 	if (!iowq->napi_busy_poll_dt)
 		return true;
-	return ktime_after(net_to_ktime(busy_loop_current_time()),
-			   iowq->napi_busy_poll_end);
+	return ktime_after(ktime_get(), iowq->napi_busy_poll_end);
 }
 
 /* Uses an absolute deadline, so the napi loop can be re-entered */
@@ -204,7 +197,7 @@ __io_napi_do_busy_loop(struct io_ring_ctx *ctx,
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

