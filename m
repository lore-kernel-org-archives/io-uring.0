Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613106;
	b=lxBxATiz0OlucK70qQVMU8r3gPVRWMRNwzexMkX/e+wWhWkW1UxHaF4a6ugOPgDMDLGW
	 jXcAZ99r3Feg4T37sW42Mdb6sfm/3dXcjyELG6xmw36mnYoQBS2yJCICfkwAHMTivsalM
	 2wRVpzVGzA1MhUZEPADSj1w1t7RQsJ3aK+nNmwfpEAeCEzcUh7lJDUfZ9GLt4Vv5xT91l
	 eQyO4eBjvrAGVccvwDpXuSc7AICfJ2iPQg70CFhMnZ6dsjlOqz1Hoxmrn9TnuF5Uod3BR
	 JEG2Q+r/YO+9lRlOocR8oEtMIYuPUArG96FaM+JzfGA3akzAqiobpZuTxQAKLlb51mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DdD1MM+hqr/r4pg1WV883IVBNUxlz7IT0pa7mlNteAc=;
	b=5LcQHsjAq6mcbDsTYm/Pvis5pE5Pg9DwmRcn9sqK5F4sKFHP/aNv1w6RnRgU8JuYvvH9
	 /22fcfqdkMtu1Q/mol8coOCVnd49tdAmbUojkZmZAZZvvRuN78P9SGGtZgWLSiStSwXr3
	 tb5qH7+EX1yNBxlZT8skzraur8R0CCzUW0yvgkUZ28NN/0jOz/rfIGrfAPezXMRb7nNBe
	 DvA2oy8kcBnjNcyGXxo7qHARI+C3gEv5dp9uuE/Nz5XZMqVHjp2rnOtXb/NItwOQuZ2KM
	 cV0oY/s2lpY95S/JEYwCASqM6QRhl56xfyLBirhFr+PWFFmamIWQDg/m+gS61INcTWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Nv44ouja;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B677606A33A
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 16:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B677606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Nv44ouja
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-865e37abe77so1416881a34.2
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 08:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797613104; x=1798217904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DdD1MM+hqr/r4pg1WV883IVBNUxlz7IT0pa7mlNteAc=;
        b=Nv44ouja/yyRMOUeXZ1IGBVFsx1yH7zNsPThMOlTkSWio+ML5ICN9Qv+slst2njZvP
         FS6g9HpVJU706FAP2lD1d7VJlSo80SjuHEXwc6CnaOEnL3NaxdISsH1Uu5EH2Xi1xHlA
         Xj/8x6VAbgFyu+yFykinfprluZ/+tBuPD1aXiTz7fMfOSTvdcz6lumFZmZysumvxI8Gr
         4M2U8vkie34I5uXgaz/WH97MFQu8CCp/0YMZceC6phmd8A+tvH/n7wOIDt3vqHEXKaq7
         ZX2aLBH1qgbko/NvLn7hulkqrAsQK9kHNkgflJmW/FzavZ8kQdFdPoHBVVAkSn92lF8m
         b6KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613104; x=1798217904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DdD1MM+hqr/r4pg1WV883IVBNUxlz7IT0pa7mlNteAc=;
        b=gwFv3rnNEFI6b99qwqRJpSfBt47JZdxyCFbzDyS6mDufb771YkZChtrxRbjhZfQEUV
         4kO8tSgELNLaMJd8CIHe2kS01y7kE8LFK1AdaY8cix4U6zM6J5uM3tOhLKwHPIa0YS5n
         d9xyQycoNOSGvdl1rQAKDNZpwSDO25eRCRI0OJScabi+TtLpjDHXCdmHbj7T05gZbKdp
         jE7IqtlKPI+0O5yCDu+Z1sA7EEK2EdpQugltQs1Ex1SXFQBzTRKw7JaoyEgj3xrT7Q1J
         UhKDr2YLS8l2RSTAfCWSEr3obtr/YIyrFChNAnI76XFKooqutABHf7cx9vbYxNyWbkjt
         tm8A==
X-Gm-Message-State: AB4q+uE1LWorRe2hFIzuZ9YLvbxFY49oOM/pfNOTLIDuHMz669Aq8ouD
	ppsN5++LSHVdfgM7wOg4VBcv6qJ3MatkrU4pcgsFmsewg0YTMlMQLqRU/ZnMJ3dnNnAmpidEC0O
	ZefQ0u8I=
X-Gm-Gg: AZFdTZfj+q+lB9EXWUoaj6zjxsGfDHt2Yiw0EptUIz6+KZwnr8EivuOk98tyzN0FLro
	nd5KGa4YzlJE47l3JY7uBlGNer4mh6QQZpTLD/JQUKNTIPgsGjs1jjqm4ntu3trSS/A2uwNp+Nf
	hdx7d9Wji5coYPEUJjCj3rRACdgodLSye82C1Sx+EXqmwUEFmqMp5jluofR5LJ0DNV0y/FsMP5a
	FYXdBLjfbdqD7ctW5zRsLM+nPr5o4ItMz44+auu5BooGbQOsSNX7pKWikiiFdWzvUURs7nhACT1
	XXKzXM9mrPP1i48jx4+2kaLNZYbnenORX40j9eEgpSngJWJYFt+EWyyWRJvjhWxc5u5EXMm/y4S
	OTCihMvcfb96Au9Cw8qA2dPwBHO5g78j1l6hYdi09enq3tjtBI6ooScRXUgqkjQnqR1vRiHJDTx
	f49ysj8n7w5x+SPm8LfGmkWibxD5WrUVtlXxiON6Pq5nT7JZqIxl/Y2aKkRCCybRUXiGX/LT5Jg
	tedoCfHc8kw5e61RuyYv+tMty27jxVIZ/1UaEFNrMdVFMotv+vN1L8ayugn5qx/H21XSr23smKO
	y686KrWbvk1PdMk0uHQoVqVONXhSsG7rdUhKWdLTWpEmWmdoY9HRZUOeHfBRd0Lz0y4B1yJeF3x
	56AWoxPwpag9HKdtP9LHx6piKUVq4D3rjyNlYU5Xb53TYzdpHNuPYOUgQBw5qh65JatK2w/kVrb
	HmTD4=
