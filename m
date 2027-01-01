Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833832;
	b=DQHYshYbVk8uZHTk4Sv8LZt/QXlGfB6/D1Q6xzVW5LDmeEWx3jvjiP6NEha5gljsxz/R
	 RA8dP/wupGixgqkBYeBpUR527Dsm8qMK9Upe69ai5iNDFra4/hXllvqa/NVhcL1H/KC0w
	 mBnL6S3F2EIx96276l0RCPsganujbpp61WnhlKyAf+Zw61NRZpqgWA6RFfTWszcK2oWAI
	 ra/STRmcmTKH+rwjdMZXEangHKaqgGIKcF023/Kr+MDcfah7fbsE94KClEZkfcuyUnWC9
	 YfQKEhP56mjhrdhVAlHmtgnDHer4rm9hFqQl9d8GM3HqP0YgJTg2RRcE1MBrNxXeNKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XM22ZCqgOdPvF2BGASWQC/LBx7dzvOEV0fkju5sOhFo=;
	b=mIc5oiL2g/9FdL9UVQ9eHR5dW7jzqf91AODS9QHslzM7cb6MH8eqQofceZt8a9FqQEFO
	 JoUPZRW9vh82N20gqSd4s28WKloJtDxeEYptYRpDoxRlVteflVZ9Dr129uldlcdpbi/7u
	 xTKQ/g1Sdi6ysEenUap6G9a2kPfhtEC8wFhJO/aYXz+PhHzGxJeTOjRakC7+9Nndhkb6M
	 FnuqJv4uIeuNBrnoFlsQmm3R6Ql1CsXWAQIMgK6AbcUwVzGCB7xN66k5ghEtRPTFhsr7C
	 UbqNib1IATuqTfGllJcbFxFVY6x7oO+/QZGgcXhfptaIji7jjFVEAU7DisxiJmB3Gvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fqFToUCh;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46B15606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46B15606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=fqFToUCh
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-720bbdbdbfbso4931943eaf.3
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833831; x=1799438631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XM22ZCqgOdPvF2BGASWQC/LBx7dzvOEV0fkju5sOhFo=;
        b=fqFToUChTVJd8g4w0JGIGaQDi75mdfZwVvrLTVSTDNawoelaXafsnaJJDq30HIo8e5
         Z19MpePzJBouORU5e+MrkWyE3yHJYEIuV+8iV8YSuq9+757xd1e0r0OxQFHu1zbDMA19
         uHascRVeffruAkMUN5r430ihyGQNL/esjrGNANy6SZhlAE8mIKkvWkUlJoI27/SbOBQY
         FfhmEG6WZ7Q2GIm0POoZ9kCp/Uu7Zioh7TWSqjnsNqMAv3EAp6/bJIlbCIXah1Hk5rCa
         xjIGI/60MqucrIQ8VoOvvDMxvLTsunz5hkxxAwXkvTi7NSOyRbnOaKzAibWKOb3JJ6+3
         i0aA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833831; x=1799438631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XM22ZCqgOdPvF2BGASWQC/LBx7dzvOEV0fkju5sOhFo=;
        b=BpfpJEzO6BSBmTS640BHLp9p5FMW0izxmxu19acZ9wS5KtK8b8Ma8YXymXudfGMiN4
         pfQJgxhiY/KAHZRZEdnHQ7+aodaAZwTbvY8kls8p3KZWoYggArtoPp/dsn/uxHfzhoRl
         6Y0pm7S67yH12k0MW5tAmFkZibFkosi8HmKO0onX+sftb4+xIi7gzgGV6RPxTLQSDVt2
         W42M0jJ14gQmRLGrM4/KVMmG0Ge7PWUB8r+jHVx/4OckACxHerFhXxo98iWjCNAPSWxU
         w3Te76NTZxAd713hbXJgSZLozuJj+DhPO1kKaR5nfJ9AujohHGLsiOe7rfCM15NdrA1V
         L9lg==
X-Gm-Message-State: AB4q+uEjxGueFt9Js7Mx2RN1lRbG6wS22cfe5ePoTH4MOGMau098DOif
	/U9PqnhzWLrhqrDec5EzIFMPFkFkXoiTC2OzX9v0xPrgdeyEzaEFfzk7NuJMbBnh+8z4RksfyCL
	CtmHS3MU=
X-Gm-Gg: AZFdTZdVjRCo+NbDIRVt7OCuhkVENZNVvMnz/1KQvghTzRzCO0GIbSVIDZY0mCy20+g
	z13XnLjNFBmBD8QN0E7hX3UZwqux0fMy28+aj2yEV3+glXnXLei0OP2724Yvs1J+Ps26jQIksD1
	6z67R5VLOt9RLdjXGzzlLFQZNnlqIjFcGJEDQQzLDZoXNPbchymRAJAvPXvn2K4dRn7NBzRy4Xi
	Gd+iBUom4oH7e4h9BD/DYmzw52crcbtPxR19d4QYBNsr+BiHOJ72w7GcirglI+7U8UDo6kE64vS
	rjFSwjYmfwMYJJUyyInvI2G0wO/NbxqfQLQLIQ2Kx2N+BvxUxayhXfhKHrW+oTO9WJA4Skm//f+
	8vGDX5wRyDFVTubrnF+q8/6QFNy8Eh6NIOvETe+mnWGWTLRxJynhYQqE331C/IdCQGRolsZ92yY
	TKbWE2NbykitxUFiIQSe3snYsFYRCn6cfNiGlV5A8OkHX+DLwllI201SJdoLLGCA4peCPVi1OUb
	evJ6bm1MJINUTtLEbs1zdwCkYY8yRD5T4CmBwv73KFG6bzC6bR70EFt6cpBbsGb95FmGU7TPtTA
	KATE24MB+gKSOdr4U4mdN/DKGWDqBonz0brBusR+DaL3zbW3ODjmY1MHX/NvHzFBcqB5apPpCOm
	7RJ3Qostlq/EwXtSsVeU4+srRKVEssNkV0vH8T++FpN+pfhrDM82eehEotw==
