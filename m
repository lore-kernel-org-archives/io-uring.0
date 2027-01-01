Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833781;
	b=z6NPqqsLM1WDgsyRPMVMw5ecvPXw4bNKTi5KuNPB3L1VcX7AsrqcI2a81IxBiCNyY84L
	 8u+inJCuTq3lr+A2ZpmPzMB3+YtnXA7IlaWDB/MyAfh+Mkd6qY7XuxYfrNXCwIjRTOldl
	 8xl6HyxXw7+ABxoovwTKe9Z7M5RA3ZgSkqDhXhKVSJc8aG1uhNrJzpvqqCTyAetsuiN8v
	 PtrzYywB/F/oIPcia+p/GAnyfR4MgzkQFrgcF4cRBLkuzixmJ6TBO0iQlmk7+bn10IGIa
	 dGHIx6nH2VWAu7PA31dbVAJaudH3hDSUn21yezzqCEJTSNsC67kW7sNiieaR2R+DKQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Fp6tOaLyxrBVLH84fHpfXcKphl/rXc+UgeI27zjCFKg=;
	b=vuARR0EFakeoQqT41+uW+3DUBYH2X9IBFRS3vh/73gKt22hM0eBATtQpWqcGJy4OjAWV
	 53rWLPnSh3+pixsflYBWg4SGJxNAGeAHTWHE+6S/i0gks6q0tIMknkhVQWn+jdwfMGft3
	 44AEmWpEifWlNKke1UHc8ElEYZnF1Q1zJqmnyGC4LAIsAwbzW+aY6ENQupR1U3jXDCHZZ
	 QxTLs2FnLKqJ64pl0LV+h/c+ro5b4ETfn8CXfX9QMq2cwQiBP1Pr/nn8lw/STcJoHP7OQ
	 LCMvwsdYiDhxj+kYsKZsI39SR6APfL7Yv7eTTYVJlke15UrayiYTXU4gIgCjvboAEuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MHxBvBBd;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59526606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59526606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=MHxBvBBd
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-8654be80da9so6920345a34.2
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833780; x=1799438580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fp6tOaLyxrBVLH84fHpfXcKphl/rXc+UgeI27zjCFKg=;
        b=MHxBvBBdIu4O0Vnn9tqSLORWnTNIt/Nx1Agz2RlqO6mn9HD0/FWoViLLoTZBKwFhWO
         sv6gPeMkgl4IA0FBS05tRVOBYNx7XBtl2UEVMqnJhansfck+hMQowzR0UlDNLwZs+SwK
         haqw+kbIp27ofDpnY6H4bSRhkqERvwF0/pTD3fK3my1pAo3STtLMDLk6Z0EXwGLzybRj
         L59KRMmP6gaBgFiG7fcUMwVB2/xngNl0tM1uvt0MrrZYIHQzy3gLzKcbeRdnx/l6oqXh
         GS2jcTjGF1s7FwjHDubI9oIUNYTklTmoSkXKr8OiedYR/ddWQBMDO7i80UM7mcyQdh7n
         cxLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833780; x=1799438580;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fp6tOaLyxrBVLH84fHpfXcKphl/rXc+UgeI27zjCFKg=;
        b=DIdoABiXUfn4ZXV691/as1rOePMUjJTEIDKdoXaK9Eki1GPBJE4QSXlu/rR8VRqUOL
         Kcsc+KNCA9m+Lx2bsKkETXxT8Egjj6xRld5OJsIfgF6NldDjPf80mWKU9pcIOCjjyz/T
         uoYnf7SuvMe8L42C9L9zYVDu2kZa5nNQUjt3sxY1izbook5Qu8u5Mp3LsLVn3wkYAzAA
         aJ/EQ2Naa2I9iRznwERHbED8js/YJ1lS5EhTzkKMN9TbxMwX2Hcnhzqah/lfUFbul4ZD
         yV4XtOdOS+W6aU0k4lrZMf8dhXtC8IFFC1PsBcAR8AAT6ZrL1cDrKA3LtCxj4kRceQgU
         MyHw==
X-Gm-Message-State: AB4q+uHZhDvKxTglI9uG1XQydgvRrSDQHPI8fAYBkkpsg+GtqEQWxvad
	G+kOlrrcWiSHV1u36xPmuf4xOVbIovv2hO1u34HIMSqKgopVcsuQScmB9/qsxEjoQEaYeX0QHh8
	nshQfI3M=
X-Gm-Gg: AZFdTZeOSKOY8XbGWhqUla/bDrsW582KBsZu0uIIDT+jb6wpED4ofwKPWwHzH2PeSfS
	U9jt3AKc+Z5EecllidYCaozmZCD4KX89W4tuTgjLbmFnXxQsWEfjjrTCqYOoiSUloJ+EVk477c5
	4wXP2bRcjoH+B1xvucMun1+NaodVSShsJqqWzT2KT5LKU41ykIBCMlDekpqF2rF3EpSblang6lT
	ly3a8IQhVuJHRibS4c0NKm8izv54TaQuUtomBEXM84I8Q3m25srj4znzotMimM9C6zUf9FpLZe1
	S29eVBDmuvNMQczYeuDmiDPKENV4s7Q98AEjvyGlrjVOA/OHXuXgtyxnfLbZQV924RPBaC9UXx1
	07xypALIjGHpKcOfD3gkkCoQzFWCpdCHE/vReaTUq6Yh8ZIlQWlUMiigsTVHn1Ib6V6KWn21jbd
	XNlZE5lR4iucxskO0F0K9VFSVfz4XXjfgFuAroic6jnmFvVdQWXoX6hiTXEdrjTZdh54AiAPr66
	N28Ww7plOZ0egb9WqlrUzlHrIEOzdnnL0cxDKmT9uv1dUY6mP3F5rzubkXdd7L9HtbRXSw+Caf5
	/HYUTVBUyWi4oFpWXjDhuN4Y76/Vgxb9zlmsEDioG2ww7KpFndZ/dxxbmpk+okh6/xwiYj1xwaM
	sKcPZCY8WMVhhh+JbWTq5a7EOc4LnP4CPIoX1kNup56zWaqBud0BgBlNwJQ==
