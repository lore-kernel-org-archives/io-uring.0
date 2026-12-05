Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512251;
	b=TR2BFqdI+uEVAGeshHowiRnpuHPy/7iyq6zxi6QNE37HsUlbRaUHGjoZRC/G/vq0QXNx
	 739SPRRl1rfM5s8KMYRFn2+0uTj+Jg4RXR77Tv+I9MyKvtljIR/6RS79zm2C/sZbdGj+9
	 s+h/02r677pQrtdBakoVuSUekBlNe6u76RsjsWYynXRanEvWYKf9UeZwOcNCQiy9TmGWa
	 owWKSYbtRnn6uodtGUswQbBHRD/IZ9DTaW0+/oc0D9Xl0EiAXeqWBqV7pdHwNyieeT0W3
	 H7zOoNR4Si3RpQj3qDkbPElpVEvdNccUCBzPCyOme82XiAYzQDV/gFrZ+2K53Hipt5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NwPK6diCbtvWSwJ5/u6TE4ZlvcPH4Ni1z+9q07mclts=;
	b=p/b27eVMUW6rUi8s6fqgPOL+f2VdGDpZB6V22CtyW/4OGXIs8tR3hFGc6YszwvEp+bOG
	 LL/A7Ai84NMv76WmIRfCjhBcJ9Urf39bAgLYNa+DOkjbvQ6PBWlvSq/69fEHiP9hqQ4WQ
	 Ynva9W6LwHYNUgJqBQkDlxXHJLIKybmuJkO01/r9wuC5DpGtDkbCITbVVSm49oHLqtyw6
	 Ya66iXJNbUNHNgEgeidTMQ3C2gKKvrWJb7GFGFf026ldNr5ILQ1P23crwnrEbdYFUyaXy
	 5p1B5ZLF8NmHJABNBI/eSTbtZyW2McdqgATNcTbRbu61rjrgP4DFJNprnROp/9V5/TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aZBenUXH;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3662D606A322
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3662D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=aZBenUXH
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-843b6f8e2c7so3244372a34.1
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512250; x=1797117050; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NwPK6diCbtvWSwJ5/u6TE4ZlvcPH4Ni1z+9q07mclts=;
        b=aZBenUXHbJ9xlZtV0Wxp+Qsy/aKfvT69hPhuzmmwffECsotLP7KKvZ+DHEexwT5D6c
         exGAzVl6DTE/JEqMQBVkGRzGFEhYVm1+XEzQmpmjl7FjHU/+1amwW1VHn/s6oEn+12xV
         DKbZbnNp3rRu6iubyUrJjgqG2wE5bPw/ZOfk3ehe24kg3P/VvIvVqYwYii1oDb7ziez9
         klQ4lzlQ20kXCVtB73tJxPBRwiD0Sb4BfMgC/ZuUJzvK2F6TnBqOZURDbmrtpL81HPxU
         4viCem78uShS6ZCnKiwCjUX/cg9FrN/1Y/VUlNR7zAnssNIF3c80SvPyZ/AZp1sx4p+S
         KNxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512250; x=1797117050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NwPK6diCbtvWSwJ5/u6TE4ZlvcPH4Ni1z+9q07mclts=;
        b=wyMrloN92XXYfxEqO4cptQgdB7Go27qZ+2CmBaoN/Xv3fNMxw+uk3XAg4bDT5pLgXj
         TmXnIxpWvgx0fTrm084jCVYqD2g+esBYPOImfrB2lcOoHoBmKTO2UYmnemjz5yjMHMkb
         DwsJ+uDXU9JUYydF246P7SmYJcL/ulLtkojWWcIYxYXURuf0VPAAUISpkC6EbY5RSvKC
         CReyPUFIj24DMGsWN9Dwv7LjggtRG4IBnGSXnWiA9jiYa0z/0fvDgdPA8vL4m5gEwAEI
         IsW+wjoWGS8tg1BQNbaQtrXKLFyU4saYLvl1VqDE9DEPLthc4A7h+RiMyUwIvDOUbXZp
         cZdA==
X-Gm-Message-State: APuU4Z9q3USTLETO1vsjOdQdq5kcpQcDGkXX903jJPm2DJxQmRI7QhoZ
	/H/jkAtvIJA4i0FrB5JsDJN41rJg4cSxMVjgDn40T4IrZCFuAmegbcUlXwAZ1/wSKZE=
