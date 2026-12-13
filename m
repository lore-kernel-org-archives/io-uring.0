Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199439;
	b=rvzbLo1aM1NfKQx4WB0iQcRqxpCPrhLa0kJnFvHdtegocweSpJIBLWssdJz/sET8zKgp
	 vsacEhOCedVCR183gAta4ODCZgwHM6ZlNzv4FDhVY0EAoSVQba0q158WQJvfyRauF9Esn
	 lulMTbqpF3lNw+RY0Oj8o/kyUTwePZzJLoQ0rijBxdUi2dBf0o8w0WdyGwfr6uVzQiJMQ
	 vTQOrzRjtPLqETpYdF0DluodROr0trJY7ouwiVXmwvYwqg05GXhMBJciH7VbsDTrG8NMQ
	 Al7O/KDCXnXxAppx3RRHLGTzTcgTXT+PVuv4RlMt8g7r87968lTifETHZP/n4H9V26w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=aRGiOEvjHxfwdpVkw4Mo2jCyZZfELSyvRVz9rjcMNLc=;
	b=ciM0BSMijFNBCVvEhhtf97H/TVadgOnHSLpvPrHB1eaaZwdzVxZrrwVRdayYrkk3lu1I
	 dpbsUYG7wPv92M9/eO5Dm1c66eJr9KvTnoY8Qd86LxmAlvSmu9s3qQZ250Gsu2vuLUXe1
	 jWgbVWupOLxqS6stSi6TqI9BhdLl/NW+5iUnb0AMozURPVp+Mc1bqyE4CULfwHxfv1JFf
	 M3CYojqpjnTXKGt34SE0CpOVb+a/BDwN+/8j5eGTnvLvdHSySJof2nyWzrolNf9NAec2C
	 XHK10cALdTLMF1AFMK2gPawZLEc07At6jxUafbglsuIcUsKWocpW1y7nsFiG7Ns6ufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HwoFalQW;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4369606A329
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4369606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HwoFalQW
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71ad2c6491fso1274510eaf.0
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199437; x=1797804237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aRGiOEvjHxfwdpVkw4Mo2jCyZZfELSyvRVz9rjcMNLc=;
        b=HwoFalQWT0Idghcr6HwEog3Hiu/C+0nLvhGabKgSYvFDNM4ylf78OHwXTdgvE6M+QD
         AxpQo1WD1AIfxjKnyS/uC60ISudIAU9bj2S7Xpz1PWqeotZtgDOguydMestW9O6b1zLp
         nZGa8DkOUZ48CsAect/vg7/jXdfdQrs3AwyWqekL2uAYSy7CKWqcYi/CrkUuIYJlLnrh
         thq/Rc2SonORmEhP45+SvcE/LIDpLrYYcT0haIXxR1RreXO37xV8rl4RPsq21gqE5Cxx
         UiwhKmGEyAROccNiKDtX5Whch/RaWB6JFlUC+d14meYtsQjfJKNNyY7iTKUPuWlMKhXk
         A0Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199437; x=1797804237;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aRGiOEvjHxfwdpVkw4Mo2jCyZZfELSyvRVz9rjcMNLc=;
        b=hr3gr441qWW+dSWUzlGLD33i+QI/DRtkZq/U+uFAxcmlQtbeJlx7JsrcAsT62auWFt
         XNRMYhrSqnjG2dON5c/iUwHkogRHOXZaTwWjnbm5OefexZBSmr9Tjhp5H6Pw58BZX5ts
         NgNcwkwbH2L8/N7L/MHJU8opB/kagicuZJqeY8JbIX6wdAFcQZNNYpvm3Rr4VOiWm02S
         U9w2WRgfb13OSY1/6BiURxMX+f0jEeavh86bMgChakED+D7eLeLEzAJ3/2vQZCP0vNIn
         P5iGvjNPqsqbAlyLNUWZGAH443e6yd2PqqILYcWvnF7OGCDY4bOdBcTxVoU6TeJ9sV0o
         scAA==
X-Gm-Message-State: APuU4Z/eB/2Hw/pgdcJXM9VjChLNGxGrmVVFK9lhOdhtnxbyMSfRmb6+
	7G6aoas+CCh6QIJpjptDDxsfkRWpB3dRfuYXuJzNcPyDlH9NTIFB0gIfPYX7co2agP0=
