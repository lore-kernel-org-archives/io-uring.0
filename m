Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256577;
	b=EjMN4exbq6RZdaVisIwt21Ue6shgx3pWy1YXcB9TLfWMy5vkmPAAPX0+50r4589+c1fm
	 JvAbNzi7g2wvVO4T3evVByc2XCJ6ui4aHNUKY11cwHA3JA0HQeEJ0RZtHtswof5sI01oF
	 JpupI8imu9frTw9K23GmIcQKI29WS0+gm6yucoEzJifWy8izfHC7OsecaTqYABzrsicx3
	 AySqOtlwy6DJtb6Q6miQGLimrIBqU8s1JnCqv4YUtb7ePSHQhZdXnuLwZ6Clc1YyHT+Fa
	 vGz6qiJgjOtfIS+ArxScWmiu/IuSnvTvmX+CHmZzXwMrQ0l0dCdR1U/S7gHYookRPXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rlfhy3RGIslePyeZAQx99ERCJCldgQy7fxSHGPnjCYc=;
	b=Xevx38YYDGq+g4mlN/EcW8B6SnDHZ0UpecQZUcdhr1yLFT7cdo65Jpp69maeaXvgQw7W
	 2N3mjQhQyQODGULiRmuGvJka2Mify0WpHBGy9Vs1DS6uQL3VeCvopVHYxVPa+dlUWyg0n
	 3pah95E95wtqlJ/JUC+yXwGO+Dtw8brRLS9bPcTymWklXASOwFmbpqM9v+UY7rYdZpWbc
	 e0G2vEviqCJFvEvxZbrJsfWU5QvDs2ZUEe6u3GxWDnpOecKDxCGdWEqCJ+3xHH/Hb9Zyj
	 ppfo40qqvuEpkcInDTUKmZGnpBIGQKV4wa3H33dJJFFgX1fV4bW4eqK8GbyWiQVz5JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gY1yG33t;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2262606A32C
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2262606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gY1yG33t
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86579a5c818so2661741a34.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256576; x=1798861376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rlfhy3RGIslePyeZAQx99ERCJCldgQy7fxSHGPnjCYc=;
        b=gY1yG33tFG+3uy+0WKyUwp7gbEUdSurfpVe6ih17um11SgixwFOGgTCboYQVurGqOd
         A79NIZmDx7hYKyPwk1Itt5/AWZ6ylVBosKyE9Fc4bsldJt/6X8TwXYzVjIMymP31lOHa
         C208HdkIE+8tNerp9pclKv9it2+hhBGohU+b6lIGKiKAdJsWz2v38c8zGeRjyn8hmID/
         BWLfbaz1ZAvP1V5h2WCAofPOVovE2uqpWVCQISa403fL/zV3R3w+NL6/ZyTiVOe3sbTR
         07RMMo6m1iaRoujh+OQiak4zXg0U96f1gytVsqgJc5E63CoxZyrb6E4xtlURlQWjvJll
         jazA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256576; x=1798861376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rlfhy3RGIslePyeZAQx99ERCJCldgQy7fxSHGPnjCYc=;
        b=Y2Q7GBKAx8Gnv/kUUqex3MHAtOSCJm7ZmcSTp2dB3+T+YmEL5irtbkdxHUrvB3d/3a
         AobJR/zUP+ck1BQTmMkdXrRi4yWdFr8TmSsLku7tQDCMyM1IaxtFPcufINwxQqtxNHG0
         D98sMkeVV0ITIvDFpFcpWJHse5ThzxQPSi50N08z1YO4iNgeo4mIzgIYK9zs9xRIH1v4
         A/qGT8IfwgFOkJ8rL+QAky98wCp73277AImDmXEwsCHTHXkenrE87pHRilurducMKmPO
         /kuE5U73tU8ar+8KR8xOZIOkCnn/PVE3CkffDy5fZWAY4dCX4qhL7bzYuJLg4rBF3W/D
         1O0w==
X-Gm-Message-State: AB4q+uFWQBF6riCLaRLOMXyFmlMzC/1e9I5LKK/0J5zAre4dkYmpArVN
	vkz6nOaOBMMCCzwfL9FnO6LuQxTk2Dg3iWucVh15UP/rrK0RkBADolWUgU5y+XjBKVfxIucGRAE
	0OsA8E7A=
