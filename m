Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254960;
	b=SPiyVwc6+jFToxqWN5kuVgySFr1rtRiHuFMZRlR6O0i1MCcAtp/SEF9WVRBBfarDPhsr
	 n5FdiVHosmlAqjzWih2hFD11d7eL24w5KqTnnc1UdSrJUXX5J8bT20eUzefvhcTE+7ZVN
	 ztNIWjqT15NGo00yUw5Ji8nSMGjapVwwDYolfYgmoB9vj+Bx9pQqYJZNOxNSL/UXKrsE9
	 CQhQgEET3RAALGL9mRRu3VYzE4knQmAUusdCFGOZW86KKVN1PtNtom+XY6a+5P42xHNNX
	 OsBN3ul37vIyuJod0wn5MRdV/BNKOnswQsVsOyBQYAJRD4LZ35Mn5TzZoDg6doJ1bpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=izPHpZK2dDxDHf8Mn2gky1/ANGYodyGTEBBhACVOooA=;
	b=CZAqI4mXHOKqtwUloOoD19NpaLFdQKwWhRg1Dy6vrx5z8dTm4VTnLdUrvVEceP23AEpk
	 VCi8AO2BCdGD21th15msNT5qC2fab9g7YmS6uRgYZGZSszPVSC21qNTjSlkUpL4y9E6pq
	 lgjyEL8ek/oUNgDrKqTLA0FJYGFfJ1TCO8J568P4WJVoWGK5rdzgtCj4kvNEIXPhzGDVo
	 TdsaTOPm4H2B9igO0F48a/f7wm4QvYGSapi70s7CTqqvIHd17qjLnWSc/N6e9ma0+/k9g
	 L6x/JzEi6VBFKlT+bzDrTBIC6oGyrXR5j9/MU1/TiUsRdCtc2+1KUSsK35jaEpTlDCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f1WQVqHf;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8170B606A338
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8170B606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=f1WQVqHf
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-58e8424db08so183984b6e.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254959; x=1798859759; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=izPHpZK2dDxDHf8Mn2gky1/ANGYodyGTEBBhACVOooA=;
        b=f1WQVqHfqfwEWUi6SqcBHVHsy/sKHXl1zpWapq4PciZeJmIo1eFllhumy2Rvi2pQHW
         J72UAsWf+UqqLipe9CzDMFMJEVSAqE/qVhKwGkDk+vsZWGfhNta12xjRg+QldwqvsZwg
         Aj0svmfD0uKFtELZrs8i8dbayTcgCjl161GlT8LG4xFiNi5uN2isDdGGcqcTuqd1JwKo
         yr5EVkBpJo3bIXrQr8pJD1fxU8b0Uv/Qkw5mVRyr0o0IHoZusghfwBVhhPpffhVIe3D3
         ttHvY4+FvYEwJzvDB4OKYoX6dJEQwaBhNX36n3enb8ch9wD2hFbn2e0vpHbtjiFwjGZy
         2mLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254959; x=1798859759;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=izPHpZK2dDxDHf8Mn2gky1/ANGYodyGTEBBhACVOooA=;
        b=KwacdCz+Hr9OniwDgQPiCH0ODUxy8yG2sQNk2HayhlJSnZ+ItwQ1kwlt9AiDDVQn92
         vjAdIQtSe4uQFm8mwdud5FVwB3+svpFw+LPktQ5zCyv6mKYkV935e9O5GuGm/wnlnARJ
         lsjyr95WXQDWWea6pZVEC+0fmJKnZgS/RGHfBhi6ZcET04aLU/hmMFczdj9eXeX50v9H
         1oD48BBRg2nwJLDnRS98c/PfpYwjO8glIGOtdbZHYFPDQIXMyYfgp2bs4U2gv3oRce5b
         KAytMGrLdUlwp+gXmiZPEe473ZqfOjWY0yIUnDZRnE6z90SQ8AeEgomKQqS9roIiSqzg
         EwNg==
X-Gm-Message-State: AB4q+uEhSmcpwgDvI+DOh9JbFltTeByovgjqvILXe5f7NN6tbYl+mvyH
	Wt+GL6sMWWrYGdLH+2kRXQd4h4bPbmA2xYtZrLkf6VJnr8IpGcmf+5eXtI1kXUQPjk0=
