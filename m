Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388472;
	b=UAbTkKUa9aHkj9bNlC2SKubBzjNsxepn8x2us+Imquz3RfT0OUrkNtUrOK0C4tzTn1wu
	 xYB9BW3d9VgtZ542f77gR1Kcz8E8P8gLEV+bKjrueEZGeLk0SlJM8ussGgtkxLsmobjGK
	 KEIjVYQAjxpNXXYOQF6vV7pfyIMsIQV19jTs1NPQ87kd2S5T6ai07YMB4Ty9AeVZ1wQfG
	 EyOyRAeY/CxpHC9odyNaefYHnsYVDF+juKSAp0UiRWyXerQMD0p+2JGIrc8JGr0BwndY7
	 /7+fYEo4a2bKFyqG9pGQ3oxu/qkrXdxmrRv4TpdeyoFmOJbPYye1sr2HGx2/k/0/OmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=XvIT33lTIDnPy/n5S0Wky13JJ97eJMbSU7gg3A3lNCc=;
	b=LBI9p7oZaMaz+M0heuBSCkFtTO6um2gG+P9YQwDpu2hW/W+RNN7n/cX6Y8AbDqhWhfUc
	 Uz1hfGrM0pqKIlymaTSYN9vhBgACu/YngmR+dLggPu6TPWZsgSPxA1Tuqg+8e2HalOrn8
	 dyTYNwQ16Ifo4cwMNMOKk7EescUN5zTkK5Z9r0drtreqS437w24kpIhYEausP03cIcXU4
	 XJhuXfT9PdQY0EtbREQxELHLqzuHQUy+66i5I9yb3rFTIAnCA7ksE0iy31wFGXMuPSDvC
	 NEjOQ1bojiaCfkO+55jBUfnN1e0XMAvPG4m0/aKocEy4jQNQeEcJt9hLPDHJ1RnXGWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enew23gs;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA6A606A685
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 02:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA6A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=enew23gs
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1391119c88.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 18:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797388469; x=1797993269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XvIT33lTIDnPy/n5S0Wky13JJ97eJMbSU7gg3A3lNCc=;
        b=enew23gsmVVelypE0FATFZCb28DUNeEMAFybj2GVTEuG4F4kT5pos07f4VbePF1YgI
         IpdzVUNL9yunq5Q0NJSEjx4X2Hxo1l3MhdhHBFm8+4BJDy98pwaKxW1i4tm3Wov5JD+Y
         RXikIa73fjUJyymTggKFQj8mpwWJDvTOfZIKoOjBun6hRKwgwkinZLFJDxcz1R8sALFx
         IjEO6/tlR8ANMQMESIfGPyQeR0Poe9kKaZRUTTjA5uc3QeGu4DtLFQ9sNRxBlFkCM4jh
         VFch7cTSXnHhl02M7mYMHf6AW3Sdz8awfc7gzwFzVXO41CcsyOOpFeGmyd0S83Ae/jIS
         p+DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797388469; x=1797993269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XvIT33lTIDnPy/n5S0Wky13JJ97eJMbSU7gg3A3lNCc=;
        b=RPdj+5bE0xbi6SOFCeUG24dzXTZWwbVcy+P6dDZ6wd8cd0704S/QSpE9BgXVKSvOT7
         /H/MKP2sIPfXLnuNLAQ0Bljm0rtkjDf8Pl+t0wMRm8rcJ9JXAiXUtajIKPSW3RYFVmrS
         sxdddUxI/Grkv2kiXxHd20qR00cC+peXOlMhuYtmILrZXAHbjtZpwBtJyPXZKyD/RYyh
         8ot8ezEJMtIX4zM2zCAK8toMTlfcsjgvteg4LmMRVr7baxmdeIYTneqBf7MsJtapBFnE
         Z5RtwocPDvEltAJVs4+vryga6pRFejA5scFvA98D+9I66PJmzVo1oPm7FTDK7U39F7lt
         DSig==
X-Gm-Message-State: AB4q+uE9TVpG6ESr2tltITD8jbcNXsXiSM2dnLcZmOymUXPFBQbyGhrq
	aLV+y6OvFN3MDFw6PDVKzL68OhSauu6dKyBJUZ9T3V3df6cnFCfuw2Xk
X-Gm-Gg: AZFdTZem9K1tAt+JOEVUbAbhj/yYRjcYnjtFX49aul1TZTkXYDHz9qEOjHi5kI+lUqy
	P6NOK6CxOGJOApWxUcmb2mD8/vqNP38TG0rnwXyX29J95/e6psrfByNhsbIJY5ZICuJMMEEcb56
	A2tZmiL/H9xVTqO00zI3hAKpmbC4EjYAkQQdFS3BMVv5//DqShU9Otio55ueo1IGX5s5E3p2/y/
	C+q0iRWFqZtiD461qHw0XIL/zv7U4/rgcKMbR50ro1C8r3e4JNJsHG/gGR94VIOtlpszzjoQVD3
	+BHaTXZc0m6caqPcepLEXUDCYBmsxHtujmYWsWunrEkHoFTBtBn8F3KEw8U8DnF4eEWXCOVQo29
	gKstvrkduOmLGF7l/Yyr/OQuigPyGrWtWeXnQK80aKCye+Z51LxXqO1NIIpmDE9TdS5br+hDDXR
	WIqbjx6nJ8K4LU4DpzL4uCRvanqMvDLoYNXFVldLVctO6zuJ5Crxq50eG8XspCA0tML8+qbkFYY
	q6BCSmj++hLsalBY5VD7FZhmV2d56ZwC9rQ3hzTxJGNfDL7CUKnfpKiSv/ZwVVOg/qQ+C37QR+q
	C72ssSLEsQU3Q5nPbpiGWiPohotV1drcSS+eqlz1w/sosuLc1RsVDko/87uE40/6jpU78lipX1g
	3d4KlO5lGjWpU21sICViQ5z86TysMUAD6PiFh+CqgMwaw4p016LPkNWGpd6NxvGqjVyc0URjGNG
	qXYeNHxWVqjg3mNnJC4SNu3+rbh5UIMDcxH6786h2M0xKM5zB618CA7Q/U5XHFq+xzhhNHbQ/PA
	mDZQi1dVvQOLPapseJm1WbcokaSAgVJZ1050s51lME1n/XVSisO/DKIavPD0vTxiP7iQrU32fWh
	3D69j9MsUdeSDazZKiErgOLe4HrzzkGRVMJxcTxG66owvphUHBM=
