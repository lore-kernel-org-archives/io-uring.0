Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199439;
	b=NyUXyt1EPu1u6+Voz8kJ8tyux0rV8SgeDty0SYiccu95vGcih2bQfo/B1ZYfWWGN2u8b
	 2V276TwcG7ozDFRqGwuMij2JGKx3NrjIK7K7KE5WQ82O6qpQ/T+BXr/E5ilHFN5tiAf9u
	 eFvO4EEeZ4w5iJcZ6NJoaQRVCJ11XgU1BaeAUOXxeagdsZ9K6x3S7AhAz2O7fHoYxWzLg
	 rEvjJaokYBelF6C7071UrRL2VSsHhIxFoiFavyFmqseJOGBFG6NwfqrAK62h91dn94Dk0
	 kWXuGEdxFvHs6sukd2LoJkswl/0oDK1L1lltZT/TfDFSZP9rr2V2ykgZC9N/zdu3Cew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/gMm5iqe8CmngnV9blYCAe6WpHGJ1yUpBLv77u/GcXs=;
	b=dnCGrCq7XBJ8+YS5bP5vS/IdjQ+vrRAB72rXo/eR+LqCZDIvZxoRGjMDAthdGKHAp/RU
	 xuwxAxTqq16WbbLwxG2rg1PkXq7n8BhgAXzOZ/NDj4zPQe/Wc79WjtA/HlI+6P+4PQSJM
	 KlbOShv3GbCVFWfl1j08HYXhigZqfyzeO8kjh5O3bGAEirWn0TxQsJS+nhTUdxotzbNBr
	 aVsaAYkSfeUgNjY6Fz07cOJYCNZgNbXFA2gPZycGY/nKTRmGy6VfTYbrsOLMauAMwsVu/
	 2i83MtsjqMNQy3/WUt9b+Q7N8EhRGLgNI4gDs1H6jgfJ74hbETdnhzOJglP3A7vGkbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JZeA+C8A;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA47606A32D
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CA47606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JZeA+C8A
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-70bf1671c21so1507025eaf.1
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199438; x=1797804238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/gMm5iqe8CmngnV9blYCAe6WpHGJ1yUpBLv77u/GcXs=;
        b=JZeA+C8ABjk2/GHWEUmkM1VGrS/PpQOREdOXcNvl+01rPgotQjOULt+kezzzyJbYm1
         QWtvlayqWeEY5SO16CXPb6Es1nmhLq8TrjeplLO7oEQjjYJmc5mVLTEMGgjdVk+PT8u8
         NBmAgzhjx4ccJsQ1yy1Q2aO2pBgFsBwyPOiQ8QIT6mTTbkWbrxAuqX3+Az/P4RgREzJs
         iKti5/S9BNRp3zQh+2Cxro2+i3mM2A0DUgMp30Ld9BhER0vaTBj1cyCdVNQDDDxpV4m/
         +IMj8vOMMzOdQvuhlA2IAl4O+rdTRHTnUGylzv+3S3J9QnUGZlLq5lzWX1iCNwp8m3XC
         E4Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199438; x=1797804238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/gMm5iqe8CmngnV9blYCAe6WpHGJ1yUpBLv77u/GcXs=;
        b=0CYsiNxg4RxsDEYPSDOl+BH28C0aheXJZtmre0F7IagKkltvtK3ixKVgFPlaj0eI23
         Q8Hc2gqFF+pV8qrAGMzCEhDU3Zsfhzl+7+W/uUm7IUfUNClIw4ZAt6YPzcc4pS5PMY6Z
         a0CCXUNm55us7qklZZfW+BTSmAxt8dH0zHGawiodGbda86hknQGNZL8Q7ocLA+oqATTk
         HADIacwzb1g5QJg3t5qq9HfUKcZTZe5QGAuidXzEp2k5JuXFy5NhVmRwUqe/JcL50Omv
         gP6omovIeMbB6yKf2NgeywBW371fjBMnCVGQMmYKYBZg9mrpMDZO15ulDbWXXj7RzG2L
         PXjw==
X-Gm-Message-State: APuU4Z+hanbgqbRAmoPbxcdssoUStLmO3M8b3675i2N5aVYubYdS4z92
	nchSy7W8UVpv84RnN+k6BOBKMFRZtLdm6bD7iml5ugjvhyAmZw6GyST1SaP/oyT64sWJmEbam4p
	PkjYMmBc=
