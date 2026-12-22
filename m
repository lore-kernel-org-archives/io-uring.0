Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797963419;
	b=ZoOMtfB6S7T5Hx/XpNfTGmYrQpoTu8xz5TqJqHGCgu+5dbkELKFtw0yp4vDbsrIWU4oM
	 REor8uT3c6hWbEnOelcK4prExOSXZWfd3B1jQU05OreTLZLaQNUtJytR7fI+zMu+mPtp8
	 iWZf8L9URjJavpK+3e69piK0L0MPH52L714DewDSKVrl9TlJwt+1+Er0oPnTdRkYIXqdB
	 UL4YTIsXsZQKutRdMjzMNKH8LsBYcRSM4EUpTv9ZxMNMpypU1ZGQ6Wx212l20T9BXZeCP
	 Zha0Eu3guap4BWFu5p2Dm9/iaYbX3J6P4CUBhaYGTfUQNKICaT9ofRwkguheFkIoj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797963419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=x0dTkdF54JFlH+WUw7FQzBEmn5DlNqq5RbTVTfCICME=;
	b=BgjNLujzDbrkzPEfv1PBZuraPVeoV2HaKioS96h5R16hCivroMc1SPhB5S38YeUXPUTx
	 B8iAEV5tMPfpYB5yLgGqDekdI4o+He28B4UTeD2dOjLNmmP5pLbS93xqXEjUye1m0u0zj
	 torvAQzFaciIliQsGSSDwTUjtelcsJXrnPM+0qodnk//+1PqxzGQN9h+Mj/eBTuxVp+Np
	 48P1yh8Pw7hjoqmeLccsQL2Cupa794o2tHSnna9A7Mbc898GLFiommdUYApqw8fm8wZxr
	 tWIEq4+FW5KnnqTrOO8zrDOH3JV7haWNIfXv1vxSVDjToHfYMI5UR5c8Fm2+Lh4Fe0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=inIgHgYi;
	arc=none smtp.remote-ip=209.85.219.51
Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF48606A334
	for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 18:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EF48606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=inIgHgYi
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-9264d6f5122so3728126d6.1
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 10:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797963418; x=1798568218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x0dTkdF54JFlH+WUw7FQzBEmn5DlNqq5RbTVTfCICME=;
        b=inIgHgYicyYH/Dbn0vx3UKMCZlfctVq7bMiSSfQ/PsF2teV3CacP7XDXq5PDFyBwBI
         Ckp7hjfbj1dDJKv8dtu7dD3kcrZ6BYZ/lQHm6Rqirr30+75DdVsfL9t0FhMIAWX1ne2h
         z1+S7Z0YChq611TUzmf6cUZaHP+z8FTFpxHui6mFWQfyNFcN/pNjwvPuv706Y/rDqjGk
         LBv1dNmoJqdy+3fBaT+mdD0PcCkTVhP2aw243WRhF2XAV6Pt+eaJ7sACqJQIxnI6N30q
         AgKPZ7oaS3Gggwtca+8OOTtoyQnGlm4fKbnOGCPYoLDLmVQ8dR/lOto5gYxOeTeFGsD4
         TCbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797963418; x=1798568218;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x0dTkdF54JFlH+WUw7FQzBEmn5DlNqq5RbTVTfCICME=;
        b=UM1/qLC0ke7hXbEn0feJ9Lkn7fW45md5n7WcFTxFjrSznU2/Wzyf83BYgV5dvdrYSj
         A9sD0TTj4ULIn4qBWUwKYvXWoe1AW3M09zHoCQwIv3bashahQiqxjAOxDAQBdR3icm+4
         QNPlT7eLahZ0HDC21+GeyxwBCeWkMk2IfS2fGpGS3MyfdTqZr95NaZ3gl/EWTVNaxERG
         nR5xe/jwc6IDcPPQazMYX4Wav/34Pt6r2z2klnfwro7nsoAU/mUeyt9E9tm99lNAyUv2
         Q6+ROTHopHM9sGr+BLQ0DMfgDGoBe0VwprV0gDHQuEPTyOyPTqXja2ZK6pan0u5YyvOl
         c03Q==
X-Forwarded-Encrypted: i=1; AL+hErFgjN3zT1fiFla9+3uXYeW+68iEidsNeQ+K3RtXu2komeTR4VgzifbdKCgYDOi0H5jCyIL3FfuQFA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHJgxSY+3iKXYfzx8SuvM4CW7wwapODC/V6sJE+5XYcTUXwTw1g
	Cu+BvtFCsFBtft42m2r6zPJ1gRDCrjdOOLWflR9dehEKKaxPkXtoI0L7a62OGwsG