X-Gm-Gg: AZFdTZeztm7EanYNYWrkgZdY3BjfV4rRciHSZqYfPbwrHH8Ss++SMkKAF++w2XW23vr
	dOhutTnOd+6kREI5Q8hyTZ8kBOo9sXeFDVVfyLULo9od8Q92d4QhmolxFQZiEIwpp481qydzb40
	KRlDv8jurMYKjublEntRhtmnSC0nCn4mODWO/Ihhwas53WpsuEsent+QYVfmiFOxu1WXvrFdDwN
	+IlzFzhGxasDbugNy+WFxyru4ixeiZsptsUqsZDIxwQoeMc4G4cMpt7uFHMeryra8F7XOvp+I6f
	uHwsevl0wzuMlS0R+iKQKB8ZnSHLMGTKjozk46iCQm3Sh003YLy9xyNZiUjGmw5pJtPvKa5e4f/
	qQbeTAFCUDwppoXW1T3/QDeC26oKsroQqNgzzURG+eJe0ceJMUNYLNb677mAPUVp4r9wXHHhl7u
	rq9ygBK+ULZhyRZyPRokNhv29XzNW8jQajloaLAcspW9H7oLwA3CR9xiUVRNsQg4Sv9cTPfbXCi
	WiL0E6CusWQazfbtUpgJGQFdtGFkEmcngI0T+s1l4NybrmHkYTdzSTrqOdih0TMkvUyGvcSIUzP
	bwEqYSjeWwLgWPpcztaFivoR5RXCDEDMC61NDwkGMwSXXM0C4/YGOpcTavICXVQLkMn+i4ZyTKL
	QxZnGBzqmxFynIBNr/eo4PlZWG9OcRGWmmKnop2o84cSYNIJWs+C93fCg+g==
X-Received: by 2002:a05:6808:538d:b0:580:3d1e:f6d1 with SMTP id 5614622812f47-5899dccf405mr11844748b6e.31.1798254959664;
        Fri, 25 Dec 2026 19:15:59 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:58 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 15/17] io_uring/wait: clamp min_events as unsigned
Date: Sat, 26 Dec 2026 03:15:17 +0000
Message-ID: <20261226031519.3145372-16-axboe@kernel.dk>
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

From: Yichong Chen <chenyichong@uniontech.com>

Commit dfc777925f1ce3d1e990c5da2ec6f214426c87af upstream.

io_cqring_wait() clamps min_events with min_t(int, ...), but
io_uring_enter() passes the u32 min_complete straight in. Anything above
INT_MAX is negative by then, so the clamp is a no-op and
io_should_wake() reads cq.tail + min_events as a positive distance from
cq.tail. The wait returns 0 with no events available instead of blocking
for the clamped count; min_complete = 0xffffffff returns immediately,
while 1 and INT_MAX block for the timeout as expected. Clamp as unsigned,
as io_iopoll_check() already does.

Fixes: 816619782bdc ("io_uring: move min_events sanitisation")
Signed-off-by: Yichong Chen <chenyichong@uniontech.com>
Link: https://patch.msgid.link/20261124055416.1641002-1-chenyichong@uniontech.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 has io_cqring_wait() in io_uring.c, static and with the
ext_arg already parsed, make the same change there]
---
 io_uring/io_uring.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 7dbda11e61f3..96c50b52f7e5 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -2829,15 +2829,15 @@ static inline int io_cqring_wait_schedule(struct io_ring_ctx *ctx,
  * Wait until events become available, if we don't already have some. The
  * application must reap them itself, as they reside on the shared cq ring.
  */
-static int io_cqring_wait(struct io_ring_ctx *ctx, int min_events, u32 flags,
-			  struct ext_arg *ext_arg)
+static int io_cqring_wait(struct io_ring_ctx *ctx, unsigned int min_events,
+			  u32 flags, struct ext_arg *ext_arg)
 {
 	struct io_wait_queue iowq;
 	struct io_rings *rings;
 	ktime_t start_time;
 	int ret, nr_wait;
 
-	min_events = min_t(int, min_events, ctx->cq_entries);
+	min_events = min(min_events, ctx->cq_entries);
 
 	if (!io_allowed_run_tw(ctx))
 		return -EEXIST;
-- 
2.55.0