X-Gm-Gg: AZFdTZfRZ5eEGjdwxYgPbPpwcniYwznOy8QKmQo/fbQmXyzHRr86kiEEbOoWnCGDYFv
	RrGrW33Mqxg1MRKx6zi17MMFA2wZlwJpZ8epNstY9M6707xrmUGL8Njs0AUc1wy3InfT6MkQ7ZF
	LHdUXc/osxcbJ9ud8ABSjjJaQxNYWcmqoPpMzaG/WI/Mxm1Os3hJkcv3LuGd8FLC/k/qe3xH314
	LEL9D+9vlF6by2HJ5BlgE3dSDWLdYFwwPfK0A4cNkoyW9/x+dZe7mIwW0KDJErerC6l3s4TvkxG
	VsBSoVVMkkZ324+DsSPm5Y8qC+sn7gb6UYEciR+aIKhldsS3ig0TzQ0nU0tH82dmP3faYtHreKe
	GmPK/0Rj8rCOc3kltTQXAmxFLFxBtbCyViFVtnH3wRQAT8Mx8lKnmOqE+phU69PARQiwq/0/I8b
	wUVv9ZdpyRt9q7Hi0W8H3yMCrFr6wGC+RiasBV9pl+y4kqbU/2YPgY6cESQjdzdy05iFQjlqHT3
	HJaWCoDUnqqFIKmbOdI5x50g6lqxt/ttwIxPv2zElkmRx7rfKjAyls26YVuKlVgYjxWF8XzErxj
	1+1vtJCioGGzBNQEtM7QNLIAo4wBZ1oNKlo5sf/JKbmGF2hTE8YoyLlf2oRHdeq5zVn7UlJNSqJ
	8FTCULvcImTTTw91bFWe56S+KJR14f9bGxq7mawgED3zRIQlFdAInbEfXWA==
X-Received: by 2002:a05:6820:828:b0:717:866:abde with SMTP id 006d021491bc7-71c5fc70425mr5373614eaf.50.1797199438193;
        Sun, 13 Dec 2026 14:03:58 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc3fa77sm5871865eaf.10.2026.12.13.14.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:57 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 1/4] io_uring/bpf-ops: only let the registering link unregister
Date: Sun, 13 Dec 2026 22:03:51 +0000
Message-ID: <20261213220354.2621924-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220354.2621924-1-axboe@kernel.dk>
References: <20261213220354.2621924-1-axboe@kernel.dk>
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

Commit bdaa32b0ed9d832ef27486d3ddd6599503003c0e upstream.

A struct_ops link stays attached to its map after the ring it was
registered with has gone away, as ring teardown only clears ops->priv.
The BPF core doesn't stop a second link from being created for the same
map, and bpf_io_reg() looks up ops->ring_fd again each time. If the fd
number has been reused for a new ring by then, the map gets registered
with that ring through the new link.

Store the registering link in the ops, and let bpf_io_unreg() only undo
a registration that was made by the link it's called for. Registrations
that aren't link based pass in a NULL link for both, and ring teardown
still ejects unconditionally.

Cc: stable@vger.kernel.org
Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")
Reported-and-Tested-by: Tuan Phong <phongforwork06@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/bpf-ops.c | 9 +++++++--
 io_uring/bpf-ops.h | 4 ++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index dfa93144b090..419a515a3a0d 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -180,7 +180,8 @@ static int bpf_io_init_member(const struct btf_type *t,
 	return 0;
 }
 
-static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops)
+static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops,
+			  struct bpf_link *link)
 {
 	if (ctx->flags & (IORING_SETUP_SQPOLL | IORING_SETUP_IOPOLL))
 		return -EOPNOTSUPP;
@@ -195,6 +196,7 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops)
 		return -EINVAL;
 
 	ops->priv = ctx;
+	ops->link = link;
 	ctx->bpf_ops = ops;
 	ctx->loop_step = ops->loop_step;
 	return 0;
@@ -214,7 +216,7 @@ static int bpf_io_reg(void *kdata, struct bpf_link *link)
 
 	scoped_guard(mutex, &io_bpf_ctrl_mutex) {
 		guard(mutex)(&ctx->uring_lock);
-		ret = io_install_bpf(ctx, ops);
+		ret = io_install_bpf(ctx, ops, link);
 	}
 
 	fput(file);
@@ -231,6 +233,7 @@ static void io_eject_bpf(struct io_ring_ctx *ctx)
 		return;
 
 	ops->priv = NULL;
+	ops->link = NULL;
 	ctx->bpf_ops = NULL;
 	ctx->loop_step = NULL;
 }
@@ -241,6 +244,8 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 	struct io_ring_ctx *ctx;
 
 	guard(mutex)(&io_bpf_ctrl_mutex);
+	if (ops->link != link)
+		return;
 	ctx = ops->priv;
 	if (ctx) {
 		guard(mutex)(&ctx->uring_lock);
diff --git a/io_uring/bpf-ops.h b/io_uring/bpf-ops.h
index 0b6d7894915e..0e27927ac860 100644
--- a/io_uring/bpf-ops.h
+++ b/io_uring/bpf-ops.h
@@ -10,11 +10,15 @@ enum {
 	IOU_REGION_SQ,
 };
 
+struct bpf_link;
+
 struct io_uring_bpf_ops {
 	int (*loop_step)(struct iou_ctx *, struct iou_loop_params *lp);
 
 	__u32 ring_fd;
 	void *priv;
+	/* link that made the registration in ->priv, NULL if not link based */
+	struct bpf_link *link;
 };
 
 #ifdef CONFIG_IO_URING_BPF_OPS
-- 
2.55.0

