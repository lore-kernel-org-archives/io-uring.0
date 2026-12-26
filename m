Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254980;
	b=za6RlejnpXXgEhAZXFZFHi0xwUcDB3+rcjekVqDu8e38lFIFu3D+J+2K+NcXFrbUS0Vj
	 bS0WdyZRb1Mq97Sp4j5HlC8UkhTlXdezwHDlxpHTkXXGhSJrh1dU8UQZtE9TYcmgdD4I8
	 LHCABpEd4Cn8gVrr/gzTJaLl1OkLXEyiDrVzZ8y98Kwo4TVm/jTx7yRVO0uW0yZiNs4vr
	 NGKHN1wKWhnW9nkLu1q8+Z9Mvp8r1vsnoT6FaEw5iNvmuQ2F3C7E4U9zARc1IxfksVj59
	 p+GAOOjH6vJq1ljB+1UF0OcmIn9ApO9+0jLcnYoFPvHIWQJq4EVrJFeC8+NEdTG47Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IRdC5c0gRwBv3Bq9UcSJxe8i77hrspw4ldUuKoJ//IA=;
	b=sbsKKFHKleXq2yijJwDb3yKVXL3nvy/8DqLzRCUh1hhUeOnOp7jthsWI2rn2PXXM9BGg
	 7278PYUxNykDSZ7ZaNwce0JRsYvQ7Vi8nApci0IKjkHp3fgSWZE//jsW8oH5O04ENlZW5
	 slaPbrLACRQEEQvhNA0zM5e+J+ZrC8omW+tCWidlniR9csHoj7ALFgDxjMBnFzjuq4RiL
	 g4mGOqJbABG8E0EvXLzr8Y9dcK5g5Q5jokPY3OSH1n6xVKXIVXNRNSM8djXDlhF9ey3Ys
	 bSH1NyJwNczQadjAqNWUYsEwceOinkDsC1ivceHhDJhJPhG02N4ophZ44woyzo3WyuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=F+uq2F+n;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119AE606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=F+uq2F+n
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-71ec031ae62so2114846eaf.0
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254978; x=1798859778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IRdC5c0gRwBv3Bq9UcSJxe8i77hrspw4ldUuKoJ//IA=;
        b=F+uq2F+ngNWz8DGbnJluNEA1iQHmOn2gW1FEPQ9A7ZMGBmJ4uFQK7woS5NhaYNebkj
         lug7IMPIe3V/Rqj4DBvxFAGDut28JcctqK5fmZSxaAAwvVvXawmFdgg1g8et3zDL3EtB
         DGzPKOW6L/3ImA2fAhhfOMw+opJ6UqKkEKeM8aNaRJdphZesThI+TLAm8AruVbWg09JY
         WO4q7jW0GrP0PGejbYDUHZ1BLK7mqqB+roN2uT9z6I1WBFJmJupm7n5HKzFthAJfqNFl
         sZFZvM5wlj7nUFqvcvbbGYEMRa5dL85vvurvKRQV+kQhandKlMpnel9msNBVjGSGgT3A
         eVoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254978; x=1798859778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IRdC5c0gRwBv3Bq9UcSJxe8i77hrspw4ldUuKoJ//IA=;
        b=nKYVytzKUoJP1I4VGgU09ieMUoco37UwwvQvrWfxEosSzLjJ2iiuZ56DVtP6v/MkkN
         4Go8CXFVbQaw3g/1Lv/5g9wNHtGb1m1bb9NCwI5iZzr1J1vu6ajWx8ta0VisA1sTOe0+
         Q+nCuxM5rTMbHgoqxU68wBQkfkRd3OaY9WnTQO+zq2Jh3TFid/Xb4yUAnTFlPTr7fiTL
         r/1ZWBK36lVFij/zExLecJ/rv5GBeh1bkWVvADZxC0NiqFE0a7OxLyPN7SAB6n4/7/nz
         CBL8Fc0CX58Af5pCYSmILudZ9S4SYkFUs99By4PNQiquelgRh4iPpx1muzRMOaaDXw38
         7azQ==
