Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787683;
	b=kp/mZgN17lPrpWGH60QA5qkjl31e+MJbA7UVretWZ4r6dsf8IQSlO/su73HWCGEtqbbk
	 jV6aU4JV2uqCGs9ZN0sJuKtQOpTrgLANJNm/jOxV6h+m/mhppvaqg8eb6MFLAKJLpVjaR
	 nDFkKdQ/gUJ4xeZ6kmrndBmePz0UWf3SazbqSaB6u+HBPsZhFc35kCwmqhEux/Y2OwLc9
	 0cNHqra+co4H+s84h+WX6SX93U6e4bjEh6CJCaQr34Sf+fahBv+KWJMmxlFBxqAbb0TIA
	 rMpfbVoeuHAKg9TJnue+SeINpbzXJC1tVPHTspFqeOY+0Yx4L3GPqLtjk7OjosHjGGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787683;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HvsPHq5WyEbkHegRGgrfIB4LyrhbU437E6fD5W0oinA=;
	b=vPFJ8VWwnGYg2Du0yubSDmrxljel3nRcEF/U8Qrxuvxa/a608j30zuv6P5KTAnJ5eDyD
	 uV1AfSqiTZ5rU16oEq8b7b2/EiNVdBjZ0fc1VCCRtAHiXvZ1K6/eT1BkNr+LrH8wQvJst
	 tLYToZ+JMXKdt8FJgrI3YhZpZFVxpxKQkAEvC5aiCHdjYGCbKrgOf5IE917tycYqvI1eK
	 4gFI7jVmioiICx95Ed2fD/3q7++8TOvLgFL6GoR/h6343PR+Nd1HJJw9CLeuHsZM0m8yx
	 sciA1h0EtLxTvMaRQFreo+QvwDo2gtqOUEGIbi6bwhukjQ5UN4HvNq0HWe/lWQMxVZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUXE5Wui;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE00606A31A
	for <io-uring@vger.kernel.org>; Sun, 20 Dec 2026 17:28:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DE00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HUXE5Wui
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94b098d8ce5so249124185a.3
        for <io-uring@vger.kernel.org>; Sun, 20 Dec 2026 09:28:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797787682; x=1798392482; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HvsPHq5WyEbkHegRGgrfIB4LyrhbU437E6fD5W0oinA=;
        b=HUXE5Wuiiocwmpuv/VRNHKQ750bdCWugydwtQ6goVWqcTs8aKgyBohZm4a6Cd7btbv
         5pUqIA87C0JFiRGJP8GYZswtmu42VJg+K/B1rdI5maGYtbZCRjyq+xPzpAUjGMODEBUD
         KDN2VwOfAzz1jabKwWE+aSQFIX5rAiWFusYS3S9+LXXg5ZN+DjEkGHX3ZMZtqf31yvVx
         qE7hWop/PHYkvubJ6W7mG6Ln44O5XgQfazeeUZky6xrW02BPW8WtvL6DrZLnMYXkg6Gz
         dNVwueVlATtcJWflUma+Ht1pVJTlTPLFmDVWDgx+k3K/UMgX33Bj9M0/c9Z3rNjcFSiB
         Un8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787682; x=1798392482;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HvsPHq5WyEbkHegRGgrfIB4LyrhbU437E6fD5W0oinA=;
        b=cUSy4jXGFYX7zgVBbpLl1KMyR842BPVMoCSuhv+hrRcjrbZIVQhpPDfmu+EYA44D3L
         wTH2ozLJtFUIzVAvaFmTx575eb1ymK2EliFnkbnMxW4yzFAN5TOKk/j7Y6uWLrJ9ljA7
         6TpbBopOsm1SGKVVEgHdYS2lIKNi/kZ5mRXgVv7LfNWyZiP9fEQQO1HjWXhi/+rOEAWQ
         qyLKsdH5fbShpxpbNRMgk4C5pCLiiR7cUx0Iny9N/LIJ/LQ2r885S3yjVeN2O0MrF9G0
         VMIFLd+BYVGO28yvauVtMXbA0sO5GHMjqJCXmAI1GiTPBvYl9BhfXsgAskhykqjaxnEM
         zbwQ==
X-Forwarded-Encrypted: i=1; AL+hErHKU65lM2YBNRtIJqFpP2gK1BmoyOXUFJuK5t0UYtX5KMA1maByWz8VXgtDYF+Gxa8a5EWxBZU7rg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBcmOSsVlUFSNJjAJ/iUGNpUqobfQn6qYt5ADq+P16ial8XefL
	CWR0Rw1TxFaSX9HrVbe724O3WH3F58tpvx2xrnzRc0MeROJcxLdQoqc7
