Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254883;
	b=fcihRNUV4h2mMj/S9ymnSLIZHAqme1eROk60LKs1gLLGYbsd/iaF8ZDdLDULMcRmTU2c
	 QLMGNCahcGMfOOxqVHQQXEkKLueu9lilBinnlFTqOv+xWHGKfqW6loduAb00kv+UFIv5m
	 CyW0n/n1mHIw6jkhg5j3IxsbBMXhx3W96YikM8uApHwCA0732d1nsyLddzm42CRpSpwZS
	 2OnmYmJFPGwEiy+hPfX4yB496LI2pkIkqATK668yjdwoOHHW9cHoeecUDrF/Ew9ZknLnH
	 JApmlWmQzz3CQUye85ZgDIoSi15wzSi/Y9kXJaCgZgAF4HAEQ3dJLzayoc00RoJ/35A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fug6nKfPneWp++uSvnuubzjy6ENvv9HAIuAUI9a4b4o=;
	b=ns7FqiJx+TkUkZk4JF2hcb889OWUdjt0gl2zs10JD+uARwUzH0DI4jBuZEUdldAhI5Vh
	 vjSwVuWAl9zBoitJbyoPShzAOHerB08lXH/CVUkhNZtBh8mGS4y23mfF28B6tu5vB5WW2
	 m6X/7CxZJA4ezhL7ow+uZzmM1xAIbzCxPhkdaT2QWadWzJuSd/6jgUFCgSNTFP/EO/A8l
	 sXwdUrHQ+nzDESjfoWkXOAj+TVu9nRgUjGb+cSTL6ohEhjg+sPZELQKxOyVLGg2cquBvx
	 zYY7EkDEP8dNoyaR3Lb802asNVNfP++9lA2npdVReSt5fdH4lE9OcgSuwe1r0MkDkFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="lsDOrjH/";
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5CCA606A31A
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5CCA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lsDOrjH/
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86649c37069so2597322a34.3
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254881; x=1798859681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fug6nKfPneWp++uSvnuubzjy6ENvv9HAIuAUI9a4b4o=;
        b=lsDOrjH/XRPe2DlpEWTDgOxELZd+p8z+b+yoiOryijLQAQe2izk4K6lS7/N1EZkLH5
         P9dRQua545GP9HUAvcY1LlwhA6r2yhFg9FXVMhSn95VEed1WtF+EnvoBPWdjTsmvn7m1
         XEFHDnnkBKrsBMeYYAWhD3xNApIlvdtqi+b9XWqwPVooLO1Idra/at8dqBJ52mkBoxRw
         9ZDfkQb+fevoAJZa+H4XCOCwKBzKMKn0HwYxjynM9mAsZU05ZmlSykeb6cS7UoeDzHer
         XJYTNn1ifz34+hZAOIp9oc5MOziA0RhheSGaF2Xjjy6C6bH4U1t5V8rUXAH57vGuhEeQ
         ZEvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254881; x=1798859681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fug6nKfPneWp++uSvnuubzjy6ENvv9HAIuAUI9a4b4o=;
        b=n2iQMLGGJ2l6gp96pl4k2xDvBfj+y86PGwDnzAErFjc7QIPzQ/73zMaY1gLddgcfjE
         cC0MekRxNYgp4TYQ9sPLIC5yo7q5y4J+ybu1ed0qj8dA1xPs1HpIngKNsoNCt6XxbAtx
         tKx9ei6Iw2v+CqyVoRPyf6fx5hNBn4r3MI3WL17KvO+javD86I8Q4SgpRrgw1JCulALp
         AtoZfd2S6If44D9qHMQHxWX3uNGBkrc65BHIko+vbev4daLFmGUxyuvCJISPk/f0G/hX
         oszSPh6EB0Z8XHoJD+ojrlR6x0HqrbjZbGWvKJQCmC/oZWw4vZ4DsSO7zTz1Z/pi7pqk
         0JRw==
X-Gm-Message-State: AB4q+uE/VjQWeoLVrmXtaOkX8qqCkcYBw3aeNQdSKpeSoHTnpGOxTDBQ
	pAhDtelXoJGfc7toFBkMlzJbJXW6o0mwE+srLmLMSr/T9B5NV4L4F7UB6NMDicr50+hDdAnd/Nu
	/ANVwGR0=
X-Gm-Gg: AZFdTZcPzS2P9A2EuMiTacxKxp6sG4ZDc0SYT5OiDCuuc0T+84nYb1mvZNn77aU8iPq
	bUOaeA4PLYLFKZfWJRGzh/sZhKcj0nGlDNnGKQzdW1B5xbMtltkdGbUPNxLUfWKEpxQjkcBaqqJ
	7SCE/rcKldHXAFYpOkvwIrppy0/MZdl0DkV+H9jAuaeCKoJq4bonDjQ6rtJuV6AbNe+xcFjKg0T
	w8c04MTcSQFgo7AoAgyW0AWNckhlp+9jd3CnNxwzcVIzz3D9wShYuVkblnQ+KAo39aL1YM3cX2w
	7bgKbaCdlMTmHgDDqLC1OZSvtAZ3ba1r5xBld+/0gcEOw/AaX1iJFzOIqL/cEqxMFGI8Qdiuu1O
	HRbQr2ZvBvt7bikEPcHnqxWsPEd7LU+2BeCkQcmkh8MInYeXiPDzLwJTZyv4ag2gEvo3d3jul9G
	Gud1kKP9LuAS/Qx4QPyqD7GaRBCgYEDNrvBHJrk1ghbpZg6yIpbhnfufnS8i9IgE6kU38gMcT3T
	Q7zHXIQTuV0erSIohfAla4+0rvXGifptXSaym1lN00beAuXMXtVOiG7JM8dm6/x6X9EqcYvEKok
	LCFlTxJJCbcAPOWdRG6l1B+TOrg6El/xSNTrt8I3RfSOsPOYpmmvOTyvwWSMgnbuv9pM5aPQ8IJ
	JqV32OlgYt0r1fTNOPY5GG9bFlS6CSt3fhtvqZfq8YtpCzFzvQQx+XAiLug==
X-Received: by 2002:a05:6830:91b:b0:826:b77:adef with SMTP id 46e09a7af769-8668400fc68mr13396523a34.14.1798254881685;
        Fri, 25 Dec 2026 19:14:41 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:40 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 02/21] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:14:14 +0000
Message-ID: <20261226031434.3144574-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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
---
 io_uring/net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 7ba978b36d0f..b08608877c41 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -549,6 +549,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -567,8 +568,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
 	kmsg->msg.msg_control_user = sr->msg_control;
+	controllen = kmsg->msg.msg_controllen;
 
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1602,8 +1606,12 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 		kmsg->msg.msg_flags = msg_flags;
 		ret = sock_sendmsg(sock, &kmsg->msg);
 	} else {
+		size_t controllen = kmsg->msg.msg_controllen;
+
 		kmsg->msg.msg_control_user = sr->msg_control;
 		ret = __sys_sendmsg_sock(sock, &kmsg->msg, msg_flags);
+		/* compat cmsg conversion changes it, restore it for a retry */
+		kmsg->msg.msg_controllen = controllen;
 	}
 
 	if (unlikely(ret < min_ret)) {
-- 
2.55.0

