Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613112;
	b=Rvg3sc+sQw1EzZ1EqL8UXV1/MPdGEOAhjwUaguThAx7fvz63MBvoeY0p68zfeTIMA/L3
	 9JLDlTOjmjtKtujt+JtSodo0y87ZSksjPLC3QkFJtaURD/zpseOaJWYrpOrPpdxzBs1pf
	 te+/ra2UzvwmqwFZthPOoEhtVBpwP7qzwY5XXXgc8uRZxcNJT77sebaSQmCWbH0yNKyHd
	 2oyhyPVzRfoLHd4vr0uxJf58L26J8F0C5jl3cEKzRUcGKKF0J3f0jkoa3lmuBjRUB+NJ2
	 q8qLqRTDNc3QX0pxMpA7WApOM8ZESW77lFoCIci2tKENYS8czE5BOTclgPsqjjTEx0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XOyskiv/TZgJcej5Mkc9NmKXQqY+PY3JNnp7+N+7t8k=;
	b=JjxGV3Sy8aGv7Cqu1al3s0y/741tUQ4sUFo9zllPfuvDTKaZbGWRMml3TzKSqnMcP/pJ
	 Q7dEEn1ug6QBsgh6KECNxwgj3dU/Rrr38KFj/trqlOtGSjh9GjbzG6MPVqJv9jGJkkOwQ
	 vW2FR+6m+BFAJYrcOnKaJX+JsbyGeB2UggoR7tlQbn6cmlHih/ByiTHBb//sWFJcgUwDc
	 Fn/N495r6hjptCe1fnJ337piDKFt8zUzMkuuNnlpm7OWGAGHRH+jywM3WknZkuJMAoHDw
	 Tp5Y8jUy88zqihI7PaQPobV/i+8DqU0Wu9GOL5o76vKwlAj0DBZ3h8NZW6pH70JQWSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sEfuqn3s;
	arc=none smtp.remote-ip=209.85.167.170
