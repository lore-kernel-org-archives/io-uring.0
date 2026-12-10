Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910653;
	b=4y7+Rkh8UvuxRDblo7poV0DG+wvSkyb4objD98tsy8PcyLdcl2XbG01PuGPHlp33Z0jt
	 MbjG0FxOW1ubfEk2YMxo+tDTU0BQyARKPKJL1oTgEFKiRedaSynL/g/ER+7NwE4xof1F/
	 XulmYNIP8bu++rMoaCK99DC9mID9Zio7FaFOJ0NcwEAI/t4Sb8VOpr5PaiP7RN3gXSeMS
	 tF3ESW1CCnozekxhStfXZMRrqbcBf9XJUKVvseb+xdsBs/D3mL0sHv8gfVBRGWucLOFj4
	 1hiF9mSfz75Bk0p+/jqfaX/yMY/jLE9MXSOEEYQM/GKOEmZuh1VkkzvhvnagTm+LoEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=eXSs8TC2HSUNJYtemlDjjLvH8paf/yM/g8faqic93xc=;
	b=xBVGvimjr7nR9FU2PTkJG7/edU7DC/kwgTGQRxOfulcaBWbx67zaKxh1aOxL5B/RqyqQ
	 MKV67r/uZxQTguIuyujjZNeAK9MoT4d6tVc1hcvRUOepIbuf28b5uM4O2CWjxuQLonpSS
	 x8yK2n9P1MprWWtJGQeuuGe+FZNlNaRJ5eAF3W8ztkTGzbei/2gguSrSTy0pdXAgTmdjC
	 lRcYUMCnPYoBmIk/Yc9Hggtozs2DMT7PRBc3hJuSmRFvNTF+sZaXNGGL9RgaeMHeRydbI
	 kakNdZh80dDyAqXEM3dYntW75b3GBAyYMcHsLPjLFy+tAno1HnOvOcOAZgmpHVMLJew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kwcIelxB;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCC7606A327
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 13:50:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FCC7606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=kwcIelxB
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-862b090e41eso1152130a34.0
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 05:50:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796910652; x=1797515452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXSs8TC2HSUNJYtemlDjjLvH8paf/yM/g8faqic93xc=;
        b=kwcIelxBaXKCwq1OMpNxHvYHbgkPn3fIXARw4yd7oKtskcmCs1HClBxDgBlfYISKGg
         tnVuYi/K83aJwRZK1UtL02zzFzPZL7XzDl5o4AqffC9QeVxVVBWZKQkHtKtKKUTM1lHp
         gnx3WZC3oMCBwfqkMaTLtQ85X82k6K+F3g7t+KfGYrsRY7IZAEtkZxChOx4lihUve0VC
         RShp+q/ZQZ9xQ6EQ4w/upCNRZ8I2SAsNH6lz8oylNOZ+cRieDTcC7v5z3C347UUIXeEY
         BwfcQNSBfNDaUAwZYjFQXXHhLM11v5v63C4rVnzwEzUvHYEt3Ums3TAXgdcABNhE2iiH
         afbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910652; x=1797515452;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXSs8TC2HSUNJYtemlDjjLvH8paf/yM/g8faqic93xc=;
        b=ebyHfZKDnN30jceTRrohFaOw48z7lMyqvijFCIa42FYrqpoheoXgjbaWQ/rsTkmDZa
         l0IQcP7L0bUmKQtcohjVHles4FyprtvvyNKqXE+PWecXHuOxsXMVATQPx0YP4oKgEy9i
         4wec3qD6Sw5nr3R7FrsyNNt8+kd+c6kwHpzvVto9H/VmkIKAaCl+Q+nFOBm4tKwajM81
         8sU4u9zPZxNoE+2vvPAUDqG5Wjmmp/HiI45dDqgdPwCtO+WehRiyRnWPm/3ogxf+nRpq
         xr9UZlqTwS8VuaX5oD/C+WE3fCFdHi1ZFJtzgdoIcisGPjQ79U5kaXREKeeoWYVGKsCD
         gMXQ==
