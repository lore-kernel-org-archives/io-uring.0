Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199413;
	b=i1441kyhQX2FqX09IZMNgMO0imVXJDaVugGklvm2Ii2M1nEdxdy303by3SBAMSQeAapf
	 AvHUsPFX6hOO8JPkHX2WAHzArkOZH5kB36A/NmFtsog2Mtf7mzSs1ILX3bgReZsp4EWWw
	 XoZ03grQP+ZpUQbCrfCXQMsxmuGDsjLl+0nEHz2EWtXRDPnY3kshtD8wEs4gjFHig2T2b
	 xpfWAuGLj0g9by/mZfoaQYvmu1HSL6Zj/l6A63B0bq3GiRZdR/83xhmIzkP+STDsr83HV
	 aOJaBvJH9ttcxwBTeIK+Vf4B5W6ay0BLipCGe0a6Qd6I0EXOs5fyQsiWDJ7e52a7e6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yzu3yYcDfMPimVGeGHxuiY+2CQDGzYMuvZYbF0d7fOI=;
	b=qaLnTT84Ud23opYMrnX3eyfr7uiH66oAuL45YRA/k7f91Slg8/uFAn5UodQLozk4xWjc
	 VSTh1qBxz0Z/ewbd10UlXajHrkYbqOdEhpZpY0Pha30dQ+f/yYEzQmz7sE4b2nJ/xVdcu
	 6R4V4V0VZu8EFg3HT2LLmJ+cNoXLWwtjfq/Vadv86fixeKd8ENt5e7gAoybgC+c7K5wvK
	 cgqozBD/Rp0cD6SEvtT1+0M50RfSeoslGBKRNoOVIHqUV8veSb6OBSTbGiHgWKK1QiuvY
	 Q6HdCM4y1gRMZ6lBSmrtHYDdjUoIrUZZsZPqLWCL/S5MyEG6nrey9NRAljD1UR0/MAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HITnVrXz;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986B8606A31D
	for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 22:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 986B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=HITnVrXz
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71c590bc244so843174eaf.3
        for <io-uring@vger.kernel.org>; Sun, 13 Dec 2026 14:03:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199411; x=1797804211; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yzu3yYcDfMPimVGeGHxuiY+2CQDGzYMuvZYbF0d7fOI=;
        b=HITnVrXzgPP3SwWkSxR7rHwneo1QHKlLW7YvN8vnJaMackHtvVDz2HCU/lg1QLWhhQ
         Pk3U6XkSK1I/RDNI940/4Gl7iwjDZShSnIj5CYiV4hRQgzPXXTsp5EKSneyTbXSSJaEZ
         /HNvqzvQ0xyzsSMgQEzJ7pK7szznvy5wu/RMlKgFGPFyHFWrhkVCnf7BZ1pPR+2sIWXA
         8ApmomyGyiWT4Nw6qlyt0Eg8aoNNM5FAHbf9TYeICSmVg7n4Kt5tTSJetGTAC3GifGlW
         0d8wxFa1GzdQdIfglBWVSz72jweWuZdIKkxYqdUGYGwSWAlKr0fBEYYfyWLN41+nmb7D
         8X9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199411; x=1797804211;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yzu3yYcDfMPimVGeGHxuiY+2CQDGzYMuvZYbF0d7fOI=;
        b=NPwGlmVqq50lJSAVV9LDCfGaEcBCGPp0oRCdt793kfK+2y/KmVzjWF1C2UhIUHUlHO
         jQbMeLqSZckcWBUCkKuxUXZb2OSJluieqa7zBDp6hnW1LOt6+lMR5/mP548Ju8yNyWMi
         uQ21HRLMYZLXGiJawzg7rwfn1ucXBAjm5FuA4SRS0aA03TUAB7RBNHtMmEHRlSmBnoi1
         eg+Az36SM8JEPnuLwDpuAcdiCptRP87EwBp/KetScgBKPaq0AgqvNMCx1DySZ35UdTgt
         NwQEWW/+fr+hrXBTi+ESolyMNbuOYGFlndOZUb73/KUjcJhNVpBrMl+RNzaTZkcBEdIn
         XjCA==
X-Gm-Message-State: APuU4Z8l6LtrXqRyrgURv8c3JFA+kx3g90oQeUjow1bUjE1X/Hvu8q1k
	YwLDn7QIpfSU0Ogsx/d0zKqmXxWt2UGqqSX+LEns16ATMlaPs1DiuuTFv1gDvY4c58tlYBDSlWs
	0GkHfuoQ=
