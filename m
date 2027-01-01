Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833838;
	b=fJ3KhUsWatLc23HNypXkHOOO6Ep6YDJW+NC880uG+QDT8NEhLZV2f0MMhuUwMs7f0us/
	 UtwUIZuV/JJXj/2qCOm0mYuEwUEwK+byRFtM1RzkGd1wrMaaiNLNdwVE0aKfj6I4nEBxZ
	 JWPJujgMd8Uz+rZIeJ8qlxN/h7NemO66apmeXu/xep+8CPyR0YaDXC4riIeGD8z6NTTUT
	 Y+0q7WN6VSi3I+JbZvsJQkHCEntFrAXaseTxvXzXKzNVJhC4UVnGxi5L2uaBkFrBHPhen
	 sFHmhA8nr6SvY2sp1JQDFr9dVjvQ/5kGN3GPWTSZfBIwCsftzGtkc3gqB2dXaLBBuaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cj+dhMBBDpIbt+wFwcYI0SGj6cSZklpoQBw4j3S1WJs=;
	b=hKoWz3Uwjqgq9MM/U8b/G2aA1d3071wE0WJL6/FV9w4oFS6AaWTL9XPxRDIihmj9n22S
	 sjv+CxUjgceBHoeF2VSBodnZBL/9lCJLTFe/KP3cVb5ycLaCIVgvZfUhSpfs3/bJmLTOP
	 pKY67UWGjYPxqu6Tg8bEKrTE1JOu0MW22Hd84jsGhvfPYmzhRQXga5QOMrI7OSk/I7xD0
	 MP1f/K02XHzkdiDd12IG1JlVohhag8oaTOI118bnDT1XtXPalaBoTxZKgL3w7buxNlcg9
	 0FdaKwtLoryqk43jQ3tIZvgxAVT19qv/EQptC5eS2lK6NsnG3JpN/I2olExfWumcVwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AmL3x5mK;
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3B4606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3B4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=AmL3x5mK
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-5222b1b30b6so4760890fac.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833837; x=1799438637; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cj+dhMBBDpIbt+wFwcYI0SGj6cSZklpoQBw4j3S1WJs=;
        b=AmL3x5mK5p7ZWrZPcN6SWHZCFerfCXYyK3TOvoBtXnAX8lwwWKWRFwl+Sc4emXkGXz
         fNaUjtpWbvj3NnodnCPBnLbYGkVzeqjFVBfoqt0hQUmGELiXezymn83TQBi8cPfTpzfV
         ybXoS4EODa+u9DjWhAjt7uo+2Xi1Y0Zi1kx0UZpH85iwRbP4W4zI+E8wDUfMN95brzaO
         zR47nke4GGJCJ+nhUT71HepeILwRSXK+DnWLItTCu7wZI3rLxKh1nqTIDc6SpX4S3iMg
         gcuznZjyg1QTr1nfPeKYqMD+Q9E3FPWa9xjhJ/nxBvB2FhkKvSbs94unmT2qo4AruM9V
         DPgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833837; x=1799438637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cj+dhMBBDpIbt+wFwcYI0SGj6cSZklpoQBw4j3S1WJs=;
        b=OHoeveHeC8+wSUwCJCr0UxjlJXs+b4hpT/+PtB35soxcmoXxhYzAPe+mErKB0PecQc
         zktislI9JA+EDlRf56C4Yf67nP7V0uUMzpULXwdSeDlCaw04cFPlbGi3ydQWxSUU2Ec/
         wFIMjPAJPR0gZNmSOofD/j6dpw18YjHHIPxyTY3pLLfBeEAkA6lxTo86VR5+VujGgB5T
         4YvCcZQWLI5Sg5WNjEd2cNskcQxta8sJMwB7roWnfVJ9hD2Pdr6DCeGqI+7rk3t7Bu1J
         xLv4AZLsL9kNgDUHRBKmkmDjCLGduXzZ7f9o92SNJav+lBJnsijLcT+9xaxd60q0AzdM
         B7lQ==
