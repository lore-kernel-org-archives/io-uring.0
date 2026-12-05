Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512275;
	b=C2kfkoB3L6LaA3nGfGMWsHX4I7uFu7MtQBMZ1LtsLtGOoCgtWHRXKxh6u4bUgxVOB25C
	 wXcjCK92Or0tYgSKZqmZQz8JmpjGqvKduBj92aw5ifCwBuJA7r8KcUuqmpKuy7D++IEqr
	 wpr8H2SW4s7oE5krzljJFpBib2jgqf0heeUveHc0hTlRhYp5SFCQOcE9xzB0AsIrKioUU
	 Y7QbzSR55Jr14Ae6nDZvPLK6GnW7RAAo9FCKkc8UK3WdQptKejUbJYLzdeRa65y4r2XHy
	 MEUQYmzVO2GXUehSuuv6/qPPd12+LiKrt21vfCOJf4yjI8KzfJ8Eo9Lv0em9hFKGsfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0sjjJR23xrOroqPAQsYZLm+c4j+YulBlBg8XhbQjmZw=;
	b=dpkZsWV3ADZIlGboykFvA9pUrWiOpdgypWk4spbsoB7HfSIUYWNMCGFEoDTmNmldBuTj
	 GVhRhUc2QTYiUGAWkuThHcusNtrgLe+h5+KPHdJBC+oNqFegwE8i02JkPHTBHidQiRtaM
	 lgOcGGGqJjM+hxDb5tNiicyi2TzXAQQV+BHb5NQBpWQCPaju54e6DaHj9TQfjXLYVQ/Hf
	 VL5SeC1ZrVtYbAIooCvAjzWtZmChMT7c2j8fQxNF1q25U3vk+7MnUQGeSGCDvmLZ24oq0
	 Sy6ZUlZoA5zQ7gCNFT/omwgL5+X71YNhBh8tUaf+UnL5PjAY65kcwZPzuR6Pa1BdMaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gf7B8hgN;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F96C606A322
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F96C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=gf7B8hgN
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-4a451915d8aso1676137b6e.2
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:11:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512274; x=1797117074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0sjjJR23xrOroqPAQsYZLm+c4j+YulBlBg8XhbQjmZw=;
        b=gf7B8hgNAUxrrBhLQLLawGNa0Np/oHM+fPDAfM1CAc/E78fKEwrepCiNzUGI7bsOC8
         D8VfDWc9CVsvMbiFaLQETddNr2IDLey8odF/ehEaCO2zT7YKdU23B85WWAK2jjJa1MMh
         gH91SgcJwiFdgZZAXb+aJ45IvH6ePFYsdomupmr3B5jlbyNNFn4EWXu5kLpauIbFCntU
         6OEBcc0JHq2fDtqR1Cm2hlvMMjvSjgtJA8/6MPrf8GjaofypZWwUHZDjniBXrG2ozpdy
         r7Erf6wmlXw9OkEw/qsgWqPrcLeu5gIn0xlgtnvyBzaeJiYBEUSjOmMNQlMamhc4tpvO
         O+sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512274; x=1797117074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0sjjJR23xrOroqPAQsYZLm+c4j+YulBlBg8XhbQjmZw=;
        b=BKBMLiuRHA6+Xpix0LVOBuK402NYDQ5TchFQpl4Dnnq9Np3N/KQG7rccrUK1mtUK/0
         WtUXgshDEP087smV7AnZDuX34zz2I9S7tVP0Pe70/poLL9Rsvh8Zt4tOL37ya7X2S1Z+
         DvzqmoaAgcg5Lj5Gb7RyE3wo7sWP7Gidf2sY6fK4yhOF2jw86n640IrcnPlkM946mOK7
         LmWTL8Rw1zSvqhKs/hZhQxMZXILwc0yho4afqTDsmgerDrAf31c7XMuY/reMGL2Rn8wq
         sbRpKO4wbw0vz0zZdR7TTblB205/txgvPY7mBVQhynJAzlmtJPsTbmXh+fFgoJzLvchm
         67gg==
X-Gm-Message-State: APuU4Z/VAbtgc4Sb9zOONTUMbAsp9feHrWmb7j6GzIbwAWxx+P6CETdG
	/JVV4Q4aIh9lA4WER5MGEHhubtJx+hGA3FHTiZ0EiQDw16tbXfC8CoqJgL2tRdN5u6o=
