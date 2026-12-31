Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683269;
	b=V+WSUBaxpa1CYCaxeqHtqR217In9oZ26qLJ76e/+EfwhU6imm6e1UlvhOVZotKlJ1V1w
	 04JJs1vu9hWPNBnS7s8LFOlVs0nqJ9lxpnHy1PmCQD/Ml6jbG7y4ggID1Qx7fXDbmH0Rp
	 rocZ2K9md2o1a7rEV4p9wPUruMkaQ7AYHdbrLtMG2KCPG5fYGwH7Y6diim8mSE1ONcZ6j
	 5ecE72ebbHOZZOxIRYrRlHY/JQW6X40a7qWnIF4Ii2TBcpZpo9c0dwt1XAlVUlm37v/sk
	 LXA27xYwEUB+48JZlUi7sOBDjEi1bCxHKcJWyuxlPmWwJDH72pyxqWoG0YKzFJWff1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:To:Cc:Subject:Content-Language:From:
	 Content-Type:Content-Transfer-Encoding;
	bh=KcS4axfYgE3XSZFrA2Vsvplopjd/qQuD7aKijLrE5so=;
	b=JLRlqmnH0enq1Q05IAy+iMO+CAlVzXo0AzCQ6gyr7MgQWI9FXbdEsk5al+NA71oTNXtE
	 XS761ApuNGuE6frAyKc5TtvtzWpYfXL2gfiyRFFK4w17anxPbv2Rp8qLtQmKapSFS26Kb
	 BAnJpUrEZaALA5VTZw20d+ViKv8CZgj+iiCFs9b+YPju29PnZo++L52qnjwgC6OqhxFbZ
	 ZlR2aGAYf2ijAHEpuwkFfuzOHUmFbZwQKukpEOxLkBu/+Q/y6VAVo/TUxfc72QvbYnVty
	 rTNp1jsxeKu+KK7a2IXs0JOnHK/2HVz1GHQlQTPethfXW8Zp5E0c7fhZrAGVbpYVGvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IrhgHUwZ;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EEB606A697
	for <io-uring@vger.kernel.org>; Thu, 31 Dec 2026 02:14:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EEB606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=IrhgHUwZ
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1d854b2c2bbso1602398c88.1
        for <io-uring@vger.kernel.org>; Wed, 30 Dec 2026 18:14:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798683256; x=1799288056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KcS4axfYgE3XSZFrA2Vsvplopjd/qQuD7aKijLrE5so=;
        b=IrhgHUwZEcJh3BlDnJesm30bua6yyFFXlsoBANAm/DIOMsbwJ2o9cUnzligDX4Lu0j
         oHtxzgd7pwZ8KL/gvNyKZGnQGjWat0E4cw7IZ2i3kVrBx4dqrrJ4ZuWDwlv4AzqMA52j
         23M6kZ8m6aERYPj1oFmKmHrfeuOC6nTnl21v3k/BAsd5Oft35sx/iHeE86Hh7S0QmX1+
         T25li/TARMymrqsYtYDi1b4G7r7mdEMNV+5YqQuvfq1+g/xFMmRqIjXB5u03GEBymY3F
         BQYC36CQS2xUCoFrxXh0b9BM07z1CBloNhAg//T8z8oQOSLKZaskK+2HbbHVU22UkyNY
         j0Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683256; x=1799288056;
        h=content-transfer-encoding:content-type:from:content-language
         :subject:cc:to:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KcS4axfYgE3XSZFrA2Vsvplopjd/qQuD7aKijLrE5so=;
        b=Hw28fa65jrt68F7Itn+C8o8GXGNUiC7Q9fyBBIisbNNTsl8pMMbjG2z/wPJrOsNqms
         ZRsyC7P2w22vorpaCe8PRz5K9nEr/pdToE7vIBofW1TMGwDEgNsdsgMFbbb5UuQot0k/
         Oa8ZlPOmvb+sX4vTwdN8QibG/bfHUCBPlxj98LjpBZy1aXcPbvIhqrPt4GFLWEEMW9TG
         09UiTmzyD8FdNkAUht6yjY0Fa6PmpUDXAcqcVnV1Xou0WoXeFr6XnrWRfvapc2CoRKvV
         Z6V4ZqX6+wG/fxxqSI/YTyhncMxHdb9eo/+QPAIgwv4/PNR4v3dfruoxbWE1KA9aFflD
         7/fQ==
