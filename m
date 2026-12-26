Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256561;
	b=wJMSxySk+QA6M5oN6JdMhWU/ntzbAafqk+j4Jqp+bLcdjETYrJiEuDYWQ6ZURaZAQq/3
	 yerhW0bXrM8wn93Hahwo+Cr3u8VA81nJ/mDqbqjUwH41ec5oPRLRcLR4kTP4VyrxvtStg
	 8LfwHgdCJzH9XeuuKUyxHNOX89ysaGFx4wMGJfbkLwiB5aOHYPFl1Xdzqq02JOrTLjfFl
	 PhA3S3l47Y1+ZxVoV0vIPWYcKC0iTSaxNWNlMxq5s5xLYninPtxI5BkOCcEDKUCCx6wYB
	 epUyjckm8fJPfQSg74oemaAld1gq7h2A2PG4Nc80nML6zlXCJSIgW5b4Ib+ReQJLjVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9jPlumvgUQaYpg0kNlHY072wCDIa8MHJfnbhFkubyMA=;
	b=Pe+8A6dO6Bajyb398q1B9bknzfwdisz57Wkeo2F9l0grSoqjTcWvKbF229artGXFvw2X
	 ZH41CIJ3mx9FZFJobgUA87EXJom7y52pQa8dYzNWi06kKLIaE2x/N6XWHNNqv5fyniQnT
	 KSoUudLl5+9uGxsnK0wB+L5mcv6xMSAStOT+lULCTmuRuil1BPKI1JRtb2alE9VrDM3Fg
	 0Rra8fboOFl9ViJC4qWGUDLOhqp3aM34jRkSYtJNGhjmVKp54PQ5tRh26ZFNDmTVsR0Su
	 g7NmBwhSXntlk/+eGxW/JZAz6iIjqoWrIuKEY8kfZLO+8VIJa8NKKXiJbrXZ0yLCcVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QwvtvRMl;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D611606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D611606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QwvtvRMl
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86653b3fa1aso1419528a34.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256559; x=1798861359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jPlumvgUQaYpg0kNlHY072wCDIa8MHJfnbhFkubyMA=;
        b=QwvtvRMlMeCvNLT6U7u8G36H3n/txzjkvs5NIdAMbcYgjDi5G8QYFsco303U4E8ily
         dhHgQpMxi/MXBx13WV8fvnzQnlaFqzU0mxu6jnPNm021CNCSJMs8WfvQ4QiTg3S4rXH2
         DY/IrbcliKRQJP6w1wRMrFROsBg/CjdwDft24SqI/VlxbgD+8uwU/OgRnj3mnjywh6mI
         VGuFN5WKqyQ0LnfooV6JHUAibjNirfO+RDfZDEq0TliOgCdpFVy4NjJ03W/TJMEYau7n
         +eZRbdeHVhUt2RpwFipEYHmJQV17FyzSyrc/UYn5q7SnMxlp+RHbkm6xAmqdzeyLh1Q6
         26JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256559; x=1798861359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jPlumvgUQaYpg0kNlHY072wCDIa8MHJfnbhFkubyMA=;
        b=nFvFNtBo1yeO148ApH5kvKfVUjKegx8pvSplDtxmpgjsJc3ciTmSDcv5hKv7D50ZrK
         wXwwSgqiis6aqSaSNumfbvwIACW6UVG2GPUgLVKo7EUneLeZ9LCGwGk4eWO7yKgqQ2os
         zVVDVNJii5p8U7spZRMkKXaCZK5jiqJVfLuSupX7O9K9AHUibD4LgIsgo2Yk84G88qs/
         JbIugQerEIJ/AshykLzSJ6NsSA6/9niZmG79hJNnumN5caSei4zcwmyLE/uyUtKci0HE
         pSyW7vj/p/GXkTX98yAaaoVa98eUJQsosJ+Ji4gD6WBEafO6UcB34+uG4N5CxCfUoRTM
         ms1Q==
X-Gm-Message-State: AB4q+uESWzeLQtdw/hWb0acwRFReZEi8qzjldW3+aoao5CmOJ3twZ5jv
	CTdcIiL9IBGH6X/CxyRs1uRv/q8e2/nIRScYpilZodF+tS7XEY12ru9yYdYpPC53K0U=
X-Gm-Gg: AZFdTZe6mAXI+GnF3dz5TcVzAbJ30lcpfuCfjFicxquJzkys2NrVoVvDAEWLa8zJ5Pp
	B31cBzxx9fTCYPvia7sY6ApbJyiWGTW16kVX9/pCPp2o3xjAITWBCPXR+KXapGMfTL6NtLmpL6V
	CfIsdV2REFCj8uqHAyY1M/nXhWa3CDyDqadId9zIRenEgt50D+FV8SoPpQNfI8YRR7hEXPzYAiF
	qrUec8VYQ4YrHWnEEMtLm87ISE93gbXCgKihRhIhfCaHRxSIJsNV83WksVOrCe5JVkHN4NxlWsi
	v7JahbRDSXgwX8EjCE+82oZHaKzPlFiDNAApa+AG8dlv+s7TJ+xm4LI9X6aN5aj38h6U6w5XaTg
	0e5KcBmiE66qq+wo5rMSMSl46iZNrOjUDHjlCAAwbrKGx7igkl3OncadWLpaS27ZJ+HzghG1/07
	OdhhgoCAp9KdEpDgVPjhRbg3ryYPd5pkCHcG2K3ppoI5LJvDKTr0I5JUNZ1xoga5Por0gJMTCi9
	QzC/pchcQzaKPQArfPHdNCX9hh8pnOYO2RJ7j4uqafg4AxgBmx9qkPcr+YaEjdd362yZx6c9v46
	fRPuDpglP8NASSdB/8fdtkMMhsd+ib9Vb337TpvGv03PtDdnzpp5mqjuyp1ugNFKNYHP+W/rTND
	jwbc9hbz+HScEjDPcKufUWMt0GHCUxcg3hEfmBX6QE+fABDmd/qn4H1XOmg==
X-Received: by 2002:a05:6830:2302:b0:862:a48e:24d2 with SMTP id 46e09a7af769-8668401c05bmr10553813a34.15.1798256559238;
        Fri, 25 Dec 2026 19:42:39 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 02/24] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:42:09 +0000
Message-ID: <20261226034232.3326424-3-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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
index 1da762f68c97..10ceb1bbaaae 100644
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

