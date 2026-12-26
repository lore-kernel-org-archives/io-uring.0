Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254941;
	b=IU12pzKDz2icckgaEmqJrz2fwv9jG4SCqcb6s1pYuwATgRuKYeJVsAZkO5GObBjuRpK2
	 5cSQQDKFJACqVMlYfm+LVwFoJFe1xvUEbusKTGrS/hy+6bCqwbMVPwrWKFhy6h7NRGfPr
	 GDKFsiwrXvpYge77AD4OSNc29lDAPXhOdW239FESMyDHuJsGdij/jJwGtaKcs/F8uTidm
	 P7IR3fkkEIE+Q1MqheAIUkF56eYE2f/8Kja2unyK/ILqO34Hk8EJ7E06Vi+lh3YaXZX9A
	 tZ3+QTQnyEFBUXi3djQSbBs00c+FzF62Ll1mXkACey4O1AKv0fZczW5NJGEVA+PIgBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254941;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nn0No0OO0jNUMv9iQbP8MvyNAhvSMWy11XNFYl625To=;
	b=EnUE5YuseEYNJ/CltAEYe24rnKloBFaHow1j66r7qTztk5KdNo69kexgG7zVldxXoy+l
	 +aQL81sa1OfR3u5lm/G3xGv8lt9Qe4yocRFTVRuwAZOFRSFx9xCgQocE+LEXzqqNxBCGJ
	 w5509KURdLLjie72SwAsLs7AV35Els5OFXs/t2Clf3msjdHTKo34Ltgso0EfJiMkNyA4G
	 H/H4TSdNz9Rqzaul8s61WJx00zG8T8V5Xt1+DXOWRpbbcZHHBOpYsLUxnplxP0CxLSgAW
	 swjXMtu3GoBXvGrajefOktjH7l4lzhH4yabz4IGR544cSYmHbU1gL4umvAVe+0pst4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rqor+Ai+;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACDD1606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACDD1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rqor+Ai+
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-865be8e64d5so2453121a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254940; x=1798859740; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nn0No0OO0jNUMv9iQbP8MvyNAhvSMWy11XNFYl625To=;
        b=rqor+Ai+mnRAhJ3cBZCZh0ELYzm69FxBJyXF5OQMek3r4SddjntrrBdp45a7Se7+z1
         Bbh/GSnCCwju8HSdwOJ4vF/OJG02G3TosDlg3HcjUkbpLDGnRV/3PF3Bm8cP6CiRrj1q
         1F6vO0Zi4iNJ29Bf5/HAlfc+l0yA/hy39zkJlgeRhKUS73JTQTbRs/q8ZmiMpqjYkc2j
         qnjtE33+0IFMUiRuBoycpDJyMrgmeZZH1gRKt1+2qNQCaHuDFno12WmTWj9dgUP8HBBp
         FSpRnAnNdzVpBDLcVHeo330C/YvwZkAOVATldCioM1oIHqTJvtz8HZsWQYVWBJKxSO8c
         NFEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254940; x=1798859740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nn0No0OO0jNUMv9iQbP8MvyNAhvSMWy11XNFYl625To=;
        b=t1g1qWnxo5YARlsBqONBgfpo2glqHyByNn/aSHzRJsiA0ufQkp8OmIJl2S15Bu2CdL
         dk9MH8cxjf3UiJ4s5FxcBFho3Wpgi4MCAw9K/iwMxc8H6xFgJ+78uk+OX8xptAk3gh1Q
         WuFsAtHXJ9Drhpql7O3cTtqEFNaolRFH6IpRxrfxDwUKq09JKXNGDVmyT/1jsCcWrZjo
         VH41e/jLR4rXXoqBIR7PVCw1FBrDjLBnpVlhFZWlrcnXkqt0VFPxN1CDN+8NvVtozjZr
         2kbL44y9FhK4L7yJBFS4xPD3nnd67hTJxvNaBIAFffA3xp+8M+CER0NjUaKsU3z/OXuY
         D0HQ==
X-Gm-Message-State: AB4q+uEF+6ByN30AP5A7xd0WRzBX9D1dwX7j7rFfdRqO6gcEiYTtLgyU
	2YSAvIk/pJl67N5uLhBVCwP4eHmvKMqdrgmfh5B7ABZGtjNm7Z7amAd+G9uxP/rc3Q4=
X-Gm-Gg: AZFdTZcsgGaYUGJoRczqDeMa7MX+Uh9CFAU/YWyd+jIb5aG37ZgytYWoP9YAo16R0rq
	dtcTfvpKdZHDwMfqcgKIFDp9L04rmkYASn6zl772ZQKY4gEw5refMfG4DtZvKuaHopGpqTi52Cw
	XyiaJ1pM/pdqm2eSA2V1RFImb5lhkMOtJC/XpujvDV59VTnkup3k6PAqoNmRLphcUBRfRAp6Anm
	cVIOK7EpH5UiCuDObfrE484ByZlgmu7TkpUbvWkrdHs0y/U7EFLKcDqAsAipBYBkp2opnmntFDh
	PJpmjVFyGTeQ1uu9utXDptQJQFqMbO4W1+cPXoaUsX/yOeKA6NkDrXE7KNy6c4SBGMuc+a5Mt+r
	WnVSxxddxjLPwlrhsMJY/lP82j81G/qyyIqyhG9hNKi2XEFgdjqEDiG3noYAq9k2jRGOcRbWeCr
	X4DjuqhzOFOQ4Ulss867d5cz1X1REQAq2CY3DthD5sJM59YCUDDwHtlultTiSZnIzTRm94EE/SP
	g7kPVcQt2VWbkSG5TobwLoE+OMjFdPYW8wSgk/VHCqyBqDXCcqrrf3rUhTLWD7jW6LVLnlvQrmo
	Q8s5X8OcpHLNDsj9mF596Iqo2E7l4cGBCbm0x+0a162RSA/Yipiu7TmRXK+E53vECTGwZdsHs72
	Z/uHpbM0RFw22cUIZKm6e3LGYMPdrhKw8pIoBojOBuI0CAAxQcVjMyL86aNkjgGoSVznGzx1uXQ
	V9eys=
X-Received: by 2002:a05:6808:1909:b0:572:e8bb:4f51 with SMTP id 5614622812f47-589a3973342mr12626123b6e.56.1798254939730;
        Fri, 25 Dec 2026 19:15:39 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 07/17] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
Date: Sat, 26 Dec 2026 03:15:09 +0000
Message-ID: <20261226031519.3145372-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031519.3145372-1-axboe@kernel.dk>
References: <20261226031519.3145372-1-axboe@kernel.dk>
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
index b7877d43d027..55e9c5eb9791 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3400,7 +3400,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
 
 		if (w->flags & ~IORING_REG_WAIT_TS)
 			return -EINVAL;
-		ext_arg->min_time = READ_ONCE(w->min_wait_usec) * NSEC_PER_USEC;
+		ext_arg->min_time = us_to_ktime(READ_ONCE(w->min_wait_usec));
 		ext_arg->sig = u64_to_user_ptr(READ_ONCE(w->sigmask));
 		ext_arg->argsz = READ_ONCE(w->sigmask_sz);
 		if (w->flags & IORING_REG_WAIT_TS) {
@@ -3429,7 +3429,7 @@ static int io_get_ext_arg(struct io_ring_ctx *ctx, unsigned flags,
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

