Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254924;
	b=G3XO9dnst86myjHjH3LOXNEtdb1KH66nOEndPoqhwQnDgd63OePeJv6hgj6z4/dFtcw8
	 tpuCMm4LnHJiFjCasb9NpuL+DRc8nXNrudDj5GV1JaeS7kzh+WWDEvFVJJoOwbmhqvvVM
	 HEc/Yijhb3fHQuMDBP3KMA0ATDsphkCQt1vSvdQjOMz2sllHtOt6SePLYkConw3szH8P6
	 7to2+lcy4vOd0owvX7iRfmdQ75CbYidZpp3CLlMmKBecC8EVzWmi3+9aTdGOHs9JCEP6n
	 8i8JUc+9bshyuUUa0JZ0EY3s5HSkAx8hys9h028h7LREWInANFFj/5GdSGkMZRzfxbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IqI47FQsnnUU+oS7YRdIXopCqefb+6xdNC1RprelWvY=;
	b=SKQO3eyy/jFYm0k2zu/32TYZ5CxeC9tD0qRgFXp+M2s0OjysUr7Fo7175XkqtIQNbwu/
	 53e/fGP5SNfuLYUBQ8pV2psjdt3fAkBxZMKGpxCfEp3Ubl0WMQJaz4OS5VO8mwuSXwLbc
	 I0ZyoRtMPKgCiPr9itJo/Cw8rQ+/O+P32G9CBfaY2Y9sx3137apt4u3XZKYjpwJqK9cLC
	 H4KzFIue5Xs7Okom/zKUylFrqUbD4mrUDOjm0/bnPWkqF1n28qmir8E8Y6XoMKrGMtgg7
	 cFd5Xv+UCQIVndT422LBWVT9WX+Z6Oc0flX9KW3eOQr1PBQopD0WgmY47MJB/3iYy1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="k/uELOlj";
	arc=none smtp.remote-ip=209.85.160.49
