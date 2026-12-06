Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530893;
	b=suaf7BoDKp1c4FIq0eYWjT+1IVG4+k5Z6LoqsuCz1OeoV8Ro7DhO6u4z9voHRVRYyP3S
	 Yko9c11eu3WKEaFNdah1/TrzZFJnzKyr0D1XRr07F3M8TzKb/eyXFqnYTv5KmeLTOG9wk
	 GVzZo5IMlJtunCpAy41k8XjoGpkQIT+Q5ykROlTpH7E442mytH2h3oz7iz/7zPccBLSE/
	 GPcUziVipeG/XtcBrMa0mUZ+rZK2hQlQA3VXY5ytglTetAHC+Gui/0cuIbVixbpfzGlO/
	 LdOJy37TP7AgJ672LsRls08n+n019FmTbJ32vbmjykhsbKowm30cAy0GkPOw21b2+Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TQvtyDaQjcjg6AR3kp5WI4i1jOKjkuIZH6Eod3lxvME=;
	b=4QlE2KFt8xpKm2Wjf5fP/JWOzLViFMhm6hPLSBOeBWQSnOhD+6LIRUxEeM9erTFtL9E3
	 0ijGTxyGTgikVo02FSwil2lmYCV6uH2ljQW8iXaoAMMzmWVbJeiT3+eBgOtB8uckiWY+F
	 qL1n6v/7+TDvqEIOe8l1JyxDECjilzWFXbrXMuNnXXk4gvL7zFzZJpPCCQkQVLpomHcU1
	 UbnQCwYmAUMXaDi2DzRMASDT3WnkSr0iWnIdhV7fEuIyKJmlwgONTOnRwozqW+qjyJkk7
	 yb0yByMvnklO/IwxTZYPxwcMtTxRQaGER0Y4rLzzVxmllme7UkxVGj2rgv//2nSqOzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyunb9y5;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22A17606A322
	for <io-uring@vger.kernel.org>; Sun,  6 Dec 2026 04:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22A17606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hyunb9y5
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38190551625so2751832eec.1
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 20:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796530891; x=1797135691; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TQvtyDaQjcjg6AR3kp5WI4i1jOKjkuIZH6Eod3lxvME=;
        b=hyunb9y5JsmQ5mKh4KUd58uJfJ48X1qT70y7HOfgxHpMq4iWw+ac+B1C2Gppgo2Z4p
         hlnvvGyLPnTMIRV8zEzOqg+2Tf506lQcrsB01ANGvpof6XdcYZd6jM5oLmRVmhJIFl7y
         D3oC89hER0fhPBQ3E8ImW50CP1skDn/g9hRjfQj45YMBQSM22w+FMeTuXEKKaRltKbFq
         d9uqrNUoodV7fcrlNMckQFJDeI+e/sJrm4kJgHym8s1+iBWsFU8JdV9CW2PA5JxbfTaJ
         NTUnmpRAkB7y4bVxfM9uUhWpSy1T2dCIHcOQJfaAAECIsOfhx87LQPvhIOLepWPmwZ4H
         K2yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796530891; x=1797135691;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TQvtyDaQjcjg6AR3kp5WI4i1jOKjkuIZH6Eod3lxvME=;
        b=c3kwx1X5Xdgq+UrQN6w9dIl7q5qU3rZd+s76bxU9PNZSR+knzixTfZqvhm+3AqAubP
         fnxA0/yFjDwdeLAPT5mmGgdTRp0AMmZTb/2st2zHk19f1ibTNZNp4dQWKSwkcXBop11l
         RSM/Kzehha+btvgeqn4x5kIHPY7t4QwMKcy55wHLXehfn7pwGxtQHPM2d0dC6aeCVlaC
         alZeY5cvuUepYhFdciPqLv/6AI4GqMEaAfrYhZwX1ETgWetAeqjDV9dj3r20V2t/xg4F
         bantcrDGSs2+ddU4uxRB1Ea+jNlz4+m/bvEKhkeZTc95AhQMPCYCzLdGlA8s+z4HR5Hp
         DhAQ==
X-Forwarded-Encrypted: i=1; AL+hErEBmMcGGUDw0XCeqj4d4jTvODjAakA/+52MqPQ1IkZz4mD9kTCqi5Jurt2xtAr2AFkNWP8PryeQTw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHy+5wuEh3X2rnrIpL5LZk6F8PGkNaSEcF5+In/6noc2GwktbnP
	1spbA0XrLucuYfHtc3FvpQz4KtryJasZ/7VKf2lx6UQk2U4oM59EyjhK