X-Gm-Gg: AZFdTZf84BtFaV41BSzie3Mww4QzRu532ULY0/5yG+oaiyDC0IJ4yoMxfjY5Iy2La0D
	z4KUpG0a2wQk/To7GgBTo2kyDAhthlvnRPOZiE2A8diAXSKeYxdNSUepUQqQBgpbt1wc+u97yUA
	E5fli2R9F6jD9KdBeg4pTuTceeLfQ/vBbT15Ed4H1S9goPcRVAZ2vqNAJ1n7mdutKodRaSgcg/4
	ue6qFUqpDcIdrU9LvQpWcRsJLcrS2UBFF2O2VG1d+OkxCDQcTvLH9LJM7oo4liQW3goyhq0lkNd
	keTHKBs2lHFLvvFdTj7gObAKR8GQu0Ez3icvR9gDoirL8S+rsdB7uwUVRTwukJl7ONCDK3gakH6
	m9UX/Sv1f2oTDV/9qw8IfunXxkbV77Pb+UsG4lJucdjzjB5HubL5FU7P+vdjy2pjeTcUV8X36Qg
	bdQV1ISrGqtZXYJBNuuldShOgzBAEwRa4tx6cLF4lkdlmg4sDly0f/+gWhXqiZQ1ll8UQN4HgnN
	b8s6JEKIE/2OegReoa5J+LAjQWT+r3kFjWHsN1PKytE8YOUIWzr1sMpJWG85Q51I2UbC6lYRNq1
	e5RY3TlqPB4vPT6OUqI21IT+RbYkdd5ZArg/KvxmNR0JsE/h/8FicyyM9yn+e0XnpyPgr/a5iOH
	xBWOcX4grrxfeYr7ldZpmAZRorIM=
X-Received: by 2002:a05:6214:8414:b0:926:4f50:184c with SMTP id 6a1803df08f44-9264f501898mr5567156d6.25.1797963417927;
        Tue, 22 Dec 2026 10:16:57 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm86725296d6.0.2026.12.22.10.16.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 10:16:57 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] io_uring: prevent mmap offset collisions for large zcrx and pbuf ids
Date: Tue, 22 Dec 2026 21:16:53 +0300
Message-ID: <20261222181655.5280-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The two patches fix mmap offset collisions for large zcrx ifq IDs and
provided-buffer bgids.  Both ID fields start at bit 16 and overlap the
region-type bits in IORING_OFF_MMAP_MASK: mmap() of the zcrx offset
returned by the kernel fails with -EINVAL (and some larger IDs decode as
another region type), while for pbuf some bgids fail mmap() and others
alias a lower ring.

Both fixes keep the existing offset format and cap the IDs instead of
widening the encoding around IORING_OFF_MMAP_MASK:

- zcrx: every zcrx id is capped at IORING_ZCRX_MMAP_MAX_ID (2047), the
  largest id in the contiguous range whose offset fits the 11 bits below
  IORING_OFF_MMAP_MASK.
- pbuf: IOU_PBUF_RING_MMAP registrations are rejected when bgid exceeds
  IORING_OFF_PBUF_MAX_BGID (2047).  User-backed pbuf rings do not use the
  kernel mmap offset and keep the 16-bit bgid range.

Changes in v3:
- Simplify the zcrx cap: apply IORING_ZCRX_MMAP_MAX_ID unconditionally to
  all zcrx allocations and drop io_region_is_user_provided() (Pavel
  Begunkov).
- pbuf patch unchanged.

Changes in v2:
- Bound kernel-allocated zcrx IDs, imported kernel-backed zcrx regions and
  IOU_PBUF_RING_MMAP bgids to the legacy 11-bit range instead of widening
  the mmap offset encoding (following Jens Axboe's review).

Compatibility:
- Existing zcrx IDs 0..2047 keep their offsets; all zcrx registrations and
  imports fail cleanly once the next ID would exceed 2047.
- pbuf bgid 2048..32767 fail registration with -EINVAL instead of
  succeeding and failing later in mmap(); bgid 32768..34815 are rejected
  instead of potentially aliasing a lower ring (when that lower ring
  exists), and 34816..65535 now fail at registration with -EINVAL instead
  of later in mmap().
- User-backed pbuf rings are unaffected; user-backed zcrx regions are now
  also limited to 2047.

Link: https://lore.kernel.org/all/20261218181023.118-1-ndokutovich@gmail.com/
Link: https://lore.kernel.org/all/20261220172759.35316-1-ndokutovich@gmail.com/

The collisions were reproduced with raw io_uring probes on x86-64 before
the fix.

Nikolai Dokutovich (2):
  io_uring/zcrx: fix mmap offset collision for large ifq ids
  io_uring/kbuf: fix mmap offset collision for large pbuf bgids

 include/uapi/linux/io_uring.h | 3 ++-
 io_uring/kbuf.c               | 3 +++
 io_uring/memmap.h             | 7 +++++++
 io_uring/zcrx.c               | 6 ++++--
 4 files changed, 16 insertions(+), 3 deletions(-)


base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