X-Gm-Gg: AZFdTZeDkLHqORtBAtNl44i6JFupCoxGVH8I52nEXVbXa9UkECtJ2+IQEC7DmralTEU
	niRdKGmtCXQGu9bTljq81+HqXl5x5ANP3TTAIziDE3ceYmQeRNJu3c/ETVj47y/4xKLMFJ4ZCak
	9TMXmanVbPA9U3v0qMaP22jBiTMJQfHbyfLI7VfNKK4a4oGLE16pc1jasc45V0l2plGmnF3yNu7
	8qwMRb405Ie29oPTcCmWaqbb2tsqpsL/2Mmsduto+ZXsxnytDmbZhfWSlvs7YXCkE8AnHIwY8jO
	IQ68DJ7qkj8BUygDP+WTjsw7xNdWmlIjiylbMaYJBFy/hOrwytPUay5S1p5clKueRxvG4uqogtJ
	J7gt8uy8SMl3UNBq6aGgPsRriEMZDDgSZgSRSoL/e3wHw+yq9FUfTrKMRLE6M/wdxF6s0s77lYq
	bYad8Rnud0NdhtURTzREaI+yWlr5pcu3oQz5uReOtKEMp9/6aqcg26drjoZlNA/XFag6EfGKFt+
	VuLu+M3kXfkvBK7nZPhC04kxXDHWurmbbKf4tf/tbFrmpohMlIWMsEaHwd3HpFOptobEW5ON1dM
	L0f4H/zHa6tQZGm/3vatFwyCa/WM92Wr4ZDtmV5UJ6pYsge+8hHJk0mURSLDyc92RgNiiPAdOyc
	ozt2du+2yFUxjM9M8wzxWJdoF5mBeVEvPsUds
X-Received: by 2002:a05:6820:998:b0:709:529a:478f with SMTP id 006d021491bc7-71c623cefe7mr4594084eaf.60.1797199411559;
        Sun, 13 Dec 2026 14:03:31 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd10225sm4220173a34.6.2026.12.13.14.03.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:30 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.12.y 0/5] io_uring fixes for 6.12-stable
Date: Sun, 13 Dec 2026 22:03:24 +0000
Message-ID: <20261213220329.2620146-1-axboe@kernel.dk>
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

Here are 5 io_uring patches for 6.12-stable. Patches 1, 2 and 5 went to
Linus in io_uring-7.4-20261210, merge commit f6e920828dab ("Merge tag
'io_uring-7.4-20261210' of
git://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux").

Patches 3 and 4 are older mainline commits (both v6.14-rc1), backported
because 5 is written on top of them: 3 splits the folio check out of
io_try_coalesce_buffer() into io_check_coalesce_buffer(), and 4 moves
the single page check into io_sqe_buffer_register(). The Fixes: tag of 4
names a commit that 6.12 doesn't have; 4 is here only for the code
movement that 5 needs.

The series applies on top of v6.12.121 plus queue-6.12 at stable-queue
commit 9b23eebc5a2d. It also applies to v6.12.121 alone.

No patch needed changes beyond context: patches 3, 4 and 5 had context
conflicts only, and all five match the upstream commits on the lines
they change.

Please take patches 3-5 together, in this order.

Testing: the liburing test suite (liburing-2.16-rc1-5-g5215dc71) was run
in KVM guests with PROVE_LOCKING on two kernels: v6.12.121, and
v6.12.121 plus the io_uring patches in queue-6.12 and these. The patched
kernel fails exactly the tests that v6.12.121 fails (napi-test times
out; buf-ring, io-wq-unused-exit, read-mshot, read-mshot-fuse,
ringbuf-read, send-zerocopy, timestamp and waitid fail), all from the
test environment. No WARNING, BUG, lockdep or KASAN report in dmesg on
either kernel. io_uring/ builds without warnings on v6.12.121 plus
queue-6.12 plus this series.

CVE assessment, by the io_uring maintainer:

Should get a CVE:
  1/5 io_uring/sqpoll: report an RCU Tasks quiescent state from
      the SQPOLL loop

Should not get a CVE:
  2/5 io_uring/net: recheck buffer exhaustion after bundled receives
      The caller's own receive ends early or returns a short count;
      no data is lost.
  3/5 io_uring/rsrc: export io_check_coalesce_buffer
      prep for 5/5
  4/5 io_uring: don't vmap single page regions
      prep for 5/5
  5/5 io_uring/rsrc: don't coalesce folios that don't fit in a bvec
      6.12 caps a registered buffer at 1G, so only the offset is
      truncated: the IO goes to the wrong offset in the caller's
      own pinned folio.

Jens Axboe (2):
  io_uring/sqpoll: report an RCU Tasks quiescent state from the SQPOLL
    loop
  io_uring/rsrc: don't coalesce folios that don't fit in a bvec

Pavel Begunkov (2):
  io_uring/rsrc: export io_check_coalesce_buffer
  io_uring: don't vmap single page regions

Tomás Senart (1):
  io_uring/net: recheck buffer exhaustion after bundled receives

 io_uring/kbuf.h   | 12 ++++++++++++
 io_uring/net.c    |  2 +-
 io_uring/rsrc.c   | 37 +++++++++++++++++++++----------------
 io_uring/rsrc.h   |  4 ++++
 io_uring/sqpoll.c |  6 ++++++
 5 files changed, 44 insertions(+), 17 deletions(-)

-- 
2.55.0