X-Gm-Message-State: AB4q+uFaamiQnWwQIJno9HzE66deil+aROChF2RdPf8lac/pP9/9+Hbh
	djsFf3vsvToGAZfEabG9YfUuatDHd7BMaVzPTfJ6cSv+Nd25E/cxNZpoOBCcO2DJEFk=
X-Gm-Gg: AZFdTZdTzu2IyWda/sfBHwIWllHMY2AXxQ6Nrk7TyLnO5ZQuJke6d+jVDUsnQEBZgsL
	A07XHsi3tL75L9iGp4GffOqNbHY6URKnP1I6Vf8Dui5Ek7DhZZ3HH5mvwEvaWCUGlSRgwLl7Env
	XBVhvX+6raRepQx1u94QOjArCgcZqc261B6gees22MAM8yoMgzmAuNDRZJHyuegu5eGCUDqES23
	o1S4qx8S1qYZDbImXsUrFbLbvdHMBMhZ8AN7tgHT+VW6eyjHzpqIizsF4vJNQ2vcFHMOZ9iV131
	wWzoGwXinUuFXBcQpKGMaEmIvm6RWZ+MJusuhqe6P63kigNTtYxDf1qOQ0Qft4aEbAAskP2ZVcj
	gJoEv1/EQuid0qbqEvqW+/Y3CLQWwteAFwthOBsxXo0zpbovlRbI7tomcjUZSp/FlwyUPGlQ2V8
	8BspfZzvwW+Scdjm2NZiVdoWdx4WMydFWyJU5g0jhNn8v2ZKRrqWVqToMVY3OHHmT+/BkzM62GA
	t0GJCT4mOA8YvhztPo8PsZJqTTjWoEkmuFveWftk7rplbaPZFSZZoj8RbmNqPLKC1RhFB39GmWt
	jRKzaJCbFjdc4VTAemoe275Kz8lNXhIvy08U68wGlY/DaaEnWu3/9wYc2zQjg747FASVF8rzBJo
	yiqH74GvTxRwwZgb9EsI7bLpjj0tUUTI1kvMogGRkINlQ1Q40We4CrE7kOcc=
X-Received: by 2002:a05:6820:4d01:b0:735:fb5e:249c with SMTP id 006d021491bc7-73abcd62ad8mr10493768eaf.1.1798254978091;
        Fri, 25 Dec 2026 19:16:18 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm18859627a34.10.2026.12.25.19.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:17 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 04/13] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:16:00 +0000
Message-ID: <20261226031609.3146085-5-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031609.3146085-1-axboe@kernel.dk>
References: <20261226031609.3146085-1-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 3a3bc24f5a20461cf439a48310acc65b66dabf95 upstream.

On a compat ring, a retried IORING_OP_SENDMSG or IORING_OP_SENDMSG_ZC
with a control message can fail with -EINVAL.

The compat cmsg conversion in ____sys_sendmsg() replaces msg_controllen
with the native length, 24 instead of 16 for one SCM_RIGHTS fd. On a
retry, io_uring restores msg_control but not msg_controllen, so the
conversion runs past the end of the user's control buffer.

Save msg_controllen before each attempt and restore it after.

Fixes: cac9e4418f4c ("io_uring/net: save msghdr->msg_control for retries")
Fixes: 4fe82aedeb8a ("io_uring/net: restore msg_control on sendzc retry")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104854.1207958-2-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.12 has a separate io_sendmsg_zc(), save and restore
msg_controllen there instead of in the sendmsg branch of io_send_zc()]
---
 io_uring/net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index db693e150c03..b14dda95aa9b 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -569,6 +569,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -587,8 +588,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
 	kmsg->msg.msg_control_user = sr->msg_control;
+	controllen = kmsg->msg.msg_controllen;
 
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1547,6 +1551,7 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int ret, min_ret = 0;
 
 	sock = sock_from_file(req->file);
@@ -1566,9 +1571,12 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
 	kmsg->msg.msg_control_user = sr->msg_control;
+	controllen = kmsg->msg.msg_controllen;
 	kmsg->msg.msg_ubuf = &io_notif_to_data(sr->notif)->uarg;
 	kmsg->msg.sg_from_iter = io_sg_from_iter_iovec;
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (unlikely(ret < min_ret)) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
-- 
2.55.0

