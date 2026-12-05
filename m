Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512313;
	b=ZnqMb62ch1nW3uigRagNTVaevWiTI9hYNPd3oHJAUkiZWGlBFTcyU+LQse8VTPwGfdWS
	 d/SSQ8eDdZlM7bmfBtXUfnFRTyzYS9KSS/IRdQzpwMV1jfxB+rerhuDAKyxFvdNtwTwT4
	 TW5+44ztOWQwppho5UT8l4zxMNiA4iyY/4LNrN+LCYaKuWJ/8exA4WQrpTsfcsaDt2nVe
	 mds3tU/JmI+vpDsnMtHoYGK9Ab/q0N7Cg4hWmVWcM6h2gyxH4RcaaRhP6bjZUdPk6QA2H
	 twiReIPBrvlzBYAj/x90KAj35SjmTEQ9PTT7QZ0pBaaV1k8J+tuAsTLKSgE2vNA6ooQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C38O4dBw3xunHpxAwf0otlfBHL0FjI5DgXUUNbUzmDk=;
	b=yM9JZMgIgIk8FURRUG09klqIHZQ/oX7ib2PPyPlRAzZAsj8sJZT4DYF/52/rAV7UJYhZ
	 gsSBjKlsDE6Ns++YBCDuNq5gP82qnT9axCLLcE6eW15A/MEuXUeVjp6eUnqVOuh0NYkWk
	 oGoMrZF9Iyjqy4lWJv5iohBkjAD/hxJZStL64ccid9Ca0d/0a/pPp3EXLRnAowz9VIVSN
	 /StFpAtwPwTMer06QasPp2wKejAW+J+TJWstvc65pW915oa8FNVyZlp4pGu4IOUGV2yWp
	 bjRxHRYjxO+I+gdGiwEzFDnSLiTL82P1z3AfJPTmazSUJbNf7IEem5+eOJSxq9zKSdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qtVJsm89;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF3FF606A322
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF3FF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qtVJsm89
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-70b875f6f13so1711262eaf.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512312; x=1797117112; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C38O4dBw3xunHpxAwf0otlfBHL0FjI5DgXUUNbUzmDk=;
        b=qtVJsm89VNxi4H6L5LQ+AsewTBAsc2XGG7iHPW90IoWXnZ4y7+6UamVAWTqSLlbvmI
         NLxMvhz/AQBwpaHof1i2xdEw87kfsNRthTEivgCFN0wAmwuAmoWhglIEAgsWLlSyVf1d
         Z4hOFWwA6EHq2ZdQ/bzOCk1xmpTYWR0XRYU251IlF/VOVy/cXW/n2gDF4c9idD8SJ5k0
         sAaH2L9vJeq8l8sKM6vCRsnkoqpTpGmb1ym4X9KsAYLwSU4sLspSV6jqRT3dhuGPAgNP
         lzkPQrIXw07Rsr09H4QIcYlCzEr+UFs/4hiUyUNZLBOyT/Q1ith6T/3S34WwM5m1173N
         W/8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512312; x=1797117112;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C38O4dBw3xunHpxAwf0otlfBHL0FjI5DgXUUNbUzmDk=;
        b=B23NPEXLB7yDnB763ZWBg0RN6gIxDTckDD5q8nGjgtB2db6lajqcrLTuUDj2qHRXxV
         ayCGbqTEuvSJcS20xUp8LyAF/1BeG4uz6jkqNXrqYA1qQf6SLGbI324W2MHFgaamNJnX
         vIPFroyU2jTvSg/xotMm2MP6nSAApl/7J15Yx0ltMw1atdim4+cDtfLRsfuvom6OzehA
         zwSODfYqswtH51nj0dEYuvcxDVaOU3PKAJlJBuv3JsR+4EEv33g7KjVorBrlQXolI75x
         84P72aHKcTielLqIEt3Jmibe5t5ZmWSg2se98k9oViqsw5lBIQjrOqEl57RL0+6agDYv
         LGGQ==
X-Gm-Message-State: APuU4Z/UEFecK4sTJNZVUbDrAn6dLKQjdfZjrVYrH+rvF7OAeuRt3wxK
	230Tjzo6XMtVkJWYNTv+vAn1FuiCUxBtq4KN/PqHJKmlNChvk0UUu7BgUcE842I+Kus=
