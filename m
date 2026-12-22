Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963422;
	b=gFQWsWDGocCI499zrMAkBkdZHXSYxyXwWdXZWUq5zvnYntFwrTwLZIA6SnICE0myQ0m2
	 uzGBpo7PU+hsZmhld3j7MGxhlfCEtHO0AaGjKksDRHgspOQ2Qpa8bANVHuM2+r2f4PSv/
	 gMFsyOKA/0kE+gVrBjLJ0r3vCl75HDEwBIY9LCrIA3nY4S+hOXt6h1I0gvZeczTXheIFv
	 6nBOu9vJ7JxXG3ZByKuhgzf/s1X4g4K3UZ1SEreLwxKnwav6lzO/JwmEAL9xnNvVjjaRB
	 GY1Y0gPzfDhjZKvwXlsjYy90v5A4w5NPa3CIkyGb74z0qivd2yNUQO0/2nuXzzsDaOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RpbyIVO6+qCKEYq+NxN5qeJxG+ytkorpKotZpsckIzA=;
	b=u1akxT5/kErepJN8rVMQhpNINSf69OXZ9WPwXzRl32Vhw8mkuAfIc1ejvEhyWZ8c5LNx
	 eFCyyTIwcxYtSHjcgh3kMHxl4WqNYl/HGrNFrNUz9HpVOpSX/6TsN8CtwT8vwI3IhKd9w
	 CFhVQfxVjtab57Tw8L+pr3zCrbr5nl4BDuT6K6ZsFG0fByjkbQoYrGVC+/oZDABOmWIsU
	 7thnvsn2FCGiYpgEbLi1yU5gjAAWpAvm/m861PnyddmgOnsEW78c329Fu5pXkMRi347kp
	 4Z/5NSSUaX0tI2ocf99b/il1P/SQ98s/i4Hlfnph3+yrepTG75NV23rP1u3nZwpb3QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOLHVBez;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0A99606A338
	for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 18:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0A99606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sOLHVBez
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55ece5e9717so13130911cf.1
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 10:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963420; x=1798568220; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RpbyIVO6+qCKEYq+NxN5qeJxG+ytkorpKotZpsckIzA=;
        b=sOLHVBezy+uJbm1Xo0bM+e3qwKsoeCSVDCtRI3OEgIiCFmcE/IDArjp//Lh2DkydmD
         vk5TkPkUDLCHzlH1jiDzEeced6My4R+FlgAlj2Wdt2VzFkvLF8eBE1Ipxryxz+u/bdyr
         I7nobRlcefJf2b3vQAD1MnwWcaX6GUGp+zeCota5uB+PDmtN0NNDEByNPtJDkcWlIGjQ
         gzu/cEAt8cbZDNvgNQoiMg365ESXdJIC56ZJ5AepbdljGQttMK882411XDF0cOaoTJ8B
         tka8PAX4iZnXBwB+1FhRZqgrC89Ob7I57ajAalEIccyIWTinvsf2tyn6J9LUcAPFIppu
         PN5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963420; x=1798568220;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RpbyIVO6+qCKEYq+NxN5qeJxG+ytkorpKotZpsckIzA=;
        b=mlfvs2iD9EutpVfCtE4cNCT2SxGcLJ5u37Q80sgEY1LhwFE6ldXUAAxR9jtImnYnEH
         Wa7q4a5HtC3H6rUPAprkjUJsVM2kvKKOL8iGItchWI9vWNEmjDUMrTrAjeMhfqm+9+GG
         pvQMigUaGjIm7KRQHzQmFEJ6hAoFTGDY96Ey84O5hwd6AN6HxP12/nbCUr/Rw1QO2/P2
         DzakGTuYpjCriWcvLL1rZcZTgiMr0kmXKN5fqK1wm+4yO/5WHJS98B8z5kSW1uRmpIQH
         8VlMU7986+f+/esRdzFyH93BfahNBYQ+QwQCCgdqh6bYXAfOvfhb0VIYwWNm4vUG0mzF
         2XoQ==
X-Forwarded-Encrypted: i=1; AL+hErEqCUCqsy4LMr2ealvbA99NJBeVj/SAnKsOVLPRhf696t8uIdY+X6gk+f4DD+Rlp0IRx1ep/cHpHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEko8lOi8uK1lciPmQWNYL+AwBx/UX3Sbrl94lj6sC9HYIcHA97
	tBOIIqBO7d6aXkXpzdr+e43j7kg1Xk+k8qrepFIjHIU9GybcxG+YvZee