X-Gm-Message-State: AB4q+uGkQdTstfX5WIzBASGVll5Eclr0oFGjW55UcvTHjsW42JddZHDF
	4uBls1ajjSUHGpQ242U4x2gsXr/KgmX69QSO3FaZ80xmVVcWyYR0h1LeTRv6utcAeXFd5GiBr9m
	jZy8Jx0Q=
X-Gm-Gg: AZFdTZcTJz5CSrVUs3bqRYHCa0p+CTWarTnGDt+xXZ5caSZ6o91wySNJOz4PrhOna5c
	ORfyJC/kd9eAO/94p7PzOMqQ9ZcxxuVVrXmLc6vZ6a8c6mienkYnnncz72/6nJXxQNgA3II5BC2
	F5K8fWRPMnO5Flk1wEfLMEq503+DlN/uhbfalbYozfOg+bjh4Kl1fXXg38Q3RlYKxDAu8ujr4iw
	OMGYnR0ojNVUyyfHSPF1igQlzvMlKOcY1EUD3IVp1QcDHL3UWCdLMJAjNldOcjjl1jCnh4dIhxP
	owuCbffUqZ4R0pUAmaLUFCAr/aRuwgwfgYFO8osH9rmVGFTs69/HYeQAbz7a+Lzk3xNT0UM0K/D
	FCzT4txwtDBj5b6Org+LIJmP0pjYCOUhfXy/WNp9Ls0XJgdIsc5JCynn7GBo8w4T6qM4Jfg+t1Z
	b4tIIoOHb48xjF/OJAErEuDZVA6a/s1gkgwdha0Jfx+9rWr4HKuYjoBgWQu5fxU+xN+YYjvonHZ
	uTh5kvhOcYFLxXxizw0OboTOxzaKupO13kx9M4+c3TlsdOj0qVH5wF24wIXOLDDcCJP+gmQUG6L
	KGf6QuzRb6cI1yPXo2b8EQjm1qm+UYFBj7nGr/6AZYrBRFZZMd5bFDhXJMdRzDH0v4dilUho7Ek
	M/nSxQu9bhgZWaNOiq3E48gf790mAApMkqdwuFCci8Q8LVN8thT3ByuE4qQ==
X-Received: by 2002:a05:6870:e92:b0:51a:6184:fae1 with SMTP id 586e51a60fabf-51a76d28bfamr27025193fac.9.1798833837443;
        Fri, 01 Jan 2027 12:03:57 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:56 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 07/13] io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE
Date: Fri,  1 Jan 2027 20:03:34 +0000
Message-ID: <20270101200340.2877106-8-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200340.2877106-1-axboe@kernel.dk>
References: <20270101200340.2877106-1-axboe@kernel.dk>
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

Commit a5734129720c2af321ead3eb5e8f06c61ca1d1a7 upstream.

IORING_RECVSEND_BUNDLE is documented and implemented to work only with
provided buffers (IOSQE_BUFFER_SELECT), but neither io_sendmsg_prep()
nor io_recvmsg_prep() rejected requests that set IORING_RECVSEND_BUNDLE
without REQ_F_BUFFER_SELECT.

Reject IORING_RECVSEND_BUNDLE with -EINVAL unless REQ_F_BUFFER_SELECT is
set.

Fixes: a05d1f625c7a ("io_uring/net: support bundles for send")
Fixes: 2f9c9515bdfd ("io_uring/net: support bundles for recv")
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 776ef485a841..04f566d0e8fb 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -447,7 +447,8 @@ int io_sendmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 		sr->buf_group = req->buf_index;
 	sr->mshot_total_len = sr->mshot_len = 0;
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_SENDMSG)
+		if (req->opcode == IORING_OP_SENDMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 		sr->msg_flags |= MSG_WAITALL;
 		req->flags |= REQ_F_MULTISHOT;
@@ -861,7 +862,8 @@ int io_recvmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	}
 
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_RECVMSG)
+		if (req->opcode == IORING_OP_RECVMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 	}
 
-- 
2.55.0