X-Gm-Message-State: AB4q+uEhRJi9VqG8bJfOjFnIh3tXhhP1K43wWtrUTfYRJoYnbr/LiYIK
	PcjiSME5mlKIa8PEczyzx6lpgZU6WGLWo1Uf+Js1WBTfbpsI25iz6YhGmLvl8SxfMI8/PgNi+gP
	/2IK4/qY=
X-Gm-Gg: AZFdTZdSWNgvjZg3/cWgK3QgnLqlexsc2SgmTn+ek3W5GhnHlS1o5kcLiBexSQcRa5h
	/L858wG+qO5Xf0uf6omeWHzc3KEhFl17Umafi1ZP9CTBjECNKEcQ6o7CjowrhtMwkwY6VFd0YmD
	3OFeD2p3N6Ky4ewzhD5TNDlrx23vo9oGFjD0SNdAiQz2nWfCtdHce5Pjiymrznh0ZhgWUehhQSa
	lsBFpqJjFqJ6iISdeXjTuBUr9SlpQDFWinqZIizwzIFqdqVIy68visj5eWM2rWosYgWWKWq/Rju
	WHUYvYLNkMOYHft+NEnjG7KaWNPuPdibs56MTOln8CYHZUgN6kwTydF99SFaz1EHADeBSItmHch
	s5UQRKrlHCQrzDYrDggHSknC+Jtcm5b3+FzlMdThR06p/9LwxMSWbdeSpbqC3wDJNPoQejArvLw
	AYxHbaEzgP/tmguxvE1o11g1HyRJBtMWGWiOeLgkZx1czfEC71dywY85yZk4x1b10GL1csGQoS8
	dcZnzPgnN+IHnYZdwwfLJJq8XCaOMXyWyCAdLotYFL9/27utb2t5RjF4NbV5yO/cF/C3/+etWpG
	7OU+0ljAJj8Pvq77JOA8bk75sOtVGWIOLx1MBbqLIbQ3u97GAd0GJlMtPaTyIHQOwPnRrH3xffB
	zEa5tHRwy64sLt/QYPtPYk+JmBPOPQiNKZX6RWadLhzXrWfGCEHdKS/B9t9LF7NWX4BvUlctN
X-Received: by 2002:a05:701a:cb8a:10b0:13c:f65c:d5b5 with SMTP id a92af1059eb24-1c8b5463043mr28313901c88.3.1798683256379;
        Wed, 30 Dec 2026 18:14:16 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm92286782c88.2.2026.12.30.18.14.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 18:14:15 -0800 (PST)
Message-ID: <156a3c3a-e6c4-4d31-a391-5c335f0637d4@kernel.dk>
Date: Wed, 30 Dec 2026 19:14:15 -0700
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
To: torvalds@linux-foundation.org
Cc: io-uring@vger.kernel.org
Subject: [GIT PULL] io_uring fixes for 7.5-rc1
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Linus,

io_uring fixes for this week, wrapping up the merge window side of
things. This pull request contains:

- Fix a use-after-free of the ring mutex when a bpf-ops unregister
  races with ring teardown.

- Fixes for lost wakeups with multiple accept requests polling the
  same listener: don't claim an exclusive wakeup without getting
  ownership of the request, and pass the wakeup on when a polled
  accept fails or is canceled.

- Keep the file of a polled request until ->fail() has run, as the
  accept wakeup fix above needs it there. Could be done simpler, went
  for a more unifying approach instead rather than keep it special.

- DEFER_TASKRUN fixes: retry the local task_work pop when a push
  races with it, and signal the eventfd and pollers when a run leaves
  work behind.

- Check for pending task_work before sleeping in the BPF driven wait
  loop.

- Defer the request file release for task completions, as a final put
  under the ring lock can deadlock with FUSE.

- CQE_MIXED fixes: don't pass IORING_CQE_F_32 to a CQE32 ring via
  MSG_RING, and don't get stuck on a 32b CQE in a ring with two CQ
  entries.

- Linked timeout fixes: start the timeout before the first attempt
  when a request is first issued from io-wq, and post the CQE of the
  timed out request before starting the next link.

- Timeout list handling: avoid a double list scan on timeout update,
  and keep timeouts without a sequence on a separate list.

- Add an optional consumption alignment for incremental provided
  buffer rings, which lets datagram receives start each message
  aligned.

