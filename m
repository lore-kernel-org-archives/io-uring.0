Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045325;
	b=CjhKSSwjDkTO3E9S/l4tvTgY7IJ1p5TdLEt7EB4JZ99PRKwNfmXwEETD9vNchl2xV46X
	 O4IIug30I1O5xGdw7TbrLXsB0E2tTTOAIRvs2S5exhFElBkiAHNk89zGs3Q+Womn3XQo+
	 z1yuwoc+fH6BhwP6WYDULf8SDGrR8J20x26UeVy6ZToqZpf/9L7k9R+Ti+UkhNSIFUfx8
	 OAHJ7Qlsze0GpXi2sVhqmDMvQjwsHuySd/a5Ze8yJc7wDl+jqoNnCI4e+mRHgf59rccHf
	 DCnejI3gV8XMukGYoYSu6/rg3leR264S0irg0O/3zCwPgaghyc3/BeMLgbbGgjkBWRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
	b=nCg+lquYCApItXZcICo7YRQnuoPCm+5KavNYjK11nmrbNdKeeWeLzG0b8tRBYthywGw0
	 RgC81PtvhJrCwsA7hGSZrATg1R+cavBhE5JCJNwDiFHdzEJEpKpQ/M31mG0qcfe6qXTcY
	 Y1qAwmLz25kF/R1BtiS2G8GoFvImHidHIrEHuYJWXEW3SZJMooR2eRQ8JgPuyI8/LdKju
	 vtwNG5/I34ae6A4d+vN4TQNfJbc7jJDEWQct3AumedxnHLdqS7/yPGqDhfm2FJqirmdI9
	 KObNxDsJ+tdA8Oh650xq8HKm8zYRJY5CoZbuS1OAYoSPtenElEatjFMv0Y0YFSdaqfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GupZ5pEC;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF48B606A334
	for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 17:02:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF48B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GupZ5pEC
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1363953c88.0
        for <io-uring@vger.kernel.org>; Wed, 23 Dec 2026 09:02:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045324; x=1798650124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
        b=GupZ5pECPzz6wTYFkAKi5CeHuFhMmOhCUMvYmLby1JETo6xENacF4jWDQIomOdFE4H
         Xk4qa4WnrEPziSeIc0XhtKNHQmd75bUgst8Krb4UtNYe8tsIZ/F3mvIjN1Nt2M9T2OOl
         4iqvFCq9wERV7yBbKmwn8Iv9HNchsHXVPIuhoDOhO4fUYblCk2sOAvu7zCGBZXk6yQ90
         cXOaza+DOtb2dKpmLYqyAz3xG9Csd3PhBDGiu1WXq1gYQGnJM4rTHIDKX6iy7tbPIIET
         FmhzLmZU/4uwUspm317JPNlCt6yZsnsUKU2UzpK+205gnIfS2r1vl+dVUN0p7bChaQ91
         bSHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045324; x=1798650124;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=akbhSvnHGqPZT30KrcSqrO51sdkA26+LIW2AMEyE/xc=;
        b=Lh1mFoBXM2FLgV+iz9MiB4R2OzNLJIlSf7yzkdVigC2xm6sU6bXt23kqUp2/5FUFYM
         AGLRLzckH9II1PnMbfikwSldTRi04U1pu0o58N1b0j/ZJoKah4eBx6eQJs2+jY4zYiTI
         +0RG0GKrFb+jFDtybJuDIvaCC5gsAsJU79LzH4fNmw7WI7tkMc2jkF0cfjWaePVyciF5
         cx8rSHtK1TY65QcszKMNBw+sgYCsKBpJSH6jhrO3E5f9az52DCalJZgQYs3ijXbRnBhy
         jnJQZDLGTecCBgYVDBDvr6p9+mqyxzeCD56DGDn0ETT6c0Y6j4ewzutCrAwKsUoB/rt1
         dxvw==
