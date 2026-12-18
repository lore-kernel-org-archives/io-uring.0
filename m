Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592833;
	b=Mmb6TaDEBWAbNHbZDKfPGw3GaEGZuNPlKhA7ZGdqdfwbjKuUPkB5Pj7hKHrsJf2MY4Zs
	 mO4E8GdDficBDtG99bUdWtxCo1CQYtQm2HLUsfIUf5XRvTar7ol3U9LNQpRhNmwcrprjv
	 nJr4H0XjqYh/k4yR667ELZd+1oaoK80ib8Ov5X2Bv+05yOi1EPoDJ6RiFuykitcC/07Bz
	 3O2oWYUlbAeY5BVGNTxs4wvG0WKb2uIYQs7rzIsVxDJytsDclBRt0o3Lhn4G8CP3LhTFj
	 wcOSm1aRUyc4HoH3kcjM2+gFMKrV1lOBZayO4nL3Na93IUdLk154JQe71KhoHFP7uqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592833;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=Or+desQtgrLx+raTWvHz0eeoaRiiRvoIG55M+jtpZ3A=;
	b=S/ahhJns+CzZHtYE6QnSbPw5zrD8R9VgHmy7LxdZ/2aPYxuEknrLxt5650+KGnETf1bN
	 d2CRN0wQgyU2zB428QD7vlA7SV6C5mwzsEk3acdqBu3hIpNQ361KglYvukmsyb+RKyXHY
	 ESYSK0W3Fqw6k/RJamr7KMtBJcaH/fPwX1D6NaXfSu5qTwbVUheXkQNmklSRUWkA6U/Er
	 S6O8USpwDkXbENfKLsLTTkRGAMOrYVtZPDuo1KXJ9MRokDbSZNLvsc0HnAy3LHwM9sa1B
	 QehqG+kUW4dOsZT4f9eDpu3cXpQdaSDlyBxq+UG9WHX/FZI2EaS2TFXoRi+j1Sftkrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfHe8hjI;
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B813C606A332
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 11:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B813C606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vfHe8hjI
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso1091916eec.1
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 03:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797592832; x=1798197632; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Or+desQtgrLx+raTWvHz0eeoaRiiRvoIG55M+jtpZ3A=;
        b=vfHe8hjISdVpfxfkKfpWNrIbFmjww3OK7l0+37cYI77zxwt3yTcMh+tIi4hR5rPp7V
         T+2vV7XfZ+VGwrL7z3btf196ER11SBwQslcTy7VCItIX1HZKuMZz/Za6jSeVdynQ3sFR
         VgmN/l9rKvbUlIl58jV0M0qI5RxmTvVy8XI9cHzbCsnmdNF8VyDjAUkmAQOciJVhnOYc
         O/BHFyyDGSwqnJh6DUrePmsiaUKQyHH8yBbr8ix0wRrxYDU5kK6a+ot2KClj/4ct9UCX
         8xZEFqMZ+D3xB0KhovmtwO8WfRllHc9VO+LL8VX+Qix9Y2YEud0qjqrj1LOjPXeCmauy
         Bu3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592832; x=1798197632;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Or+desQtgrLx+raTWvHz0eeoaRiiRvoIG55M+jtpZ3A=;
        b=MRjbtk/TflNStjaUusuArFhSzr/womaFwbHQYcGzaAbK2lr01lgR4yCNPgrNTj6Ti0
         cgr81JL68Uvq42VRs9rH6fEhUfLuhqKLuTPeO+J0FBD0A8YYKBEFGoZZIy372VgJ3KGp
         3fZByredtqPsBKJlM6flfI+r226LNQ+2eJXwftWmSF4rv82y8Vs9YpOC/XXGWvtoBNs8
         QZp5tTH+8L3R0+AMb4YmeXQdoeX3yBrAtfUYZiLefZAAVReCYp5R/iJSFaf8mmGIzf5Z
         /kqvFkwsH3P/7+xd9eeJDQfFrL6DfZGgFZzx7jryWbCB9dcrZPChG+aB21CwiyH75q29
         7H1A==
X-Gm-Message-State: AB4q+uGt41ZvhbAaCrszSd9OdPdIwPGNl4Su9mKld7Pv1s6g+14NVyLs
	kbXEblMfWb3thhR12MzmCfydzIY7btGlpSkteAYAXAMR8lWUPyzyHdkfJDzaN4NP2e2p0DbCrtU
	=
X-Gm-Gg: AZFdTZfsGYFyTCCqQQ5bWyjJHf6AeFjRUDHa+r/KkYJQqbhhfId4/pI+UjjFAFqt/MZ
	ZhkFbJWAVVZtV9qw7BuSNPdgUby2CtcfvQ5uH1uM7YWB8i+2R/6ScD34aKp0Ha+5ls3teF2tiy8
	UnC7S6/S2F9jV1tIMBCba83GsmHykYH4RB1aWkZll6uoc6ApBOB9zKKmOTq0NpP1JKc8TI+R4CX
	kgQOMmK6eF5OHrpADruq/Ccq5hpyfOdO2W3oNV1ruPq3PWyJju8L9mhzoW/3SQIS39D1Csh8qGE
	GL9s6ZX4Q/+aC8LXlJgE2mxXwPLTJCuFTDquxZiq9ioO/Ilq+R1tBfkA1QiWLT8HdxhN/yptSzC
	IIM9DbA7cRYN35E13OKnZ8yoY/7qR1ryZbzP93L8txPbZJVTjrm1o09vI9FVzJ/BDVw5szIN6w1
	BCtHkel1FsCfMpMBU3Rdb/c5FgAj7VUwCWA+5AJSJi+7sBVQEmZ17gad9v9diiUnsEVr6nj5qbL
	7CVd86u4hXgNxOWZk/TORFUgu+UJoVUuCzvuIyeV56amJvrW0s9xEYBmakebOGzOa5pibe8mCO9
	cT+htmg3KgYadNDaUjgX8++4kYeypcpQMJjRjuEH92P58dAvjqGsBwFkF0NAApBV2lvG/k5jsN/
	sm5LYu1i71DBdvwstVPCHpveHxnr3kCk=
X-Received: by 2002:a05:7300:2d08:b0:38a:4c47:fecc with SMTP id 5a478bee46e88-38a725c88ffmr6273688eec.14.1797592831634;
        Fri, 18 Dec 2026 03:20:31 -0800 (PST)
Received: from [127.0.1.1] ([108.181.5.105])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm25164677c88.9.2026.12.18.03.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:20:31 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Fri, 18 Dec 2026 03:11:16 -0800
Subject: [RFC PATCH v2 2/2] io_uring/net: allow filtering on BIND address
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
Message-Id: <20261218-b4-io-uring-sendmsg-bind-v2-2-8846c0e6e83c@gmail.com>
References: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

BIND keeps the local sockaddr in req->async_data. Populate the shared
sockaddr filter context using the socket's address family rather than
the family field in the user sockaddr. This exposes the address and port
even when the user supplies AF_UNSPEC (accepted by __inet_bind with
INADDR_ANY) or when an IPv4 raw socket ignores the sockaddr family.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 io_uring/net.c   | 8 ++++++++
 io_uring/net.h   | 6 ++++++
 io_uring/opdef.c | 2 ++
 3 files changed, 16 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index bac11857d..e306cecb8 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1920,6 +1920,14 @@ void io_send_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
 				     iomsg->msg.msg_namelen, false);
 }
 
+void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+{
+	struct io_bind *bind = io_kiocb_to_cmd(req, struct io_bind);
+	struct sockaddr_storage *ss = req->async_data;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->bind, req, ss, bind->addr_len, true);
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

