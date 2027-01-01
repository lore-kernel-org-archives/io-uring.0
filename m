Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833824;
	b=3DzWZsbYd/wyQG7AnO3RTVFX5d/NbFVPrTmqil766RgtLf5uWGfKYt4ZCU5srCRJpPPQ
	 lfd4CAYDE57ATgiyIDEvhbNbS49j1RGdugMfeTVTAwP5vPOOFirzOsQw6WEkK51roXTK9
	 D5qjFJEHPCy/nlYba5r7UaKnbNRPmJ9iw1Ru+jEN1bfRmuj0y69wdDFx5E1LH1DooBQD1
	 hmvnJoXRxZG6p8pKZw8SQcsOxsamg6piHfkF/sLZeKB3esKkcfGGwT9Jmt33+fpXFqFaR
	 6X6sFlrZB6Vd6OO5jwxJDNkbUnEAVchdBSf+7kw2YucPIggkta4fWJxlzwse54N1+Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IyQpD0VStAklQYgTujZ0/QtFgbJeJE8yiHiYmMQrkJ8=;
	b=kalHRrbCLUdxFMALKVt31wlwnnh/hWc5nDtRlDridu7ztJnnNSMSeC18lg+IdtfD37+H
	 NUIEmw/RBRI0JTo2Au6TTt0r11PpPHWcP2EpEnr5xgfEg3lLtDirm2UE78P0zMlEY/tEQ
	 UEWBSubvUHPTI2WiI55wwIS0/n5hoPgXUW5GdvJDFmCU5muFsflh6sb3ylZDCQcUXV9Qn
	 Tg24xyJkvofOySz/XJpNQOZbEoAxpJtDxSo2i9WuzPLEg7DqqH4YLgOQEKKHnzHRlCiqi
	 +3CmtCe2P8qXvYeEXzO3I68MHYWdO+HfZ9aFeEjizqXiMGwXLzFjJ5enM1gieXfcHLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PfShsz3f;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38265606A683
	for <io-uring@vger.kernel.org>; Fri,  1 Jan 2027 20:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38265606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=PfShsz3f
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-71dfc4c7511so7413917eaf.0
        for <io-uring@vger.kernel.org>; Fri, 01 Jan 2027 12:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798833823; x=1799438623; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IyQpD0VStAklQYgTujZ0/QtFgbJeJE8yiHiYmMQrkJ8=;
        b=PfShsz3fU2Dx298OGJsI8zr6LBcl5Zkbc4PCzg36ES3/6qL/4w4IQMfPVK3ellLOqd
         v01OSGu9bGsNci0weM+Sy2zSruRPvU4fpmJo/R/0cP0zWcEwqGgB4XGQWZZ8GiF/KGEJ
         62z/Cb6a0KnCYKbV3Zj7Ar64A5TPDrW07YbsYFcfFmYkHq8Rqy6wrwRoE85fFpMD5vqA
         Iqqq7tKGS2Kb+p1EoVNaEA7wyuppNiORhvORtGkj7HMKOSZV2FVW9iX4xPJ08SZS/FNd
         Emi2woX91g6jMJcLc/uglOmQALPgQ62SYW104i2dX6Ju1s7NHoxYjfzYSR3+mgqD9Ch9
         9Rhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798833823; x=1799438623;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IyQpD0VStAklQYgTujZ0/QtFgbJeJE8yiHiYmMQrkJ8=;
        b=JImAOiefd5yqRowmilsU5VLY3PxjyOzpo9S3BzFkWuYCfuDYNtr6RfJhWMvMR5PTIU
         UiM6dvVsTJyuQH6jzB9XsMQJi2/hWoZeSVKxUdAVuvo9Z06rcwYPLt1nVpQqW3jYxvro
         L4Nv10xEAkW6JAFsp8hJaI9+6teqGO7abARunzgIG1ehGLHWNn2bK3mWOS9fbICDTXpx
         Y0mt1bcHNhuy6AF9Bkq4gkwSkImnIZP/fKHTzXjqzJJNyBjmKdoULgDML2/TF2PGhqHn
         4qukMBA79ao/soZKMGwZDz22qy8jsHfYFRF2Rh4reH+BBwja8u+Oioo1lvIGdCiLLbIr
         lhLQ==