X-Gm-Gg: AZFdTZfbqCm7i1iNY1MHDvMONjRr4jJpnQoHMhNf9fF8J8sJ2IXVTFPMwDpC9wYzb0N
	/yb88tVmeNyj93LwM4TFJYSLW6EUksgkA0kjBBuVu9/41JEB2PR8bjfFvn8jT64jqg1MsKE1tKT
	oI9tzea3sOiNo/f130i4x412cRP0Tr+jnFeWHeUcP7cdvK5cM758auwFTJ3V49QPqi2kc+drQFJ
	eBFJS29q4fRuWy1aEPGP0G9KqUiivShNRcosi2twZlvInLuBQZ6QoQfvBc+uJTqGLZt3C4f7ufw
	6dnlrs3J4h/qi260fpGsGXYSlgmWVmpJixaNl8R6apidY0gBcIUEn9i7v5D718HLmnO8v7TnrZW
	X28D05HTknSx8Egl5hh8Lnz6nJ43pqsI4OREiQ2SIRqSmAaf8jHkdLhMfFDCWQj9TVwwwHIbLoT
	oj9DNbXAdGgs99ZSOjM1CVtPR7xLKwUrZpUwyH/JJD/zq3jdvCNAsJ5EwvGLWs2tXGHpFwI0xpx
	n+ltb5RlZ9Bvm7RKqBIajb4Acp7GK9zXjDVNnglLVqhKD/j/MLhkzL7zlglAV9vpGC1cqW4UaW5
	os2zU4i68ctvycv6ELa+vKTIib26sTqhDJyj2Sz7m9nFzaJs/9p4bHtk8Bk/nAmEPGCffzSkoh7
	8cNsBJoU/CkBu8AVKIFX9GOz/soIHfUyJkRs0
X-Received: by 2002:a05:6808:6615:b0:572:e0b1:18f4 with SMTP id 5614622812f47-57f205a7fafmr5775492b6e.20.1796512311966;
        Sat, 05 Dec 2026 15:11:51 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f6fe2ecsm4086916b6e.14.2026.12.05.15.11.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:11:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 01/14] io_uring/net: don't charge the folio offset to truesize for managed frags
Date: Sat,  5 Dec 2026 23:11:34 +0000
Message-ID: <20261205231147.4095031-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231147.4095031-1-axboe@kernel.dk>
References: <20261205231147.4095031-1-axboe@kernel.dk>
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

From: Louis Thiery <thiery.louis@gmail.com>

Commit aaa55c8ff9147b1ce1ba50267aa9f080d469a963 upstream.

Registered buffers backed by huge pages are coalesced into one bvec per
folio, so bv_offset is relative to the folio, not to a 4K page.
io_sg_from_iter() adds PAGE_ALIGN(bv_len + bv_offset) to the skb
truesize, which charges the socket for the whole run-up inside the
folio. A 64K send from 1.5MB into a 2MB THP folio adds about 1.6MB of
truesize, and sk_wmem_queued fills long before any real memory is used.

The visible effect is a socket that looks full: with a 2MB send buffer
only 4 of 128 queued 64K sends complete before the sender blocks,
versus 30 of 128 with the same buffer registered as 4K pages, and most
pipelined send_zc requests come back short.

Only the in-page part of the offset matters for how much memory a
fragment ties up, so use offset_in_page(). This matches what
zerocopy_fill_skb_from_iter() charges for the same data.

Fixes: 57bebf807e2a ("io_uring/rsrc: optimise registered huge pages")
Cc: stable@vger.kernel.org
Signed-off-by: Louis Thiery <thiery.louis@gmail.com>
Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>
Reported-by: Brian Martin <brayniac@gmail.com>
Closes: https://lore.kernel.org/io-uring/CAC+fX10wVVSqGnfCg+aazorsCxB34sUDV-XJiBPd6R3Kuqc-7Q@mail.gmail.com/
Tested-by: Brian Martin <brayniac@gmail.com>
Link: https://patch.msgid.link/20261119232935.1708458-1-thiery.louis@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index e8d5d17fc754..f9ec1e709ef8 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1484,7 +1484,12 @@ static int io_sg_from_iter(struct sk_buff *skb,
 		struct bio_vec v = mp_bvec_iter_bvec(from->bvec, bi);
 
 		copied += v.bv_len;
-		truesize += PAGE_ALIGN(v.bv_len + v.bv_offset);
+		/*
+		 * bv_offset is relative to the folio for coalesced huge page
+		 * registrations, so only the in-page part of it matters for
+		 * how much memory this fragment ties up.
+		 */
+		truesize += PAGE_ALIGN(v.bv_len + offset_in_page(v.bv_offset));
 		__skb_fill_page_desc_noacc(shinfo, frag++, v.bv_page,
 					   v.bv_offset, v.bv_len);
 		bvec_iter_advance_single(from->bvec, &bi, v.bv_len);
-- 
2.55.0

