Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613118;
	b=BOhzmc38vCIMwWMgtv17y7B3bLCwK2v3O4t31g7eG/GdYwUE3loaqzZSpKYXR2Nf8LY6
	 dVEGG3I5R3IsbFXrCgsjZzbVkZBH2oLeOZ2YhQNwHvds7iqD+VGyDz5wb1IuLGYHAbNZA
	 evLZddZWTyviBAJEvp7HXBcaVdBE5du5R8u3Df5BiL+Sq0hzTl43cHXzPf6WSGXxoML+D
	 IAcQ/m6efcCcNQ4RfqSE98mzQ8iABvFCu+x0r5eVXbiPmRy1Z0km1VeCD4pZ9wYgS6bda
	 9fmcbJnXbYJ0Eh+O7tJhCITfDrXvzH66z7ke72p/QKYzLGt0fUdOJd7urcUaHb2n0TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MwV3qK+6plI+lbKSWpZel+Kl9odWd7zB933VmrN02xs=;
	b=fPmW+raaZAVn2QCdEdbD7K6axF1+rgBPM7I4dm+ZTTM2D3lmEtTr0ZKAQ4EbcRAsvM1X
	 uQtOKpPi2cyFbRgpWhPueKMa0ZTF+dLiUn1vKsTJ2gV2U0lYUnm8TO6loeoseeTHnukNo
	 7RtKqrLGVx0Zx1zEuxvXWI2rO/4/C2g/6W5MXcZjGumjxoPYH5uLQcasDp1LfKhj7Dvbt
	 gweqhbZx+ETNFu4BA9N1OCM6of/cLXwZZTn6bo90l4cpVz564Uq5Wow8FcVct5l4iXkbu
	 Pd/tiS7aE6AgGjNjD5FVLgy9u/yBBe8o+zURo8WcA2+wcb/KjdKJdKuivLR++lXzBzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ExRlvTtx;
	arc=none smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E8E0606A332
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 16:58:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E8E0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ExRlvTtx
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-53ec92375d2so1269486b6e.1
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 08:58:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613116; x=1798217916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MwV3qK+6plI+lbKSWpZel+Kl9odWd7zB933VmrN02xs=;
        b=ExRlvTtx2h2cqCKcwbCE0Ml2hOe/AzBmlZDEoLk06pzmUkuOyG/blfrJuRU6QPXg1X
         UyHAeRhaQxWazwsqt7hnHa2HAU6jaT4N7do5GOKejM2ofYbcRdcXZkMeBRJwy+x2VaZ7
         fix+Zt+47D1XJzFBeN9Il/oP8oZBiuGf16C0fbLH3c+ECjctRMhFCvJXq61xOnt1hU3S
         9/5gtYR6Wrf4p/8/dRLT4RIrd6SQ1c2bYoTR5RiTkv3MdfdZepPCSTo4Ki2vZHbbipmv
         pwD5u5gpK+LtkIXfROU5cLhdj2BJv5NpI4rEtFyfcUuFONvKO9NWl7R2cWV5Px/yJdfK
         9v9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613116; x=1798217916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MwV3qK+6plI+lbKSWpZel+Kl9odWd7zB933VmrN02xs=;
        b=IvCkimjSa/53CwrmTimN8GATdIjguCXQCjV6J5GQyrZXn/vBMmxhmu9dCo07SVrt/d
         2F2nfxmP7BaaT0/xIfxNOIvJc79xxNhNQbgHxgUFba5T4rv4af4Ob4OmUzs8MGS3QVo2
         KrWcFChEpOxFlxYqd4uecT8nLZA/D7HWZzeZg6sh7qMKID/WMtmYNoFZLJ6/ZutTsx7f
         sa/rzCUyidMFPIkC3FGIc5SKDGltTPq8M5s+u3JqAFSFxGwedQ6GUDQER3qZjHW1eFSx
         bq0lcffIp0yKJybAJaW/8uz55GsKSVAUpJXczxDm8YT9uU7h8dz5aCm+wfpqwLQd/dfS
         Fqyw==
X-Gm-Message-State: AB4q+uFjLFFcNsuN4g4UQEyWbeZRmlTE8aPJFzBBsmvb1DS7H4RBHbzc
	1AyMfRtQhhdKGICE0lOusnTJXMj6d1RTg3oRP5wxjfQcNhUfDmBd8UGntyZ07yWVAwIK/pScNn+
	FhD3N2DA=
