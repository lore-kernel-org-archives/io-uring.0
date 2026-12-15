Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332714;
	b=2QZmTM6VWKC/9GHU9oSrHKHie1UQNV419fPESYknqOj0Yh+PUoEXWeeZDBYskjEi8wTl
	 2QE8xG8tYv9DcZfWZzM65/uiHFHzwdjtLj6HdFXszvF8R7cq2K9Zdn9czhzYCJ/ITa3C+
	 5kBz93J+RE8XZ5IX2impTdifpevlydLsdZLT5rmc+aMkNkpLTkM9ppWLHwgeO4dvgb+nv
	 HclhA7+Uf3tnA7nCujmQpTMQPzyPwWm5Kdr+PoXT7yvbtPpmrVxh9RTLBczLLtMNAiGgn
	 PhkpbMQxfnVuuCuQpsTe3MEzvU2L1ZEUJpfhIkyRZDDfiWledqycqRweTews0jyhVGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JZ5lirBehlH2Q4R1ZUFCTgwVmbvQZlhUfNyVaXsSnlg=;
	b=3xfe5LmybO8IbN6qar7ljoFSQ1QiEjMQPoJCu0GlTyQn9fxrx/DBn75SwoAwOJ3gLWMs
	 odBkgL0jzX46yLoZe+cimIl8RXQ6enVGQonTGOwluDaL3Okia7n7h9FrsyoeDrqlcJsCH
	 vr37P1rxo82ydURHmO2PWlnNIcalpgZsFFv4yZTU8TsgWB6xC+Bhm+L7TKkCYqj3VxMdn
	 yxDPy1PfByo6NpZhu2HFNtT7oJYqWuY4Vd/guCNPJKIQRfW3jkTZ52pqswENsb/6UoQok
	 O29+hQ5kLWIRilkwFD95PUziauytQsy69Sp7Z6PLQad8PMyH3/zoEuoJ8cSDXU8GRdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAJNBZGc;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEEA606A696
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 11:05:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEEA606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAJNBZGc
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso652198eec.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 03:05:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332713; x=1797937513; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JZ5lirBehlH2Q4R1ZUFCTgwVmbvQZlhUfNyVaXsSnlg=;
        b=BAJNBZGctytOk0DYlxnJLg0jO3o77KrVjzwEWz7SkTe3K/tXPJSyzywM35uDbRnwrM
         qfinAK7s1iqfMVKeI1Q7hTTL0E6Gu3ifHHahVXJCYJ2wklnNyVlkOhc6gLD87EbUq+SZ
         tn3NhcMowvoC6wp7PCLTDv5WqVqlvjh/FKS5yu1Kc4m+f23pL2jKhi89L5zanGj0PKZM
         S8SQOMox5FQzz/FUvA/40MYFGuZB+oBCMYFCMTf1NmSSGsszN58c01F2HkLj2vMrYM6h
         qb7+aufqo6kK3ioQZjT/U+otTfqOKQpJnQ1uib6TEQFTLLLXOA9k1DoW13FD36parOsp
         B/TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332713; x=1797937513;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JZ5lirBehlH2Q4R1ZUFCTgwVmbvQZlhUfNyVaXsSnlg=;
        b=h0RI4j/au856RMs6RPi982nMnpBdNEk1qqc3v1KtHzQ1eS95+5g6vTGJyRAoySzgW4
         FCeaqKiGERMx4fMFvahEvoMZC1TWNm7D8g8/Zcxg+ZNr7zmlS247s7gow28GP2R624FP
         Pyzbl2go9XsvtccLFqyYokJYx+DncP/muwH8C/BhpIKjRiRv17RDNw99DY/8u8pZel31
         KU3GJ7UKRZGiY9if0vpO9cP3qUXA9fzOoRqARiNcGCllwwOhIfBtTrFWLZGV0ISy5Moz
         rbMtu2xaBbhCOtclB7t73dP71QN6YG6DfGBn5Pc8xFm3sdws6PodAYaa8g9K78hwZi80
         Od6Q==
X-Gm-Message-State: APuU4Z+wZUmhzfUkF/fK7nWDXyfCmcbaZWC+oJ1ijLyLxkZ5bEeeMKlo
	ImpRU+yoT6D9rQyLkdZatTHwxNDebs2++hlk1kBrVc/tC9KeLlz7NMVg
