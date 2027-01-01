Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833770;
	b=AiH2zqBZeJb6yxHesIdzbx7UiiulAWgl7kSug+xS79TXb+eLlY06UtMNZG42pbao3goU
	 yNVZd5KpJ8nfKv8ct1vIUq1wNALPkTd927K1Qz7wMsR+dmeBCaozKHcWhx9cfXfiyuEcH
	 jBhvsxp9J0mNR8wyp1sfkuzilfx4DDBGaU1kVmJDSqbzHwBPBhPnpkzvcVdCpvsayIJvK
	 A59avwSp5T+ZPX43UQwMJ/cIPiR23XQ/9Kv2Eb9O+vW0YSvRsr3xMD7YGRfFyHOYRpctl
	 pwKeBrrue9j6uBDJP96a6PBfyPn+2hIllUyEUREX/6IHL3tcfOEMOFcU1N2TcHVJg2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M4srAK3vkneXMH+mfqZe0wBmWkapY+rKEqiL00FwNT4=;
	b=d0eTNC5s0OGTly2MMpdXBwGZ2YDSKHkO9115JQUJYsi0YZlPnAfu2q8fGZCOQOybz+AY
	 c4gDdJrKE11CD7o4iENaNLbzHiVqDoGRO0Gp9Y2oW5mcTXrvVdpWWK3ut+pcUNYktarO0
	 P47/EzuvgXqykABTu2CRV+0RX1+uH0M18hARa29t6Hzjv7BPaxWNu6s4lNwfCFnpxTqC1
	 z5OC7IgVSEfUvFp3/pSpGmmxLwrdxoib1u8swf52PZI1zfDQaHiTnc6kJC3rZ08DNuquB
	 TwuiTHnRxl4VOgLK25Z24EtYNVFyEpKqPU4MmZlMNj0nLeNI9psL/uM8ylvp3WQkXjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RVg8eVor;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71301606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71301606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RVg8eVor
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-5248f2df372so3782593fac.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833768; x=1799438568; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4srAK3vkneXMH+mfqZe0wBmWkapY+rKEqiL00FwNT4=;
        b=RVg8eVorQm6moHCbuKvu++3EmCldXu0VnSJr36RbsiETyyS/AAD8GBOh43wLKHtrW+
         ZLn4Mla7Ac25QurTX/EVWDKJ/puvm0/UPXohNOxgAitOlvn6o7yJySdaJnsbCNWehHJ6
         ab7/qIzGtK/X3K5BuW4qrrDaJrdZymjlGC5OSiDEjTp/EYUH4Y4jWqZSIi9ylr565yxa
         1Fl4HwhJCB7nk01j6hUZkldndBNagxhQq9qZ1PYbXm6D8jVmiX7sitrGpTfHdMNH5cSN
         di9yRGgmTMaekqmHYzMhKKN3lDIuX6Uk4jqD2NsFsSiu09PC4WDFiuZFIBeM0d7rNKV1
         sRZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833768; x=1799438568;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M4srAK3vkneXMH+mfqZe0wBmWkapY+rKEqiL00FwNT4=;
        b=GP0nJMIY6cYYa6d8m7Np/OTL3msdhGNinwmFilPRGcLHcj9sLgyXdE2NALDFTvrTTt
         Mt/VvsD0+vH2UFFihrlqfw7kb8TXt6e8lCLK3YVvv/V0las0ntrlmZVb8q0pdo+e/P18
         O66apQ++YbKoY3TFg93ULRKXegz9PV8fxpTDxk36nje4+rUsb1wNxQMESmMhQdEAShAQ
         VUD1AdSUQ62ofL5RQc3Z9dmpnTXqDMjZ18KTIsvvvJNcoQQnsI++WoTlOzdtu8h0pt2V
         LfXGhMKYoLgBBYxdFLOVr3AoI/lDmG4BxvIZhmV4+qix+l/U4K/nv9V7ob2Xas0OlE5g
         FN1g==
X-Gm-Message-State: AB4q+uE+t3VxWI5mZiyO5GFjBHkkfHp2e56MjVaTbKI4GGsrpdOO7Qr9
	X7um2JlCz6KAS1clcy4hLNpf2EiHPZlpjYJ7pfwW500pewrQjSMTPouGpkniEChYQGZ2mugi9Gw
	ziTMFRcM=
X-Gm-Gg: AZFdTZfLhDCGwuGaQOsu3LFs+svSbvSERPio2uT/hV3qS+Xe740/ngGbdKbvEN/a6XH
	9M0gRQoiY4ItkgdJCOp13fwqMAyj96CjT9LcIkMEHPjtY2cXrYq0Rkr/52pKUa8Zfi9uApGf1FV
	85SMavIF867n/TtE5bmNBD9lyCIVsscPPdzNRjOJerYn0YeImHCfaA/8VXv7p54/Emkcw1w8vNG
	jKVHoWhws7o3Q6tU67O+HuOu5s8JnGGlk7xyTOPI3gMsgmNWy3E+8QJZCaqoYI2eEtM9S1yFq85
	AxsFcSR/5zxbxq7W1w7T/pTfpBGmXgJH4tdlyqmuA/RcrIiTMmyMbuOJYybJgzf5L7yka588VTv
	aVj74E+gXjNGLM/GhsmcHAJGn0fdYEbDmKHYDV4Wgrq12ZNIPpz4w7fHZWV/15BWXOTfU3WvKx+
	2A9yCbTTEWMxWNySIyI9ZVyNsEnM2UJm2WLsBzeBO1AKDR+ThF+TNlbm3y4kapJsZsIMDPSDv3T
	LkntOIawvcaYDV6oHyyP0jYfdhj/f+K/VJdh9l+m0hqV6VDWez7kv/blplSNh1s0PuujlSl1B+u
	dB2woqF8yBkPNUIVQozHSCPQu2xVvlXV/hLabarsir0NUBnpAmSjiLPbpGZ9YiNI7jcnONH0ycE
	2EP5T76Twc7X74V5XoQRTu2Z5VWWbj6Xvzx26vaQLU5o4UThKObVpq66Wjg==
X-Received: by 2002:a05:6870:3c18:b0:4a7:2342:e65f with SMTP id 586e51a60fabf-51a792a29fdmr28959382fac.61.1798833768331;
        Fri, 01 Jan 2027 12:02:48 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:47 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 5/9] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:02:31 +0000
Message-ID: <20270101200235.2868480-6-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200235.2868480-1-axboe@kernel.dk>
References: <20270101200235.2868480-1-axboe@kernel.dk>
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
index 978120cc9ce0..0d66703b7433 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1552,6 +1552,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 
 	ret = __sys_connect_file(req->file, &io->address,
 					connect->addr_len, file_flags);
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