X-Gm-Gg: AZFdTZfZTYBarzDGghbbRcHugCX+7gQFbrf5vSWYdM6XoBvkl9xYCjWpLIJEC4DKnxB
	7EV7mT5mIdxhY3wRGs071T29m+nBBUG098ARa9dqC7z5h4AFh8mkKfTPw01wRPsMDfo9wp/p7rP
	V0zw8N/i/s3zSYmrCmM4cVyTDDrThcO1SwLZYVGm2Y7+8n3qsgZS0i9GwERA/qXf+6r8H3hm6Qv
	mA7xrvJf6CyxMXCWOhy7k9YSfuh19fZrrrMzDjm8JUsAEZUmIQwVoYAadJT0s5Ow2z6kjUUNjCT
	bV+QEMKXdCFU75ggHde6TUC1EP7bmXw8QnfSCDHxxUKbuKBJbLx/7STwB2oj/05Fgi6BiKB3o08
	kLVYYDHLscTb6psnGC7bcajTB/KboNc9OwZms3IJUvyjvJ3LuGR5U7Pc2fgKrvhHAp0awXARRVp
	UpQCwyx3nE59+fUcAK6RALplxFJf8YxbcNmcFV0XGjHZC5EXSDxFBE1wEcFttK6PmOLaW1YiLn9
	Ka1CZ7Zk53mFToRJtKjBkwU7NDaML3VDCcIheuKDK8yY+7OyrfWpbg6F4sxjfVGSvfYThz9J0Pm
	UkZZBbqCOCy9+ZPJrTnNJ1XOAO+v/th2UUPKwpzf6Mg0DUD5y4+z1h6SPBIYgqw1dg==
X-Received: by 2002:a05:7301:618b:10b0:386:cef4:1ffc with SMTP id 5a478bee46e88-3875215e1abmr6101104eec.12.1796530891083;
        Sat, 05 Dec 2026 20:21:31 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm25382234eec.24.2026.12.05.20.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:21:30 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Norman Maurer <norman_maurer@apple.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] io_uring/net: cap a non-bundle multishot recv at the remaining limit
Date: Sun,  6 Dec 2026 04:21:27 +0000
Message-ID: <20261206042127.2023162-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

For IORING_OP_RECV with IORING_RECV_MULTISHOT, sqe->optlen limits the
total number of bytes the request receives. The bundle path caps each
receive at what is left of the limit. The non-bundle path receives up
to sqe->len bytes into the selected buffer, or up to the buffer size if
sqe->len is 0 or larger, so the last receive can go over the limit by
almost a whole buffer. With sqe->len 0, a limit of 100, 4096-byte
provided buffers and 8192 bytes queued, the request posts one 4096-byte
CQE.

Cap the non-bundle length the same way. On a datagram socket, the
datagram that crosses the limit is then cut at the limit and the rest
of it is dropped, as on the bundle path.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 0ebc9a7ecf6a ("io_uring/net: Support multishot receive len cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
Tested on for-7.5/io_uring and 6.18.66 in a KVM guest with 4096-byte
buffers and 8192 bytes queued: limits of 100 and 6000 give 4096 and
8192 bytes without the patch and exactly the limit with it. On
for-7.5/io_uring the liburing tests show no new failures. I'll send a
liburing test separately.

With 1500-byte datagrams and a limit of 4000, the third CQE is 1500
bytes without the patch and 1000 with it, as with a bundle. As with a
bundle, the CQE doesn't show that the datagram was cut unless the
request passed MSG_TRUNC.

 io_uring/net.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 994f6aadbda1..15f8d4558aff 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1201,6 +1201,9 @@ static int io_recv_buf_select(struct io_kiocb *req, struct io_async_msghdr *kmsg
 		len = arg.out_len;
 	} else {
 		len = sel->val;
+		/* if mshot limited, ensure we don't go over */
+		if (sr->flags & IORING_RECV_MSHOT_LIM)
+			len = min_not_zero(len, sr->mshot_total_len);
 
 		*sel = io_buffer_select(req, &len, sr->buf_group, issue_flags);
 		if (!sel->addr)

base-commit: 416f1d31a8acea8b45b5da50e78147b83ccf63a8
-- 
2.53.0