- Require IOSQE_BUFFER_SELECT for bundle send and receive.

- Don't reissue a polled request that is still on the waitqueue after
  a wakeup without a mask, as that needlessly uses up poll retries.
  Includes a followup fix for that, found by syzbot.

- Connect fixes: send a blocking connect that got -EAGAIN straight to
  io-wq, and keep waiting when a retry gets -EALREADY.

- MSG_WAITALL receive fixes: don't retry with MSG_PEEK, and advance
  the iterator before a retry with MSG_TRUNC.

- Fix an unused SQPOLL thread spinning after boot on 32-bit.

- Account multishot waitid growth allocations to the memory cgroup.

- Point the tctx node at the tctx rather than the task, as a prep
  cleanup with no functional change.

Please pull!


The following changes since commit 19ccdec18fd37b0d8444f1eccf231f2e344450a2:

  Merge tag 'for-v7.5' of git://git.kernel.org/pub/scm/linux/kernel/git/sre/linux-power-supply (2026-12-23 19:21:28 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux tags/io_uring-7.5-20261230

for you to fetch changes up to eae26529a6c2d16296a5d0f4c0a6214a57c3ce7a:

  io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC (2026-12-30 06:20:34 -0700)

----------------------------------------------------------------
io_uring-7.5-20261230

----------------------------------------------------------------
Ardit Dulemata (1):
      io_uring/sqpoll: fix unused SQPOLL thread spinning on 32-bit

Cao Kai (2):
      io_uring/timeout: avoid double list scan in io_timeout_update()
      io_uring/timeout: split non-sequence timeouts into separate list

David Zhuang (2):
      io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
      io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC

Dominik Frisch (3):
      io_uring/poll: don't reissue a request that is still queued
      io_uring/net: keep waiting when a connect retry gets -EALREADY
      io_uring: start a linked timeout before the first attempt in io-wq

Jens Axboe (7):
      io_uring/net: send a blocking connect() that got -EAGAIN straight to io-wq
      io_uring/net: pass on the wakeup when a polled accept fails
      io_uring: point the tctx node at the tctx rather than the task
      io_uring/msg_ring: don't pass IORING_CQE_F_32 to CQE32 rings
      io_uring/kbuf: add consumption alignment for incremental buffers
      io_uring/net: require IOSQE_BUFFER_SELECT for IORING_RECVSEND_BUNDLE
      io_uring: keep the file of a polled request until ->fail() has run

Kavish Sathia (1):
      io_uring/poll: don't claim a wakeup without getting ownership

Matyas Hurtik (2):
      io_uring: retry running local task_work when a push gets in the way
      io_uring: announce the local task_work that a run leaves behind

Pavee Zheng (1):
      io_uring/bpf-ops: serialize bpf_io_unreg() with ring teardown

Ruofan Zhu (1):
      io_uring: defer request file release for task completions

Shawn Shao (1):
      io_uring/waitid: account multishot growth allocations

Sidong Yang (2):
      io_uring: don't get stuck on a 32b CQE in a 2 entry CQE_MIXED ring
      io_uring/timeout: post the CQE before starting the next link

Yun Wang (1):
      io_uring/loop: check task_work_pending() before sleeping in io_loop_wait()

 include/linux/io_uring_types.h |  11 +++-
 include/uapi/linux/io_uring.h  |  11 +++-
 io_uring/bpf-ops.c             |  36 +++++++-----
 io_uring/cancel.c              |   8 +--
 io_uring/io_uring.c            |  58 ++++++++++++++-----
 io_uring/kbuf.c                |  28 +++++++--
 io_uring/kbuf.h                |   7 +++
 io_uring/loop.c                |   5 +-
 io_uring/msg_ring.c            |  14 ++++-
 io_uring/net.c                 |  66 ++++++++++++++++++++--
 io_uring/net.h                 |   1 +
 io_uring/opdef.c               |   3 +
 io_uring/poll.c                |  26 +++++++--
 io_uring/register.c            |   2 +-
 io_uring/sqpoll.c              |   2 +-
 io_uring/tctx.c                |   3 +-
 io_uring/tctx.h                |   2 +-
 io_uring/timeout.c             | 100 ++++++++++++++++++++++-----------
 io_uring/tw.c                  |  24 ++++----
 io_uring/waitid.c              |   2 +-
 20 files changed, 307 insertions(+), 102 deletions(-)

-- 
Jens Axboe