X-Gm-Gg: AZFdTZcQptr93eoQkwlF957CrxS/t669555FqjJOKLvNdbX8AvEIIHf//JqLikf+gkc
	8A2+v10fb+TOvN9yY3fZkZt4Ak/qPkAv1pQ2ZnbRkQwn+jDFbuUc2Ekp1/DaMlUy9yLjlzr3nOk
	a47L8s4zg6+OFM9Ncpr/zL5ubPp1zLDOL3/7n+KmFx9ZT5nR7hDGYZCrXWjs9lbC4wW3D/nF33/
	shUcpFBq1u5NsawH8J4x29TMV/Jayah1HksIuB6uRBakoqtHP4VRwgtmKMfoEMczKf+tUP9r1k7
	8lKRD9OEjFG2oMqYo2vJJP1unLLf8xLVt3oWuklj50SD2AUCw8ETg1YaTGnaiGR7ga5LbRgIdm0
	+IdoCqOnHTDzFDfyKksdBBOJRI3lhv8OnHxb+oGF4J30vvzTVtulW2Og/zE4vzy8o4VkUm43Yvk
	ZaUQgy+KRgOoJYbqSI7VoUu+WIRjcbfTCTykllM3i+AxA3Hj7OplbuJRKtx66rKf7pRrZr/Su9Y
	776cWDoKIHqQcaH1MgpEEKV+hXxshzeaWnVWiaXMxCDu3gc6ANeYPcovBw+FUHPn7OmjFzbrXSu
	aA1sQmrznjdmS2YrY/UUjv3Mtk+m6BVbhedVUSxbmI1F1eLQdEDr+DPpZhjgCmbTPmF3xqJD0Rn
	4leKTNDyJEURed5NfUDYYqWZPXtjO4Uoo+2rBFzC3XTRXt2Bhin5nwewT5Q==
X-Received: by 2002:a05:6808:c3ec:b0:57e:bf29:e30c with SMTP id 5614622812f47-583c11baef9mr1934821b6e.67.1797613116079;
        Fri, 18 Dec 2026 08:58:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 7/7] io_uring/futex: return a wait's data to the cache when it fails to arm
Date: Fri, 18 Dec 2026 16:58:21 +0000
Message-ID: <20261218165821.1683067-8-axboe@kernel.dk>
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

From: Austin Schuh <austin.linux@gmail.com>

Commit 02caa5922184e99da04b37fd3336066625ea8e2e upstream.

io_futex_wait() takes its io_futex_data from ctx->futex_cache, and a
completed wait gives it back in io_futex_complete().  A wait that fails
to arm kfree()s it instead.

The usual failure is -EAGAIN from futex_wait_setup(): the futex word no
longer holds the expected value.  That is routine for a waiter that
re-arms with the value it last read, since the word changes whenever
there is something to wake for.  Each such failure takes an object out
of the cache for good, so the cache drains and from then on waits
allocate.

The cache exists so that arming a wait doesn't have to go to the slab
allocator, and that matters most to the waiters that re-arm the most:
event loops, often real-time ones.  A kmalloc() or kfree() that misses
the per-CPU slab takes the node's list_lock, shared with every other
user of that kmalloc size on the system, and may go on to the page
allocator.

On PREEMPT_RT list_lock is a sleeping lock.  A real-time task that
finds it held waits for the holder, which may be any task on any CPU,
to get to run and release it.  Priority inheritance boosts the holder
only up to the waiter's priority, so the waiter still sits behind
whatever outranks that on the holder's CPU, such as threaded interrupt
handlers.  Re-arming a futex wait should not depend on any of that.

Put the data back in the cache on that path too, while the submit lock
still protects it.

In an event loop re-arming one IORING_OP_FUTEX_WAIT per message under
load, 0.39 arms per message failed with -EAGAIN, and io_futex_wait() did
0.39 kmalloc()s and kfree()s per message.  With this change, 100,000
waits that all fail with -EAGAIN do one kmalloc() in total.

Fixes: 194bb58c6090 ("io_uring: add support for futex wake and wait")
Assisted-by: LLM
Signed-off-by: Austin Schuh <austin.linux@gmail.com>
Link: https://patch.msgid.link/20261019231243.802569-1-austin.linux@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/futex.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/io_uring/futex.c b/io_uring/futex.c
index 5986ce2a121e..25fa32ab10f1 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -349,12 +349,16 @@ int io_futex_wait(struct io_kiocb *req, unsigned int issue_flags)
 	}
 
 done_unlock:
+	if (ifd) {
+		/* As in io_futex_complete(), or failed arms would drain it. */
+		io_cache_free(&ctx->futex_cache, ifd);
+		io_req_async_data_clear(req, 0);
+	}
 	io_ring_submit_unlock(ctx, issue_flags);
 done:
 	if (ret < 0)
 		req_set_fail(req);
 	io_req_set_res(req, ret, 0);
-	io_req_async_data_free(req);
 	return IOU_COMPLETE;
 }
 
-- 
2.55.0

