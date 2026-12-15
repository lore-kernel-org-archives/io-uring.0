Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332710;
	b=Qlt6N1l90THJHgshpsqC09ItWlF8WlfVxyGtPM0o7CLXsURrPC53Xp2c79lr3dLmwlDM
	 afIO26jJ03qf9LB58IwFZad0D4z35jkWtDyxkxkMYRc69/s5ibMaay/9JlNLEnfWAcl8e
	 14tyZyqkQyF3xWH/q3zap97XC5Of91GtI0vfKzye2LQSRwJC0BD3L9cNeL1BXsskiWvNg
	 EJl6mYkhS9dfox685bB1izdaJVqzMrK/JN/yh1weGE+wq6d9noncXxdOR6DYRmy6jrmC3
	 SMqOZAoZ8RI4utIwEXxCZf0/WUDhAXezCwKujQBKr9HKh21GpsI494vgzdLLlpLqFeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=8oSCiSR00iIYywx5URYm8f69HL/7yx3wCrQcz/Eugks=;
	b=HRzNJtC40YvYuPddTAn/DC3zWLX5GOk44b7wTg4PDSQ8eLIBI+l9qlHe5byeMA+vjJ/Q
	 70EHfvi+vjSBi/KlzPQrHWB4lVY6Ka+C6d+na4ZOIET4dK87Ujejo6gugUzcUBLqYNg1b
	 Mp5F69rx6vtscfPHpqfQaQfhDZqzhnjZSe1BTd2O8Yh+xUC08jnb28IhEmBtLSF75SY3J
	 DsqcyOpyN02X4IJP1Le64vXs6KnwlJv02KJI0s8TfJDmZu2Ila8h8dGJSYYo97p8DQ8gU
	 L2lGxbpWpw/DegbCx5eiRKrqE1TZsMLpDyPNrRsyWWCdFz+DTsrY2f597fBV2ikhJMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4w1deoA;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EDD7606A689
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 11:05:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EDD7606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C4w1deoA
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so129397eec.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 03:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797332709; x=1797937509; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8oSCiSR00iIYywx5URYm8f69HL/7yx3wCrQcz/Eugks=;
        b=C4w1deoAEkIbgyUaH2fXxzbNcv0Zhjzb271BxfaKchOA8+/4jpodbaDqmBfMEngUAj
         0R42wRgCNNApsuLNCY22OoyT+jgLFvkr37p5LOJE4l/wqv61iTfhVAC2qR/1pGjqjuvY
         ovLK+igb90+WvmMx+R54i3/owup+SzVK1ZTWnXGFIhlMP883ffCrqCk/k/FEYap3rSIl
         oa7rsrw6r132IMfZsmUPUGs85MPA14pP4NzzHNNizogOyeIpRJTeoQ4Trbbmihoy2noP
         pHDhqCaqnHY0wwkD1RuZOFXbPUN2aSYBKVMLTaLeacQF20mlLnZ5YvI8c04o8h+0tYox
         k2kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332709; x=1797937509;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8oSCiSR00iIYywx5URYm8f69HL/7yx3wCrQcz/Eugks=;
        b=YnZP5Nn7w/+s5PHCLbiHawXJVJ9YUWGvfrMQ7WC8jqqebJ8LJ6xmHVe2psIXUpk4CI
         xO4rlVrMVZrGgbknnePN0FfEWWcX3wdzL5jjAN6SSfGCsK2f6ykKLZsNituJIQvoMXWJ
         IzCuDa6lvAaBVuRDae0kBGTmqgS/qH6dieel20JnMocMddfLlTde1mjxpDtE48L4idIw
         rqSRYryBCZK/4zffUFPdzxsQepPTNxOtGc0aUmIEuzjunLeS3f7a1UM7CSJTp1PF+l4h
         ssFSDZN1cfhExOWpkcHUyKnmLf/qQ4a6oSwS8kpI+yL5i290FIv9ASPJj5j6qbHvNvNc
         tI2w==
X-Gm-Message-State: AB4q+uHAhyNy6VW9kJmGtkCtX80xkR+mYCaatKcMc47pZGmxmrBsFgI5
	Q3Lsx/zexkZzs4wsi+elkQWBxQhaABI5Fdd9yLRUzTcg85+z/84aaJrP
X-Gm-Gg: AZFdTZdn4tQR77HdWw+T5zhyPOpK5VqpX/6ZYwnE0ElZsiAuKTlnj359zPIe9g6LHa2
	rJl48vTW7HTlgaxYb58Fw18jmXagaoFGFFm8k8n+695t8gy6toxKryP6nNP50kpPVS+YW5AudbP
	3EePA87I4/BGyZTNr/ddT+jLJEaUVkkzub8Lja0fiOr3vITSUkQLw6OHT9Co9k8Rchzj8Vi9gzn
	eNqGfgjakvt5beKXH0AlodXaaxoS92FjSvFTPhB1fUXCu9Va4q5/+EHWqUOSeg7hLmjPvaOUMY3
	QX7fbH/KBwrbTj5vakA2F3yIORWM+icJZeL4bqW5lItCd1+kFu9CCWAMD/DNGEktgJaQoBmsvxz
	gVP6xTSBn+4OrtRPEql72kcFlYJTmyLhgRVQ+JTHc0qPo3sWOaClk7uxR871MuqyWeJbrptM0O8
	lIL3GrSwDD+lvCjburMkCyA7uP+1Tku/nk7ro6DuFcStbzKrQ36shCk5YBD5y3aNMuElC0q1MyO
	+YZjY4uXpO0g02fXP6Ke4aUB2jazblKzlRj3mOJ0xCIsQKiF406YT73LqatGvndNYCTCCIJzRw3
	3KKCYoHtw5dSi3HmEhZzdn2wKy43bTLHY3QYud3kos3r9S73/VXrVI5HAaI0t2WE