X-Gm-Gg: AZFdTZcK7jO0admEeNCpsL1kWCZbF2vVK5Y7KdFOTXehDAiQk68T2sM6wceMUHq8VW1
	Nm90M20Wg2C3Xzh+LWKTQ+0fZ6ybi1LS+aJsVb7vaNc+ruMksYlE6O/Ld8ntCLxzu2vJfvQXUwH
	YOXjD9orDvDgRD4JVrLRezpDv94g3t0XYRTVQ9WveEqbBhY2praVObtu/gPCkGeb6TyXPMgae/x
	4bxqsHFWQzfole5QAgROSeZ0aUBq6gn+7FRQKlEPry5HVGQn25/v5yvx6tgXilEvuVX8Gm2Nxnq
	K+Iai2aWrrMiqEFvOyd/nTHgWAdg2ZfdrwDio+STjZUyaQulkP8M/m9aSFKumJQ6O1a7wA6TA4f
	/dDR8dQq9EJpg4o+8qhesW7izmeoqTS8a8FwtBwN4Yqj/YVPNF/8b7JUO5r2RKduAiaqwQjIWCx
	72YWt4C1H+UlpE73rTKleK0sDK8Vf7CNVORacr5C9q5qyVx67N4FO3rEZyptFfiss3hA0HKBZTt
	ZrdhKgPNkGTjn7QaqBt+9qoNyKcJUP92M8YO21lWXMdDhO/5XA6kHfSTQFvmE6Yx/1s6JtJPmc5
	rQjAyedSOP1EJAJArZFyHkQR8/wUIi9WSh1C7rBGgSqvKvZUnfpNm5gKWdh2Dv5t87kg0K/3DqL
	z1RfDCaG+nPC4r7Mqr2IUFc4KwAI2b55/Hw4itFdKDzkyG7Ztc2DRqtMIiUT0apXheOmIbq9Pe4
	f7CJU=
X-Received: by 2002:a05:6830:2683:b0:866:5c14:ab2c with SMTP id 46e09a7af769-86684038a78mr11724139a34.20.1798256576060;
        Fri, 25 Dec 2026 19:42:56 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:54 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 11/24] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
Date: Sat, 26 Dec 2026 03:42:18 +0000
Message-ID: <20261226034232.3326424-12-axboe@kernel.dk>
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

Commit ffec39621f40c5a13e94e504f80e515ed4ada6f2 upstream.

In io_get_ext_arg(), min_wait_usec is a __u32 value supplied from user
space and NSEC_PER_USEC is 1000L.  On 32-bit architectures where long is
32 bits, multiplying min_wait_usec by NSEC_PER_USEC is evaluated in
32-bit arithmetic before widening to ktime_t (s64).

For any min_wait_usec >= 4294968 (~4.295 seconds), the product silently
wraps modulo 2^32.  For example, passing min_wait_usec = 4295000 with
ts = NULL on an unmodified 32-bit ARM kernel wraps min_time to 32704 ns
and causes io_uring_enter() to return -ETIME after ~1 ms instead of
waiting ~4295 ms (verified on QEMU arm vs arm64: 1 ms vs 4298 ms).

Use us_to_ktime(), which widens the microsecond argument to u64 before
multiplying by NSEC_PER_USEC, in both the registered-wait and normal
ext_arg paths.

Cc: stable@vger.kernel.org
Fixes: 7ed9e09e2d13 ("io_uring: wire up min batch wake timeout")
Fixes: aa00f67adc2c ("io_uring: add support for fixed wait regions")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Reviewed-by: Li Zetao <lizetao1@huawei.com>
Link: https://patch.msgid.link/tencent_7BF8BA57151B424BF0CC689D2D57A7E7EE08@qq.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e04c8690157a..a51d5eedfb0c 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2766,7 +2766,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 
 		if (w->flags & ~IORING_REG_WAIT_TS)
 			return -EINVAL;
-		ext_arg->min_time = READ_ONCE(w->min_wait_usec) * NSEC_PER_USEC;
+		ext_arg->min_time = us_to_ktime(READ_ONCE(w->min_wait_usec));
 		ext_arg->sig = u64_to_user_ptr(READ_ONCE(w->sigmask));
 		ext_arg->argsz = READ_ONCE(w->sigmask_sz);
 		if (w->flags & IORING_REG_WAIT_TS) {
@@ -2795,7 +2795,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 	if (copy_from_user(&arg, uarg, sizeof(arg)))
 		return -EFAULT;
 #endif
-	ext_arg->min_time = arg.min_wait_usec * NSEC_PER_USEC;
+	ext_arg->min_time = us_to_ktime(arg.min_wait_usec);
 	ext_arg->sig = u64_to_user_ptr(arg.sigmask);
 	ext_arg->argsz = arg.sigmask_sz;
 	if (arg.ts) {
-- 
2.55.0