X-Gm-Gg: AZFdTZcIUtFCjcYbYrXju8XyxNicVwSS6PEEgD6boqUn63vqHVUN4JIXFwr6rGu5fgS
	NjlKU4e6Cj9p9iXHtdpOUybdeVFG1Q8XTFAx7xKWOhDtf80G8mbUXg+ndl54bimJR5cDB8GzvwE
	gcY5RRCWVF5lRsBC1NXl34h5jESVOnc2Oz6iiI08xhqp2pQsCiZ4y8XRqSdXWb2wRyTVWOYvA+d
	HuyscDRro6MAzRPggciPdxd8VjgEL82DwXpULlglhnSmv2jc7zZMxivf6jtePH9MRAUu55Zchxv
	KYDbSmNA7zTODIxjt8sLWMy9kyrVY9gO+L1VkQgorNprpk9r+wkgeLFZCQK7Jnn0+KAUy5XIE/e
	nUIW8ujKUz46VmLXsScC2U1pn5NKz04M7Ns8PI9vrx5RHqz7U9F3agds3oCuM7r8XIDqS1R/mYo
	rdJiCYdjFXdmTbqzrnWLII42hiAt9Fo94R5IAfIEMClFTB5siZyj/Meqrybglrc4KNNOtrz9ghv
	ylN5C81jLY39w2n53ys7Uodb8pqPh8OUyH59sbfKTuHGB36stSmaINZu8Lnhw0t1xql8uVy+Y90
	nWSKDUMUUkgDrMzFAKOaCo1+XGquTAu3U/xREDXZalHKD6VOe/Svmeif6RDeqT8lCZPD29P0WvM
	S5kI4sQNvr4rPhHFSzlQ11babCA==
X-Received: by 2002:a05:622a:552:b0:55c:6ef2:7103 with SMTP id d75a77b69052e-5608f49e0b8mr45209101cf.39.1797963420380;
        Tue, 22 Dec 2026 10:17:00 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607e13a235sm62796751cf.17.2026.12.22.10.16.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:17:00 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/2] io_uring/zcrx: fix mmap offset collision for large ifq ids
Date: Tue, 22 Dec 2026 21:16:54 +0300
Message-ID: <20261222181655.5280-2-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222181655.5280-1-ndokutovich@gmail.com>
References: <20261222181655.5280-1-ndokutovich@gmail.com>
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

io_mmap_get_region() identifies the region type with IORING_OFF_MMAP_MASK
(0xf8000000).  zcrx ifq ids are encoded from bit 16, and ids whose bits
11..15 are non-zero ((id & 0xf800) != 0) overlap that type mask, so
mmap() of the returned rd.mmap_offset fails with -EINVAL or decodes as
another region type (for example id 0x5000 yields offset 0x80000000,
classified as IORING_OFF_PBUF_RING).

Only kernel-allocated refill regions need a usable mmap offset;
IORING_MEM_REGION_TYPE_USER regions are pinned user memory and are
rejected by io_region_validate_mmap() anyway.  Still, limit xa_alloc()
unconditionally to IORING_ZCRX_MMAP_MAX_ID (2047), the largest id in the
contiguous range whose encoded offset fits below IORING_OFF_MMAP_MASK,
instead of special-casing user-backed regions.

Reproduced on x86-64 with ZCRX_REG_NODEV: registering 2050 ifqs succeeds;
ids 0, 1, 2046 and 2047 mmap their refill regions, while id 2048 returns
0x38000000 and id 2049 returns 0x38010000, both failing mmap with
-EINVAL.  With this fix zcrx ids stop at 2047, so the allocator fails
cleanly instead of handing out an unmappable id.

Suggested-by: Pavel Begunkov <asml.silence@gmail.com>
Fixes: 76f1cc98b23c ("io_uring/zcrx: add support for multiple ifqs")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 io_uring/memmap.h | 3 +++
 io_uring/zcrx.c   | 6 ++++--
 2 files changed, 7 insertions(+), 2 deletions(-)

diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index 0714bb5a9616..e90cbc04ef96 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -6,6 +6,9 @@
 #define IORING_MAP_OFF_ZCRX_REGION		0x30000000ULL
 
 #define IORING_OFF_ZCRX_SHIFT		16
+/* The id sits between IORING_OFF_ZCRX_SHIFT and IORING_OFF_MMAP_MASK. */
+#define IORING_ZCRX_MMAP_MAX_ID		\
+	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
 
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index ed5e81434bd9..da841b7e56eb 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -863,7 +863,8 @@ static int import_zcrx(struct io_ring_ctx *ctx,
 	refcount_inc(&ifq->user_refs);
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL,
+			       XA_LIMIT(0, IORING_ZCRX_MMAP_MAX_ID), GFP_KERNEL);
 		if (ret)
 			goto err;
 	}
@@ -1042,7 +1043,8 @@ int io_register_zcrx(struct io_ring_ctx *ctx,
 
 	scoped_guard(mutex, &ctx->mmap_lock) {
 		/* preallocate id */
-		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL, xa_limit_31b, GFP_KERNEL);
+		ret = xa_alloc(&ctx->zcrx_ctxs, &id, NULL,
+			       XA_LIMIT(0, IORING_ZCRX_MMAP_MAX_ID), GFP_KERNEL);
 		if (ret)
 			goto ifq_free;
 	}
-- 
2.43.0

