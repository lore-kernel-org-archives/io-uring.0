Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833791;
	b=RNYuyvP366JAZkZ8iRHx6MZ3K4PdrFP9UFRlJ+Lwjtpo0lOgsSNlvURO78t4vDjM1VhS
	 +MektftnrPSExEVTw9pJEF+JpXWkHz2QqVOQI27ZqElGsRlKYFRvK1tLTLCmkpyNRGgRY
	 kuZKtUFtbTg1BkqnA7Tojs3AUbc35urzrMMo/gnKRGBXd57mvAMiwAH/tHHAtY96lH/t4
	 QKQ/d6DFDn+j+5zOZJHKlKKFEty8B12FAnRtaCNUlA8ZcH3dHaI2BC7CwWZhyJb0cvchD
	 IiPGYGgS5W+T7zxBsSF2MKNQPtH+Y8ViGhxB1eT0lKrsRe03iazBpRyBwChNUCPZ5+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833791;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5AXzgy1IZOrg+o581HvI4DBiAS/798rav4Ih5e0UQhM=;
	b=Bo4ffY4O05mr/t8A5hl84BbfsvPUtLEH6NJWEzkCZ0z1TZv/or7OwUO3sBxtDVyRK+nV
	 MWZHx7WUuzZDHRChqqLb9ipu++oBlMpIp68p4j6+1KwBvamDP2TBLrmMUH/b1o78XjGug
	 xTwk3hgBKphCiUj8AaiLFEEyh9pBpm6dv7+1W4H+LIOxLLpSlxln0Lnod2XIl319ejhtw
	 +e5dI+DbOqclGoKJFNk/pNGy487aLw3Mj9sOcII8WN57ZikMTcWyAwzutuCT92i1fCc18
	 RKONQevWRGCz1Z6WPzT2HbrKX7RCZuKkJYqhh1ioNip0N0+9cn53q8RdujjQfmD7Jmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WNNF7uoF;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC5A606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEC5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WNNF7uoF
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-865d82bfaecso5659175a34.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833790; x=1799438590; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5AXzgy1IZOrg+o581HvI4DBiAS/798rav4Ih5e0UQhM=;
        b=WNNF7uoFDKpwSVmUob5Kb2ol/jH8Gt8lhX2y4hx9e1GcNIF9DB1gc5WFuU4NGh11Nf
         WMaK+DBdy68lqv6HYMgi9JYoIrcGV/lgbOkyYCW7rAxTKUHkh4IJ7/kEf8/yOlVewweQ
         ji7rt2lceY/chQrXmp683vNRimFrBM6fIcWM4uN9EGfYcvDasdRO/xsy7Sw3SJ0mgQTU
         sUwUfNXGciUPbW9a42lDuDpNgnUUQ1r6jmmdYZjmKAD9hqN/iIpynap6wn4FvZfe2/8S
         C1CY7RTNUTX0rtl1JlM3NtF6iBhlGzR9u21aOSeR5pMv+xx1XiGRQEYSVou4rpKmPNwB
         EkVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833790; x=1799438590;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5AXzgy1IZOrg+o581HvI4DBiAS/798rav4Ih5e0UQhM=;
        b=uplqkINKU2+ADuYnA/94UN4iKEXtU4XWnXnTeeE7Gw/QqDCzHLX+VN3ZOrHqm2x396
         sEXdFzHeLSGlS+6ljpv3bDzL1nNJ0hwl8Qqfe4M615ECCensFkJRx/WJRaImL8o6qO3o
         uppg6lGIBrqgoEHCFrJOvDIAi6P1WUk3tdDkwhuWXD3Kirs8VG9SJt/eG5Yy0oWL4p1o
         YjpFyBRACOhScaBujnW7EIpa39QZghXep3pamFRbArEhr/nSlclxU8365DBwh1YBjDpY
         5MVAtZ5pSPv7eRcW/c9lxvm/aeo6wOXjW9bz/aX46xkBmQmA73sTX9KZ6E0dEaS931b7
         myBg==
X-Gm-Message-State: AB4q+uGb9YG0WJAxKIp2eWDk9+sRTtW+rdYS2ldqeBhP3Bk21jm3Ktkv
	75MoxOdKsYUbMijl5zNSeBmt5tM4Uemer3Gw/8pqarWA4F5vjYeIOZT579zDf6GmQ8tklJ4FaG1
	Hq6C+aAQ=
X-Gm-Gg: AZFdTZfTkwnUyXUso0C9RzvC/6HDnFFkpbCB+zMUHzKMDwE57OYgdoDmKvUroN1W0DE
	g92fUdLWe95WwV98W/nfYKYV3YRV5jIV4bkpm6ao/oaLycU53KKgDQdUwDqK0iO2uN4JYP4Grnz
	KnenWc3fRmVz0jbeGAk+NCg6Zco5dmKq1O8sW9Jlhqw0qSgiOOzNNn+lR4HMGN2y1dtzd++KF3X
	lHf0t80+buKOAsTbHnCgaK1+KHMoF1NcWU057b3WSt7hWhsYOBO1ZvzqnLDdmGLW/hqz+e1AseT
	UKScQjiSGMRqqX6+7ZZLIk/4pWY2WYqAClXQMQ919seSZw1f+eFr6XQIfcz3Pg4jlsqDLJ67zhQ
	PdCt0JCWKWgCoPj55dUgs9xJnNbC32SR28LzlYJbQ1TEHiZFuD7FTCt7ka9MHxW3uOa0hy/RMRh
	/I5lj7ozxazxIg6emFESZLao5dDlp5g9vbuM0igQUZWjQvTz3Bgm+PunYAMCWhIYAhSgyWi3fAD
	5G+s+gwXQax5eAsNd+tMom1x8xI+hPPUcnYbtA31XFi3S3KPwQmkt6wkq86TTyjKO5fop5O0n5W
	zvk8jCKENERXXSxV8eHeUbXR9L4PKH9FDBrOfTACnjl2kYAQLkQ+Zqwte3CMaqGbFyvVUXUIFJ7
	ImvTFdAs9sI2tNFkvuROaaTeLCIxBy9DL/DiMCB2mSzwYZS5PqDHSA2mdvPWV07Cgq2lJcpyM6O
	TVZcPH
X-Received: by 2002:a05:6830:a143:10b0:866:84c2:ae2b with SMTP id 46e09a7af769-86684c2b5ecmr19442804a34.31.1798833790004;
        Fri, 01 Jan 2027 12:03:10 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:09 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 06/10] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:02:53 +0000
Message-ID: <20270101200257.2871077-7-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20270101200257.2871077-1-axboe@kernel.dk>
References: <20270101200257.2871077-1-axboe@kernel.dk>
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
index 60fff31eef2e..fdf388035301 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1611,6 +1611,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
 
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

