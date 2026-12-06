Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551495;
	b=YGtR03DPzViIiu8y9RXVyL8D79OyCjOudNNBdP28jvpZ6XA++8nsJq4GPVwaN6ey8xCc
	 MRS9V5GS1EIMCp4Dm/fy2o7Ciluqq5uXkcbWxAispLJHs28NrBcLhurt7ShaPdal/bQFp
	 9Mr4xKf7utcJh8xnApIAW5ifLoMqGCvlfjXfjod0JCl3psfANaNTXZPh9IciQXUfDrAKq
	 7+AeGoBrfN14mfcLVoXU2N1YuZVA8GiK+6UK79Ssk2849oj5aUVWYF8uuD20wHYS3RsmB
	 GV1zg+SRRjwEI2r8VnJIIpY0dEqEZ+IpKxhaS1Ny3QcX5Lc7BnrRA7cViFxtvPY3Mug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SjvAYSauOjY2G6CBkRKbFbTPM5sS4PqmGW1fNyzx34s=;
	b=lxts9/s8U6lANHP/o3RiSCqRyZvn7BxX/ydoSBMEwMGcP1jXWXw9dEUnrKGG8K+GKYAI
	 SoXH1kKJr249XKyEAbxONUkIrjEPvEThUuA7AP4W0oDbtmno55dLCFmO7F5IBVv0F56GD
	 QqCZxmSgtwi23xrxtCGaR00k7MfxkDpQArkMqyt3y3UldWPj+/4DkodYKC382DA0sViWO
	 HVOg96v4GRAJ8yNKd6ISzAGjMIG1Fv2YZi3PyOufxsLWQ5D8/ACIyHApyerRrXKYdD1TU
	 xT6gylspbgJ2mZl6seLC0k517Q4JNMxg4D81ZNKeP9VaBtYc3jVTh/ODZmgPJNLDtSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8y1KVZu;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E46B606A31F
	for <io-uring@vger.kernel.org>; Sun,  6 Dec 2026 10:04:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E46B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p8y1KVZu
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a3c08d6928so3524500c88.0
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 02:04:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551494; x=1797156294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SjvAYSauOjY2G6CBkRKbFbTPM5sS4PqmGW1fNyzx34s=;
        b=p8y1KVZumT6aCwwt964hpDXbL9osViguafkIZPyM9kgyGpvFviALDiZJAdFQ9Eutdt
         97xdBR6mxUheKdexpaC5x/DB+c6dmCm/Mi/Uvvq1GgWBP2nbJHkD3sILk0AWBj7o5zVG
         GtbmwkGJ6z3pAT4Z0EdapXXYbjtAwdaKGrRjC51g29vCKrR3Jn2UIJi8EtYErPd7YGt4
         5UgLkm335lk4scB3XIea2Hn8M/cCD1sP3pV0mtUAq8lHn9iG/evf9khRE4XGl2q7Gx1Z
         YYhFZy8+myQkszoCrQEI6WJsTMIPmGO7XQrtCnJathW+w5OEEfTNSOQbBH1zT7cMF0eE
         TgJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551494; x=1797156294;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SjvAYSauOjY2G6CBkRKbFbTPM5sS4PqmGW1fNyzx34s=;
        b=ovpmyGobJ7Kkx8u2lm1PeWpolExLC1bD3kx6m31lJKTQCcenYqv17aDGauGaARz+SJ
         gZOqcSqGrHg63PQFjBwwfySliNtXNzN9fSgMCRFIaryy7P/MJ07Qti3MlHAuLvYufTcK
         fp8WiSAUHdOIXa/wFiAp+ECAtac/Tk1wChHb+A97pFtJmE/qFu0xYxVM8SzOzueOHMI9
         5t8kQe7j0B06DlUgk9ToksRjD6yqYzAPQidMMwH1XMa6osU/Sm4OV+l0DjAt6cKUk9j3
         zUAsD5AJVyFnYPW8qQweYX1qngsx4JGixA7DmGTpOCHJ5kN4aKW0HhHZfv+ZLtIuDrfl
         64lw==
X-Forwarded-Encrypted: i=1; AL+hErGzmpKT4ZasAbStT3Va/vZVRQ6NXO0ZoQ+7VKNQYpDmsvIimOXNUeyZdaVxgTYeMlGFNsOvhVWxnA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9LWsRE2TsnBuh8iWh0X+VXSAyaD4PQew6bgQFnR9mzQwbQ4PvS
	oJ5c7E3lydgeYo4y5cMxvcQEqhQUeDU5/YyX3PAiUIUjRQC9pGcXv1zz
