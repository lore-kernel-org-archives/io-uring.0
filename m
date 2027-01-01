Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833809;
	b=S5/dr118Wlj4Ak90s/8J4Q9Icl2L9A8XwiZNh8axOqoeqiO6iz28IAk8NsAatARxjmfz
	 PFoIRsYzJH4l/MEQO93sCv/EWwxV8K6WDFfRQ0HPTtQUzobyBF4LJ0TDExm9b+Iu/FlOW
	 ZVTFAU+8rGamcqmPCCQD7f0RkEjAd979o7ymCb0JTgNMa6h69oy0+h4wcudDjT8X6+3Ac
	 hJWnwSoPyGNpcJYh2kBGpPwdDzH4NqH1ZJsyznoTmiSqBYoNHgNtI34hY+kHahapauOCj
	 NKQ9tLwFcucDSYXgpDUDEkYiaYqaSYV+r2bf1k/azb1mTLHJgrvB6oJ5kRWXr4jVwDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yMr4c/AwetKc0hKxIzYT2vjOwmSns6i7f6DwMuGrk/8=;
	b=yY9nWW/HuCF5vUFOxtc5FLtQPkd+VP4SHf4JGLr2KW9SeE5etCJ3ksrOF1CWIkIxriAB
	 v0/7yMjgYDjL3EyMcvmXAuqsS0JJHaBq3+9N03DFd38TXHgs86RUULOxrw2GXuBdE2Aet
	 hu2aLfvE8Uvny3bn01szShy7acU2t8YlpFUM93lNbx83/tBge280uwcwetzOZvdP16sx/
	 u1WSI5pASg1DZ7nZPXjflZX7QAzJ2ILbWvfHyKNb+QsrA271BkBYA5kjCb4U++xG2CkYi
	 de0PSUEXjIvQTIsaQXfSh8y6KVYtoUNV76T6DejNQbsTPdo7ZS7eF7BpZSgdD1GYpgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ImoWzlpM;
	arc=none smtp.remote-ip=209.85.167.178