X-Received: by 2002:a05:6830:2b13:b0:866:73e8:f759 with SMTP id 46e09a7af769-86684070862mr29270384a34.31.1798833780282;
        Fri, 01 Jan 2027 12:03:00 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665b03053asm36188620a34.10.2027.01.01.12.02.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 00/10] io_uring fixes for 6.6-stable
Date: Fri,  1 Jan 2027 20:02:47 +0000
Message-ID: <20270101200257.2871077-1-axboe@kernel.dk>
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

Here are 10 io_uring patches for 6.6-stable. Patches 2-10 went to Linus
with io_uring-7.5-20261230, merge commit a30bcfcd6b82 ("Merge tag
'io_uring-7.5-20261230' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

Patch 1 is not a fix. It is commit 4bcb982cce74 from 6.9
(for-6.9/io_uring-20240310, merge commit d2c84bdce25a ("Merge tag
'for-6.9/io_uring-20240310' of git://git.kernel.dk/linux")), which makes
the request flags 64 bits wide. All 32 bits are in use in 6.6, and patch
2 adds a flag. Please take patches 1 and 2 together.

The series applies on top of v6.6.167 plus queue-6.6 at stable-queue
commit f7c7d333fc. It doesn't apply to v6.6.167 alone: patch 9 depends
on "io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET",
which is in queue-6.6.

Patches 1, 2, 5, 7 and 10 needed changes for 6.6; the [axboe: ...] note
at the end of each says what was changed. The other patches are the
upstream commits as they are.

Testing: the liburing test suite (liburing-2.16-5-g9739fd2e) was run in
KVM guests with PROVE_LOCKING on two kernels: v6.6.167, and v6.6.167
plus this series and the 4 patches of mine that queue-6.6 has already.
The patched kernel fails only tests that v6.6.167 fails too
(io-wq-unused-exit, napi-test, send-zerocopy and timestamp), all from
the test environment. v6.6.167 also fails accept-cancel-wake,
link-timeout and recv-msgall-seqpacket; the patched kernel passes them.
No WARNING, BUG or lockdep report in dmesg on either kernel. io_uring/
builds without warnings on v6.6.167 plus queue-6.6 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/10 io_uring: expand main struct io_kiocb flags to 64-bits
       prep for 2/10
  2/10 io_uring/net: send a blocking connect() that got -EAGAIN straight
       to io-wq
       A blocking connect that gets -EAGAIN is retried from task_work up
       to 127 times, and a cancel can miss it meanwhile. The retries are
       counted, and it is the caller's own request.
  3/10 io_uring/net: pass on the wakeup when a polled accept fails
       A connection stays in the backlog until the next one arrives,
       because the accept that failed took the only wakeup. A missed
       wakeup on the caller's own listener.
  4/10 io_uring/poll: don't claim a wakeup without getting ownership
       A missed wakeup: io_poll_wake() returned 1 without owning the
       request, so no other exclusive waiter was woken.
  5/10 io_uring/poll: don't reissue a request that is still queued
       A request ends with -EAGAIN after 127 wakeups that had no event
       for it. The retries are counted, and it is the caller's own
       request.
  6/10 io_uring/net: keep waiting when a connect retry gets -EALREADY
       A connect completes with -EALREADY while the connection is still
       being set up. Only the caller sees the wrong result.
  7/10 io_uring: start a linked timeout before the first attempt in
       io-wq
       The linked timeout isn't armed, so the caller's own request waits
       without one. It can still be cancelled and ends with the ring.
  8/10 io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
       32-bit only: an idle SQPOLL thread spins for the first five
       minutes after boot. The loop calls cond_resched(), and the thread
       exits with the ring.
  9/10 io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
       The retry copies the peeked data again, within the length of the
       caller's own buffer. The application gets wrong data.
  10/10 io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
        The retry discards more data of the caller's own socket than was
        asked for, or the request waits until it is cancelled.

Ardit Dulemata (1):
  io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit

David Zhuang (2):
  io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
  io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC

Dominik Frisch (3):
  io_uring/poll: don't reissue a request that is still queued
  io_uring/net: keep waiting when a connect retry gets -EALREADY
  io_uring: start a linked timeout before the first attempt in io-wq

Jens Axboe (3):
  io_uring: expand main struct io_kiocb flags to 64-bits
  io_uring/net: send a blocking connect() that got -EAGAIN straight to
    io-wq
  io_uring/net: pass on the wakeup when a polled accept fails

Kavish Sathia (1):
  io_uring/poll: don't claim a wakeup without getting ownership

 include/linux/io_uring_types.h  | 80 ++++++++++++++++++---------------
 include/trace/events/io_uring.h | 20 ++++-----
 io_uring/filetable.h            |  2 +-
 io_uring/io_uring.c             | 20 +++++++--
 io_uring/net.c                  | 56 ++++++++++++++++++++++-
 io_uring/net.h                  |  1 +
 io_uring/opdef.c                |  3 ++
 io_uring/poll.c                 | 26 +++++++++--
 io_uring/sqpoll.c               |  2 +-
 9 files changed, 153 insertions(+), 57 deletions(-)

-- 
2.55.0

