Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833877;
	b=x1T0WeYwjohhHh9+NykAJNQVl3rQF03cOLv28SO3HoqPJKfHU/zoyP+F2t8KJodK25bW
	 77fQCu5my1H33X5e1s3Nhc7910k+LEToadrZ8pM9BGhnpzXdTQN3YhYorHD351mQD88oo
	 NzRZ8PDKIhGwjtvXP5KbB238oyaGtaf3d0fvRA3gdwWtATIuvBzu9BVCMdGjIz0hw46XR
	 LVNdDOsOvVJJ57NEomHaBphVfAvfzYlzJ1BMC/SoQiBUAy40N2pWRuxnq1wJv45r0l1k1
	 cZGbdA4ygAzvP0P48NO04Mb0o6C62VE7xIrXlpNm0KqiWWbCME9FvzIH+6AvORq4S0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3rRBCbD1mUGSrOY4tEJEbz6xq/QyUo89PRahdSiDXmg=;
	b=v2+wVRutIbxFupxXJBtpW57jrapA3H9dEMPOcKhbUZ8EBBQ5VEcBvkU7k2U8v7ghrQXp
	 Lchariel0CaOXUZnLXQb++NVJiYvHUuLw2y13Knwirn2J+hCHZbi6evafYL5GT2siBP3K
	 ELVuznlZlaS1xKi+QpCUMGSO+GM8xWbTIveEzGCedRkz25M1JBnr4KdBFe/BXWlm3VhgZ
	 +WKRWV4/7zSRKVPUywC36F01VGXhIZjh7Dr/XwPMySzNtGem5A1s0Q886kmRLuchadj65
	 JwGViwo9Gr2Twh9OTlYde9S8e0Ce5W10pyI/85vYKLwDAKQDwJ374lrLxnAx28isvMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VXwTP1cN;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FBF6606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FBF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VXwTP1cN
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71e022635e7so4468983eaf.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833876; x=1799438676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3rRBCbD1mUGSrOY4tEJEbz6xq/QyUo89PRahdSiDXmg=;
        b=VXwTP1cNArRqONy4RYcZlsXQOb/zXmAwfr4Omo2jQid1xAQG5/BDe03Uhsrhi6AJc2
         gRsMBXwfb9ut0tX7PK3bKfRJn6MsQCrvSSK7ZZsYBw8cUBsvChRPeMtQh0QQRyChww/p
         K2nBFVvTWgMpET6V8vgABydGH3+shE8ujZQPHYk3c7ronpF5pQwxDU0xxD8NLx5b+N4v
         7WSo6EayhqrnMO/FtKojWh8h5buzzn8CN+4xY1/G20njq3jL98V1MtyUaXBFBjbdU9zB
         UCzaBQXuysRzDJlAP+jR3U/JAmC/IzPrzXKgUoY4ncHwe2Ty54E2V4NVY0LIk65f4oOE
         3gUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833876; x=1799438676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3rRBCbD1mUGSrOY4tEJEbz6xq/QyUo89PRahdSiDXmg=;
        b=A/dA/diLBrFZFg2BbxHWV5CsNPgMrn7JPSeVYvtbU7UQebLlIOXrHOwO5oJct94XOO
         wZePj4xsr1OZSx1vIOetwIS/RQ6r9OKMVYfyD14C7p4GtO/v1yJxobLRQwhoSvSTdn8V
         LUDXeqwV7TIdRdRMGpXxu5V96kKXYdfmh87gmqHQyIz4B4kH6nCdWGyFsL2kKQ6jC/7Z
         QjEddKg4b4P0fdW4HFZKGApmjkCF/xBeLk23XvR+A/jMFw+0KChgnYGoM509ni3q2dCz
         T4UQObK3kOlhAuRDIPjc9p3JgVHCwfiqbLC7leXOh5ZYG2t2C4KpIH4Bif4cMmlB1Vlb
         bOCQ==
X-Gm-Message-State: AB4q+uGaIqKDn6zKF9DNxqGDFwes1rXi9S0gOC43bqpRzaJwtiQ51kFj
	+BHhdDmBq+QS2nhzczXn7XB8gVpcPUSOddLjMhpQYP5IyAyTO1fh1jczqMA34RS6NdGmG1k6qK3
	aaHW0mdY=