X-Gm-Gg: AZFdTZdqqIiKevmqlPrBGgBDW7WqPXLESTOa8QL32KovFtcLm+lzRcsETXCeYDlrHwa
	oZMH5PCa2iIew82B5Q7DMDIf4yxQxbJSFWio9cbQt519EL2YKob6l2aqYAshxE7RgLmRWkm4MC6
	jVWzhF/pfjjM/zenYskfKVu+az4HoZyxdJb3t8gZfk2M/pKpwMbu+EvZD8PiUFPJ5beEzrf01Pz
	X+wZEbCX26IurAU3db2Nar/nvWY/fgqO5Mg8soJqwG9/vM/m5MYa7BDUK3czAqGHOPA2NZ00NEw
	Xjx6dNSfH9/fzI66q//VWzklS5BEIrB1W4XZ0Oy8PeXSQgPMfYWD7cHv3+xPpdveyLO9UmgU+6I
	dKpCcGLz4LRQt3teUT6NrmGM0lUR59LASHwFhWRjcwzVPMcD4UTmmGhK/BhzaiO9wjE1MJB+UXF
	WoT5H2v0+VGfssXTZ+Yy3FFpls9JnLu2C0Da7RlI8TylBYM9T6oRFXqeatVrkS/V3NGJHiSPZhp
	YQuy8ngwNHFDwngIjH5yRtPj35rMpkOOrz2gBBJ6wPLQ3QCsdMA0VoQ/LLUcZ2smNaDxy17Z65l
	VLqSb3TNsBXajPL0HBIT9ljBUrF5twV+hkf0T1AmxPGh3Kz9XvbqR498yGmrbd1X94GbNMSOQ6m
	l0VIpzSA+zJUZShU72XtElB2QNH8kmjpMCN/D6F/OGI/IWXXRIDp4AUVPKQ==
X-Received: by 2002:a05:6820:80c4:b0:719:d9b:d750 with SMTP id 006d021491bc7-71c5bf7ea24mr4113408eaf.38.1797199436797;
        Sun, 13 Dec 2026 14:03:56 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc3fa77sm5871865eaf.10.2026.12.13.14.03.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:55 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 0/4] io_uring fixes for 7.3-stable
Date: Sun, 13 Dec 2026 22:03:50 +0000
Message-ID: <20261213220354.2621924-1-axboe@kernel.dk>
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

Here are 4 io_uring fixes for 7.3-stable. They went to Linus in
io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
'io_uring-7.4-20261210' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

The series applies on top of v7.3.8 plus queue-7.3 at stable-queue
commit 9b23eebc5a2d. It also applies to v7.3.8 alone.

No patch needed changes, they are the upstream commits as they are.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING and DEBUG_INFO_BTF (so that bpf-ops.c
is built) on two kernels: v7.3.8, and v7.3.8 plus the io_uring patches
in queue-7.3 and these. The patched kernel fails the tests that v7.3.8
fails (napi-test times out; buf-ring, cbpf_filter, futex, read-mshot,
read-mshot-fuse, recv-mshot-limit, ringbuf-read, send-zerocopy,
timestamp, vec-regbuf, waitid and zcrx fail), all from the test
environment, and iowait, which is flaky on 7.3: run 100 times on each
kernel it failed 71 times on v7.3.8 and 58 times on the patched kernel.
No WARNING, BUG, lockdep or KASAN report in dmesg on either kernel.
io_uring/ builds without warnings on v7.3.8 plus queue-7.3 plus this
series.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  2/4 io_uring/sqpoll: report an RCU Tasks quiescent state from
      the SQPOLL loop
  4/4 io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Should not get a CVE:
  1/4 io_uring/bpf-ops: only let the registering link unregister
      Needs CAP_BPF; the task loses the loop_step registration of
      its own ring, nothing else.
  3/4 io_uring/net: recheck buffer exhaustion after bundled receives
      The caller's own receive ends early or returns a short count;
      no data is lost.

Jens Axboe (3):
  io_uring/bpf-ops: only let the registering link unregister
  io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
    loop
  io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Tomás Senart (1):
  io_uring/net: recheck buffer exhaustion after bundled receives

 io_uring/bpf-ops.c |  9 +++++++--
 io_uring/bpf-ops.h |  4 ++++
 io_uring/kbuf.h    | 12 ++++++++++++
 io_uring/net.c     |  2 +-
 io_uring/rsrc.c    | 10 ++++++++--
 io_uring/sqpoll.c  |  6 ++++++
 6 files changed, 38 insertions(+), 5 deletions(-)

-- 
2.55.0

