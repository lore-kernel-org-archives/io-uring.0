Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963424;
	b=ophGHiYR3eh2cPlaO1kjVrefAopFSBpoSspeG/Z6YZwtYIGDt1kDPPDTYlsPueFULxsl
	 et/slyTcgZC0d6deTCyVgKT/l+zqMvxAAHXu/6M7iExjEpkrihQ77P8pgD0i1CdRBxpX7
	 XRrXrHjoO96aYFq49xX2SjozO8C5MM7Q2QzSCcMkK/ffv/wWBp3faMxpaRDJq+BqSJnKV
	 jkAn9dbY5QTQD35+9BbHhOTupjnpaycnjeusRs+pL0L9h60whkEw8bfZJJc5WCN2kjOHc
	 b4REuapWCBMBCCQMbEOJxjzMC1mzXFGH9hzZPAyR/l9HHML0h0vNjs9PHwVS81lWk4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i3JXS/ZTLE81mrf1+5JweGov0Mx5M2NPOgU5iYZKIe0=;
	b=x9KZ5E00hQf5Zg7mXZd0mE7t8tXhMSlnfM7OpyUO55VEa+Ld+ekxU3LROXsRoJJAdoL0
	 OdhI+uss0epVsV302FPy1bCaCQWBczReWkdFVNdaA8gsK2qXtE3lUSuHUmeyO2fKM6zxB
	 tfDVXHR40bZR7y6Yt02wjT5NTVMOG71Czu3bnCFl9qj58aIF0xx4NH8fYjYeFpWgLZd81
	 /37FAZo4pjR2C9bc+rjWYv/gKiKo0Nx3mD3+l6BtKvd26TB2tFIeGLvDqoyZOYi4P+7Ym
	 dk7zkYxOdB9pHPZOq9/SriVAF+3MHWV2BQ3082fDV5TPOgSKMD1FtBdH3cMA2+16Wcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gds87T/1";
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F301E606A684
	for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 18:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F301E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gds87T/1
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c71ef500aso81686385a.2
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 10:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963423; x=1798568223; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3JXS/ZTLE81mrf1+5JweGov0Mx5M2NPOgU5iYZKIe0=;
        b=gds87T/1m4dHknw/MQO4/DyEYIcb/4IFW9cX38YlSwe70DyKyKRPxQ1Xc7Ha8/SpAv
         yOn2WOPGjwvocFN08PvrvRUWtYPGCMdvhZwXDvZ6PxmwNtf/MK9lOvBvTZc3QFetSWhE
         QyqjX7aCGPen1z5YWpduAhYsX6ey5G30x6HqZ4H1ksl4/sKZVqfrUk4ga2VVsKiocv1w
         dew1LcezpL5aes1PBUM3cUlhlz7joo/cYSWlhOOBdUg9U/56L4zAuFgcuqsY7PCn39Ow
         ZH8qlTDFYhMDE64lsW3JlDWzvOTS9drgm22jGkEJae1h1l4mxbpFa2opml1fUsUMsePT
         Kmqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963423; x=1798568223;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3JXS/ZTLE81mrf1+5JweGov0Mx5M2NPOgU5iYZKIe0=;
        b=m7sHMVodJh3jvF8BZW21sGaNHC1cYmS8xgzzv7PJUqrxLbDQ6ZrL4JFItTHRabi8wf
         arVlL+l6oIgeDD8ezh6Mwh5v970+o0TDNWy8XyWtaCZ0k09IVvSrDZv01SYZ9HJ9ENxn
         zcMoZC8STs3eHUuqBICljO3E03F2DuN3PSz/UO80p9BBFR4dbONVg/RdeZzn1miHuET9
         P+YsSRd8HgFquXS9vpu/LbtXeHHei3YsdpLyCMVcJVJytEA+jpjK7Te6tEo7lwDsxfWm
         I0i0jRj9oxt6ML4d3SwuKQpp143AUzEeCRu7oKiasLrj4oASPofvUAc22EVKyRZe/ShM
         F+dA==
X-Forwarded-Encrypted: i=1; AL+hErFan9Ga/kACHRgla9gU3Ol5sdNot002vmMPWLWYutIFdwDe3uyo96ebubwGG5APqakIkJUETanz3A==@vger.kernel.org
X-Gm-Message-State: AB4q+uENW91+Uwkt7ju91QTFhvXQqRR6lmDB5pHGD45yKzgxzKWE1cZh
	Li1nCGQCdiYW27NJ19omMliNxCUgE8xLg1+cTriptYqgUr6HaitE1J6V
X-Gm-Gg: AZFdTZf3708kySSMTwPT9tN9AZhje9WJavMlOZ5PYp6HKYLwsylCQK7uqmZgTB880NU
	48EF6U5w5CiJd/rh2D5W3nbJjNSI1AJZvR0HmJIf6AHw5zkWgXNSuNYo9b2uBVJynvGXktkMRQF
	5Y2iCiVYHp5H+ai0N05vxQFlOwuMQi51CVZ7lYWoV8Q9AiFJDg958jwhTmz04H7WDXbnMkSQSHm
	gb4vYbhykCiCcxmUwUDJSNti6J1t9yPnJjFk3UtUt7E5k70rbGOOaUtx8qn5XAMLTvHcMIC4nv6
	dLU2Yz2aHbzMMPnnqe2LQ3uBoGm6rAqMOOkokC3CmHwZAtKanzMncC6Cq534iZb6JcAp1cTF8nm
	P8XgZfNi3qKtDcuOOOM5M40ZNm2Qe5u5YM8uq6pNP0Bc8kvBuDM01s8se3JtzmjDI3eee715u5M
	5pA4b90Mv4XFD0yY26eyc3iw+ztMKudUeVbcxcNddVv1FuQKLZWNzkuoUn/UGZszf9+JTKnhQoD
	U4AHv2Qo98T+FWe1qNbvXUhhZf5p2X8K7vWHURY6MFn6j9KZQFuNq8IzSGhAoRXMCPZ8a+nXQ/f
	sdWb2K/xiW4ePad7IDP1dL7TOqaYnVIWpI7UhWJgzyex9mRkDIw7YC5xDTNLyWfiCtSDco+ydn2
	UDEoMmc0EsNxRy5T2+oc1y9AzHwMD89zdR9FtnOOEYT4Q18g=
