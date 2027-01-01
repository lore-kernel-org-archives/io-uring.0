Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833760;
	b=5pwCVXgdh5X6EaWLY+R4Nmh/U1kPEvjgSGnFLEvNozp0tyvJ3HMJG1zD5hNrM5mN/KBh
	 EsHjqWJrkxvTiiKyzNYLDtWEpEaIrUniXlR3zL8hF4v7X/ZH8jRacENh+aroXWqsUncvz
	 DHRic7rfAGMk0/ulbXr9NkIO9LfdZhTv3I2FcgFpI/3c6PT6+guuMwdwJJ2W0pQCp1XPO
	 I9nbDF4UmrANjPw8FqufpPGotqf7Ms671OEo9CyNN8YYmyZK9b/3W5DYa+63be0D8Vfce
	 wvQ3Z7I2vfRdL/3uSAyzJwAhfPgKtCXon4yYD9eRi/nctKTOhdxlafr2pDebwqo5ibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SQveO/nUEE1VrLzBIKgB5vgQff7yeoanCPAuaa8ZUGM=;
	b=5iMmc9xbBRs815pmW99/Sii6Y9KRL8m8X3XBzHREXDVQntnUaxFkfq74LN6eH4tiHN4+
	 b7AvpwSIlqJaChSHQnukiAHW6kzk2+GzCHPWwxc0du8bDIlfHdcG/fTmbhRLEcB8JHtHO
	 2pGSJ9rzTOnmsGvTxHR0QdqXP5B+VXrN+Qh45534wj9L98YQWjwHA11uVhPVbI1Eu5V7w
	 yXTacP0Oxv4YVpSX6s13gkmHqzA03QeggmOoO/Tyk7ZUDn9R9LTWqsJFRsZ5gO0Gxd/Ym
	 IaqxULp5Vo15ugdhNWHxSK+utGGASi3EYUinX5A3wyEyhdpN5H0FHic4W6Cd6cz0/Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="eO/BAEIi";
	arc=none smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D551606A31F
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:02:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D551606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=eO/BAEIi
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-51484a13149so6328793fac.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:02:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833758; x=1799438558; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQveO/nUEE1VrLzBIKgB5vgQff7yeoanCPAuaa8ZUGM=;
        b=eO/BAEIiJUvAiph/+imk8H6OUKy4I2+jR/odSyAGEILGqoixh+n20JY4ZmrXDJzUug
         jLzGt/tiTw8JwiCOsx3P1YjGzy5V0NQtzLnzIQWU/iPh3WeOkO5eDBxwSUf4FIRL3iY6
         3m8fDEY2MxNTfOj05Px7/TAa+Eh70FkyVIjhhG3EtAApzfnmN6ufAAN+0h5dhvsx4fxM
         1Bd1EZ0aPsppP2GhwKg+nOtrBaDA8pPALV4S8bf9HEDrr12l6gCi2cwxVYGayTajTXyE
         ocg/vzeIGRz/yf7LH+wVee0Lc0pwISTk4TDA1bpgnO7fFAWeViBozXXCYZo6zoZfcmyp
         oQng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833758; x=1799438558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQveO/nUEE1VrLzBIKgB5vgQff7yeoanCPAuaa8ZUGM=;
        b=WfKiH+sOZ4zyO6AeWHajunL5SOwR97Dq6VoeETrB5AYJJHyryrIRuW0JArTVvJg8/z
         +H1mb5OKLSqSprV3seAWOxvSuPOtO4WlypsgzusAUVp/Ruzc/qboi5JaHdVCnnduDcXi
         DeT5ThlX5+DZEb+oEykA15IZFpOsvH3XfantIqX80fnNSdwcaFgfXxVT6t7r/Erzj1im
         rgbfUOu4qwVcNeJuCX4SL6yMRnitnAXab9EegLwgsW2Prfkbn6GS3BZSKjMXQ5wMBvlU
         LD06MZvKZdbfZxqbLhd8Km9TrYncEbNAqRsy1XKfsJS4fAxGolfs/XmVPoQ8JrcyfJHz
         Gy7w==
X-Gm-Message-State: AB4q+uFle7cX1v4XLoiEDQH/T2OFhOb2oI8b2uSGNitr0XbPJ7tbxcIc
	+4dAC15X+PQ+ZZvE2PjdliOpmXqsLv98bB2gwFD7lkAc6XznwbnXvGKU5OzxvgLXl3E=
X-Gm-Gg: AZFdTZdnGnsC49U/rRCnceGeKxOu7a8K+qVaPqVmu05Yr6qKIAFYSgOdZjKxygVvLQa
	l2RPLAvzSz68qr7/sDKkKenlTzjAFSnQC6tRxAkCqlE7xpN+/+SSWs8Inu3qxrH4QFCvW9gB6KD
	NyZu1yvoBnnouSCuj/3jM0S0IhG3EBEZfyupZC7kRgbJnNolj5xHgt0jfkkqJ8ZgGCmwwklrP3g
	T2rckLq/ZijfiPG8oU3oFeXEZIMXRKvV9eOACKSmLctNYJubX0HIw1uArz6F8vxJ0KWagXjmllk
	QE5US2sXg4UZrgS87dy1ifKfEaIkcpzWSDjgphTz7HbuPPm9IwUuCkDy0yBJDfZcVnoQp6yjTOC
	TzCX9OqEyIrwZepnk91M3OSFY2K3Sroztm0owIzS2b2Utj08HmSFKoFnsnp7fpE4koFzSx1ua7P
	tEIJvpJ/5DScb6m7PUOlUVhH66rftF4MxPaaBYyvmjjL2SNwhjQ9srKg0hZvebAVFDwzX2Yuw2R
	EuIEu7W7jcPonjdpoSpBUjxVOTbzU4hmtCyOb7KVU1r7HTQM6oJ2JYp5SUsirBrFYyGgsZa+d0T
	zrI0gax7ftKx6gsFW3EHq+C086pvT4tpiqzD+pxofqF9WjyM6HvoWgh0FGICERUuAtyh0Cr3BCx
	Qw1rCcj+ToAXo+OOGCx2BA59fjFEa4xKSTuQWB1Fvk0r+Fu91cNUouy835A==