X-Received: by 2002:a05:7300:80d6:b0:386:a816:ca16 with SMTP id 5a478bee46e88-389fc93a7d3mr12824772eec.15.1797332709171;
        Tue, 15 Dec 2026 03:05:09 -0800 (PST)
Received: from [127.0.1.1] ([108.181.4.107])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm3394741c88.2.2026.12.15.03.05.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:05:08 -0800 (PST)
From: Zixin Wang <w1355457260@gmail.com>
Date: Tue, 15 Dec 2026 03:03:57 -0800
Subject: [RFC PATCH 2/3] io_uring/net: allow filtering on SENDMSG
 destination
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
Message-Id: <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
To: io-uring@vger.kernel.org
Cc: Jens Axboe <axboe@kernel.dk>, Pavel Begunkov <asml.silence@gmail.com>, 
 linux-api@vger.kernel.org, Christian Brauner <brauner@kernel.org>, 
 bpf@vger.kernel.org, Shouvik Kar <auxcorelabs@gmail.com>
X-Mailer: b4 0.15.2

SENDMSG and SENDMSG_ZC can pass a destination address in msg_name, which
means a filter that only constrains CONNECT destinations can be bypassed
by sending through an unconnected socket. Expose the destination in the
BPF filter context using the shared sockaddr layout.

If no msg_name is supplied, the context is left zeroed, as the request
targets whatever the socket is already connected to.

Signed-off-by: Zixin Wang <w1355457260@gmail.com>
---
 include/uapi/linux/io_uring/bpf_filter.h |  6 ++++++
 io_uring/net.c                           | 15 +++++++++++++++
 io_uring/net.h                           |  6 ++++++
 io_uring/opdef.c                         |  4 ++++
 4 files changed, 31 insertions(+)

diff --git a/include/uapi/linux/io_uring/bpf_filter.h b/include/uapi/linux/io_uring/bpf_filter.h
index 913c3bd9b..875ae1c36 100644
--- a/include/uapi/linux/io_uring/bpf_filter.h
+++ b/include/uapi/linux/io_uring/bpf_filter.h
@@ -48,6 +48,12 @@ struct io_uring_bpf_ctx {
 		} open;
 		/* CONNECT destination address */
 		struct io_uring_bpf_sockaddr connect;
+		/*
+		 * SENDMSG/SENDMSG_ZC destination address. If no msg_name was
+		 * supplied, the context is zeroed and the destination is the
+		 * socket's already connected peer.
+		 */
+		struct io_uring_bpf_sockaddr sendmsg;
 	};
 };
 
diff --git a/io_uring/net.c b/io_uring/net.c
index a567ae42e..2c027708c 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1803,6 +1803,21 @@ void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req
 	io_populate_sockaddr_bpf_ctx(&bctx->connect, ss, conn->addr_len);
 }
 
+void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req)
+{
+	struct io_async_msghdr *iomsg = req->async_data;
+
+	/*
+	 * No msg_name means the destination is whatever the socket is
+	 * already connected to, which is not part of this request.
+	 */
+	if (!iomsg->msg.msg_name)
+		return;
+
+	io_populate_sockaddr_bpf_ctx(&bctx->sendmsg, &iomsg->addr,
+				     iomsg->msg.msg_namelen);
+}
+
 int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
 {
 	struct io_socket *sock = io_kiocb_to_cmd(req, struct io_socket);
diff --git a/io_uring/net.h b/io_uring/net.h
index 51fda715d..7a002cda2 100644
--- a/io_uring/net.h
+++ b/io_uring/net.h
@@ -47,6 +47,7 @@ int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_socket(struct io_kiocb *req, unsigned int issue_flags);
 void io_socket_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
+void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb *req);
 
 int io_connect_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe);
 int io_connect(struct io_kiocb *req, unsigned int issue_flags);
@@ -76,4 +77,9 @@ static inline void io_connect_bpf_populate(struct io_uring_bpf_ctx *bctx,
 {
 }
 
+static inline void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx,
+					   struct io_kiocb *req)
+{
+}
+
 #endif
diff --git a/io_uring/opdef.c b/io_uring/opdef.c
index cf3aa2242..ec91ce716 100644
--- a/io_uring/opdef.c
+++ b/io_uring/opdef.c
@@ -141,9 +141,11 @@ const struct io_issue_def io_issue_defs[] = {
 		.pollout		= 1,
 		.ioprio			= 1,
 #if defined(CONFIG_NET)
+		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, sendmsg),
 		.async_size		= sizeof(struct io_async_msghdr),
 		.prep			= io_sendmsg_prep,
 		.issue			= io_sendmsg,
+		.filter_populate	= io_sendmsg_bpf_populate,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif
@@ -443,9 +445,11 @@ const struct io_issue_def io_issue_defs[] = {
 		.pollout		= 1,
 		.ioprio			= 1,
 #if defined(CONFIG_NET)
+		.filter_pdu_size	= sizeof_field(struct io_uring_bpf_ctx, sendmsg),
 		.async_size		= sizeof(struct io_async_msghdr),
 		.prep			= io_send_zc_prep,
 		.issue			= io_sendmsg_zc,
+		.filter_populate	= io_sendmsg_bpf_populate,
 #else
 		.prep			= io_eopnotsupp_prep,
 #endif

-- 
2.56.1