X-Received: by 2002:a05:6820:200a:b0:738:8679:446e with SMTP id 006d021491bc7-73abcd6301dmr24335610eaf.4.1798833831217;
        Fri, 01 Jan 2027 12:03:51 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:49 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 04/13] io_uring/msg_ring: reject CQE32 flag pass-through to normal rings
Date: Fri,  1 Jan 2027 20:03:31 +0000
Message-ID: <20270101200340.2877106-5-axboe@kernel.dk>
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

From: Melbin K Mathew <mlbnkm1@gmail.com>

Commit 15cd3ccf9b179f0f76948d0901be3b15028bc768 upstream.

IORING_OP_MSG_RING with IORING_MSG_RING_FLAGS_PASS allows a sender to
pass completion flags through sqe->file_index. If the sender sets
IORING_CQE_F_32 in file_index, the target-side completion path treats it
as a 32b CQE and writes big_cqe[0] and big_cqe[1] into the CQ ring
regardless of whether the target ring was created with
IORING_SETUP_CQE32 or IORING_SETUP_CQE_MIXED.

On a normal 16b CQE ring, this writes 16 extra bytes (two u64 big_cqe
fields) into the next CQE slot in the ring buffer. As the receiving ring
doesn't understand 32b CQEs, this is incorrect and they should be
rejected.

Fixes: cbeb47a7b5f0 ("io_uring/msg_ring: Pass custom flags to the cqe")
Signed-off-by: Melbin K Mathew <mlbnkm1@gmail.com>
Link: https://patch.msgid.link/20260701081145.196730-1-mlbnkm1@gmail.com
[axboe: edit commit message]
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.18 does not have commit bcd4c95737d1, io_msg_remote_post()
still returns an error there, keep passing that on]
---
 io_uring/msg_ring.c | 34 +++++++++++++++++++++++++++-------
 1 file changed, 27 insertions(+), 7 deletions(-)

diff --git a/io_uring/msg_ring.c b/io_uring/msg_ring.c
index 87b4d306cf1b..fc75acadbf20 100644
--- a/io_uring/msg_ring.c
+++ b/io_uring/msg_ring.c
@@ -98,19 +98,38 @@ static int io_msg_remote_post(struct io_ring_ctx *ctx, struct io_kiocb *req,
 	return 0;
 }
 
+static int io_msg_ring_cqe_flags(struct io_ring_ctx *target_ctx,
+				 const struct io_msg *msg, u32 *flags)
+{
+	*flags = 0;
+
+	if (!(msg->flags & IORING_MSG_RING_FLAGS_PASS))
+		return 0;
+
+	*flags = msg->cqe_flags;
+	if ((*flags & IORING_CQE_F_32) &&
+	    !(target_ctx->flags & (IORING_SETUP_CQE32 |
+				   IORING_SETUP_CQE_MIXED)))
+		return -EINVAL;
+
+	return 0;
+}
+
 static int io_msg_data_remote(struct io_ring_ctx *target_ctx,
 			      struct io_msg *msg)
 {
 	struct io_kiocb *target;
-	u32 flags = 0;
+	u32 flags;
+	int ret;
 
-	target = kmem_cache_alloc(req_cachep, GFP_KERNEL | __GFP_NOWARN | __GFP_ZERO)  ;
+	ret = io_msg_ring_cqe_flags(target_ctx, msg, &flags);
+	if (ret)
+		return ret;
+
+	target = kmem_cache_alloc(req_cachep, GFP_KERNEL | __GFP_NOWARN | __GFP_ZERO);
 	if (unlikely(!target))
 		return -ENOMEM;
 
-	if (msg->flags & IORING_MSG_RING_FLAGS_PASS)
-		flags = msg->cqe_flags;
-
 	return io_msg_remote_post(target_ctx, target, msg->len, flags,
 					msg->user_data);
 }
@@ -135,8 +154,9 @@ static int __io_msg_ring_data(struct io_ring_ctx *target_ctx,
 	if (io_msg_need_remote(target_ctx))
 		return io_msg_data_remote(target_ctx, msg);
 
-	if (msg->flags & IORING_MSG_RING_FLAGS_PASS)
-		flags = msg->cqe_flags;
+	ret = io_msg_ring_cqe_flags(target_ctx, msg, &flags);
+	if (ret)
+		return ret;
 
 	ret = -EOVERFLOW;
 	if (target_ctx->flags & IORING_SETUP_IOPOLL) {
-- 
2.55.0

