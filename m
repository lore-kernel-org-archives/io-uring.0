Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910647;
	b=QbOoNMLE1sFPZOf27WuMVBZoowPpE27j4lF1FoC1ofUuMUE5Hn6XJYJ6v+nKer0JkgBu
	 HQXutb6N9bVlXRFezo/LzRCAEUat3b+RCTDF4j2hhTKPMv/6jgBEsBOoR/kebvE/QptGL
	 jfx1ppBqgORmjycgvf05jCLsN7qbiFHWSWJgraVlhGW0ks7dpaAAMedI0ewZqIl/Z8e+M
	 1Vr4tN1q9TuyeVch5ntnTo0eCku0Bim00Jx2YMS9QXFg32SFQGeYH5DNiRXxmXISNJ1Ui
	 TgGbpTpDJBcwyGjA+mVzfrS7yHKqzfSL1rtHZtOOL0r/TCGL4Ruy4I9zSy32l2YXxtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rN+rDgXOt3rInAYgKKxHSYyoqIfOIdpRPWAT4vDYbLE=;
	b=XWOfSsVW3NqVuyS/WhA5sBuTiDY+Xo2IxjVrzQclzM8u/UzourFNmtlfBLz6oE/Kd3E7
	 hYmT7D3zv9u7pso9T4/XCMc0rlcaTCo3xavzLU7v1Lsa9HXfXEF53AwqC4sdjF3Zp0lX9
	 bnmBG7Kz3V73Xcabm5RU47nPOJticbxIftoNfZXOzR56JTx5RM/C2UHW+9khG/X8FHE9z
	 kPPkSYDpXc3JbP3WwrR54vV2ghlmLCnx0cuJZXHmR8W4hY6I+ZAyWL4ciWphiD0WZ4lPZ
	 n4MLs4g2N7udoRMiXGyJGFaIC1eHYTWo730nRaiQZMIY6/dScawYrCkCdKv2+1wG4ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BjiUhKYM;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C18D6606A31A
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 13:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C18D6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=BjiUhKYM
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-46556b9e02cso761227fac.1
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 05:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796910645; x=1797515445; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rN+rDgXOt3rInAYgKKxHSYyoqIfOIdpRPWAT4vDYbLE=;
        b=BjiUhKYM/qUSAApDfn2ketgTD1j1R7urJieGdg7Z+j5qEWD8wa3XMgoSxmD+fNTQhj
         sE9qKWeed/8CzBM7XGEbsQUk8rdR6SpUcjXqwKLSEI4oNFIwU1t0bLsLqxjpFMZsLGsn
         xvLn+iByPCUTRV8/XCY4PtcicFFxwxqh8++t0UTsJ5tn+3TFbvKOobk7XXDfv8QN7eN8
         vS3gfP/MwrVMWMJCIImchcRRd0OpZ9mka28+Q49JlRKhCUuoDtzQ8NZAzFQ5iyEgsLQv
         XkMX2Lw39t/4yzWKfGQFg4FIool25tsu372ePumugPXB+Ec1063pMhvigYGgXcLyASFk
         74QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910645; x=1797515445;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rN+rDgXOt3rInAYgKKxHSYyoqIfOIdpRPWAT4vDYbLE=;
        b=N+ivzq0jmrhGCo8YYgILZ/pgUE59vIx2jX7cmnC6gBJV7JuWxSUOq8Oe9Yz7XZJnGO
         nLOh6AhzRypfWO+k7GAtOaYNX7qhPKA/ldsivBC9EgwAGxuACQAA6QptY7UpaPRRaM8V
         kY/8x4p0bJ1kdAGkT5+K5AeMckoWbx4VvT5C1J3xE70hmFu3OQBqUqD5HmHOB8nCIaCH
         OKP4QXpRlUHieJjzznEeaKVawLTzCwsNqhgNqf0CjBrBPPsVHmGeXsZ5241UAKvSNCz/
         NB1DMoMv1AcefPL2crRjLwjc+blBeUaq5cHksN7ZQJz2UFEyI7xOvSICSjM4usQteAOm
         Itsw==
X-Gm-Message-State: APuU4Z8UJ/YNTjmnn353CFZt+AvIWAETo1U9u24TuBFO8N4/tOlep0d2
	NfdYClu9wFa9+TgTKuI2rXizM0Sh+GMIQYjAZUHXRxt4HiNIIaETMO5efr+havymkTA=