Received: from mail-oa1-f49.google.com (mail-oa1-f49.google.com [209.85.160.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10246606A31F
	for <io-uring@vger.kernel.org>; Sat, 26 Dec 2026 03:15:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10246606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=k/uELOlj
Received: by mail-oa1-f49.google.com with SMTP id 586e51a60fabf-523fa40cc10so1050960fac.2
        for <io-uring@vger.kernel.org>; Fri, 25 Dec 2026 19:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254923; x=1798859723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IqI47FQsnnUU+oS7YRdIXopCqefb+6xdNC1RprelWvY=;
        b=k/uELOljd/c/qPdH/RWNIy+zjgnRGwM8wU/fFeXIJ3iNRr+wxnw/L6sASzwxq1zDVD
         BigcAW0Jt4ijXXzcuaAfnzXzfLz5FihPHE+tqKu9gskSte1XEyFBTMvbbr9XbbBSdICf
         MrtSIWfMOUDTXcwOI4WWaoNGhzfkoOOINAdGDtDyCcOTZtoooNVEKrlx47mxm3N5u/AZ
         x4M/MDr9r00xseX0/vGAgq1bQ0pPIB8sVk6ZePRMc8lrpfcLA2nL1LttJVnCRgT5UoWl
         jbNvHWWY4oN/mWDNxGK86z0cCKxlz8wq3JXJdeuHmvTcZ65qclU3EQ4BvmFSpPTH+36Q
         rIxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254923; x=1798859723;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IqI47FQsnnUU+oS7YRdIXopCqefb+6xdNC1RprelWvY=;
        b=l+tgk0cst3js5s80t+GhpuvCblnycR24PUmXrBfd4zYooifNoBKKdtiSvwMMNf0Rri
         wIf3g/GkAb2m1SutnwsDG5REYSwFBXOZxqUaJ2zRcIAwyqDXUcRjo/DEOfVd+Igt7TXh
         KCi7Gk+ltoG5V9t7vxaCqaQcHVOOIPB8JZBkQjMbrCew9kxR7eyMy0tChSh5vPithuNW
         1L5df1NbjwcRsok91G3vmLLh5yW86aD0K1VKbM/TxlbcmiNjlgNJJDp6DCBUaG/50YmW
         2+5UbFiN4oj54iVRLnE85OHMmDO6pNlG4+38LqiCmE5LWs3NO8SeAlwBMBLSbt5CvIFN
         4loQ==
X-Gm-Message-State: AB4q+uEX0MIP00JiONYs3yaC87jYrpStlX9US4IaH9yjsHr8DkqRJvl1
	ilvSAqzQOG5WadrmcDiFhWLnHv83cU+oScXQ5UVs7mlQK8wBwrTOk0E2Wu2donGlrc6Wo4q+1Sg
	RsgXRYfk=
X-Gm-Gg: AZFdTZfxpDNE+RRBbv5gJ+pPsEOz7dLataQYnpYiCkwfcDZh8JZBxFsu0RYeEWq6xWB
	pI97+z6qb3U3xY5eHmkSOJTO1bdWAZ6+c9DjxAhUu4rRSE7zyMwBLZq2EOYmZnOQkJZO1S4EbZk
	FAy0Voy1D62IZdZy5jv44IhY76scZATLqFHoeOdMavDKHHWOGTNT29EI1118Pvo6Q4uvhp4l+mI
	4AjbIoff2OhSd2w2GdaUOQ9lgOH7XQXXZOAjEvbWGwsO/trbJ2dD5WkFk1du4EZamTTkpd1Hw/Q
	h3B2x/nartXIl6Yq3p6OQCO9h+oFxyigvqhI6FIMyUvPIpy3G/I8bzJto4syMDNifabCGIhQh4K
	mjHNsqRVxUVXDBSRjesZq5XdcMvilV60fDWu/+XYAXyk6skFfL5msY4J9MqlxiAEfgfYGLU9nNa
	SyRo18votleb634d/bDS6hVuzLH9T79y19aYAfv2CoiHa6taBEvTgzgs+N+bIRgHocesYpCxhb5
	NIfX+AA3+W7reHxwa+TxE/avdO2lOjCCrA+RVxyWRLHK5CyLv7Odn5fIiCIfaVJMZvkv4zCQIew
	BtJdvltCAD0Vq7BQm1iKOQ1HeV/uXXp/Vam1JK8pRgVhScmThAvXOWvBtMyY/TZfWT7XnslJu+r
	T8OEeVcWVH+s914uXcNoq2CSTM3VL+kUJw3Mb5EhGZwCWBCBwp47qL1rrj72I17tCZENR7f9Pbb
	5QQUU=
X-Received: by 2002:a05:6870:2f0a:b0:519:c621:4eea with SMTP id 586e51a60fabf-51a7702c7f4mr11117206fac.30.1798254922968;
        Fri, 25 Dec 2026 19:15:22 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-528f7acbbb8sm770588fac.1.2026.12.25.19.15.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.18.y 00/17] io_uring fixes for 6.18-stable
Date: Sat, 26 Dec 2026 03:15:02 +0000
Message-ID: <20261226031519.3145372-1-axboe@kernel.dk>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Greg,

Here are 17 io_uring patches for 6.18-stable. They all went to Linus in
the 7.5 merge window pull, for-7.5/io_uring-20261221, merge commit
902b6b938e50 ("Merge tag 'for-7.5/io_uring-20261221' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v6.18.71 plus queue-6.18 at stable-queue
commit c658a41e171a. It also applies to v6.18.71 alone.

Patches 2, 13, 14 and 15 needed changes for 6.18; the [axboe: ...] note
at the end of each says what was changed. The other patches are the
upstream commits as they are.

Please take patches 13 and 14 together, they fix the same reissue loop.

Testing: the liburing test suite (liburing-2.16-rc1-34-geda5038d) was
run in KVM guests with PROVE_LOCKING on two kernels: v6.18.71, and
v6.18.71 plus these patches and three more io_uring fixes that are not
in Linus's tree yet. The patched kernel fails only tests that v6.18.71
fails too (napi-test times out; read-mshot, read-mshot-fuse,
ringbuf-read, send-zerocopy, timestamp and vec-regbuf fail), all from
the test environment. v6.18.71 also fails accept-cancel-wake, buf-ring,
recv-msgall-seqpacket, recv-mshot-fair and recv-mshot-limit; the patched
kernel passes them. No WARNING, BUG, lockdep or KASAN report in dmesg on
either kernel. io_uring/ builds without warnings on v6.18.71 plus
queue-6.18 plus this series.

CVE assessment, by the io_uring maintainer:

Should not get a CVE:
  1/17 io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
       CPU hotplug changes the affinity of the task's own io-wq workers.
       The cpuset is still applied to every new worker.
  2/17 io_uring/net: restore msg_controllen on compat sendmsg retry
       A retried compat sendmsg fails with -EINVAL. The cmsg conversion
       only reads the caller's own memory.
  3/17 io_uring/futex: don't fail a cancelled futexv wait that got woken
       The links of a woken futexv wait are cancelled. Only the caller's
       own requests are affected.
  4/17 io_uring/kbuf: keep ring buffer selection length within
       MAX_RW_COUNT
       The same provided buffer is handed out twice. It is the caller's
       own memory and its length is still checked.
  5/17 io_uring/net: cap a non-bundle multishot recv at the remaining
       limit
       A multishot receive goes over the byte limit that the application
       set, into the application's own buffer.
  6/17 io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
       polling
       32-bit only: the busy poll wait spins past its deadline. It ends
       on any signal or completion, so the task stays killable.
  7/17 io_uring: avoid 32-bit overflow of min_wait_usec in
       io_get_ext_arg()
       On 32-bit, a min wait of 4.3 seconds or more wraps and the wait
       returns early.
  8/17 io_uring/waitid: don't copy siginfo on cancellation
       Needs a ring shared by two processes. 24 zero bytes land in the
       canceller's own memory, no kernel memory is involved.
  9/17 io_uring/memmap: give ring mappings the kernel's cache colour
       The rings don't work on CPUs with aliasing data caches. A
       functional bug in the caller's own ring mapping.
  10/17 io_uring: restore fixed files when pipe setup fails
        The caller's own fixed file slots are left empty after a failed
        IORING_OP_PIPE. The references stay balanced.
  11/17 io_uring: flush deferred completions in io_req_post_cqe32()
        CQEs of one ring can be posted out of order.
  12/17 io_uring/net: cap a non-bundle multishot recv per invocation
        Fairness between the application's own sockets. Nothing stalls.
  13/17 io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
        With IOSQE_ASYNC, a failing read or write is still retried. Each
        retry waits for a new completion, nothing spins.
  14/17 io_uring/rw: don't reissue requests that were issued blocking
        A read or write is retried while the lower layer keeps failing
        it. Each retry waits for a new completion, nothing spins.
  15/17 io_uring/wait: clamp min_events as unsigned
        The wait returns early for a min_complete above INT_MAX.
  16/17 io_uring/net: recheck buffer exhaustion before continuing
        bundled sends
        A bundle send stops early, without IORING_CQE_F_MORE. Only the
        application sees it.
  17/17 io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
        Records are merged or cut short in the caller's own receive, or
        the request waits for one more record.

Colton Pawielski (1):
  io_uring/memmap: give ring mappings the kernel's cache colour

Forest Huang (1):
  io_uring/net: recheck buffer exhaustion before continuing bundled
    sends

Hang Zhengyang (6):
  io_uring/io-wq: don't change the io-wq CPU mask on CPU hotplug
  io_uring/net: restore msg_controllen on compat sendmsg retry
  io_uring/futex: don't fail a cancelled futexv wait that got woken
  io_uring/kbuf: keep ring buffer selection length within MAX_RW_COUNT
  io_uring/net: cap a non-bundle multishot recv at the remaining limit
  io_uring/net: cap a non-bundle multishot recv per invocation

Jens Axboe (1):
  io_uring: flush deferred completions in io_req_post_cqe32()

Jingyi Sun (2):
  io_uring/napi: use ktime_get() to avoid 32-bit overflow in busy
    polling
  io_uring: avoid 32-bit overflow of min_wait_usec in io_get_ext_arg()

Samridh (1):
  io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET

Shawn Shao (1):
  io_uring: restore fixed files when pipe setup fails

Tomás Senart (1):
  io_uring/waitid: don't copy siginfo on cancellation

Yichong Chen (1):
  io_uring/wait: clamp min_events as unsigned

Yun Wang (2):
  io_uring: clear REQ_F_FORCE_ASYNC when reissuing a request
  io_uring/rw: don't reissue requests that were issued blocking

 io_uring/futex.c     |  8 ++++--
 io_uring/io-wq.c     | 68 --------------------------------------------
 io_uring/io_uring.c  | 15 ++++++----
 io_uring/kbuf.c      |  2 ++
 io_uring/memmap.c    |  3 +-
 io_uring/napi.c      | 11 ++-----
 io_uring/net.c       | 41 ++++++++++++++++++++++++--
 io_uring/openclose.c | 37 +++++++++++++++++++++---
 io_uring/rw.c        |  5 ++--
 io_uring/waitid.c    | 28 ++++++------------
 10 files changed, 103 insertions(+), 115 deletions(-)

-- 
2.55.0