X-Received: by 2002:a05:6870:b150:b0:49e:cbe:9968 with SMTP id 586e51a60fabf-519824a2c70mr20798494fac.28.1798833758319;
        Fri, 01 Jan 2027 12:02:38 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5120a18a2dcsm34373783fac.9.2027.01.01.12.02.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:02:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.1.y 0/9] io_uring fixes for 6.1-stable
Date: Fri,  1 Jan 2027 20:02:26 +0000
Message-ID: <20270101200235.2868480-1-axboe@kernel.dk>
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

Here are 9 io_uring patches for 6.1-stable. Patches 2-9 went to Linus
with io_uring-7.5-20261230, merge commit a30bcfcd6b82 ("Merge tag
'io_uring-7.5-20261230' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

Patch 1 is an older fix, which went to Linus for 6.10 with
for-6.10/io_uring-20240511, merge commit 9961a7859446 ("Merge tag
'for-6.10/io_uring-20240511' of git://git.kernel.dk/linux"). It has a
Fixes tag for a 5.18 commit but no stable tag. 6.6.y already has it,
6.1.y doesn't.

The series applies on top of v6.1.197 plus queue-6.1 at stable-queue
commit f7c7d333fc. It doesn't apply to v6.1.197 alone: patch 8 depends
on "io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET",
which is in queue-6.1.

Patches 1, 2, 4, 6 and 9 needed changes for 6.1; the [axboe: ...] note
at the end of each says what was changed. The other patches are the
upstream commits as they are.

Testing: the liburing test suite (liburing-2.16-5-g9739fd2e) was run in
KVM guests with PROVE_LOCKING on two kernels: v6.1.197, and v6.1.197
plus this series and the 3 patches of mine that queue-6.1 has already.
The patched kernel fails only tests that v6.1.197 fails too
(cancel-fd-userdata, io-wq-unused-exit, napi-test, poll,
poll-mshot-wake, send-zerocopy and timestamp), all from the test
environment. v6.1.197 also fails accept-cancel-wake, link-timeout and
recv-msgall-seqpacket; the patched kernel passes them. No WARNING, BUG
or lockdep report in dmesg on either kernel. io_uring/ builds without
warnings on v6.1.197 plus queue-6.1 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/9 io-wq: write next_work before dropping acct_lock
      A cancel that comes just as a worker picks up the request returns
      -ENOENT, and the request keeps running. Only the caller's own
      requests are affected, and there is no bad memory access.
  2/9 io_uring/net: pass on the wakeup when a polled accept fails
      A connection stays in the backlog until the next one arrives,
      because the accept that failed took the only wakeup. A missed
      wakeup on the caller's own listener.
  3/9 io_uring/poll: don't claim a wakeup without getting ownership
      A missed wakeup: io_poll_wake() returned 1 without owning the
      request, so no other exclusive waiter was woken.
  4/9 io_uring/poll: don't reissue a request that is still queued
      A request ends with -EAGAIN after 127 wakeups that had no event
      for it. The retries are counted, and it is the caller's own
      request.
  5/9 io_uring/net: keep waiting when a connect retry gets -EALREADY
      A connect completes with -EALREADY while the connection is still
      being set up. Only the caller sees the wrong result.
  6/9 io_uring: start a linked timeout before the first attempt in io-wq
      The linked timeout isn't armed, so the caller's own request waits
      without one. It can still be cancelled and ends with the ring.
  7/9 io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
      32-bit only: an idle SQPOLL thread spins for the first five
      minutes after boot. The loop calls cond_resched(), and the thread
      exits with the ring.
  8/9 io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
      The retry copies the peeked data again, within the length of the
      caller's own buffer. The application gets wrong data.
  9/9 io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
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

Gabriel Krisman Bertazi (1):
  io-wq: write next_work before dropping acct_lock

Jens Axboe (1):
  io_uring/net: pass on the wakeup when a polled accept fails

Kavish Sathia (1):
  io_uring/poll: don't claim a wakeup without getting ownership

 io_uring/io-wq.c    | 13 +++++++-----
 io_uring/io_uring.c | 11 ++++++++++
 io_uring/net.c      | 50 +++++++++++++++++++++++++++++++++++++++++++--
 io_uring/net.h      |  1 +
 io_uring/opdef.c    |  1 +
 io_uring/poll.c     | 24 +++++++++++++++++++---
 io_uring/sqpoll.c   |  2 +-
 7 files changed, 91 insertions(+), 11 deletions(-)

-- 
2.55.0