X-Gm-Gg: AZFdTZee/pkogcEzC9cPOibPWPgji+FQwzMeHa1GPPpSlAYSvVLLYgcehzQudZxbLWY
	RNvwZxHoj0uiS25LQfU87lR7dDlPHv53czOYYA/n7JbOtAVfJItkwKSaI6BXpz1PZTVk5TSI9U/
	isquU6xgCkGX9ZZ7Ls7Y+6Ibp+mySBWymD4gjTLv/mQd9LEQBFIJKwBmo8VeFn5oeGTb2Tjj+yd
	ztevGOrb5lkiBSbMTlxAUvC2GIZRvakc2wU2109NArUTiurhtXXIFSdjMnqlrjuY6Y4rWCyvir2
	dd/WJbrgSKfyIwa8Of1uZf/r7Fa0Y/srmOM/zJtlGq9HYLxNhmMnUqk5sgN0juro8gdjj2FC/TP
	XEeS7TtfzUCd4kNXTi7jeZPqjH/ZiKBVJWdOeDPrw1g4MHjyxuvk3xW5Q8kEVEVWCuFWtcs1G1p
	thbUTDKFjDeN0ogg/Dx9/YyzPO3xijGi2Ku9dqaSJwpgLxoFR7apXUpxrPiHvE18NfFo5pWcz2L
	lG+2tUhYFWoAekD0E3Auaj/1OokyDhxjNJpc3XqLAwwnl7MkqTvUwzswToyebyu/TllcKIYqYTi
	nz1p6s4JEH1llYaGGNFu4cG+wyqi7fqwsb8U6JR091Hc804w7Llc+hhboOLnyIXufqfv2OxNXuy
	tkk+fkT8/OlZJjessE5buydfeLOfLwtJ5cWLn5Rc2dvQr5l1FwBFB7kW44Q==
X-Received: by 2002:a05:6808:3091:b0:57e:8312:4dc1 with SMTP id 5614622812f47-57f207f523amr6584306b6e.25.1796512274070;
        Sat, 05 Dec 2026 15:11:14 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f65febbsm4163964b6e.6.2026.12.05.15.11.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:13 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 02/15] io_uring/net: don't copy msg_name on a recvmsg retry
Date: Sat,  5 Dec 2026 23:10:54 +0000
Message-ID: <20261205231107.4023506-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231107.4023506-1-axboe@kernel.dk>
References: <20261205231107.4023506-1-axboe@kernel.dk>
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

Commit bbdf19889585f036692a0c77a1402a37cf07c417 upstream.

IORING_OP_RECVMSG with MSG_WAITALL can write past the end of the user's
msg_name buffer, if a partial receive is retried and the source address
is longer than the buffer.

msg_namelen is an in/out field: move_addr_to_user() reads the size of
the buffer from it, and then stores the untruncated length of the
address there. So the size is valid for one call to ____sys_recvmsg()
only. But io_recvmsg() passes the same umsg and uaddr again when it
retries a partial receive, and nothing restores msg_namelen in between:

    msg_namelen = 16, AF_UNIX source address of 110 bytes

                 size read    bytes copied    msg_namelen stored
    receive 1    16           16              110
    receive 2    110          110             110

If the copy in the retry faults, the result of the request lacks the
data that the retry took off the socket. A retry that hits EOF has no
address, so it stores a msg_namelen of 0 while the buffer holds the
address. And an address that is longer than the one before it is
truncated to the length of the one before.

The fix used here is to copy the address out with the first part of the
data only, and to leave msg_name and msg_namelen alone in the retries.

The address is now that of the first part of the data and no longer that
of the last part. The two differ only if the source address changes
within one request: on an unconnected SOCK_SEQPACKET socket that
receives from several peers, or if an AF_UNIX peer binds between two
parts. A program that passes a msg_namelen smaller than its buffer got
the whole address from the second receive on, and now gets the truncated
address, as from recvmsg(2).

The retries also no longer reach audit_sockaddr(), so with an audit rule
for IORING_OP_RECVMSG the event of the retry that completes the request
can lack its SOCKADDR record. The event that keeps the record is that of
the first partial receive, which audit logs as failed with -EAGAIN.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 53773b0d5276..cc92e892fb53 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1108,6 +1108,8 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 		if (ret > 0 && io_net_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
+			/* msg_name and msg_namelen are filled in, leave them */
+			kmsg->uaddr = NULL;
 			return io_net_kbuf_recyle(req, sel.buf_list, kmsg, ret);
 		}
 		if (ret == -ERESTARTSYS)
-- 
2.55.0

