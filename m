Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254898;
	b=EvR1adiUf3GrN294VDPlYiUFLQpVLPirbnhse5zQT+KtDZ8IrMQSbo5HEr9zTghFUzUg
	 XHjTnkAEwJnWIbcj5qAtSz+1ErPbqlAuqDGsBdrqbEgAmUDjtrEh7ODrApxfyPXiQuAQV
	 1OQg1R8k9kSHGiRgHgGSvRAsi7k1RfjLYCRdlS0q3el2t7SI5KeCDzLSaChKugRWIzB2+
	 3joo30XxPVoqd+msDecrSdu+YXXK9QI7JxwHFTvHvlmF/jbFmjGnfGSmcjjhyA1jkH43j
	 9SyE6N35Ysp/daKbvJUaSFmkgi39lE9fMY0d6gNnLTRjedembwca9T04qNk/h0yUpDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fWG80XW3qRoxw5b5b0VvIZFzT4ibHLA2LZBpWqbhCpY=;
	b=BLho2DN0rmtPO0pxKX29QYN8fIDeORc25vplXEhsOuBqiTHUgopyjgRXH1bupK3/gmwN
	 JxNCHflcY7WW6yTLFeEd+2rUQoGwQLkAvdPwpXOq4+bu9zoWz+5RBmxtOmLDvVx7yb8rF
	 LzQWavPKaHsDG+MPMTpPpvxgodlBpOn85HCG+vli3rM4eidXm9dBvvq3U4yK8eTUSrwtJ
	 MYOyyClSIJ8U9tSR7E/kHMgPljsBty3zk1/Jb7JbUv/2rNaDtJ4gkBRdNeaBNyI+tSphN
	 Zm/A/A8OGCeJXtHE7l7g3L1Sj0YWQ5DSei9hXWZOn0I9kIqnoCnd4V4wWV/09jUVHzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T7qb39PN;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE930606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE930606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=T7qb39PN
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-86658ca4d68so2595644a34.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254897; x=1798859697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fWG80XW3qRoxw5b5b0VvIZFzT4ibHLA2LZBpWqbhCpY=;
        b=T7qb39PNO1l2nX4EYp7YIOYnpTT3b9x5TP7TKpqSPBVaFhkmJ7AvVhiC8DUafFz2iR
         CsPX1dwZcmbt2RCdsL6Q5/ugKDfMGqmkQtIP7rUtS5dSt3ibxNVypB5eI3HpM4sHsmO0
         LNc4N7tAypyvPJJy8Z5Tiopql5imlllg+8lYxjU3N8vijYf5XVV2Yb0dWxW2SW9ebI4V
         Z0bL6wEIQ5yDiO/+ujMBLhVu6gCQbDG4BRczJYhJePlkTuGpEwbTH3oGGP0ItfGkw0B+
         igmHXkih94j5w1j/cJvHDsIp4ya+CVB7hs9uTo/vLkopk0uuN5ZEhqXahEDN08E8rixm
         6RfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254897; x=1798859697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fWG80XW3qRoxw5b5b0VvIZFzT4ibHLA2LZBpWqbhCpY=;
        b=FBnJig/a6r9m/CLB+Nhcww+cMujR4l3a1l6bBh4qB6yCtghD3b4T+QenqBSIb+q2om
         prv5ZSmUSFUqWGtwIlEV7Wlof/mfld/HU8A2qBgzshBH2DjfNEaTAGhLrSPSjmB9odxz
         DVKQ2AcO8K72Py2VuFhxcKGv85IbsP5Ojq2BORc4vrwPoaS/9ScBdI23T/ZXDKhfF3UN
         Q+aNE7iDQlzF65mvp660DGdrXGpggtmwllYBSzFwnyYpUojQSdt9rE/yMO0Zuhd5nCg8
         0FFbtdjQx3+LlaNGCyFvSuboZl+smjHmfX0aaGeUxj/r5izVdEc8NnLLSu8pQLGAls/r
         6f9w==
X-Gm-Message-State: AB4q+uFwzois11fh7V8R2o9yro8H+5iA7ZjNU5RCsxqUxHYEl/JZbYc/
	OHDsLO/SgU35UaIvG7F/K5Q0n0MC4mBkoqkt0PFyEpQFNgjcroaSiHPGxGVyYwT6Auzot7LPCr3
	5/PL4+GM=
X-Gm-Gg: AZFdTZettVPZauiY6QAcuXqJyPKsPHqJr1/rKfgyN81zyv48yqmv4aCYkLTqtnMxOQB
	j8JXobPt5wCFQNB/bAMj8gJsfpl3m1RVGRvrjQwPApdhGYDoSEBYyShwyYRo2skuRZ3dGL2bFtP
	76V2NzMG1ccf2vxVHr3qMrwqekfPzICA2GGlZvcAtvPEGRhO/3e3dTHNOOTggj+6WxXqwE535k5
	Hv7L02hDKaBWs9XA9GQd6ru5h7cdmLpacknckk+CL6+53O7a4GEEQiCGd9MSPp+sJbW5fKi146/
	sLPP80NvfM265y49/P5hr3sokkbNLOPt76sTY8fVzPqu6LNDuIPf68l0uDaKJIB53ZuRAsqFSQB
	DwM/DO/8hpdxLlE8TDJrArVGetEYz6xXxEMgFaRNJDxNRepM1FFJFIiDPj4KBoETpZ7r+d8DGNm
	roMvNKU2MK+R/9Yu+IOIMc6RNXAK0Ikwy1eKox3hKXVomDIaGj28y1vbk970ILpNxIT/jkF+4K4
	K3jX2QQCYUK/qbIWPpIBcDKPyJwbqzcojPicIKLIB4JJRop67sejM+omcgZ5meXJlP4qyTW9tjB
	7txu7Wua5wxmHpx+Rl8BcC/ZFlAcmUiwyBfVjAntDTO7hlWs64mmHzgDg/UWf/wBqwbdGjWsU3L
	N3uGGPZid0cJGhW+6m7yIHGzJAbpDh0948CaO3nLryM7WA79za6UIefqmLg==
X-Received: by 2002:a05:6830:640b:b0:866:c6c2:b2b6 with SMTP id 46e09a7af769-866c6c2b373mr3164467a34.15.1798254896768;
        Fri, 25 Dec 2026 19:14:56 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:55 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 10/21] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
Date: Sat, 26 Dec 2026 03:14:22 +0000
Message-ID: <20261226031434.3144574-11-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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
index 5c9bcacb2f2c..c46fe01cdadc 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2614,7 +2614,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 
 		if (w->flags & ~IORING_REG_WAIT_TS)
 			return -EINVAL;
-		ext_arg->min_time = READ_ONCE(w->min_wait_usec) * NSEC_PER_USEC;
+		ext_arg->min_time = us_to_ktime(READ_ONCE(w->min_wait_usec));
 		ext_arg->sig = u64_to_user_ptr(READ_ONCE(w->sigmask));
 		ext_arg->argsz = READ_ONCE(w->sigmask_sz);
 		if (w->flags & IORING_REG_WAIT_TS) {
@@ -2643,7 +2643,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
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

