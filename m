Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797768852;
	b=Hl8D1WP1mDkCZIFdK94SodmzTWHwt7bLdbUSUvIwjddvIUO7DsqJ3xivR5Se1BtLKGlk
	 04KPXJPWJy11DOLDYEcrqbWxQLN5Z/KSKh21ZfjulSJY0f02EonIo7L8HLHb/4Z+Z3JoC
	 /cgUpI/jflhvLrNf7RkwTxZgeRWt6ClFnQlYH6TccTyI2dJRfd7kadFtgD7o8Kg8kk1rh
	 L+guppKYTFAIUkjI9QUwZJV0wZ3rBPoEAkuM2JtpZc+xWQLK70q+DCB5GQtRse+n3hLFY
	 D9e0ERB+U1ls6jaaATv44l/RvgQdhqN1c8yoc6S3+hA+gsLwoIpw6AZmQmR5xkfL3CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797768852;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:To:
	 Cc:Message-Id:In-Reply-To:References;
	bh=J2ABCJAcgHJL4UgeSj9s2Xeuzj8iO1YIgvy+qQdsefg=;
	b=pyVyuIe5w6PRlKkM6R5aaLqwfaOJy3umDA6ZaGpCwJZJ/5q9K87RoQaOaOzRjWz1en7Y
	 vTObIMeQZjLU4rv8griqq1b3MKl110gZsUSwAxPJxQ6W/qCE1TgJa5Sw5h5ULy8g0whEE
	 1rPQBa+Qov7BBkbYZ3QPo7q79NPrQM64+vNjb+i8D/ZFvjyB7bRxo5AYLZZccRt+eBR0q
	 vzYBPjRjDBiuJBf3ZpeEZ5O9DaRtQx99FMp3RwiJN+l1Z2dT4kdGXZtoAwRmtI4fM+hfB
	 lzL1kLtmPyp1RCKUAkn1FdyJAP9Y8N3saSyaFOFFNiDYKNkpH/rx4I51ckWtp5Z3dEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7nLCveb;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 723DA606A32F
	for <io-uring@vger.kernel.org>; Sun, 20 Dec 2026 12:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 723DA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7nLCveb
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so15349805ad.0
        for <io-uring@vger.kernel.org>; Sun, 20 Dec 2026 04:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797768852; x=1798373652; darn=vger.kernel.org;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=J2ABCJAcgHJL4UgeSj9s2Xeuzj8iO1YIgvy+qQdsefg=;
        b=M7nLCvebbaOTENZZ8qxvQbU78GP0Ht8x1W6D6nSOX9xd40ppek6IrEbHUINqa0d0KL
         l4Tt0Ey4SwANah19K3t+PtluKtVG+ojgfi8kCECwdTt6nn5wNT8qcXFJ8Iey9O8+2Dep
         xVt70RsxtBai4Cm13q3U77vN3ib7UbtVWJZMHBqFe+eMwv8e44RCy/SxUe2rCu7FY6ce
         PX+NNyEvZtOI6tc0aZElfadPZJxXRjo4V0o0f80GEGddCJ+1+y61aQoIedzuLVSlaMV9
         Why8TCfjHZ+tuA+UZPC6x9lYMs40MkIYSRd83uCLy1qJ0Y7vkZiIZAUiyHXu+416dw/T
         pH2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797768852; x=1798373652;
        h=references:in-reply-to:message-id:cc:to:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J2ABCJAcgHJL4UgeSj9s2Xeuzj8iO1YIgvy+qQdsefg=;
        b=X0AEh+WxsHQmXcEr2/rf3u/X2Ggm9v0sQ/k8YFbU/v+9GuS3BMyPF6KCwnfrofsEd4
         9tEf0dl/2ecdHcUznRkep0HGl0nfJ/BZ42Nx9o/uIKmbg+p16klwy60YzzDhZcVywhD9
         Qe13bSwUiub3YSHWARl6KAvJSp92t4oDGYRuq5OtbuJLXYj33pq2D+fOe+AqzpJydL4e
         qdcwCJ/wuwXHsq6pPlcTIaSZvsDmXLzicHufNbyiasnv2Ei+dUroYWCJ4FyIpIQF8xo0
         FLaBY4lkmCJ7YsnXR/ksmScjZgqxDr3tkW88IHN/noXYnC1efnLcElKx4pPKY4NMMX9F
         zxxw==