Received: from mail-oi1-f178.google.com (mail-oi1-f178.google.com [209.85.167.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BE9606A684
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BE9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ImoWzlpM
Received: by mail-oi1-f178.google.com with SMTP id 5614622812f47-53dbe9b8d6eso6313699b6e.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833808; x=1799438608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yMr4c/AwetKc0hKxIzYT2vjOwmSns6i7f6DwMuGrk/8=;
        b=ImoWzlpM0HTS9bfmzXLYbvWkr5q99qiZELPZ5Y/12DurZFmuoM0ipYH0InZOCIyP7i
         hHxxvd0P5Hf+XhMtEXHbiYINCjk2FlROmGf0d9ZJrX3yj0oM/35krBfZir0urzZzMtbL
         E4grGy+hYak4INqqHpfOTpopNTQ/b9nsneNZzJjGje2LM8jMfp3Y8DxHbXiAQLjRBPZS
         xB3BU/Aqz6r7p4T7u8gI2ToRaFzVaf6JznD393x2uXghPzRaY/Il8qTTHhV1uclNQCKI
         oTH4dgA6o6iw/ax1DJ7vap355MiOhaT0v1wAteYZZbrguEiyRDQHDu8wGkiZiJSzNZch
         8RBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833808; x=1799438608;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yMr4c/AwetKc0hKxIzYT2vjOwmSns6i7f6DwMuGrk/8=;
        b=2Umyp5LBCnVCWXcfL/VbZWQGLe0NfInfiEcA7pV+ImLYh4Zsg9dAWPQcsF+n5evwnu
         NF1uyRbfFiQKjnrAcw3lu/lQxgFZI2wpfH/BES0nJaba1VBMkUYcklIoaJC1ay2J/vuv
         xlA02G8seIBxcVnxztqFnMhdfJNiQhLZpnvSPvyKVzHyc6BcbpDgFi3zxd1fE/YBz4t3
         xAu4Q86sd3sayvsxVJgW4Pntoxm4aV0/HhsxXEEBA1wTGS6J1lcqzBMLrLuR6WiTZukA
         8knLl9K0xntTc2FCdwChGHkVhPmgVgWffyWwAo6aGv/qyDDzcxS056nQFcWjOkgHtltl
         QPFA==
X-Gm-Message-State: AB4q+uFjd9FcAWeuQAQh5TyqdSAWn2TYFvQc57Wd7KJPM5KRkvcwaHRO
	RqRAX6/jMP75rdgqwnu7m12bG4IvYXXoxMO9SQcU2ZF9j495hD3RGEa8QpUZWz1Zzdi6sqoc+gn
	z6uCWawM=
X-Gm-Gg: AZFdTZdxNeXttQrbUp/R4dyo+FHb5Za9mW3PCBmBaMdkyRcjL67X9HUaYEZZUnivkx1
	LIYB76Rjr5mvb5F4UHD1kaGRQm+vn/G2EtqxSHqOqXsnEvYD5xpwjW6r8VKhyXC7R/PE8kj0wuR
	5v1REwgcRY22yviTz0zsjGP1y4+eiy9H6UKpk213ePZ20lG6QuGqtxXyT/0PTH0ynFQYnwz8zEu
	x5MV3H+Uonqaw82dzwXBU44GPsFwgHBZmzTjOokRmk2Ln2VD5OOLI/xQ03fuMbpnC1beZbm7+5P
	eJjAkC+jhXjI9AHDXsrd3yjiSmjzYVTCno3Ldr8PzK0Is0fgxbVmzoUAdYyUc17NFPrnpcNDMIm
	SmUmsY0HUXxWgE48eXvNyFoXzNlLn1yn+rOZ23FQOz6yyjJVKkcaApsakcksS36bEZlzWbNmHVN
	UKxjQ73ktdfBlsgZHw1NWk144xdRVbTe3hH/EDW826tJrYRfMyfY3gXUJAvSiYAULDcUKAMVLZ8
	FHhnjIv1Cs5n0PQJgil/nJz17K8m1tLWLoHMk3nS10UPs6Fp8GCThHIaoxNEoDobTBgyjSA6wrn
	QRQMoc3HoxdPOG/TDzwhpBCiDY9LMmP/OGRGq0XeAwx6SEph5q/Ykvp9tvoINlsda8TCUuhqlSp
	tUncnH5TumHdz7aYwkWXgAHHdun1ELyMzmaAuU3+mRhApWkXWk6nnGpzwlw==
X-Received: by 2002:a05:6808:1207:b0:4d6:9133:cfee with SMTP id 5614622812f47-5892e28e6f7mr23115608b6e.51.1798833808588;
        Fri, 01 Jan 2027 12:03:28 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:27 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 04/10] io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE
Date: Fri,  1 Jan 2027 20:03:12 +0000
Message-ID: <20270101200318.2874063-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200318.2874063-1-axboe@kernel.dk>
References: <20270101200318.2874063-1-axboe@kernel.dk>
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
index fd73ee28c839..721b64933778 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -451,7 +451,8 @@ int io_sendmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 	if (sr->msg_flags & MSG_DONTWAIT)
 		req->flags |= REQ_F_NOWAIT;
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_SENDMSG)
+		if (req->opcode == IORING_OP_SENDMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 		if (!(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
@@ -866,7 +867,8 @@ int io_recvmsg_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 		req->flags |= REQ_F_APOLL_MULTISHOT;
 	}
 	if (sr->flags & IORING_RECVSEND_BUNDLE) {
-		if (req->opcode == IORING_OP_RECVMSG)
+		if (req->opcode == IORING_OP_RECVMSG ||
+		    !(req->flags & REQ_F_BUFFER_SELECT))
 			return -EINVAL;
 	}
 
-- 
2.55.0