X-Received: by 2002:a05:6808:2389:b0:4f5:eaac:5173 with SMTP id 5614622812f47-58272349257mr4360241b6e.57.1797613104384;
        Fri, 18 Dec 2026 08:58:24 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm5889443b6e.13.2026.12.18.08.58.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:58:23 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 0/7] io_uring fixes for 6.18-stable
Date: Fri, 18 Dec 2026 16:58:14 +0000
Message-ID: <20261218165821.1683067-1-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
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

Hi Greg,

Here are 7 io_uring patches for 6.18-stable, all older mainline commits
that 6.18 is missing:

- Patch 1 went to Linus in io_uring-7.1-20260515, merge commit
  ee7226b2ae3b ("Merge tag 'io_uring-7.1-20260515' of
  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"), v7.1-rc4.
- Patches 2-4 went in with io_uring-7.3-20261002, merge commit
  3f1fe48a36b0 ("Merge tag 'io_uring-7.3-20261002' of
  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").
- Patches 5-7 went in with for-7.4/io_uring-20261021, merge commit
  fa899d500a0e ("Merge tag 'for-7.4/io_uring-20261021' of
  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"),
  v7.4-rc1.

Patch 1 is here because patch 5 uses the io_cqring_queued() helper that
it adds. The busy loop its commit message describes can't happen on
6.18.y, which already has commit 34f5a664c34d ("io_uring/wait: don't
spin on a stuck overflow list").

The series applies on top of v6.18.68 plus queue-6.18 at stable-queue
commit 5a342d11117a. It also applies to v6.18.68 alone.

No patch needed changes, all seven are the upstream commits as they
are.

Please take patches 1-5 together, in this order: they all change
io_cqe_cache_refill() and build on each other.

Testing: the liburing test suite (liburing-2.16-rc1-32-g7e11ed11) was
run in KVM guests with PROVE_LOCKING on two kernels: v6.18.68, and
v6.18.68 plus the io_uring patches in queue-6.18 and these. The patched
kernel fails only tests that v6.18.68 fails too (napi-test times out;
buf-ring, read-mshot, read-mshot-fuse, recv-msgall-seqpacket,
recv-mshot-fair, recv-mshot-limit, ringbuf-read, send-zerocopy,
timestamp and vec-regbuf fail), all from the test environment. v6.18.68
also fails waitid; the patched kernel passes it, that is patch 6. No
WARNING, BUG, lockdep or KASAN report in dmesg on either kernel.
io_uring/ builds without warnings on v6.18.68 plus queue-6.18 plus this
series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/7 io_uring: validate user-controlled cq.head in
      io_cqe_cache_refill()
      prep for 5/7
  2/7 io_uring: only post the dummy skip CQE on CQE_MIXED rings
      A misplaced dummy CQE inside the caller's own CQ ring. No
      kernel memory is read or written outside of it.
  3/7 io_uring: fix free entry check for 32b CQEs on CQE32 rings
      A CQE goes to the overflow list one entry early, and is still
      delivered.
  4/7 io_uring: zero big_cqe for aux CQEs on CQE32 rings
      The stale bytes are what the same CQ ring slot held before,
      which the application could read anyway.
  5/7 io_uring: check for room before posting the dummy skip CQE
      One wasted CQ slot before a CQE overflows. Nothing is lost.
  6/7 io_uring/waitid: return -EAGAIN for a non-blocking pidfd
      Wrong result code for the caller's own request, 0 instead of
      -EAGAIN. Nothing beyond that request is affected.
  7/7 io_uring/futex: return a wait's data to the cache when it
      fails to arm
      Performance only: failed waits allocate from slab instead of
      the ring's cache. Nothing leaks.

Austin Schuh (1):
  io_uring/futex: return a wait's data to the cache when it fails to arm

Hui Peng (4):
  io_uring: only post the dummy skip CQE on CQE_MIXED rings
  io_uring: fix free entry check for 32b CQEs on CQE32 rings
  io_uring: zero big_cqe for aux CQEs on CQE32 rings
  io_uring: check for room before posting the dummy skip CQE

Nickolai Zeldovich (1):
  io_uring/waitid: return -EAGAIN for a non-blocking pidfd

Zizhi Wo (1):
  io_uring: validate user-controlled cq.head in io_cqe_cache_refill()

 io_uring/futex.c    |  6 +++++-
 io_uring/io_uring.c | 37 +++++++++++++++++++++++++++----------
 io_uring/waitid.c   |  4 ++++
 3 files changed, 36 insertions(+), 11 deletions(-)

-- 
2.55.0