X-Forwarded-Encrypted: i=1; AL+hErEP640Pzkb+Fmili2IGu6IvCCGTCVWfOkIfhRKggElc3Yya1vOCkkZBZmh9/3dEIisM0YXj7mfRyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFhhUtcloKPd0jYrXjfZJ3hiuzZcjl2zptq+h9Vw/BDQgTfbV1P
	VCpuXz9Q1O6hkfK9XwQvib7woh9mp5aCW4JQnsnbSgiJmbgJFCVPnU8q
X-Gm-Gg: AZFdTZct7cSnVV5fGmdtzhfKDXEl2RgOtqIVKPbZ7n0jtHPm35BNvCfA1e7zq/WfZcP
	6vennSnrS01todaB3cRF89xY5LD4/EgtiC+jVwUn8vjfLb74aOvVu2XY5Y7gNesv3iFfntOomO+
	l5THICS0EVSWxWH0tExvq7YvEhzy81U3JXJIGda9yc89HdAJO0yi3wqcrHgeTwU20vizQ44qKir
	22CRGjIoNVZKr0i9zSEXtVMz7SJQ/bxpQthKBhntmdZxO10gZN3AwDZEgdm+E3H6UihEW6afFWH
	mGsd2ffycfbCGBbxK1bHKGkw6GEbbPAixGnnGwgUYLrNkYtoz5oamHq5x0nqZo137eG6PJjQITN
	M5YbM9pgJafAn9oG4vmfpl7gSmZIpOJNldCzN4G4pFtV+JeMcBoy0uB2IknKpk8/1orlVcHhI5n
	UiRyJoEwvr09ouM2FA/atid6clUWFHU9edy36StUUS7UmQ14fuHmK6mouAa97AbB15ynEkxnYjo
	eYjThB6q9IHfhTFuulDmMnh8f73+C42tj0dk3KKQwlS1t2lWWa8jSoOFruMUBrcZF2NaAvaYgpu
	HprMdlTI7mcPc74bPtZGdBVnGNechsk90V7D7n1UT96KPzfWZB0FJrHNW68VhseNUkDfriioUM4
	sPkVhJ79IKn3YmPg=
X-Received: by 2002:a05:701b:2410:b0:1b7:8093:dd49 with SMTP id a92af1059eb24-1c9b8c277bbmr5388728c88.22.1798045323762;
        Wed, 23 Dec 2026 09:02:03 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18dd03sm43744032c88.5.2026.12.23.09.02.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:02:03 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	fuse-devel@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] io_uring: defer request file release in completion flush
Date: Thu, 24 Dec 2026 01:02:00 +0800
Message-ID: <20261223170200.76021-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

__io_submit_flush_completions() holds ctx->uring_lock and calls
io_req_put_file(req, true), which can invoke __fput_sync() and block in
a file's ->release while still holding uring_lock.  For FUSE with
writeback cache, fuse_release() waits for writeback and the FUSE daemon
needs uring_lock to process the ring, creating an ABBA deadlock.

Use deferred fput in the completion flush loop so ->release runs after
uring_lock is dropped.  Task work still runs before returning to
userspace.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 io_uring/io_uring.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index e04c869..43e2353 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -1249,16 +1249,20 @@ void __io_submit_flush_completions(struct io_ring_ctx *ctx)
 	bool drain_done = false;
 
 	/*
-	 * Drop the files before the CQEs are posted, so they're released by
-	 * the time the completions are visible. Not for requests that are
-	 * requeued or still referenced, those aren't freed below.
+	 * Drop the request file references before posting CQEs, but use
+	 * deferred fput here: this runs with uring_lock held and a
+	 * synchronous __fput_sync can block in ->release (e.g. FUSE
+	 * writeback) while the FUSE daemon needs uring_lock to make
+	 * progress.  fput() task work runs before returning to userspace.
+	 * Not for requests that are requeued or still referenced, those
+	 * aren't freed below.
 	 */
 	__wq_list_for_each(node, &state->compl_reqs) {
 		struct io_kiocb *req = container_of(node, struct io_kiocb,
 					    comp_list);
 
 		if (!io_req_shared(req))
-			io_req_put_file(req, true);
+			io_req_put_file(req, false);
 	}
 
 	__io_cq_lock(ctx);
-- 
2.50.1 (Apple Git-155)