X-Gm-Gg: AZFdTZdv3IZv9yxm34xjusTbmVxT12BkjSEXSXxDgj+8utwijZmj8d/GepgeYqX3Qz4
	gNxxaqbImODLaeG72+XPUFRvUt/9ii5wvIymdn0ra/MBmDi5M9VCIclF9sH7XOZCKgs2nZspSmJ
	QACqb49d6WUbSmKpXoTB5AzTDs72kL55WD1t0g+MSM3a0O3Y+ug05milmXvc4/6gjmwE+KHoSHM
	JjjRNmdRMC0T6q0HHb9cqdgW8lEuopCr1o1oKaIqo5FkO8C1868m3Z8AGTjHxv9tr9Xosoa8sEb
	CBkD0gezqeUzO2nvFo2TBXF/zCyEaBoONMWLfRPfi8Q7WtZ7+dundGQN3Z0d3te+suNQ0C3xqHC
	75QLDtAjpmXkYa1NBbJX0NyvEdrFRJqTeVp6P404XWcNKYCWog/Q6Y1vcCFBAPSCUjuq/amRSBK
	EdjeLf/QjKTvTrE14k2DGeEWRgfOeBw5gL67RdiYOQUmM9gYHQxjp5Xq+YDWqLv/fmcPUX6Osjb
	gIgojUonqspt+IlDGO9vZbINJnZIi9Ar766RtIRebE5g/YARZrUjfz5ei/WD6uQjYDw9iDMBDk9
	ykpS8Q9U7+EEuUU0MxEwypPaCIjSm1hT2hK86D7IjEswAEEHbbok2dNtCoxH1Bp72g==
X-Received: by 2002:a05:701b:4502:20b0:1b5:cf2b:e2e6 with SMTP id a92af1059eb24-1b5d7258c9fmr6980154c88.31.1796551493947;
        Sun, 06 Dec 2026 02:04:53 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d64706d3sm24295789c88.13.2026.12.06.02.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:04:53 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Tao Cui <cui.tao@linux.dev>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] io_uring: charge request async data and iovec arrays to memcg
Date: Sun,  6 Dec 2026 10:04:47 +0000
Message-ID: <20261206100449.2060856-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Requests that wait, such as readv requests on an empty pipe, hold
allocations that aren't charged to memcg, so a cgroup can hold several
times its memory.max in unreclaimable slab. Patch 1 charges the async
data, and patch 2 the iovec arrays that vectored requests import.

The poll entries and the data of a single futex wait stay uncharged.
They are allocated with GFP_ATOMIC and GFP_NOWAIT. With __GFP_ACCOUNT,
the first is charged past memory.max, and the second fails there without
reclaiming, even if the cgroup holds reclaimable page cache.

Tested on for-7.5/io_uring in a KVM guest without KASAN or lockdep, as
an unprivileged task in a cgroup with memory.max at 64MiB. Each run
queues requests that wait: reads and readv on an empty pipe, or recvmsg
on an empty socketpair. The table shows the growth of the cgroup's
slab_unreclaimable out of the growth of the system's SUnreclaim, in MiB:

                                      unpatched      both patches
  50000 reads                         12.6 of 28.8   25.2 of 29.4
  2000 readv, 1024 iovecs each        0.5 of 32.4    32.2 of 32.2
  2000 recvmsg, 1024 iovecs each      0.0 of 32.7    32.7 of 32.8
  40000 readv, 1024 iovecs each       10.1 of 648    OOM-killed in
                                                     the cgroup

The full liburing suite shows no new failures, on this kernel and on one
with KASAN and lockdep. The charge was not measured for compat iovecs,
writev, sendmsg and vectored sends.

Tao Cui's io_uring patches [1][2] charge other allocations and don't
touch these.

Found, fixed and tested by Claude Code, I handled the review process.

[1] https://lore.kernel.org/io-uring/20261106131829.3228926-7-cui.tao@linux.dev/
[2] https://lore.kernel.org/io-uring/20261106131829.3228926-8-cui.tao@linux.dev/

Hang Zhengyang (2):
  io_uring: charge request async data to memcg
  io_uring: charge imported iovec arrays to memcg

 io_uring/io_uring.h |  4 ++--
 io_uring/net.c      |  4 ++++
 io_uring/rsrc.h     | 12 ++++++++++++
 io_uring/rw.c       |  4 ++++
 4 files changed, 22 insertions(+), 2 deletions(-)


base-commit: 416f1d31a8acea8b45b5da50e78147b83ccf63a8
-- 
2.53.0

