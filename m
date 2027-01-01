Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833813;
	b=MrseLohCwV2bDG9eYbRsFkkLuiMJ7yrWi4h0LhhX268aCkGIrUxnSIv6CoYkgI4PViC3
	 yym1toqn/FZlDjBkST2aAAyc7yldrQyNnu4LcBbPDMlhgiRcKML9Nix8WNHiNKSsKJ2zp
	 DCk4IY0Qc3LCgd+TrSxTQzh2aJ4vYOCg6zmY2OeW5NXuyRZf8MIp9xSPmVrxy+QCAFyiD
	 8gAc9gZram8XKOOPnRTRhpbP+oBIV0XHQLCs8z9okXXYicA42myl8mR1ZcjOrGqy8oXxD
	 CH8I7RKu5wGldjNybw1MIujDbXI+cxqw56j4tmdth8sCTXcuZYS+6fSx7JvT7wPX5Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zDLrScDA2LJA5fyGVQ4PMA0UOLNedzX1YwFCKAOlwso=;
	b=rLrbcbw3ZlKWK3dTvjApFNgxKhr3hNdWyLcG3mKnwVqshhRGrbYdsRhzUMGYKlhUx5gJ
	 gLpwX+T4b6BSQyaXzHKzOQKlY/8dQDfRlRAGiBHFzHCV2VizUtvH8ibmwcBqn8y1Xn1TH
	 4YLn/mRiOg8IiMLRsQG7CgY+fxTe5ALjoojOffAe9ylUQqiYXCI6/H8X6EWjDj7NwLXPA
	 k+lOx7Jvks0hQ2cS2q3VZVPu7OoQe1UzitchVGMv9BcEL3ONhqwJrQ0r8zRznV8mOtODV
	 6UosiQcBYNKQdQg8RhQgcNeoC/873ir5TpdSEKB+II6ehMfwDaSqb1sGY9dhlyN24lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c512zsGZ;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E9F5606A684
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E9F5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c512zsGZ
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-59866350c72so1566657b6e.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833812; x=1799438612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zDLrScDA2LJA5fyGVQ4PMA0UOLNedzX1YwFCKAOlwso=;
        b=c512zsGZNUBxqtkVNxZnpDFwDhR6Nta9qUPUlUoqcMEi4h6jlnucHibr9lWiD0mYwd
         x9fZAS4B6eSNL3fawcWjC3UoIJ//hJcHcuqwGirvcxsoijJGlYkLhvbJWg5flJaY/AtG
         HGpvXRZEwpWKbVNFtaFxNa7Di7pLx5GJw4gRSJMU5alxv7shwOc3W8St95c26vVabEtc
         cL03qHSn+oWAkv9hc7i1EerN+XASSLMWjW2mgjjgqSUcTui0QC22Y5CJeO5utmVfdsdQ
         Qu/vkge7WBY7cD7mGuctkAmwhnasE9RB4zxO54B2bnjwHHPLoo7F4Qyrl+djEKIuTi1L
         fsJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833812; x=1799438612;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zDLrScDA2LJA5fyGVQ4PMA0UOLNedzX1YwFCKAOlwso=;
        b=sACxrdaERlC1p9+QeJ3dfb6WAQJOwADt+31GMjpwjq2LecYIRQn/MaOJDQkT7/HNl4
         HKuISXKz3aMLZpeTAG22oCg9B+0WU6VY8+uWEKD8w0ZmaB/1fsHA+Hr6iFLsSqehKqde
         d0icCv/jQnkBXpQaFYBSF9RgfHIGU7DnCEdw/VIpCg3amCY+US5IZe5EWeuuo4+LxHQP
         ej2rCPYn5B+BwSAZepAwFCkar78wzxQqQ3udQeDTmVSq/3ohl/HfW9x8EUKqw/tO/jsz
         eMzpiyEgC3BiGpvqelkkSnlHk27niuK9Lr7gDgyMjSnrSUSMludYRedX6LBeLSwKMHTC
         Yntg==
X-Gm-Message-State: AB4q+uFvgDUwGEKv4OeU2LtQx6uBD7AaNQ/6cp2+59gSCVFnS1UwCF4L
	HqvcMZ+/toJKlt4KJyAo1E4rZwsxkFNlmJMZ8xBVa5lHZ6B/ULiSkhPuLVhkPjIGQvB44AMOKnQ
	X/uJ/yDI=
X-Gm-Gg: AZFdTZezxPEshthpJ62Dd1w0fcqDNnzQmN+vUzBVfBFDouKYdWOlWtAxg+lpvLeh3cB
	o1qIaqGQac+uN8KZxQ5VweRr/QJ2oJwY0Lg+p14z6By4sc1GcnuTZ1n6G0UGjXqX3BhhXRDSq9s
	XCLEhUW0VmHsqMMRd0c3pSbTSB2ICuHk8ueHV42dbna4XDyBT0iKL3uBl4jKJmLa1SRLF5OMv9j
	VU3ZUm0kagHemRZeD2nrSDh/NUyQXPoukMaUyhgXrwSmPsB/x788kL7awUYUebVPGufD97QrmPb
	u5YSiNjGrwe/bjf60YYeOZNQxjBI6oPryF5Pk0V4l6Bj1ULpasTpU9cz9KZV8SlEfTsH4dtCie7
	XK5Ye4gpL9mlfdkZ8lIoFcqdclPzd411cuyiQiCdifvg4odJskVeUmuFLEmjDA8hDK9enZyAygG
	d0aQwxMswV30LayHpp+lj8rCPf2O3psi8GCiRPeG/zWkdVLmSraZcQPE2fMqx0b7WMfxSoQ/7Et
	xODxrWVFLNUgfXNMXVbakWbmTrln6ScVInYNr/EKuHPFqTiTF+sZFHyvMIn5z1aQoxFPJDV5sZy
	CUSoWtUBXexN/8cq56mk/x5zOj7HGoIvKsM7ILR3aqYnrISpacwV8Br1RdOM/oJ4EDr9VtDxJ71
	FiIDy83XM0V0JD1b3lighMIjuQSc9AtkZSqD8aLb4IVQv124b4Y/bUiRPGw==
X-Received: by 2002:a05:6808:1703:b0:583:50dc:ebc7 with SMTP id 5614622812f47-5892d698bffmr21582826b6e.30.1798833812254;
        Fri, 01 Jan 2027 12:03:32 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm30190160b6e.11.2027.01.01.12.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:31 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 06/10] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:03:14 +0000
Message-ID: <20270101200318.2874063-7-axboe@kernel.dk>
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
index 721b64933778..4a6fbb085522 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1858,6 +1858,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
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