X-Gm-Message-State: AB4q+uGdLS/Cp1Dfkg9lHqOPQrpTfUTXVCqzO7Tm0IsYreC3BEKK3F1c
	kLI84uR5tu1A2PMRhsxR4vb+3BFMzSoU1wprJXjyabEUbkvBPbhZKcD3vdul0uVqtRDGq91w
X-Gm-Gg: AZFdTZfmcUeMXNH6L3e+0jYPsmtrOsiVNKfZUhAf8f7/airEtZk8IJqs0eGS3e/tM+4
	pF+zq59BgRXIWtfMr5W7TN7kypWzNpw1EzVMYY+Nay+BFeMqB7qvr3RWgAy3DH13O4IpbtIGTnz
	MJ6xsgHs/4HaI5CSkdlvM5C4w4S6602Q2VZptA3mGYIHrJctJDA4TkBj1tcNjfLNSLl2UuElexU
	hYOZuQiOCkOJ247FkuZx/4pkBetH6OT/08lILxGXtj8WldZd1NsOuYgQ/pKvVMxA/6/iDygvWEt
	teqBd5Gm35eodBpWlDX8DjMl3R6z1mBPVcHiMFs1/Nv1Fm+o0RVquHvn9A2yaEH/KnS6AjfsXYP
	Leny6EeKtCXCk0aVoFHFGoGWfJJTIT2gF3CzY7kkbQG5sNv+paC0yFRLy22Kcufl1fAYPzODO5K
	udfsWkKOp+PMndcFnUYQo1EW7IbennZ53bv+I3k3W42xESMm9QyQczlFMHf1tnn5Sb89CHgei96
	nOYgjKuvC9GV98vGQ6XEDM7cX9kJF5ippZERoauh/0ZYfBwy/6OyHFOZJyofga/L5FSmnEkN0H8
	alzDj5e5Uji+nH/CZHWN9hUvcu2WDmCHEI5H4fLoXb/oQPtt1QK5b6rcfmhUoZfYvlMTOTKgrye
	GNog9M+N/OsJJE4VHi8EnMSYYc8sjs42bVz+sCz2md3ZpZcuwquzZeLufrPY0m9pIrPGv
X-Received: by 2002:a17:903:38cc:b0:2e8:c331:fc30 with SMTP id d9443c01a7336-2f58cfe12f0mr29151865ad.69.1797768851761;
        Sun, 20 Dec 2026 04:14:11 -0800 (PST)
Received: from [127.0.1.1] (2001-b030-a81d-0a00-0000-0000-0082-0318.hinet-ip6.hinet.net. [2001:b030:a81d:a00::82:318])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a4ff7afsm24724275ad.35.2026.12.20.04.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:14:11 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Sun, 20 Dec 2026 04:13:26 -0800
Subject: [RFC PATCH v3 2/2] io_uring/net: allow filtering on BIND address
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>,
    Pavel Begunkov <asml.silence@gmail.com>,
    linux-api@vger.kernel.org,
    Christian Brauner <brauner@kernel.org>,
    bpf@vger.kernel.org,
    Shouvik Kar <auxcorelabs@gmail.com>
Message-Id: <179776880694.62062.3630424857958159179@gmail.com>
In-Reply-To: <179776880693.62062.447167484027149051@gmail.com>
References: <179776880693.62062.447167484027149051@gmail.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list

BIND keeps the local sockaddr in req->async_data. Populate the shared
request-only sockaddr filter context for it.

The context describes the supplied sockaddr family, ADDR_PRESENT and
addr_len; port/address are parsed only for AF_INET/AF_INET6 when the
length covers the layout. BIND has no valid address-less form:
requests with ADDR_PRESENT clear should be rejected, and AF_UNSPEC
with ADDR_PRESENT set must still be rejected as an unknown family
rather than reading zero port/address as a wildcard.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 io_uring/net.c   | 8 ++++++++
 io_uring/net.h   | 6 ++++++
 io_uring/opdef.c | 2 ++
 3 files changed, 16 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 9eda136b6..0c515c56c 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1855,6 +1855,14 @@ void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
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
index 5e9527109..4da751388 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -48,6 +48,7 @@ int io_socket(struct io_kiocb *req, unsigned int issue_flags);
 void io_socket_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 
 int io_connect_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_connect(struct io_kiocb *req, unsigned int issue_flags);
@@ -82,4 +83,9 @@ static inline void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx,
 {
 }
 
+static inline void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx,
+					struct io_kiocb *req)
+{
+}
+
 #endif
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index 0d0bcda56..99650b4d8 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -511,9 +511,11 @@ const struct io_issue_def io_issue_defs[] = {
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