X-Gm-Gg: AZFdTZfll4uECy0ofrNW4v3e/+lEdzxHUbNqGUKtgksyNo2dbnqJX/uhwYZc/Wzp6tv
	IgA0yS5x3pDxx/X/NyjZp57AaFjU+g/CXk0AbBHcE2oWlk7lWJ78txJTUuvjcLdiJOWi4kGp/Qa
	xm5i5RuMJ2jNSVgfBx+6rYsJD9LfhS+MDsZkJNAT2jjOyCFLpCWBk2WlNRjltGRrXuyS8UUAcrf
	O3vJJfpeCpIVOpIrGqetXMoKdcfqNnOjYSY4h5lB8Us5ArfgYt/psMfpdmGMIgkcVJBDorZoOAw
	EBUP3vaahNqF+oPFng9GrDRUe6gP1Z9ZzJZ3mal+Ykt+8wYJ4pb2qHf5JzJy+UJxOnc3vzOHpsw
	kcw0DzB42eb5vTfM4i1w81OBttyj1TdQUsiuwwjlXgQgygJSySEGp8rfU+39EpbMT4lEPOc+/SE
	YMkYjfz+osaS+bKfTrcB6LWcI43hJYAumkmK64lfIoi8NlDhcpIVchVVkGbXIs8EUeAehlvCAKo
	9k8NQBXwT+LTlu2BeZMhQ43wr+dUJPpRJAfQSY3PiTHMvsmfXJ5Qfba/Ut2OdhscfLoiw9065CM
	c4IAHce+AlAzmkx1VHFpYfVPPO+WGCnk7bgbXVR771hy9JyNB6lNXy0zBOI7f9srPowsXj4Oj4R
	+Ca8kiNPkD5ALVo2X1IB4DrkO2g==
X-Received: by 2002:a05:620a:294d:b0:94e:c429:1f15 with SMTP id af79cd13be357-951d9cb3e1cmr853955785a.2.1797787682252;
        Sun, 20 Dec 2026 09:28:02 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952b4454d0fsm260890685a.22.2026.12.20.09.28.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:28:01 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Pavel Begunkov <asml.silence@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>,
	io-uring@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] io_uring: prevent mmap offset collisions for large zcrx and pbuf ids
Date: Sun, 20 Dec 2026 20:27:57 +0300
Message-ID: <20261220172759.35316-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218181023.118-1-ndokutovich@gmail.com>
References: <20261218181023.118-1-ndokutovich@gmail.com>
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

Both fixes keep the existing offset format and cap only the IDs that need
a kernel-provided mmap offset, rather than widening the encoding around
IORING_OFF_MMAP_MASK:

- zcrx: kernel-allocated refill regions, including imported kernel-backed
  regions, are capped at IORING_ZCRX_MMAP_MAX_ID (2047), the largest id
  whose offset fits the 11 bits below IORING_OFF_MMAP_MASK.  User-backed
  regions (IORING_MEM_REGION_TYPE_USER) are pinned user memory and never
  mmap through io_uring, so they keep the full 31-bit range.
- pbuf: IOU_PBUF_RING_MMAP registrations are rejected when bgid exceeds
  IORING_OFF_PBUF_MAX_BGID (2047).  User-backed pbuf rings do not use the
  kernel mmap offset and keep the 16-bit bgid range.

Changes in v2:
- Bound kernel-allocated zcrx IDs, imported kernel-backed zcrx regions and
  IOU_PBUF_RING_MMAP bgids to the legacy 11-bit range instead of widening
  the mmap offset encoding (following Jens Axboe's review).

Compatibility:
- Existing zcrx IDs 0..2047 keep their offsets; kernel-allocated
  registrations and kernel-backed imports fail cleanly once the next ID
  would collide.
- pbuf bgid 2048..32767 fail registration with -EINVAL instead of
  succeeding and failing later in mmap(); bgid 32768..34815 are rejected
  instead of aliasing a lower ring, and 34816..65535 now fail at
  registration with -EINVAL instead of later in mmap().
- User-backed zcrx and pbuf regions are unaffected.

The collisions were reproduced with raw io_uring probes on x86-64 before
the fix; both patches are checkpatch --strict clean and the modified
objects build for i386 and x86_64.

Nikolai Dokutovich (2):
  io_uring/zcrx: fix mmap offset collision for large ifq ids
  io_uring/kbuf: fix mmap offset collision for large pbuf bgids

 include/uapi/linux/io_uring.h |  3 ++-
 io_uring/kbuf.c               |  3 +++
 io_uring/memmap.c             |  5 +++++
 io_uring/memmap.h             |  8 ++++++++
 io_uring/zcrx.c               | 15 +++++++++++++--
 5 files changed, 31 insertions(+), 3 deletions(-)

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0

