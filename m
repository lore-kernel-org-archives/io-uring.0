Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833841;
	b=xJ/w3Ivr3xF3oHMarQOYgBlpXPwD3k3ALMWvfls25ES9EzQ3n5aNUiwk2ML7x4TuixLe
	 JmGzIrz7nB2fDkfbSlcXF7jO7svz58IpVdOKHGGdQnVfqKYPpyoObyG9xJVRhPzAqV1L8
	 MsAyCFpghKUZMsrWQE3NuPYQQTyzOB76IgeTdD1akVU9pB0HlWRze1YbTPGbm29S9221I
	 qROi1D3aFTvzU9iaAYi4jqEKvDf0ucMalthkRkYLdBeByqDgrU+Qu6d3nF2MP7VPgmeFy
	 vHhJ4EJ6EUVnmBn6ZrGYyVFKQiU31rYRBa+U1ioIf8Ha6ginwcPzxOpVaM0e5/WgsYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nDBDX0rBp7Cvn6FcuLo6ENKBjb5AvjiRoovfdDca8d4=;
	b=odpb54uKEuncYsrilSDUIziFn6/BRDDvKIrTB2nBAFTATf62t+ZRSVtbvxx62dkI8eVV
	 JOlNBqO+GQqgEEZ/8flnX2X4iAccKopFq9ww60rBAhU/PKcwXMOvytsSOwXOvmvewW54S
	 SyJ0egUyDDf/g+0xlj0fWCBs5x5CE+MXMg8PJeIsivZhvsHSP6exwV2ZM7H+wLb3Y6t3Z
	 413Gh0QvlAnl2Y0r7MzSjOgbpcGcqSBQVqnTnhGW0JcPx2in4/9sVi8Lf+yNrCZQT9dBG
	 zVS66oz8BMXaQc/ofhoAAZC8pzVpi6wW5WIZyZbf/1pmbKw5uj1YErSaTkoF58O187w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TNuuQmwZ;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AB5606A688
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53AB5606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=TNuuQmwZ
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-73d0b393271so5136496eaf.1
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:04:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833840; x=1799438640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nDBDX0rBp7Cvn6FcuLo6ENKBjb5AvjiRoovfdDca8d4=;
        b=TNuuQmwZwsitXyG16UlBRZbEf2Hi7HypcaI/OhE/8rxyLC2E7/DmacYGxqNKUEsTUZ
         p0PGHAK6EGuK4PhU5Mjd19xY4ZxF6Imzww3uW+bEryutvqF3NrytILvkjMsZQAJ1iPPY
         GpCi8CruaJWLgRCENfMB98W9h+21ul48r8RT+AZ/1hCjzDit5FjF8xW2t0j/L7DLoYAZ
         DxoysPH8kwoS/rrtMyJru60/6YLxiDKEB/E7DCO3DDdy34nccAw+k/stPjzwEPBVXE9/
         FC803jHUXfEV1Jh5ehM91U85Mk8xRsbsm4IO1hXHBWLi/nTC3ug0TYb6tixEWswPznLk
         ISnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833840; x=1799438640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nDBDX0rBp7Cvn6FcuLo6ENKBjb5AvjiRoovfdDca8d4=;
        b=2WeGMtuHjo2B7xW3LuRtHBwWT4HJAxSlXwvsDXGKR9VnBUfW0+c169CATqIU4i9Q7O
         F1feTttBZnOhdTJNme0lihJCa7i/NBx35JSfVRliOwM0bDOo/bnOwwmV6Afz5aPxhOJp
         x1mhzz0L+xY2XO8FcOgLbaMaNIX06hPnVh55QEw2Q2Mw1KCu5MMsZjL3iVkNrctcWNeo
         NNzy0HebqA5IPSqBRUPB2vkyKB9YE8pve9T18uQa2pxWmUjCyy4OXnkaV4ubqHOD3iPm
         BsMzmbWZ1B+ZyXDVDtMXYJwpW4T6vhiTHSw0yHFf3qoAXwvcr8FfAuHBR9nusbgicGA5
         2mnQ==
X-Gm-Message-State: AB4q+uEvK9xlBeqtxQtaDIEGqcOUqGLQw4OI3fb8GNrMsQvYQsc+SRfM
	RvCWv48YDOlUxb7sE/WuaLOBDs45ha0i8Xrl9EGP4D2rNYXJaHdWGltIDe6N4jvD/dw=
X-Gm-Gg: AZFdTZdwJGIvdtdyekhL46ObAwSapTqdTgF1WsV0O2Zcg9DTL4UCdielmJ5iUFv8gh4
	UbbDvpmjzj5ltKeZgmhFrMM5WZ1ErMU1ZB6KsPPUbx97iGhie7JSCzI4oIQYdZyYM/Mf81O9iZw
	M7S/QwxqdkV2Kn6u71JTMDLKY+nDBptPaW/m26+Gc8icdmqzsQVY8dia3x/nPPbVRUvBpXYPSR5
	+BBR9i+KEgqhYcc4Hc5F9nNLzmabJA59wm+1PMYptIQVlXrfxX/WgVx+l8pFkBeMyX0mdpsHg65
	07UJkdUrZO1vBrEF1A+8LG21iVBiMJzINSLybBQNbjP6UraM89wKcXitq6v4SBHKw4nZp6s8HlZ
	ub27/nJtFlIabxfgLMnbyrNjQt4hxbcbFsK2JtysyjZuGetNwi05bBUIXwz6fA1G03iOWdZCBMz
	rra26YCg6LbZFPImnLVqZVS3d/1CraFcv2EZPW2XTbDFd9A1L/XzZOMEFbSYtqLOcSgukfofqU4
	gdoYq6GFi9SYPZtp3/urRr9vJLudgbLp+YqoCnM0QLpF60rs2VDc3QO350hR5zl2gqWZC/5rBqB
	C//sNc0zBZkKnbZGMLLmky0NK8yT8cjD15PFCunA9P/H8Fv8lqU3ETX/HxnjgHBlGjd4C4OLhwM
	6AlBUt68IecpdGn7O3eucbtLLlkucBM+ElvTPIkxlkZ6Lm2TrjJTlYENyl3xA/gIvDUxhYZMQ7f
	txbnA=
X-Received: by 2002:a05:6820:1509:b0:73c:4ac4:7f05 with SMTP id 006d021491bc7-73c4ac48017mr22314633eaf.27.1798833840308;
        Fri, 01 Jan 2027 12:04:00 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 09/13] io_uring/net: keep waiting when a connect retry gets -EALREADY
Date: Fri,  1 Jan 2027 20:03:36 +0000
Message-ID: <20270101200340.2877106-10-axboe@kernel.dk>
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
index 04f566d0e8fb..01daac5ba1ed 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1928,6 +1928,13 @@ int io_connect(struct io_kiocb *req, unsigned int issue_flags)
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