X-Gm-Gg: AZFdTZdF01q4Ff4/QwJu4ysvQ7veSCW0e6T+6eIljvJ5FIzTE+CAP0WMbXgJUywY5wU
	hCqDOsaR6AnfIxEy7UDfdBl1HK1TMy3JwMMayCp+Hlh3TmgJwohCPzSOZ5WBGwjzdHvH7EnP0hi
	Ljlk0nnBPXxqxo6t+jI4YbXx5dgUNzVWTvOs33tWkfDPkeF6nazdoiDwv2Wu30ujhbjX0ra07iB
	pf/K+Ur98Ee3Gg44d56XQVcesKHircX9lyQ3Mi1wIaXxc3NG0UpBIkvrD23SDBIz1vnwionDcft
	57v/2QUPqHv4cJgnS7Cr/G2dWluCGMwQM1Cfy5bJwwom5MsUCL9+3JO0HynyhmvPRfHN4vMI17J
	89ETqGNa78UjoM3B7zHdzAat98NSonG0EImd3qiLqkBqBioYjlPDbnVd67QrD+axPhmVXCm9Aab
	kgEu5rxEPuEVTyaSap5/2TOOm/v8ysu07DN/8C0jb+fRomW1ghSBm4xzfsVmq0I1IAzI6C13Pnd
	d4aC+pBER0Hm0wTY+FojtjbL69Fnz/No2pqr1E/LtUXpyJn3KvBmj3HTx9cZzltbyzYtqvaurdn
	rZ9l0TJMAnixQ81opvVNrcywM1vCoFAV7nhhBnq6jxunaZ0vJzb+B57X2SI2cYVshZi1JjS4BPQ
	/R9AjZEMUJcHzX0mYS8gQBEJGA1aZJ7pmuYde
X-Received: by 2002:a05:6830:3155:b0:822:6f0d:d04d with SMTP id 46e09a7af769-863f89a54c7mr6150397a34.16.1796512250252;
        Sat, 05 Dec 2026 15:10:50 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm6309624a34.16.2026.12.05.15.10.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:10:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 8/9] io_uring/cancel: always walk links under timeout_lock
Date: Sat,  5 Dec 2026 23:10:11 +0000
Message-ID: <20261205231012.3977993-9-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231012.3977993-1-axboe@kernel.dk>
References: <20261205231012.3977993-1-axboe@kernel.dk>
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

From: Chris Mason <mason@kernel.org>

Commit a6b53de207d3472f209e71fd4990be3dd3133d1f upstream.

The exit of a single thread that races with the close of its
IORING_SETUP_DEFER_TASKRUN ring can cause a use-after-free of a linked
timeout, if io-wq is the first to issue the request that the timeout is
linked to.

When io-wq calls io_match_task_safe(), ->timeout_lock alone protects the
walk of the link chain against the removal of a linked timeout. The
function takes the lock only if the head has REQ_F_LINK_TIMEOUT. But the
first issue sets that flag. If that happens in an io-wq worker,
cancellation can find the request as the current work of the worker
before the flag is set:

    io_match_task_safe()          io-wq worker, timer, task_work
    ====================          ==============================
    REQ_F_LINK_TIMEOUT is clear
    io_match_linked()
      req = head->link
                                  __io_issue_sqe()
                                    __io_prep_linked_timeout()
                                    io_queue_linked_timeout()
                                  io_link_timeout_fn()
                                  io_req_task_link_timeout()
                                  __io_req_caches_free()
      req = req->link

The fix used here is to take ->timeout_lock for every walk, whatever the
flags of the head say.

Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.1 has io_match_task_safe() in io_uring.c]
---
 io_uring/io_uring.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 3ccc108cf835..3464997b90a8 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -187,6 +187,7 @@ static bool io_match_linked(struct io_kiocb *head)
 bool io_match_task_safe(struct io_kiocb *head, struct task_struct *task,
 			bool cancel_all)
 {
+	struct io_ring_ctx *ctx = head->ctx;
 	bool matched;
 
 	if (task && head->task != task)
@@ -194,16 +195,13 @@ bool io_match_task_safe(struct io_kiocb *head, struct task_struct *task,
 	if (cancel_all)
 		return true;
 
-	if (head->flags & REQ_F_LINK_TIMEOUT) {
-		struct io_ring_ctx *ctx = head->ctx;
-
-		/* protect against races with linked timeouts */
-		raw_spin_lock_irq(&ctx->timeout_lock);
-		matched = io_match_linked(head);
-		raw_spin_unlock_irq(&ctx->timeout_lock);
-	} else {
-		matched = io_match_linked(head);
-	}
+	/*
+	 * Protect against races with linked timeouts. REQ_F_LINK_TIMEOUT can't
+	 * tell if there is one: an io-wq worker may set it during the walk.
+	 */
+	raw_spin_lock_irq(&ctx->timeout_lock);
+	matched = io_match_linked(head);
+	raw_spin_unlock_irq(&ctx->timeout_lock);
 	return matched;
 }
 
-- 
2.55.0