X-Gm-Message-State: AB4q+uHoraqyqrPZQFeEpg4OAl/Df4gtJ50LaUOyzMehqUYZffaUq6Bn
	a0vJPmBvjL9ZdmVDhyTV3TKVC2Fb0jIkgFcJumF596qTpqDYSV4V7ntVsgLeHLBGpOq3rYrfFds
	hFlW92zY=
X-Gm-Gg: AZFdTZegoTKZcMEpaD2je+4UMu9i+aRM5Pcbxt0OUjDv60Al2QpCzLVIdaFWLaz6J7v
	CvFh4RyFuZojGOFQFcy2JHML3VBDkI/iwZ6xBcJVFHNp6PNlKrDFVaxry5VCrKuQnsLyAPhe4OD
	Ply2myIQgbK3EOixsvI/IiF0tXigNgSqRacIiE5AHGld6kVhhuOSvcNyXLpdDVSvIYRN0LrwaLV
	y3fmGYnf/FWfUQ4LcRFKGD6oAfoZ6z3/nMAuCeWmoKkfKALCljR8R7/UXF1+mgpCxJqdxqrnkqZ
	dt6yYYaZhy0OmakwVR/4W7SpDl3KEsjw0VsctbhlXGxQNPqu6qhJ1QPPN7g0zvX4EDSInj4+2Av
	MqIg8TW0WyAgo9G4FWG6r+Cx/HDquyEkv03nrG1wTBqg9WGThaU0FgLIpDtSU6Qhdh0m9YZMwhr
	awtoMo5DliylVruRsEm7e6tG/R3CuIVXcaPd3/rFLvN9tRHZhmOkDuj0WNZc9ozCOjOrpgmLFiH
	dvUdYNwmnsbjW59/lxRO9rUaqKkPyHiY7tG9RXijBwEThMu9vNGLIXcML1cuCiKa300KUX9UwwG
	4wywgu6FZrc4w6i5qS8U5nzHyfhh4Ou7UnCbpc5RtMTa1D0GnfckxDQhKfrHzN82PscBO6EKDmX
	NWL/Kgu6ocaxzKxkJge7CT+RbMXfTPADIqBl0G1SgSttLv2s2XE7IRZxpuQ==
X-Received: by 2002:a05:6820:a646:20b0:71a:cfce:5675 with SMTP id 006d021491bc7-7396e678a02mr15946154eaf.62.1798833823121;
        Fri, 01 Jan 2027 12:03:43 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm24484373fac.8.2027.01.01.12.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 12:03:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 00/13] io_uring fixes for 6.18-stable
Date: Fri,  1 Jan 2027 20:03:27 +0000
Message-ID: <20270101200340.2877106-1-axboe@kernel.dk>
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

