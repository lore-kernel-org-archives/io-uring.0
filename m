Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911483;
	b=oOFZKV66MtRdGOtNtjv4o2l7d6kH/GCugLNECnFKzdn5oDosE1PviYcSg9jt9lfB8s80
	 t8P40kw4igzPahbIwQTAojkPP6jXBg2pWVHXrZtzE2lnek68Ih+VOVMssozDIwBqmrJ17
	 RTeBxjcTXAQ0Kvwt5tNZPxO/htiHZ9wJ4Dux4Y3J+AD4R6QzMFjksqmpYZYOcW6JdOPo7
	 udIyShpn8ysCUzRAKgqyPoG0O/3vj9e/fSn2+YAj1pSWgI0WWwiln3V9CerR+X7KN0KKP
	 5KZkKWe7kQbBGMpn4oNDG8YGXno6IckXbNUSVtbuFOuU9eRwc7S+bgj6snIFfvMUt3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911483;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=WNngZJ8L5xIdQNzb09/XOUOXZ4lmdq46HaV5ADA4ENw=;
	b=d2UObe1vzWS1Cf/G6FZiZm8Y5CKzrpmRq3dpzI0GpgtlyXcfj+oHSDxeJaHWtu3g2dPx
	 jWSfP3IdzaQfgjcxy3Nxle4pTBtyT7bRqW0dQRkK0QhYypAd7s7vhxCstq/ssYp8WsMkp
	 7Oo45h5FCRQ/kplX5CbOKnxz1O8FIIUdx7odGTpg8VECvSlhq2gS0cS1P4XWJmugqJ4jy
	 ahjRXdLs1mY3eZozS+3t24AxnfWzgMe6/vjpS1+QdVrLLrxq9OCSeDv1JD8QtJCYYYVZk
	 dkrfO/gWuf0zsa42MOlAM79w5D+6PuaymSMT0xUKjDzA2gsxcqm76YRpqOAFos61zqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=au6j3qzi;
	arc=none smtp.remote-ip=185.70.43.99
Received: from mail-4399.protonmail.ch (mail-4399.protonmail.ch [185.70.43.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C894606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 17:38:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C894606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=au6j3qzi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798911480; x=1799170680;
	bh=WNngZJ8L5xIdQNzb09/XOUOXZ4lmdq46HaV5ADA4ENw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=au6j3qziyOmUH53u6uzUIX62B1MiR/RVajxfcwNO5NYUH5L1BzlF9f3P2qIKmGnQ1
	 Frk13YjB5ODlZxzmNYH5lb2uIN1sz/UoHCMdFCKT6Q5er9iIlPptDiynJEWq7Zf4Yz
	 JeVPkTIn46tWyzVdaAMJ48l8uJ3VwPW8nqiT4CJeGRi8GBX1PDLg9xhpiHv6zLiemA
	 ZBFI/DKCQbbk39O/il0X/N02POffoe5l9GhpFdtYuaUq4m0MwlLbOscuIjSqRpJbpu
	 Zy28owWT/Xw8JH4/88f0xS3wuzp1C1WqsZNhGv3eVs5iVK5GTEsF2DkLcuChRuvjdr
	 AxZJcr9gzfL5A==
Date: Sat, 02 Jan 2027 17:37:55 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Dominik Frisch <dominik.a.frisch@icloud.com>, io-uring@vger.kernel.org
Subject: [PATCH v2 1/2] io_uring: remove the false warning in req_ref_inc_not_zero()
Message-ID: <20270102173739.852799-2-arsenova@a7snv.com>
In-Reply-To: <20270102173739.852799-1-arsenova@a7snv.com>
References: <20270102173739.852799-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: b4696591a93c9d99a6a5b85f3a9ef321bf8736c7
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

A request runs in io-wq, and its linked timeout is armed. When io-wq
drops the last reference, the request may not be complete yet.
io_free_req() clears REQ_F_REFCOUNT, and leaves the completion to
task_work. If the timer fires in this window, io_link_timeout_fn() calls
req_ref_inc_not_zero() with REQ_F_REFCOUNT already cleared, and that
warns:

  WARNING: io_uring/refs.h:17 at io_link_timeout_fn+0xea/0x100

This is a false positive. The count is already zero, and the timer can't
get a reference, so it doesn't cancel the request. io_link_timeout_fn()
is the only caller, and the count is always set up before the timer
starts. So remove the warning.

Any user can trigger the warning. Repeatedly submit a NOP with
IOSQE_ASYNC and IORING_NOP_TW, followed by a linked timeout ranging from
0 to 40 us. In my tests, 10 runs of 3 seconds each:

  without the patch: all 10 runs warn, the first time after 22 to 134 ms
  with the patch:    no warning in 2.1 million rounds

Fixes: 5530a5102e3c ("io_uring: post io-wq completions from the last reques=
t reference")
Cc: stable@vger.kernel.org
Signed-off-by: Yun Wang <arsenova@a7snv.com>
---
 io_uring/refs.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/io_uring/refs.h b/io_uring/refs.h
index e9a52b94a838..f8322cc9e8e7 100644
--- a/io_uring/refs.h
+++ b/io_uring/refs.h
@@ -14,7 +14,6 @@
=20
 static inline bool req_ref_inc_not_zero(struct io_kiocb *req)
 {
-=09WARN_ON_ONCE(!(req->flags & REQ_F_REFCOUNT));
 =09return atomic_inc_not_zero(&req->refs);
 }
=20
--=20
2.98.0