Received: from mail-oi1-f170.google.com (mail-oi1-f170.google.com [209.85.167.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD67606A681
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 16:58:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD67606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=sEfuqn3s
Received: by mail-oi1-f170.google.com with SMTP id 5614622812f47-584558af349so213261b6e.0
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 08:58:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613111; x=1798217911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XOyskiv/TZgJcej5Mkc9NmKXQqY+PY3JNnp7+N+7t8k=;
        b=sEfuqn3soKijE5zeB4cKRJjh00tGzz4ek77Y4UB69PqIEMG7cLFIQUV78RMhcYi+LC
         PRDNWwHzAv3K6NUfb7XzFK35O2TaamXJS8vrTqOXNkVd/MLnYlOh1e+0gqyQUvLqo8ug
         jd+1QbS3Wt6UvHxln5D0d38pJXJSO1GUq0W7BO6wHEazfPyxnIZkAZ3huIDfvDCRqG7K
         bYtYzbhcMdxfV8gQ49KvtAatVOGITvVTTZWbmf79BM5cnkzUw+yLEi+vFxuwuIjyaR2Y
         E0hzfb6k4iaePiY8SIKmuJqSeS7liythIr+/UWnL6pr/54FYVeF9X3Tl3X2OLfzveVYO
         X7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613111; x=1798217911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XOyskiv/TZgJcej5Mkc9NmKXQqY+PY3JNnp7+N+7t8k=;
        b=etfUKWbed5XxJtZV+de2eU3oTSwwe1t7ddNlA+/K6udhrOnjFnECbQ5+Co8TvmjnIR
         30Runfrzgnbgo46z1XfmkwsDsbefDVm+iYQpwp3qCtrLOwyxZjYlQJENiuoct89cGAFW
         Zp3kcEHzoq8JqOvYvr3tE2buPQG7BNxWQHv6ekFNadWPWVp48Mn3E+q1JeBhz3R7cGMa
         Twh/Z+jCKIs/l3JrVqNhvWb+6F4YJhf+XpM9fVoTP0W5DCocucm/oSbIUDN/5TSDzDHq
         aXoo6jN9Y1O+xeha3qOp+Ori/3UmL2kq9QD6PcPT4B74CU4QrK82OvM7T1BggZJFdEH4
         xO2w==
X-Gm-Message-State: AB4q+uHTQNq9Fodm3X1O/UOd1qqfPnPHGUhhopXoC4sdTVxN6//lCcMD
	ruJPtQw4wL4PkAGK776fjHsB57kXMmDclYHm2Y7X//Z6d8KPpO0ygH9rUgc1JjGzGKc=
X-Gm-Gg: AZFdTZc57DnuJvkVroRSsvtGp3WSsctkNJn5B/LK1p2q3L7lYMk4NDABT/ErAC45SQg
	r2wdIQlIAQfv/xUBuojkePMf/o6kmKdN66et3QPoTj/C5Vr0Yk0erkPSD8zrGQvye8KsO9hmT/D
	n/AJu9hfjXJHJloJDnIgNWeaVoYxGPT86oLZI/iKds9Cs4eYSa5TcSORqzhrfdOmUtuK5cld+Ip
	jZtdHmwOd2kXIUtnMEqsDARQwyJ35bI39E1NUo4C8lV7tVdvUTnJtLVLUIZU3AcB/RPYyG6CoXo
	begni5fxd8e4HamnH8P/uw0t2TwUQ7k30t6egaBydJogS8u/6NKQCTq5dGIlvvE8zwUH3aI2Gxg
	teus1oddNQ5ERimVDuYWIMaNw87stz2DkNjhuiPhvv+UgGIUGHd3OuvCVWrLUqeuv3jqi4UjnBs
	Mbl/gkn2JoGvE9bschTf+vzzqCdubHOY0WCXltfPCQ7gbCWuqvkdsrRvGHT302OdBdGVenFAHet
	vipewMJmTx/bQhYQYJk3eHz6SezbJEeZxIZHySHYGJ+hKTRJ9k2ApOsVprT7SAtDBZ9A5gnM0SG
	O8zEzc07GcuehuXgevByRhmfB0hgpcuM5uxhq+vUeyPwieKbimzxp8sJWVDZAyhL1l3WmoRQFMb
	8iJZrVEbUUejWJ/LkAB2icfaFFC18nFERdvhJeQpwH5xZxGNNNTU03bf00w==
X-Received: by 2002:a05:6808:1b24:b0:580:4f2b:c47a with SMTP id 5614622812f47-58271b1ba44mr4600382b6e.32.1797613110983;
        Fri, 18 Dec 2026 08:58:30 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 4/7] io_uring: zero big_cqe for aux CQEs on CQE32 rings
Date: Fri, 18 Dec 2026 16:58:18 +0000
Message-ID: <20261218165821.1683067-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261218165821.1683067-1-axboe@kernel.dk>
References: <20261218165821.1683067-1-axboe@kernel.dk>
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

From: Hui Peng <benquike@gmail.com>

Commit f11a16c8200189a3752b5233092f88503969166d upstream.

io_fill_cqe_aux() only clears big_cqe if cqe32 is set, which is only the
case for CQE_MIXED. On a CQE32 ring every CQE is 32b, and the extra 16b
are left holding whatever was in that slot before.

Clear it for CQE32 rings as well, like it was before CQE_MIXED support
was added.

Fixes: e26dca67fde1 ("io_uring: add support for IORING_SETUP_CQE_MIXED")
Assisted-by: LLM
Signed-off-by: Hui Peng <benquike@gmail.com>
Link: https://patch.msgid.link/20260919203516.2581409-1-benquike@gmail.com
[axboe: split from Hui's original patch, edited commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/io_uring.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 433826cb048a..56b376cf75d5 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -921,7 +921,7 @@ static bool io_fill_cqe_aux(struct io_ring_ctx *ctx, u64 user_data, s32 res,
 		WRITE_ONCE(cqe->res, res);
 		WRITE_ONCE(cqe->flags, cflags);
 
-		if (cqe32) {
+		if (cqe32 || (ctx->flags & IORING_SETUP_CQE32)) {
 			WRITE_ONCE(cqe->big_cqe[0], 0);
 			WRITE_ONCE(cqe->big_cqe[1], 0);
 		}
-- 
2.55.0