X-Gm-Gg: AZFdTZe3hFVnUVjavn2O8xB62vciiOEEcZ/Wg0Ah5X7Bfpy5rdTjZ4GfeHg3EJF3gm6
	FxPFf++aKT/FF5yDa4Td66OTXSTv2lZTnQOTKP90NvNEfOz+0lqK0NnrAzc//4qh0ZgIcmY6Phf
	WeHYO580EHI4XZJgjW9Zb0OXgCEdP9bKvMBFyMfmbDOOPpx2WXxur/WTRM3L3bE5FsBd0eW2MC5
	PQmTWeELflWgND1IX0juUYlAydcy5gTl/hlC3f+lQMDaKAEQ9WN0fSSHSbrAMD8IJ+a/wzUeQQf
	EhfA/DCXaNoCCoe66z6LAYChlqAR29xOxlwrRqEqCmnXzk/dzBn+sKFUOhLsAnjXMxc+6rIMAK6
	dzROya4fesZOCT2z7XW68tgaN8Hima1uQTILVZQWe+gIegJfRX6ogDFVC4Tq4C76cA9YcuHyPwO
	E4SJOc3H5np5O4dNJX5f2ULXGzRKxVsyWs85NJhX42Jh0BPEmigIBmXk7RlPEDWOkpZJ+ADkrOP
	nxQOwmHVja2cMXOkTyCkRE6J/XHoiOOo5OayMdtv61eow3LztB3wFYTOoMrROv8FBkzpg7u0Yff
	lkbnUYebfYmnu096fXwSA6JbBpI42RM7pbyB0jO5v+Zj5QkJLDYcX+CHzzy2GprSx4UgvD4DKYJ
	kjk06J89PfZ+0nyj1xfplNbI/4lOBPWBrHoBp
X-Received: by 2002:a05:6870:3191:b0:49e:241:600e with SMTP id 586e51a60fabf-4f7aedfc32amr1808240fac.36.1796910644653;
        Thu, 10 Dec 2026 05:50:44 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c1030fedsm4241446fac.11.2026.12.10.05.50.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:50:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 0/2] io_uring fixes for 6.18-stable
Date: Thu, 10 Dec 2026 13:50:40 +0000
Message-ID: <20261210135042.1301374-1-axboe@kernel.dk>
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

Here are 2 io_uring patches for 6.18-stable. Patch 2 is the fix. It
went to Linus in for-7.4/io_uring-20261021, merge commit fa899d500a0e
("Merge tag 'for-7.4/io_uring-20261021' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"). It has a
Fixes tag but no stable tag, so it was not picked up on its own. Patch 1
is a cleanup the fix needs in order to apply. It went in
for-6.19/io_uring-20251201, merge commit 0abcfd8983e3 ("Merge tag
'for-6.19/io_uring-20251201' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v6.18.67 plus queue-6.18 at stable-queue
commit e962a576858c. It also applies to v6.18.67 alone.

Neither patch needed changes, they are the upstream commits as they
are.

Please take 1 and 2 together, 2 does not apply without 1.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was
run in KVM guests with PROVE_LOCKING and MEMCG on two kernels: v6.18.67,
and v6.18.67 plus the io_uring patches in queue-6.18 plus these two. The
patched kernel fails exactly the tests that v6.18.67 fails (napi-test
times out; buf-ring, read-mshot, read-mshot-fuse, recv-mshot-limit,
ringbuf-read, send-zerocopy, timestamp, vec-regbuf and waitid fail), all
from the test environment. No WARNING, BUG, lockdep or KASAN report in
dmesg on either kernel. io_uring/ builds without warnings on v6.18.67
plus queue-6.18 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/2 io_uring/memmap: return bool from io_mem_alloc_compound()
      prep for 2/2
  2/2 io_uring/memmap: fix non-compound alloc fallback with memcg
      accounting
      Ring or region setup fails with -ENOMEM for the caller; the
      short bulk allocation is freed, nothing leaks or crashes.

Caleb Sander Mateos (1):
  io_uring/memmap: return bool from io_mem_alloc_compound()

David Wei (1):
  io_uring/memmap: fix non-compound alloc fallback with memcg accounting

 io_uring/memmap.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

-- 
2.55.0