X-Gm-Gg: AZFdTZcJtTA9rca1un0Elec6J5YV0S9eMWPL6MYJShp875gpyAmth2nq8FTjhHDA8q5
	6r64T+rVtkMgWnVUJgkjkHa/Y8jaerTwRopk5ya6WPLkPJij2ieTpocUJLN+O7sMr7V1L32xG7u
	QAeN6XCHn95iW85ZvOoWLYjLlTFwT3+bwUKN/OUEOHUwHvktmX1cSGLZQfJF5ia8BzDzQvtsI7A
	dTOUn6EtQi+E7dO6sOh8tlcBtu4kNTyoPFl5KzExIJjxV5ulhPAagvu91deOmil8kl3jdppERBq
	MQpmRyhEQsdplbDSU0TddN2cwC8+SsyzPJvitXCv+npsaNR5oBl1jFBNnsVADMuG0wH8fTLSZ8g
	f9iHsEvXsAyyXxAoVO5eaDdIhzFT1tCDO8SlHyu7d/v/XKalqMAbZCjfYJghs6Z4QLuXIKwjA14
	OHDz45/HKO2XEhSEJFsxSHNweoFtzhrkxAuJ3HGbXFr4HY/GjibrKPMn4/bSEp8wLUABPtlMh8r
	MFsfZz6jZHPIGbdqc5Fz6zIcyBvY6XwEzQOqKERpBPDD7ViAWeUAS70IpRS9VNkCAG5flCBalEH
	6Qx0l6YDugQV/hcSOVun7KZ1ZOHHdZt0glALAwRjhRiHcenVOktcrDzA1JbCB9xW
X-Received: by 2002:a05:701a:cc95:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1b75dfec007mr5572593c88.9.1797332712746;
        Tue, 15 Dec 2026 03:05:12 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3394741c88.2.2026.12.15.03.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:12 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Tue, 15 Dec 2026 03:03:58 -0800
Subject: [RFC PATCH 3/3] io_uring/net: allow filtering on BIND address
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-io-uring-sendmsg-bind-v1-3-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

BIND can bind a socket to an arbitrary local address, which is invisible
to the BPF filter context today. Expose the bound address using the
shared sockaddr layout, matching CONNECT.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 include/uapi/linux/io_uring/bpf_filter.h | 2 ++
 io_uring/net.c                           | 8 ++++++++
 io_uring/net.h                           | 6 ++++++
 io_uring/opdef.c                         | 2 ++
 4 files changed, 18 insertions(+)

diff --git a/include/uapi/linux/io_uring/bpf_filter.h b/include/uapi/linux/io_uring/bpf_filter.h
index 875ae1c36..a9920071c 100644
--- a/include/uapi/linux/io_uring/bpf_filter.h
+++ b/include/uapi/linux/io_uring/bpf_filter.h
@@ -54,6 +54,8 @@ struct io_uring_bpf_ctx {
 		 * socket's already connected peer.
 		 */
 		struct io_uring_bpf_sockaddr sendmsg;
+		/* BIND local address */
+		struct io_uring_bpf_sockaddr bind;
 	};
 };
 
diff --git a/io_uring/net.c b/io_uring/net.c
index 2c027708c..1c59c7435 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1818,6 +1818,14 @@ void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req
 				     iomsg->msg.msg_namelen);
 }
 
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+{
+	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
+	struct sockaddr_storage *ss = req->async_data;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->bind, ss, bind->addr_len);
+}
+
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 {
 	struct io_socket *sock = io_kiocb_to_cmd(req, struct io_socket);
diff --git a/io_uring/net.h b/io_uring/net.h
index 7a002cda2..c754d19fd 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -48,6 +48,7 @@ int io_socket(struct io_kiocb *req, unsigned int issue_flags);
 void io_socket_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 
 int io_connect_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_connect(struct io_kiocb *req, unsigned int issue_flags);
@@ -82,4 +83,9 @@ static inline void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx,
 {
 }
 
+static inline void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx,
+					struct io_kiocb *req)
+{
+}
+
 #endif
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index ec91ce716..e9d84fc82 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -507,9 +507,11 @@ const struct io_issue_def io_issue_defs[] = {
 	[IORING_OP_BIND] = {
 #if defined(CONFIG_NET)
 		.needs_file		= 1,
+		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, bind),
 		.prep			= io_bind_prep,
 		.issue			= io_bind,
 		.async_size		= sizeof(struct sockaddr_storage),
+		.filter_populate	= io_bind_bpf_populate,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif

-- 
2.56.1

