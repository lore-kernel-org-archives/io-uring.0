Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254988;
	b=ZheFUqnRIEStrEi/GyC8IIp0JIcLNMFMNZ/OBiXxOHUv2eg5fbnLrYVLl36pG2hLMGCv
	 x4lohJSce6dQ+y3YV8MNI6sMxpj2VccABjxUWw2TpWI4Ar8N34WK9ugVvzpnAXZtI+C2X
	 JHF3/nr13HE8WhwRdSgdfqJA9jlVn8PTvyiEuupJEeqDeDBdV85Bq0gXBVAWFU6H+CKXv
	 eCchR5rw8VPwEYMU9kPdA+oZAIONGfKNRFnSoNJOa9jkcHu9+mZ4904GewlqSXU7gmsb6
	 7n393PUjikMrYnd6MIdwdU/lbSWZ317hWSakSTyb7TofCQB6HZROcdrX3ZTjqwLTsgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4ZiVcyj/F5+KfGQt6s4ZxxWYhWLujnQQlSdtOfc6Qco=;
	b=kXfS78rc3OKyey1D1kZl4Kb8UNzfnTneiY5q3D8YNeJuwzNcqtt7UYFtth3k5YDvNSt/
	 SCGYe4kY2nwLCj41g84ndK49pQ1LRY4rEvVDN5TNMDk4mnfmP5YYS6bl6upXPi8g2MLCJ
	 t+WiCNAlud4ZklPCLlAFuBqZ7thfHFbHUIhYENlPSFusSNxvCr4syFp0RDKlxsFBhRjtf
	 WDXRMkda/da4tQ81FA6pstRDyfbsdbthlP4YY1+hbV0NQHSjdP4+fcS/EE1SE0MFNFT7f
	 8dBq55ODCH8XJjzAhV2yks3NLRmVUNtaH7JEwSY+ShVPQYSd/7TpKErmcJHogGRSi4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Xq+n1VuA;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22386606A320
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22386606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Xq+n1VuA
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866bde3393eso1183433a34.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254987; x=1798859787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4ZiVcyj/F5+KfGQt6s4ZxxWYhWLujnQQlSdtOfc6Qco=;
        b=Xq+n1VuAgxSXiLbLvzQR+vqx7Ya63wUt9sZOjZqI2OJ5brCjsU9DoScocLTKQAFRWn
         +yhTdu7r/yK1D9cTwNpCsDXy7zD3UpgNhM5Z26x70j3kNW2tx249a5CiLi7kbj0HGZ8E
         NOz1Ev8896G9u6TQqYic7X2Z/kmVWhEODzIBa0tp+ogg3U0cquibGEKJ5Eup3rIIcXJP
         HxAsBbDqnOGN0ZaBKJAKYol5CKpuwBP252iTyv6uMrwN2qTTEy7a/axIGnsF5IYNdqPf
         9vYM1rd6MiDh+AZS9KOe8xtteZYRJiMkuNisAKY5h0/cnRPWlCj7HeBDtLD+lJ66kCrj
         CQ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254987; x=1798859787;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4ZiVcyj/F5+KfGQt6s4ZxxWYhWLujnQQlSdtOfc6Qco=;
        b=iKCoUrCa86DUw5XC9z99ZEZNBSRvZpCwspJeJhFbeZJUYrjXfnBJff/aGiqxJalQm2
         lkgUJ4B5KYgoqpwFDDGrxW0b+N2kFGrf+6SfRySh/G22wFNW/9E8RbUi65o4WHBOK3Jv
         oYt9alQqawy1yy8/GMuKoG4Wonu5JMhZks8gnrH0fzN+cfillaj80Rynq+iJsSHodzG9
         rrx6KnYVH+ANkoC1+BA4vi+95llFWlN1FcvvNbawolOf7N08SpcZ+JQgM+PQVSOHHGyL
         qeM5bl1jfQSHgWHOcAG5Nhz8dBvOeOqmnlE+ylX4TJ7d31NGHfw0g0V20ClhSvl3xLHN
         QXEg==
X-Gm-Message-State: AB4q+uFHSse5ZgJVYeBP6uVBvU3KzHeS8YxmbjkWq5zvx66jGyJeW8R+
	7rgGDOKnL/VWaRqqnJ/B2b4WOsNO9ku1duMApD2SOGQc2ny3z+OF/0ikS4xTwyqjaoM=
X-Gm-Gg: AZFdTZd+gvlnTm/2B8FhK+OAL2Zv1iJZJMeZqGU2AKStlWRlqnbMycsyDE5J6v4PU30
	RdMzYZAWQrwD5oDrEq+FwsQ33h3oHbHOGSTeDYQFoidIucQFenzoxsZFQDxP62WgmkAZ82Srofk
	+Ynq+zG4N02MpuQ5QhZ0yHBSgEX03SvPSDn0qPPX2EZCTxOn+n1kkaTU85GRTjtm8s7PuUk/47L
	9tcb7CUE2eYmGfq4NCzispm9bGeH9gEvIPJotWg08c5TmoXRad+qU9A7wr5rk60MMVGFp5nJKQH
	w9tFgaSbpCnvkxAFgSBlaku0rmkk7BAjEt2zYQTwwZPe/HkKw4qAVWqE06ugcige9rzcuCguhaP
	rbNy7Ud7PhTR2A2OQXvx9WQnikBUZenOHUP93tM5s5JE6eCaCkBORANOLUyeb7XObqSEN2TLbhW
	csisIP7osROP+Ioog8N7HOyC5SLyTyrT+brCHtH+pkroibwoohHDxgRiqPlNCosSTflblRzItO6
	u9EpUO96vxtY+O5n6Pm0fWEKIbtYglCGOkej+2dSZKiiiLVcv7vyXmt3TaLk2MlQCAfkp3hJWRg
	47HfvfH1tPRdFmSpEzlbsx94w+kLyUelH3ScfAbofkKfSLw00bl6pCpD65W+AgtklIeIoaQaaZH
	L7MzVQdTWrq+BLAJzcZL9H8exvmVik4BIScUwqBUyWNBj0CzIPfGd3U94oKPSaof1rDm91i+QE5
	RoILA=
X-Received: by 2002:a05:6830:3146:b0:864:49db:888d with SMTP id 46e09a7af769-86683ee2a37mr11171788a34.4.1798254987309;
        Fri, 25 Dec 2026 19:16:27 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:26 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 09/13] io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()
Date: Sat, 26 Dec 2026 03:16:05 +0000
Message-ID: <20261226031609.3146085-10-axboe@kernel.dk>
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
[axboe: 6.12 has no registered wait regions (IORING_ENTER_EXT_ARG_REG),
only the normal ext_arg conversion is changed]
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index c47cf938682e..eef5965bf473 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3395,7 +3395,7 @@ static int io_get_ext_arg(unsigned flags, const void __user *argp,
 		return -EINVAL;
 	if (copy_from_user(&arg, argp, sizeof(arg)))
 		return -EFAULT;
-	ext_arg->min_time = arg.min_wait_usec * NSEC_PER_USEC;
+	ext_arg->min_time = us_to_ktime(arg.min_wait_usec);
 	ext_arg->sig = u64_to_user_ptr(arg.sigmask);
 	ext_arg->argsz = arg.sigmask_sz;
 	ext_arg->ts = u64_to_user_ptr(arg.ts);
-- 
2.55.0

