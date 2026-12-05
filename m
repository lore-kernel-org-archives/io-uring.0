Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496601;
	b=lJIR8qP39ozfR5OcyLzMTs2CPm5t/QH0alobKkTKBUSm9oosgUSUoA/3Avh5d5/HcRi5
	 8be3a+oCppuztat61+kv3L5ml0XdfzZl+pI1fHvq6aEC6ATYWvh4+G4zn3S9aUizFdmFO
	 qhZLeCMzHIYmxLDjch6HnU3jof3hSDY3NhHUrKZtWFdVNqzN+k33Vnr6fQ8ldhBinOS7Z
	 oOWAXjtWNAVqLLWNXHnYhcDxTNwh7yKlLlv5nHBbTBzfgJCSdWL2u+BVYwvRxPVQvHVWF
	 5+bJcldhU2VBgxaEoBWv8axnPR2Iw8T6+SPGNRA/pxHUTBcTE8bCwoZBkZ9j0ndTjvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Content-Language:To:Cc:From:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=q+Kjxtaq5ejTQ0eMM0Lja/SyduzIMHk9RCbaxW9JCFE=;
	b=V0SynU5by9xXokdhI/PQP7XjwkrKEMwlfS0UKpoqT7hJzuv/jhjasx0wKs1ALPhywhmp
	 xcM+5WUdNogPJ1OlVWOHvBPVeFcRF7QNmiRL/9ddG0w1X9kVCcGNzlL9BBV8DS5Yrq0zc
	 NH0yIGwamHurP7RQY0zZtdEUCGJmKUGSiWxud1XOurWgamTa8V7goNrsWPI0E6m4WTfxl
	 ExzyCfHlFDTVT39aZLw9McI2lSC+sCibrwUvMrfUf5+Emlm1hNcz3OJvz2+DVNjiyudKt
	 ibWlSpGrVsZERNzaE5YK3oGei6PR/o6JlIFin7foYz4uWoRZcYa5SdVn5Ot5qHqqlmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tsogKIXA;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B094606A682
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 18:49:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B094606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tsogKIXA
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5d60183f9so2499897c88.1
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 10:49:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796496598; x=1797101398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q+Kjxtaq5ejTQ0eMM0Lja/SyduzIMHk9RCbaxW9JCFE=;
        b=tsogKIXApEunCugQSobl7EM0AdU7SBgA31i1ZeqXm5QE2WxX6fxMw04y/niazEJcEm
         vur9IiGwQnYwp2kdocN5yOSoctq3gZcwEJPsPmifGTZKyQYZTa5tXUUlD4hHYZ9Fd9p5
         A4qHMkCzgfiO7xWT2BJxQuuoFFheHqYEQyLzKim+01xqR6KlYGUpuJjTXUHqJre1C6F6
         hkaNqLYVqVvmgHlxXlmGomF8kF4mMXzcIyaXcHF+DPO8YVWR6YHDFgBvkl5nmUrZ2bFl
         itRZ3pjwdyQ6JGf1+5dYlZRyotztI91fvK/FFbmn6ESYvlmO6aiDcz4eRmxUinBrAMR2
         QSUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496598; x=1797101398;
        h=content-transfer-encoding:content-type:subject:from:cc:to
         :content-language:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q+Kjxtaq5ejTQ0eMM0Lja/SyduzIMHk9RCbaxW9JCFE=;
        b=CDbL2n1f+zJfpi6UGoI1+FWOXcd22O+LzLzrjhtRcbTKvA4+DB8o/dQr2IKvN5K/ug
         Wv+LGNXoWtXlA4WAPDbJfeZ9HO9ARh0QQruB7RC71Y9lplItA89BJrYN2M9n/nWukTD/
         Dg8goDObZTvRKL7QqA1e5ZZz/0SWP4APbN0a8MepbA9TW4QF3zfhOvLlVHZ94Af4ERxs
         8fadXkxmEHY7s1O67gqaPzBNGEvtFfXooX2kUAd8PVfXgVMzIWAIUvt4sBSG7I4FIWMk
         y9NQMPK4MDLMX9azLM4NbfspzFG7FkkW13ZQLoLV0Du4+YRNGT6JJvJ33AYIDtvGYSev
         2m6Q==
X-Gm-Message-State: APuU4Z+qtpHwU5aeE77sVB0poqVZYQQVazFmdQ8XhE9nZpElpSUSssh8
	idhSUtnD+D8DvUSbEnuj7IV1Qiiz5pmW2fvspP9ag2LtLlOaWS1KY1zCOIB1TvIFnpIbqO8yHV8
	AwqBw1MQ=