X-Gm-Gg: AZFdTZcDIbds/e2y36b/V89aENUAgMKK6u6iNZ1paK56VTVuPhCyGYRMMRg5Q/ySLow
	hLCdH6IuyIGZUCLZrrXxw7iQQr4nTTqHjr6M8Cyuy3m5fB3ISLPd16OiroTRUVa3OyMA1UxqR4m
	8abY5BF73j9DFFGTZqNhNscw495CyxVAhTdIUNfjYPJ9xqKqigQlcFtiqQJ5mCSso7uLW4LMSbN
	6GL+wcfWnfEl7nKoRZnUHYCTp2j6jWKjoyjrzzORdCIgH74Hi1IB/7wrcRkTHkbc9vhq+XtcZxf
	xS2EKvRd6ND6DWnsf3C+3fnYQ/PlFYzLN8jiZiKPnNA0BdlRavbsFPW09s9LiKYS1IlCcGROrly
	C51NDxUrY8+eyOjH0of7+vl7bgjTtCSzc62xoQWOUocbOp5q12W52FeHf4mzO0ImWb1zOTbEBef
	738/PAURliA6lp+ZpVBERtaCnxPl8MM7nk0nEsGaNFDdTCJzVX/f5nfuT0iK9zPq97R4wHhSJr4
	SQjCMzsQVB+Hzw/FOjlmnh/F0nOsgSZaNv1UPXS//WLc5lSl0iVc+uY/RuxsxUf9zeOtDBwSDxc
	4fsdfBA1Ii1u06DBwTPSHLjAMo7r9UyBV3Xy47IWdWEK1h2Q38QLgcAsKhKRxrAKTBKVsFmr703
	0k1px9AMAzIwGznatqHRLGh4ob6klti/ptWwu2YAHNzW58wGCgxPAgn0T6BodDbwajCq9JqH878
	fpNtU=
X-Received: by 2002:a05:6820:c746:b0:727:f320:2109 with SMTP id 006d021491bc7-73ac45c5d47mr21164526eaf.15.1798833876667;
        Fri, 01 Jan 2027 12:04:36 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8666655dc92sm35251263a34.18.2027.01.01.12.04.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:04:35 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 14/18] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:04:06 +0000
Message-ID: <20270101200410.2880912-15-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200410.2880912-1-axboe@kernel.dk>
References: <20270101200410.2880912-1-axboe@kernel.dk>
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

From: Dominik Frisch <dominik.a.frisch@icloud.com>

Commit f589bf8bcd6ec0e4df2251ceb02eece29b6055e2 upstream.

A connect that returned -EINPROGRESS is retried when its poll entry wakes.
For AF_VSOCK that wakeup is often not about the connect: freeing the packet
that carried the request wakes writers through sock_wfree(). The retry then
finds the socket still in SS_CONNECTING, vsock_connect() returns -EALREADY,
and io_uring completes the request with that error although the connection
is established a moment later.

io_connect() already handles -EBADFD and -EISCONN on such a retry. Treat
-EALREADY as -EINPROGRESS if this request started the connect, so that the
request goes back to waiting. A connect on a socket that something else is
already connecting still fails with -EALREADY.

On x86-64 with vsock_loopback, four processes with 2000 connects each got
-EALREADY for 7849 of 8000 before this change, and all 7849 connected
afterwards. With the change it is 0 of 8000. The same loop with epoll never
fails.

The bug was found, and this patch and its description were written, with
Claude Code, an AI coding tool.

Fixes: 3fb1bd688172 ("io_uring/net: handle -EINPROGRESS correct for IORING_OP_CONNECT")
Signed-off-by: Dominik Frisch <dominik.a.frisch@icloud.com>
Link: https://patch.msgid.link/20261227180545.76213-1-dominik.a.frisch@icloud.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index de216a30d045..6007400e04a7 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1942,6 +1942,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 	file_flags = force_nonblock ? O_NONBLOCK : 0;
 
 	ret = __sys_connect_file(req->file, addr, connect->addr_len, file_flags);
+	/*
+	 * The poll wakeup that led to this retry may have been for something
+	 * else. AF_VSOCK, for one, wakes writers when the packet carrying the
+	 * connect request is freed. The connect is still pending then.
+	 */
+	if (ret == -EALREADY && connect->in_progress)
+		ret = -EINPROGRESS;
 	if ((ret == -EAGAIN || ret == -EINPROGRESS || ret == -ECONNABORTED)
 	    && force_nonblock) {
 		if (ret == -EINPROGRESS) {
-- 
2.55.0