X-Gm-Message-State: APuU4Z/e13x5St+BBV362ANqADQFa2CBRa2cGH/eYvLDBbTw/UOCmw19
	ry/EFcCxW/Ixkr6b7yCyH6MLvH5SB7c/Hr07cqL4qt7kEwtnaKJR36k3vCFvjakt3PU=
X-Gm-Gg: AZFdTZesU8Co9tKV3ba9MYVhZfGocATahY/NwDwUukKUcQX/hHHV5eIn6anXyfhZ5CU
	JeNWErdCoinTuW/n/JvTgyURq00rLjOxCUXIlW2xNF6RxmG3609KCulc0KGhACs86duiQM7yHqH
	+dGvKV9jlrUv05lj3wDPRMNDi8p+x1QNVBGj+KJe9tgcfQG1XzO6MFMq6gT4WSzyQbsnycRlrS2
	S0YR6YE17QbXD2R8XdNFZSc2JJzvDKxkfU5pjHN1uttlUTWDpHNKWyjBZqGvdCmP5w0bKj2ZC6c
	FP8vEhxnK0KZdWpd9MLWqX5PucxmIRHYvYvP3oPIg/ku2CoY5lvz8oNFsMRzSWq+4+SFljIUSMu
	eDaTeA6AB33sRsmascbtfrw82nmq4q89aN/w1TJcYEPe9QjmVWJOyfuOZXp/xavWAqWwLwBDrjj
	IYOfO0wY/fHGJ1mkzecx+i7JlycRoHgdCKT7FKLprs75khrNLxJwchfDGEtQh+w6AD25PbeEvdY
	Q7oijFYqeRAxDfPyrnd8YgZ83DgSketw2UsokVsMyXDtDIFm4N7gEt4DrzF5Z8Y+pqeU85Wi7rl
	T1tmVyVThXkS41qA5TU8UZTosQxpRplC+itaunZktrLscEYPjQ2Pc2nhZUhv/qfhWQwwMkDpvIb
	zuS0hPYx35HguytCOos7I7kUy32VKJrdjwann
X-Received: by 2002:a05:6830:7192:b0:862:c062:392c with SMTP id 46e09a7af769-8643c4ca7fdmr5900129a34.14.1796910652294;
        Thu, 10 Dec 2026 05:50:52 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d98032fsm5315117a34.19.2026.12.10.05.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:50:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 0/1] io_uring fixes for 7.3-stable
Date: Thu, 10 Dec 2026 13:50:49 +0000
Message-ID: <20261210135050.1301970-1-axboe@kernel.dk>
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

Here is 1 io_uring fix for 7.3-stable. It went to Linus in
for-7.4/io_uring-20261021, merge commit fa899d500a0e ("Merge tag
'for-7.4/io_uring-20261021' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"). It has a
Fixes tag but no stable tag, so it was not picked up on its own.

The patch applies on top of v7.3.8 plus queue-7.3 at stable-queue
commit e962a576858c. It also applies to v7.3.8 alone.

The patch needed no changes, it is the upstream commit as it is.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING and MEMCG on two kernels: v7.3.8, and
v7.3.8 plus the io_uring patches in queue-7.3, this one, and one bpf-ops
fix that is not in Linus's tree yet. The patched kernel fails the tests
that v7.3.8 fails (napi-test times out; buf-ring, cbpf_filter, futex,
read-mshot, read-mshot-fuse, recv-mshot-limit, ringbuf-read,
send-zerocopy, timestamp, vec-regbuf, waitid and zcrx fail), all from
the test environment, and iowait, which is flaky on 7.3: run 100 times
on each kernel it failed 19 times on v7.3.8 and 3 times on the patched
kernel. No WARNING, BUG, lockdep or KASAN report in dmesg on either
kernel. io_uring/ builds without warnings on v7.3.8 plus queue-7.3 plus
this patch.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/1 io_uring/memmap: fix non-compound alloc fallback with memcg
      accounting
      Ring or region setup fails with -ENOMEM for the caller; the
      short bulk allocation is freed, nothing leaks or crashes.

David Wei (1):
  io_uring/memmap: fix non-compound alloc fallback with memcg accounting

 io_uring/memmap.c | 8 ++++++++
 1 file changed, 8 insertions(+)

-- 
2.55.0