X-Received: by 2002:a05:620a:c44:b0:94b:735:c063 with SMTP id af79cd13be357-9562d278e95mr491355685a.26.1797963422899;
        Tue, 22 Dec 2026 10:17:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-953486285aesm665904185a.28.2026.12.22.10.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:17:02 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 2/2] io_uring/kbuf: fix mmap offset collision for large pbuf bgids
Date: Tue, 22 Dec 2026 21:16:55 +0300
Message-ID: <20261222181655.5280-3-ndokutovich@gmail.com>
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

io_mmap_get_region() identifies the region type with
IORING_OFF_MMAP_MASK (0xf8000000).  PBUF_RING offsets are encoded as
IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT); the base uses
bit 31 and the type mask covers bits 27..31, so only bits 16..26 remain
for bgid.  For bgid 2048..32767 the mask no longer matches
IORING_OFF_PBUF_RING and mmap() of the just registered ring fails with
-EINVAL; for bgid 32768..34815 bit 15 collides with the base bit; the
decoded id wraps to a lower bgid and mmap() can alias another ring when
that lower ring exists.

Reject IOU_PBUF_RING_MMAP registrations whose bgid exceeds
IORING_OFF_PBUF_MAX_BGID (2047), which also covers 34816..65535 that
previously failed mmap with -EINVAL.  User-backed rings do not use the
kernel-provided mmap offset and keep the full 16-bit bgid range.
Document the 2047 limit in the IOU_PBUF_RING_MMAP UAPI comment.

Reproduced with a raw io_uring probe on x86-64: bgid 0, 1 and 2047 mmap
their rings, while bgid 2048 gets offset 0x88000000 and mmap fails with
-EINVAL; bgid 32768 registered with mmap produces offset 0x80000000 and
aliases bgid 0.  With this fix bgid 2048, 32767 and 32768 fail
registration with -EINVAL instead of handing out an unrepresentable or
aliasing offset.

Fixes: c56e022c0a27 ("io_uring: add support for user mapped provided buffer ring")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/uapi/linux/io_uring.h | 3 ++-
 io_uring/kbuf.c               | 3 +++
 io_uring/memmap.h             | 4 ++++
 3 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/io_uring.h b/include/uapi/linux/io_uring.h
index cf1afd11bb87..b7503413fc42 100644
--- a/include/uapi/linux/io_uring.h
+++ b/include/uapi/linux/io_uring.h
@@ -916,7 +916,8 @@ struct io_uring_buf_ring {
  *			io_uring_buf_reg, instead it must subsequently call
  *			mmap(2) with the offset set as:
  *			IORING_OFF_PBUF_RING | (bgid << IORING_OFF_PBUF_SHIFT)
- *			to get a virtual mapping for the ring.
+ *			to get a virtual mapping for the ring.  The bgid must be
+ *			less than 2048 when this flag is used.
  * IOU_PBUF_RING_INC:	If set, buffers consumed from this buffer ring can be
  *			consumed incrementally. Normally one (or more) buffers
  *			are fully consumed. With incremental consumptions, it's
diff --git a/io_uring/kbuf.c b/io_uring/kbuf.c
index 78d29008919a..2382ad834aaf 100644
--- a/io_uring/kbuf.c
+++ b/io_uring/kbuf.c
@@ -651,6 +651,9 @@ int io_register_pbuf_ring(struct io_ring_ctx *ctx, void __user *arg)
 		return -EINVAL;
 	if (reg.flags & ~(IOU_PBUF_RING_MMAP | IOU_PBUF_RING_INC))
 		return -EINVAL;
+	if ((reg.flags & IOU_PBUF_RING_MMAP) &&
+	    reg.bgid > IORING_OFF_PBUF_MAX_BGID)
+		return -EINVAL;
 	if (!is_power_of_2(reg.ring_entries))
 		return -EINVAL;
 	/* cannot disambiguate full vs empty due to head/tail size */
diff --git a/io_uring/memmap.h b/io_uring/memmap.h
index e90cbc04ef96..793012402f42 100644
--- a/io_uring/memmap.h
+++ b/io_uring/memmap.h
@@ -10,6 +10,10 @@
 #define IORING_ZCRX_MMAP_MAX_ID		\
 	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_ZCRX_SHIFT)
 
+/* PBUF_RING base uses bit 31; only bits 16..26 remain for bgid. */
+#define IORING_OFF_PBUF_MAX_BGID	\
+	((~IORING_OFF_MMAP_MASK & U32_MAX) >> IORING_OFF_PBUF_SHIFT)
+
 struct page **io_pin_pages(unsigned long uaddr, unsigned long len, int *npages);
 
 #ifndef CONFIG_MMU
-- 
2.43.0