X-Gm-Gg: AZFdTZdrPg/rHiJtp6Pou7L6FpNNOyqqGRS6Lh8CNmHkgK84ub5dAZfij6sSXHWujey
	5/YoE/W1XGPnwW6KZyWa9svfs/d6QUeO85YgW1Cc39GX/COlpVjMM+pQPbVuvC0yuvVoiZWBGnI
	iOyOhSf3fIrMajb5fVgDSm53763W0MHGeSkEqxVUa1Gc+FiNuBorF3n828rfXS8jszuviPBZXav
	G59GiRdRBQdvNMAynOXwABd2Aaw0hcyMZkDAd9sOlrKYp6D1bTUGPYK8kFyO/2pHPNUq10P2ao0
	uNwgaL6ZX046KXFngqjkYM6o0jQ4j2a2JNKnVhksc52EvGFKXVgPcTYdYgNJjGJKgJMNHDuL/aC
	qzH2xv4orJt6ReOIJgecnobYoz6DAM3wyn75SaVeUvxXh/lVujSCiH3q13OpbAv8eL+PUJ1zA3d
	aEJ+O9NGZ9OlKxY5MDzJEIK/QbJVjkw7zole+UZkDT3+04+TEH1XzTpR0GcdjgykpTaCb144Mf7
	gRDFhx6zgIwgrciMqk9ZMeSmI+fGqlSZ851BeqkR6NnfIjgsYTBxqEx3XIjMnt0jvC8ZPVdCdGn
	SOvz/rtZJ8w2Ej3FPyrVgTB9acwElN5hwayd1/ALH/CgKq/SNXY9+VikuP539t/UF9hTdGcdKuc
	uGBhbZTxBLsck7/iiqPpkjyEG4816AQPNjOCuhmFzCbXT6Cg=
X-Received: by 2002:a05:701b:2406:b0:1b5:3819:f8a with SMTP id a92af1059eb24-1b5d727793fmr4334719c88.38.1796496598394;
        Sat, 05 Dec 2026 10:49:58 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6455949sm19059729c88.9.2026.12.05.10.49.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 10:49:57 -0800 (PST)
Message-ID: <8183221b-d4f0-4d82-aca6-d0768216590d@kernel.dk>
Date: Sat, 5 Dec 2026 11:49:56 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: io-uring <io-uring@vger.kernel.org>
From: Jens Axboe <axboe@kernel.dk>
Subject: [GIT PULL] io_uring fixes for 7.4-rc6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Linus,

io_uring fixes for this week. This pull request contains:

- Close a race between polling a disabled SINGLE_ISSUER ring and
  IORING_REGISTER_ENABLE_RINGS, which could leave an epoll waiter
  not getting notified of pending completions.

- Only arm local work wakeups for the submitter when cancelling, fixing
  a NULL pointer dereference when a canceling task visits a disabled
  ring that later receives ZCRX events.

- Don't dma_sync dma-buf backed zcrx buffers, as those follow their own
  synchronisation rules.

- Enforce the per-task opcode restrictions and BPF filters on the
  embedded request of IORING_REGISTER_SEND_MSG_RING.

Please pull!


The following changes since commit ba0084f1402bdf2946282290a3fb0af8f3544759:

  io_uring/bpf-ops: validate loop_step before registration (2026-11-26 09:18:23 -0700)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/io_uring-7.4-20261205

for you to fetch changes up to fc66b07da5f49aed1740b2007bf69e8774e17a1b:

  io_uring: enforce task restrictions on blind MSG_RING (2026-12-05 06:59:46 -0700)

----------------------------------------------------------------
io_uring-7.4-20261205

----------------------------------------------------------------
Andrea Parri (2):
      io_uring: close poll activation race when enabling rings
      io_uring/cancel: arm local work wakeups only for submitter

Pavel Begunkov (1):
      io_uring/zcrx: don't sync dma-bufs

Shawn Shao (1):
      io_uring: enforce task restrictions on blind MSG_RING

 io_uring/cancel.c   |  3 ++-
 io_uring/io_uring.c | 37 +++++++------------------------------
 io_uring/io_uring.h | 21 +++++++++++++++++++++
 io_uring/register.c | 21 +++++++++++++++++++++
 io_uring/zcrx.c     |  6 +++++-
 5 files changed, 56 insertions(+), 32 deletions(-)

-- 
Jens Axboe

