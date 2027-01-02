Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798911474;
	b=EghLP3ErAygavDDpbNZn5WXLjuqD0HPhT7Diaw8x/orw96LmEAdb85Uaz79uXVKvg5w8
	 8DdorMowqzVpPaDGjbFOvGWfr8Tbjs+SjVG/zXwFiLuQiHWJstdFgN1Rpo1Nk+fAmVE09
	 DXEezhSyjBcoRcX0q/YVD8QHj9lmehKIepaGqzT7ABnCjjmxLy9AZ2l07T0vN7r6Nud61
	 AgfGEPxm9s3FJasHYwtLRUwkZITtyP3DLiPHpUchKHBl1UD/E6/3k0d2S3szs49saKyT3
	 kKClIcrRdjsRVCKAxl9l5CjiYHcsloESz1CDsXWnHfqyzQMMeQpop6THWctRcIwm+ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798911474;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+H4+Y+Q0UCdGXfiKvB1AmG1FF7DL0HR+n1Zd5wzdzgk=;
	b=oYotda92wC1ofij0ajvv7/LSW4d+2RT1sCRhIQGqJCICQ8/CayOroibV0Pauu0LHtdiW
	 WWOq2n+Kn2o5buZcBi0y8vxmY2k0G/FQ2AWxg9Iwry3LTf1pJY/Z45OaNc+XDgOWKst55
	 HKUJpBUCe3Ot5ZP93Gk2KrRAArsCjjDWyD+yKFbejmphrl62ANnLVZjJR7nYnCLg0sb5j
	 iAQggsrf8XZRJ1KpZ4TzV80xcgQ8OMnqBOB9nTWue7nRnyTxMh5xDUiczewlC4SxQilr9
	 zThB+e8drpiyJDIhjGTtbsAjPQGDHMHWNWFkk0p3QXJFEpOfFKfFN1ZEO/aV5buWppQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=Gk8D6HOa;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29C6606A31F
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 17:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E29C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=Gk8D6HOa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798911470; x=1799170670;
	bh=+H4+Y+Q0UCdGXfiKvB1AmG1FF7DL0HR+n1Zd5wzdzgk=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Gk8D6HOa8p3M9L1G4rAtBPEEgoG2ZsuT1IDnpKYnBuUgtkCJEJUg0Psh+9IOZwPIO
	 XIrMrONiiolCdo42T8XhBl2cS5sPfB+PGkAaL0aH8p1rkiZGzEeBkPpE5NWdHg+5EA
	 RXpIfjK+X15EAkMfjfpfo7pe4+Z+8wt+DKqca4xlEu+zxFADtvwZiFoEJvLIKPjn1Q
	 15HuYFgAXn7JAl544ydW5SHlO+iL2fMb2OXg3LnGHnkDk9d1LprwIrSBv2Jd4WXWBv
	 kcc0qalXez4p1m3NWI1pWt258LYqEi3gdFstgUVe7OkxFdHvdDnsy5YW132SVDylpY
	 AA6Fy9rnXeRLA==
Date: Sat, 02 Jan 2027 17:37:45 +0000
To: Jens Axboe <axboe@kernel.dk>
From: Yun Wang <arsenova@a7snv.com>
Cc: Pavel Begunkov <asml.silence@gmail.com>, Dominik Frisch <dominik.a.frisch@icloud.com>, io-uring@vger.kernel.org
Subject: [PATCH v2 0/2] io_uring: two fixes for linked timeouts in io-wq
Message-ID: <20270102173739.852799-1-arsenova@a7snv.com>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 0e4a79a9495bb4152b149cad9bee0ba01ac26814
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Patch 1 removes the false warning in req_ref_inc_not_zero(). Any user can
trigger it.

Patch 2 starts the linked timeout when work is enqueued to io-wq. Without
it, a request and its timeout get stuck when there is no free worker.

Patch 1 only removes a check. With patch 2, requests without a linked
timeout only incur one extra flag check. A NOP with IOSQE_ASYNC takes
about 1500 instructions, and now 3 to 4 more. The time is the same:

  without the patches          311 ns per request
  the same kernel once more    313 ns
  with the patches             311 ns

Each number is the median of 24 boots, without lockdep. All functions are
aligned to 64 bytes, because shift code alone make a difference of 3%.

Tested in QEMU on io_uring-7.5 (7608734c1361), with lockdep, with and
without KASAN. The tests cover the three cases of patch 2, random links
with random timeouts, and processes that get killed meanwhile. The
liburing tests have the same results with and without the patches.

Changes since v1 [1]:
- Patch 1: remove the false warning directly, no extra cost for every
  request (Jens)
- Patch 2: the new function is called io_wq_enqueue(), the original one is
  renamed to __io_wq_enqueue()
- (Drop the Assisted-by tag, rewrite the cover letter and both commit
  messages) (Jens)

[1] https://lore.kernel.org/io-uring/20261230002112.556973-1-arsenova@a7snv=
.com/

Yun Wang (2):
  io_uring: remove the false warning in req_ref_inc_not_zero()
  io_uring: start the linked timeout when work is enqueued to io-wq

 io_uring/io-wq.c    |  6 +++---
 io_uring/io-wq.h    |  2 +-
 io_uring/io_uring.c | 19 +++++++++++++++++++
 io_uring/io_uring.h |  1 +
 io_uring/refs.h     |  1 -
 5 files changed, 24 insertions(+), 5 deletions(-)


base-commit: 7608734c1361e30b96e21a0d55cb599f4c7abd6a
--=20
2.98.0