Here are 13 io_uring patches for 6.18-stable. All but patch 4 went to
Linus with io_uring-7.5-20261230, merge commit a30bcfcd6b82 ("Merge tag
'io_uring-7.5-20261230' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

Patch 4 is an older fix, which went to Linus with io_uring-7.2-20260710,
merge commit 596d603126e4 ("Merge tag 'io_uring-7.2-20260710' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux"). It has no
stable tag, and 6.18.y doesn't have it yet. Patch 5 changes the function
it adds, please take patches 4 and 5 together.

The series applies on top of v6.18.71 plus queue-6.18 at stable-queue
commit f7c7d333fc. It doesn't apply to v6.18.71 alone: patch 12 depends
on "io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET",
which is in queue-6.18.

Patches 1, 4 and 8 needed changes for 6.18; the [axboe: ...] note at the
end of each says what was changed. The other patches are the upstream
commits as they are.

Testing: the liburing test suite (liburing-2.16-5-g9739fd2e) was run in
KVM guests with PROVE_LOCKING on two kernels: v6.18.71, and v6.18.71
plus this series and the 17 patches of mine that queue-6.18 has already.
The patched kernel fails only tests that v6.18.71 fails too (napi-test,
read-mshot, read-mshot-fuse, ringbuf-read, send-zerocopy, timestamp and
vec-regbuf), all from the test environment. v6.18.71 also fails
accept-cancel-wake, buf-ring, link-timeout, recv-msgall-seqpacket,
recv-mshot-fair and recv-mshot-limit; the patched kernel passes them. No
WARNING, BUG or lockdep report in dmesg on either kernel. io_uring/
builds without warnings on v6.18.71 plus queue-6.18 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/13 io_uring/net: send a blocking connect() that got -EAGAIN straight
       to io-wq
       A blocking connect that gets -EAGAIN is retried from task_work up
       to 127 times, and a cancel can miss it meanwhile. The retries are
       counted, and it is the caller's own request.
  2/13 io_uring/net: pass on the wakeup when a polled accept fails
       A connection stays in the backlog until the next one arrives,
       because the accept that failed took the only wakeup. A missed
       wakeup on the caller's own listener.
  3/13 io_uring/poll: don't claim a wakeup without getting ownership
       A missed wakeup: io_poll_wake() returned 1 without owning the
       request, so no other exclusive waiter was woken.
  4/13 io_uring/msg_ring: reject CQE32 flag pass-through to normal rings
       Needs an fd for the target ring. The 16 extra bytes are zeroes
       and go to the next CQ entry, which io_cqe_cache_refill() made
       sure is free. The target only sees a flag it doesn't expect.
  5/13 io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
       Needs an fd for the target ring. The flag makes liburing in the
       target skip one of its CQEs. The kernel's side of the CQ ring is
       right.
  6/13 io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED
       ring
       A CQE_MIXED ring with 2 CQ entries stops posting completions.
       Only that ring is affected, and waiters return to userspace
       rather than spin.
  7/13 io_uring/net: require IOSQE_BUFFER_SELECT for
       IORING_RECVSEND_BUNDLE
       A bundle without provided buffers runs as a plain send or receive
       on the caller's buffer. The length is still checked, nothing is
       overrun.
  8/13 io_uring/poll: don't reissue a request that is still queued
       A request ends with -EAGAIN after 127 wakeups that had no event
       for it. The retries are counted, and it is the caller's own
       request.
  9/13 io_uring/net: keep waiting when a connect retry gets -EALREADY
       A connect completes with -EALREADY while the connection is still
       being set up. Only the caller sees the wrong result.
  10/13 io_uring: start a linked timeout before the first attempt in
        io-wq
        The linked timeout isn't armed, so the caller's own request
        waits without one. It can still be cancelled and ends with the
        ring.
  11/13 io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit
        32-bit only: an idle SQPOLL thread spins for the first five
        minutes after boot. The loop calls cond_resched(), and the
        thread exits with the ring.
  12/13 io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
        The retry copies the peeked data again, within the length of the
        caller's own buffer. The application gets wrong data.
  13/13 io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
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

Jens Axboe (4):
  io_uring/net: send a blocking connect() that got -EAGAIN straight to
    io-wq
  io_uring/net: pass on the wakeup when a polled accept fails
  io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
  io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE

Kavish Sathia (1):
  io_uring/poll: don't claim a wakeup without getting ownership

Melbin K Mathew (1):
  io_uring/msg_ring: reject CQE32 flag pass-through to normal rings

Sidong Yang (1):
  io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring

 include/linux/io_uring_types.h |  3 ++
 io_uring/io_uring.c            | 21 ++++++++++--
 io_uring/msg_ring.c            | 42 +++++++++++++++++++----
 io_uring/net.c                 | 63 +++++++++++++++++++++++++++++++---
 io_uring/net.h                 |  1 +
 io_uring/opdef.c               |  3 ++
 io_uring/poll.c                | 26 +++++++++++---
 io_uring/sqpoll.c              |  2 +-
 8 files changed, 143 insertions(+), 18 deletions(-)

-- 
2.55.0