X-Received: by 2002:a05:7022:b19b:20b0:1a8:4997:65f6 with SMTP id a92af1059eb24-1b859adbab3mr1348655c88.20.1797388468196;
        Tue, 15 Dec 2026 18:34:28 -0800 (PST)
Received: from localhost.localdomain (ip70-179-39-84.sd.sd.cox.net. [70.179.39.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm8044614c88.1.2026.12.15.18.34.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 18:34:27 -0800 (PST)
From: Artem Andreenko <miolini@gmail.com>
To: Jens Axboe <axboe@kernel.dk>,
	Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org,
	Artem Andreenko <miolini@gmail.com>,
	linux-api@vger.kernel.org
Subject: [RFC PATCH v3 0/2] io_uring: add CLOCK_TAI support for waits and timeouts
Date: Tue, 15 Dec 2026 18:34:25 -0800
Message-ID: <20261216023424.50214-4-miolini@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2112; i=miolini@gmail.com; h=from:subject; bh=zQva9ZrRl/04x1vkrj3ndJ9lLV9bd5WrPoBY6sycEwo=; b=owJ4nJvAy8zAJebzwOiZnvnNTMbTakkM2Yo/Nj59HsH0y11QOmZFZnjFWlt9oW2rQ0XvO9/ou L93us95y1kdE1kYxLgYLMUUWRpb56/Vv//ZO6bEzRZmDisTyBBpkQYGIGBh4MtNzCs10jHSM9U2 1DM00jHQMWbg4hSAqZ6nz/CbbSNz+tJrkZKeH7nakvpTf2XfuaDL2Mq+ZS7nwp95AhaTGBk2XL0 f1R68cv28S4p3uYrLTj1co/9m0sUr2jf4k4XaVr5jAAA43VAd
X-Developer-Key: i=miolini@gmail.com; a=openpgp; fpr=81859FAD2FDFF34B5C74463D4CE032E62E37D969
Content-Transfer-Encoding: 8bit

This series adds CLOCK_TAI support to io_uring for both
IORING_REGISTER_CLOCK (ring wait timers) and IORING_OP_TIMEOUT /
IORING_OP_LINK_TIMEOUT (via IORING_TIMEOUT_TAI).

5G NR gNodeB DU/CU radio-slot loops, O-RAN 7.2x fronthaul, and TSN
workloads anchor periodic activations and TX deadlines to PTP-steered
CLOCK_TAI (matching SO_TXTIME, sch_etf, and bpf_ktime_get_tai_ns()).

v3:
- Rebased onto axboe/for-7.5/io_uring (e2497e33c).
- Patch 1/2: Also update io_uring/loop.c (from c4d70ebc3d91) to pass
  its snapshotted clockid to io_get_time().
- Patch 2/2: Fall back to CLOCK_MONOTONIC for min_wait (min_timeout) on
  absolute CLOCK_TAI waits and for relative IORING_OP_TIMEOUT /
  IORING_OP_LINK_TIMEOUT requests with IORING_TIMEOUT_TAI, so wall-clock
  steps never stretch or prematurely expire relative durations (reported
  by Jens Axboe).

v2:
- Patch 1/2: Add Fixes: 2b8e976b9842 ("io_uring: user registered clockid
  for wait timeouts").
- Patch 2/2: Fall back to CLOCK_MONOTONIC for relative io_cqring_wait()
  timeouts when the ring clock is CLOCK_TAI and IORING_ENTER_ABS_TIMER
  is unset.

Tool-assisted content note (per Documentation/process/generated-content.rst):
An AI coding assistant (Google Antigravity / Gemini) assisted with source
analysis, drafting the patches/changelogs, and rebasing onto
for-7.5/io_uring. Both patches were built with W=1 on arm64.

Artem Andreenko (2):
  io_uring: snapshot clockid per wait and drop clock_offset
  io_uring: add CLOCK_TAI support for waits and timeouts

 include/linux/io_uring_types.h |  1 -
 include/uapi/linux/io_uring.h  |  5 ++++-
 io_uring/io_uring.c            |  1 -
 io_uring/io_uring.h            | 13 +++++++++----
 io_uring/loop.c                |  2 +-
 io_uring/napi.c                |  3 ++-
 io_uring/register.c            |  6 ++----
 io_uring/timeout.c             |  8 +++++++-
 io_uring/wait.c                | 30 +++++++++++++++++++++++++-----
 9 files changed, 50 insertions(+), 19 deletions(-)


base-commit: e2497e33c45ad8ab8368a92b8160f68f8b18b730
-- 
2.54.0 (Apple Git-157)

